#!/bin/bash
# Applies the repo's PostgreSQL scripts (mounted at /sql/scripts) to `tabular`,
# then grants the application role access. The scripts are applied from an
# explicit list because /scripts also holds SQL Server (T-SQL) files.
set -euo pipefail

: "${APP_DB_USER:?APP_DB_USER must be set}"

SCRIPTS_DIR=/sql/scripts

# Order matters: tbl_map_settings_json references tbl_map_settings, and the
# functions reference their tables.
FILES=(
  tbl_map_settings.sql
  tbl_map_settings_json.sql
  tbl_mymaps.sql
  tbl_security_roles.sql
  tbl_user_storage.sql
  tbl_app_stats.sql
  tbl_opengis_sidebar_components.sql
  tbl_search.sql
  tbl_211_raw.sql
  tbl_211_french_raw.sql
  tbl_211_categories.sql
  usp_get_all_maps.sql
  usp_get_map_settings.sql
  usp_get_security_roles.sql
  usp_get_user_storage.sql
  usp_set_user_storage.sql
)

PSQL=(psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname tabular)

# These tables' scripts default their ids to sequences that no script creates.
"${PSQL[@]}" <<'SQL'
CREATE SEQUENCE IF NOT EXISTS public.tbl_security_roles_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.tbl_app_stats_id_seq;
SQL

for f in "${FILES[@]}"; do
  echo "Applying $f"
  "${PSQL[@]}" -f "$SCRIPTS_DIR/$f"
done

# Tie sequence ownership to the columns so they follow the tables.
"${PSQL[@]}" <<'SQL'
ALTER SEQUENCE public.tbl_security_roles_id_seq OWNED BY public.tbl_security_roles.id;
ALTER SEQUENCE public.tbl_app_stats_id_seq OWNED BY public.tbl_app_stats.id;
SQL

for db in tabular weblive; do
  echo "Granting privileges on $db to $APP_DB_USER"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$db" -v app_user="$APP_DB_USER" <<'SQL'
GRANT USAGE, CREATE ON SCHEMA public TO :"app_user";
GRANT ALL ON ALL TABLES IN SCHEMA public TO :"app_user";
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO :"app_user";
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO :"app_user";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO :"app_user";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO :"app_user";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT EXECUTE ON FUNCTIONS TO :"app_user";
SQL
done
