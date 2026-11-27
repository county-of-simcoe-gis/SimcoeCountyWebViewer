#!/bin/sh
# One-shot bootstrap: waits for the GeoServer REST API, then idempotently creates
# the workspace and the PostGIS datastores pointing at the postgis service.
set -eu

GS="${GEOSERVER_URL:-http://geoserver:8080/geoserver}"
AUTH="${GEOSERVER_ADMIN_USER}:${GEOSERVER_ADMIN_PASSWORD}"
WORKSPACE="${GEOSERVER_WORKSPACE:-simcoe}"

echo "Waiting for GeoServer REST API at $GS"
i=0
until [ "$(curl -s -o /dev/null -w '%{http_code}' -u "$AUTH" "$GS/rest/about/version.json")" = "200" ]; do
  i=$((i + 1))
  if [ "$i" -ge 90 ]; then
    echo "GeoServer did not become ready" >&2
    exit 1
  fi
  sleep 2
done

status() { curl -s -o /dev/null -w '%{http_code}' -u "$AUTH" "$@"; }

if [ "$(status "$GS/rest/workspaces/$WORKSPACE.json")" = "200" ]; then
  echo "Workspace $WORKSPACE exists"
else
  echo "Creating workspace $WORKSPACE"
  code=$(status -X POST -H 'Content-Type: application/json' \
    -d "{\"workspace\":{\"name\":\"$WORKSPACE\"}}" "$GS/rest/workspaces")
  [ "$code" = "201" ] || { echo "Workspace create failed ($code)" >&2; exit 1; }
fi

create_store() {
  db="$1"
  if [ "$(status "$GS/rest/workspaces/$WORKSPACE/datastores/$db.json")" = "200" ]; then
    echo "Datastore $db exists"
    return
  fi
  echo "Creating datastore $db"
  body=$(cat <<JSON
{"dataStore":{"name":"$db","connectionParameters":{"entry":[
{"@key":"dbtype","\$":"postgis"},
{"@key":"host","\$":"postgis"},
{"@key":"port","\$":"5432"},
{"@key":"database","\$":"$db"},
{"@key":"schema","\$":"public"},
{"@key":"user","\$":"$APP_DB_USER"},
{"@key":"passwd","\$":"$APP_DB_PASSWORD"},
{"@key":"Expose primary keys","\$":"true"},
{"@key":"validate connections","\$":"true"}
]}}}
JSON
)
  code=$(status -X POST -H 'Content-Type: application/json' -d "$body" \
    "$GS/rest/workspaces/$WORKSPACE/datastores")
  [ "$code" = "201" ] || { echo "Datastore $db create failed ($code)" >&2; exit 1; }
}

create_store weblive
create_store tabular
echo "GeoServer initialization complete"
