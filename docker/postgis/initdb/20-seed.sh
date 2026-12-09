#!/bin/bash
# Seeds the minimum data the app needs to boot: a default public map and,
# optionally, security roles mapped to an Azure AD group.
set -euo pipefail

PSQL=(psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname tabular)

echo "Seeding default map (id ${CONFIG_TEMPLATE_ID:-generated})"
"${PSQL[@]}" -v template_id="${CONFIG_TEMPLATE_ID:-}" <<'SQL'
-- The Config app copies this map when creating a new one (its TEMPLATE_ID env var)
INSERT INTO public.tbl_map_settings (id, map_name, changed_by, is_default, is_secured, description)
VALUES (COALESCE(NULLIF(:'template_id', '')::uuid, uuid_generate_v4()), 'public', 'docker-init', true, false, 'Default public map (local Docker)')
ON CONFLICT (map_name) DO NOTHING;

-- Flat payload: JSONToSettings reads title/centerCoords/defaultZoom at the root.
INSERT INTO public.tbl_map_settings_json (parent_id, version, active, created_by, json)
SELECT s.id, 1, true, 'docker-init',
       '{"title":"Interactive Map - Local","centerCoords":[-8878504.68,5543492.45],"defaultZoom":10}'
FROM public.tbl_map_settings s
WHERE s.map_name = 'public'
  AND NOT EXISTS (SELECT 1 FROM public.tbl_map_settings_json j WHERE j.parent_id = s.id);
SQL

# Roles are keyed by tenant/app id (usp_get_security_roles), so they can only be
# seeded when those and the Azure AD group to map are provided.
if [[ -n "${AZURE_AD_TENANT_ID:-}" && -n "${AZURE_AD_CLIENT_ID:-}" && -n "${SEED_ADMIN_GROUP_ID:-}" ]]; then
  echo "Seeding admin role for group $SEED_ADMIN_GROUP_ID"
  "${PSQL[@]}" -v tenant="$AZURE_AD_TENANT_ID" -v app_id="$AZURE_AD_CLIENT_ID" -v group_id="$SEED_ADMIN_GROUP_ID" -v location_name="${NEXT_PUBLIC_ADMIN_LOCATION_NAME:-COUNTY OF SIMCOE}" <<'SQL'
INSERT INTO public.tbl_security_roles (name, azure_ad_group_id, description, azure_tenant_id, azure_app_id)
SELECT v.name, :'group_id', v.description, :'tenant', :'app_id'
FROM (VALUES
  ('admin', 'Administrator role (seeded)'),
  ('saveToServer', 'Save maps to the server (seeded)')
) AS v(name, description)
WHERE NOT EXISTS (
  SELECT 1 FROM public.tbl_security_roles r
  WHERE r.name = v.name AND r.azure_tenant_id = :'tenant'
    AND r.azure_ad_group_id = :'group_id' AND r.azure_app_id = :'app_id'
);

-- A row without an app id is a location, not a role.
INSERT INTO public.tbl_security_roles (name, azure_ad_group_id, description, azure_tenant_id, azure_app_id)
SELECT :'location_name', :'group_id', 'Admin location (seeded)', :'tenant', NULL
WHERE NOT EXISTS (
  SELECT 1 FROM public.tbl_security_roles r
  WHERE r.name = :'location_name' AND r.azure_tenant_id = :'tenant'
    AND r.azure_ad_group_id = :'group_id' AND r.azure_app_id IS NULL
);
SQL
else
  echo "Skipping security role seed (set SEED_ADMIN_GROUP_ID, AZURE_AD_TENANT_ID and AZURE_AD_CLIENT_ID to enable)"
fi

# The Config app signs in with its own Azure AD app registration (defaults to the viewer's,
# in which case the admin role above already covers it).
if [[ -n "${CONFIG_AZURE_AD_TENANT_ID:-}" && -n "${CONFIG_AZURE_AD_CLIENT_ID:-}" && -n "${SEED_ADMIN_GROUP_ID:-}" ]]; then
  echo "Seeding Config app admin role for group $SEED_ADMIN_GROUP_ID"
  "${PSQL[@]}" -v tenant="$CONFIG_AZURE_AD_TENANT_ID" -v app_id="$CONFIG_AZURE_AD_CLIENT_ID" -v group_id="$SEED_ADMIN_GROUP_ID" <<'SQL'
INSERT INTO public.tbl_security_roles (name, azure_ad_group_id, description, azure_tenant_id, azure_app_id)
SELECT v.name, :'group_id', v.description, :'tenant', :'app_id'
FROM (VALUES
  ('admin', 'Config app administrator role (seeded)'),
  ('editor', 'Config app editor role (seeded)')
) AS v(name, description)
WHERE NOT EXISTS (
  SELECT 1 FROM public.tbl_security_roles r
  WHERE r.name = v.name AND r.azure_tenant_id = :'tenant'
    AND r.azure_ad_group_id = :'group_id' AND r.azure_app_id = :'app_id'
);
SQL
fi

# Seed rows were inserted as superuser; re-grant for anything created above.
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname tabular -v app_user="$APP_DB_USER" <<'SQL'
GRANT ALL ON ALL TABLES IN SCHEMA public TO :"app_user";
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO :"app_user";
SQL
