#!/bin/bash
# Creates the application login role, the `tabular` and `weblive` databases
# (names are hardcoded in src/lib/database/connections.ts), and the extensions
# the app relies on. Runs once, on first start with an empty data volume.
set -euo pipefail

: "${APP_DB_USER:?APP_DB_USER must be set}"
: "${APP_DB_PASSWORD:?APP_DB_PASSWORD must be set}"

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres \
  -v app_user="$APP_DB_USER" -v app_pass="$APP_DB_PASSWORD" <<'SQL'
SELECT format('CREATE ROLE %I LOGIN PASSWORD %L', :'app_user', :'app_pass')
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = :'app_user') \gexec

SELECT format('CREATE DATABASE %I OWNER %I', db, :'app_user')
FROM (VALUES ('tabular'), ('weblive')) AS dbs(db)
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = db) \gexec
SQL

for db in tabular weblive; do
  echo "Creating extensions in $db"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$db" <<'SQL'
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS pgcrypto;
SQL
done
