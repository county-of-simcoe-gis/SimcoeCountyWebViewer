#!/bin/bash
# Creates the tables the Config app (SimcoeCountyWebViewerConfig) needs that the viewer's
# schema doesn't already provide. tbl_map_settings, tbl_map_settings_json,
# tbl_opengis_sidebar_components and usp_get_security_roles come from 10-schema.sh.
set -euo pipefail

: "${APP_DB_USER:?APP_DB_USER must be set}"

CONFIG_SCRIPTS_DIR=/sql/config-scripts

FILES=(
  Create_tbl_municipality_lookup.sql
)

PSQL=(psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname tabular)

if [[ ! -d "$CONFIG_SCRIPTS_DIR" ]]; then
  echo "Skipping Config schema ($CONFIG_SCRIPTS_DIR is not mounted)"
  exit 0
fi

for f in "${FILES[@]}"; do
  echo "Applying $f"
  "${PSQL[@]}" -f "$CONFIG_SCRIPTS_DIR/$f"
done

"${PSQL[@]}" -v app_user="$APP_DB_USER" <<'SQL'
-- Referenced by the Config app's Prisma model but not defined by the viewer's table script
ALTER TABLE public.tbl_map_settings ADD COLUMN IF NOT EXISTS is_advertised boolean NOT NULL DEFAULT true;
GRANT ALL ON ALL TABLES IN SCHEMA public TO :"app_user";
SQL
