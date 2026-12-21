# County of Simcoe Interactive Map

An interactive web mapping application for exploring geographic data, property information, and community services across Simcoe County.

---

## Table of Contents

- [Getting Started](#getting-started)
- [Searching](#searching)
- [Map Navigation](#map-navigation)
- [Basemap Switcher](#basemap-switcher)
- [Sidebar](#sidebar)
  - [Layers](#layers)
  - [Tools](#tools)
  - [My Maps](#my-maps)
  - [Themes](#themes)
  - [Reports](#reports)
- [Attribute Table](#attribute-table)
- [Property Information](#property-information)
- [Right-Click Context Menu](#right-click-context-menu)
- [More Menu](#more-menu)
- [Map Legend](#map-legend)
- [Printing](#printing)
- [Drawing & Annotation](#drawing--annotation)
- [Signing In](#signing-in)
- [URL Sharing & Deep Linking](#url-sharing--deep-linking)
- [Layer Setup](#layer-setup)
- [Developer Guide](#developer-guide)
- [Revision History](#revision-history)

---

## Getting Started

When the application loads, the map opens to Simcoe County using the default topographic basemap. The main interface consists of:

- **Header bar** with the search box, logo, and profile button
- **Sidebar** for Layers, Tools, My Maps, Themes, and Reports
- **Map area** with navigation controls, a share button, and the basemap switcher
- **Slim sidebar** icons along the left edge when the full sidebar is collapsed

Click the **☰ hamburger menu** in the top-left corner, or use a slim sidebar icon, to open the main sidebar.

---

## Searching

![Search Bar](images/documentation/search-bar-expanded.png)

The search bar supports both live map content and service-backed searches. Depending on the current configuration, available search types can include:

- **Address** searches
- **Parcel** searches by Assessment Roll Number (ARN)
- **Map Layer** searches
- **Tool** searches
- **Theme** searches
- **Road Segment** searches
- **Open Street Map** searches

Use the filter dropdown at the left side of the search box to limit results to a single type, or leave it on **All** to search across everything at once.

Useful behavior:

- Start typing at least 2 characters to see results.
- Matching tools, themes, and layers can appear immediately from local app data.
- The last 6 searches are stored and shown when the search box receives focus.
- Selecting a result zooms the map and, where applicable, opens the matching layer, tool, theme, or location.

---

## Map Navigation

![Map Controls](images/documentation/map-controls.png)

| Action                  | Desktop                                       | Mobile         |
| ----------------------- | --------------------------------------------- | -------------- |
| Pan                     | Click and drag                                | Touch and drag |
| Zoom in or out          | Mouse wheel or **+/−** buttons                | Pinch to zoom  |
| Zoom to full extent     | Click the home or extent button               | Same           |
| Previous or next extent | Use the back and forward extent buttons       | Same           |
| Current location        | Click the GPS button to zoom to your location | Same           |
| Reset rotation          | Click the rotation reset control when visible | Same           |
| Full screen             | Click the full-screen toggle                  | Same           |
| Share current view      | Click the share button to copy a deep link    | Same           |

Additional controls such as the coordinate grid, scale display, and scale selector can be turned on or off from **Tools → Settings**.

---

## Basemap Switcher

![Basemap Switcher](images/documentation/basemap-switcher.gif)

The basemap switcher is located in the **bottom-right corner** of the map.

### Topographic Basemaps

- **Topographic** — Default county topographic view with Canadian styling
- **Light Grey** — Minimal light-grey base for thematic overlays
- **Streets** — Street-focused dark basemap
- **LIO Topographic** — Ontario LIO cartographic tiles
- **Open Street Map** — Standard OSM tiles

### Imagery

Switch to the **Imagery** view to browse aerial photography. A year slider lets you move through imagery from **1954 to 2025** plus current world imagery.

Use the **Streets Overlay** checkbox to show street labels on top of imagery.

---

## Sidebar

The sidebar contains five main tabs. You can open them from the full sidebar or from the slim icon bar when the sidebar is collapsed.

### Layers

![Layers Panel](images/documentation/toc-view-layer-options.gif)

The Layers tab, also called the Table of Contents, controls the map layers that are currently available.

- Search layers by name.
- Toggle layer visibility with the checkbox beside each layer.
- Expand a layer to view its inline legend.
- Use the layer menu to access **Layer Info**, **Zoom to Layer**, **Download**, **Attribute Table**, **Opacity**, and **Remove Layer** when available.
- Adjust per-layer opacity directly in the layer list.
- Open the settings menu to switch between **List** and **Folder** view, sort alphabetically, adjust global opacity, save or reset layer state, and open the full legend.

#### Timed Refresh

Layers that define a refresh interval, and layers with a time dimension, show a play/pause button. Time layers use 5 seconds when no interval is set. Folder headers in Folder view and the group selector in List view also show one, which controls every refreshable layer in that group.

- Turning a layer on starts its refresh, and turning it off stops it. Play state is not saved when the page reloads.
- WMS layers with a time dimension show a slider below the layer. Play steps through the times and wraps back to the first, and dragging the slider pauses playback. Other layers re-request their current data on each interval.
- Publishers set the refresh interval with `REFRESH_INTERVAL` (GeoServer) or `REFRESH` (ArcGIS). See [Layer Setup](#layer-setup).

### Tools

The Tools tab contains the current tools available in the application:

| Tool                                | Description                                                                                            |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------ |
| **Measure**                         | Measure distance, area, circles, rectangles, and compass bearings in multiple units.                   |
| **Coordinates**                     | Read live coordinates from the map and zoom to entered coordinates in multiple coordinate systems.     |
| **Print**                           | Create a server-side PDF or image print of the current map.                                            |
| **Add Data**                        | Add your own GeoJSON, KML, GPX, Shapefile, or CSV files, or connect to WMS, WFS, and ArcGIS services.  |
| **Lot and Concession**              | Search parcels by township, lot, and concession.                                                       |
| **External Services (Street View)** | Open links to Google Maps, Google Street View, Bing Maps, and related services for a clicked location. |
| **Weather**                         | View Environment Canada radar and forecast information.                                                |
| **Settings**                        | Control visible map widgets and manage locally stored application data.                                |
| **Available Maps**                  | Browse and switch to other map configurations made available in the application.                       |

### My Maps

![My Maps Panel](images/documentation/my-maps-drawing-demo.gif)

My Maps is the application's drawing and annotation workspace. Use it to sketch map notes, highlight areas, drop markers, and export your work. See [Drawing & Annotation](#drawing-annotation) for the full workflow.

### Themes

Themes are pre-configured map experiences focused on specific topics. Activating a theme can turn on related layers and open theme-specific content.

Current themes include:

- **Solid Waste Facilities** — Waste facilities and bag tag purchase locations
- **Forestry** — County forests, recreation features, and related park information
- **Child Care Facilities** — Licensed child care providers and related information
- **Immigration Services** — Newcomer and settlement resources
- **211 Community Services** — Community support services across Simcoe County
- **511 Live Feeds** — Live traffic-related feeds from MTO and Waze

### Reports

The Reports tab collects results from **Identify**, property reports, and other query-driven panels. Use the back and forward buttons at the top of the tab to move through recent report history.

---

## Attribute Table

![Attribute Table](images/documentation/attribute-table-demo.gif)

The Attribute Table opens as a docked panel along the bottom of the map for layers that support tabular inspection.

You can typically open it from a layer's options menu. Once open, it supports:

- Multiple open layer tabs
- Row highlighting and map-linked selection
- Zooming the map to selected rows or visible results
- Selection, invert selection, and clear selection actions
- Filter clearing and map-based selection tools
- CSV export for selected records
- Minimize, restore, resize, or close the table panel

This is useful when you need to inspect or export feature data without leaving the map.

---

## Property Information

![Property Popup](images/documentation/parcel-click-popup.png)

Click a parcel, when zoomed in far enough, to open the quick property popup. Depending on the property and available data, it can include:

- Address and Assessment Roll Number (ARN)
- Assessed value
- Waste collection day
- Broadband coverage details
- Quick actions such as **Add to My Maps**, **Share**, and **Terms**

Click **More Information** to open the full property report in the Reports tab. Full reports can include emergency services, waste details, nearby schools, the nearest fire hydrant, hospital information, and other property-related details.

For condominium properties, a record selector lets you choose the specific unit to inspect.

---

## Right-Click Context Menu

![Context Menu](images/documentation/right-click-menu.png)

Right-click on the map to open the context menu.

| Option                     | Description                                                                |
| -------------------------- | -------------------------------------------------------------------------- |
| **Switch To Basic**        | Collapse the sidebar for a minimal map view.                               |
| **Property Report**        | Open a property report for the clicked parcel or location.                 |
| **Add Marker Point**       | Drop a marker and send it to My Maps.                                      |
| **Report a Problem**       | Open the feedback flow for the clicked location.                           |
| **Identify**               | Query visible layers at the clicked point and send the results to Reports. |
| **Save as Default Extent** | Save the current map extent as your default starting view.                 |
| **More...**                | Open the More Menu.                                                        |

---

## More Menu

![More Menu](images/documentation/more-menu.png)

Open the More Menu from the slim sidebar's bottom button or from the right-click context menu.

The menu provides quick access to:

- **Take a Screenshot** — Save the current map view as a PNG image
- **Themes** — Open a theme directly
- **Tools** — Open a tool directly
- **What's New** — Open the current release notes page when configured
- **Feedback** — Open the feedback form when configured
- **Map Legend** — Open the full legend modal
- **Help** — Open this help documentation
- **Terms and Conditions** — Open the terms of use page when configured

---

## Map Legend

The legend displays symbology for the currently visible layers, organized by layer group.

You can open it from either of these paths:

- **More Menu → Map Legend**
- **Layers → Settings → Open Legend**

The legend modal is print-friendly, so you can use your browser's print tools for a hard copy if needed.

---

## Printing

Generate a server-side PDF or image output of the current map view. Options include page size, orientation, title, resolution, and advanced scale control.

---

## Drawing & Annotation

![Drawing Tools](images/documentation/mymaps-feature-menu.png)
The **My Maps** tab provides drawing and annotation workflow.

### Drawing Tools

Choose a shape from the toolbar and draw directly on the map:

- **Point**
- **Line**
- **Polygon**
- **Circle**
- **Rectangle**
- **Arrow**
- **Text**
- **Callout**
- **Bearing**

Hold **Shift** while drawing lines or polygons to switch into freehand mode. Choose a draw colour before starting when you want a consistent symbol style.

### Managing Drawn Features

Each feature appears in the My Maps item list. You can rename items and open a feature menu with actions such as:

- **Buffer**
- **Symbolize**
- **Measure**
- **Zoom To**
- **Show Geometry**
- **Export** as GeoJSON, KML, or EsriJSON
- **Identify**
- **Delete**

### Advanced Editing

Use the **Advanced** panel to turn on vertex editing or translate and move mode. You can also export all My Maps features together when you want to keep a copy of your work.

---

## Signing In

Use the profile button in the top-right corner to sign in with a County of Simcoe account through Azure AD.

---

## URL Sharing & Deep Linking

Use the **Share map** control in the map toolbar to copy a URL that preserves the current map state, including map center, zoom, visible layers, active theme or tool, basemap selection, and map configuration when available.

You can also build links manually with query parameters.

| Parameter                      | Example                                                  | Description                                                                     |
| ------------------------------ | -------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `ARN`                          | `?ARN=431001012345`                                      | Zoom to and show property information for a specific roll number.               |
| `TAB`                          | `?TAB=tools`                                             | Open a sidebar tab such as `layers`, `tools`, `mymaps`, `themes`, or `reports`. |
| `TOOL`                         | `?TOOL=Measure`                                          | Open a tool directly.                                                           |
| `THEME`                        | `?THEME=Forestry`                                        | Activate a theme directly.                                                      |
| `MUNI`                         | `?MUNI=Barrie`                                           | Limit search behavior to a municipality.                                        |
| `Q`                            | `?Q=123+Main+St`                                         | Supply a search query.                                                          |
| `QT`                           | `?Q=123+Main+St&QT=Address`                              | Set the search type for the query.                                              |
| `X`, `Y`                       | `?X=-8895000&Y=5532000`                                  | Center the map on specific coordinates.                                         |
| `ZOOM`                         | `?X=-8895000&Y=5532000&ZOOM=12`                          | Set the initial zoom level.                                                     |
| `XMIN`, `YMIN`, `XMAX`, `YMAX` | `?XMIN=-8900000&YMIN=5525000&XMAX=-8890000&YMAX=5535000` | Open the map to a specific extent instead of a center point.                    |
| `SR`                           | `?X=-8895000&Y=5532000&SR=3857`                          | Define the spatial reference used by coordinate parameters.                     |
| `LAYERS`                       | `?LAYERS=Assessment Parcels,Roads`                       | Turn on specific layers by name.                                                |
| `TOCTYPE`                      | `?TOCTYPE=FOLDER`                                        | Set the Layers tab to `LIST` or `FOLDER` mode.                                  |
| `GROUP`                        | `?TOCTYPE=LIST&GROUP=Property`                           | Activate a specific layer group.                                                |
| `EXPAND_LEGEND`                | `?LAYERS=Assessment Parcels&EXPAND_LEGEND=true`          | Expand legends for matching layers on load.                                     |
| `BASEMAP`                      | `?BASEMAP=topo`                                          | Set the basemap mode, such as `topo` or `imagery`.                              |
| `NAME`                         | `?BASEMAP=topo&NAME=Light+Grey`                          | Choose a named basemap within the active basemap mode.                          |
| `SLIDER_OPEN`                  | `?BASEMAP=imagery&SLIDER_OPEN=true`                      | Open the imagery year slider when the map loads.                                |

The property popup's **Share** button can also generate a direct property link.

### Legacy Standalone Pages

These pages keep the URLs of the retired standalone apps working. Parameter names are case-insensitive.

| Page              | Parameters                                                                      | Example                                                   |
| ----------------- | ------------------------------------------------------------------------------- | --------------------------------------------------------- |
| `/legend`         | Layer group name set to `1` to show it. All groups are shown if none are given. | `/legend/?Popular=1&All_Layers=1`                         |
| `/layerInfo`      | `URL` layer metadata URL (required), `SHOW_DOWNLOAD=1` to show the download.    | `/layerInfo/?URL=<layer json url>&SHOW_DOWNLOAD=1`        |
| `/featurereports` | `TYPE` (`REALESTATE`, `FORESTRY` or `CHILDCARE`), `ID`, `SHOWHEADER=1`.         | `/featurereports/?TYPE=FORESTRY&ID=COPELAND&SHOWHEADER=1` |

---

## Layer Setup

Publishers control how a layer appears in the app with keywords. GeoServer keywords are added to the layer's keyword list as `KEY=VALUE` entries. ArcGIS keywords are added to the layer description as `#KEY=VALUE` entries.

### GeoServer Keywords

Keyword names are case-sensitive. Set each keyword on the level shown in the **Set on** column.

| Keyword               | Set on     | Value                                        | Effect                                                                                                                                                                         |
| --------------------- | ---------- | -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `DEFAULT_GROUP`       | Root layer | Group name                                   | Opens this group by default. Matching ignores case.                                                                                                                            |
| `VISIBLE_LAYERS`      | Group      | Layer names separated by commas              | Turns these layers on when the map loads. Use `VISIBLE_LAYERS=ALL` to turn on every layer in the group.                                                                        |
| `GROUP_PREFIX`        | Group      | Text                                         | Adds the text and a dash before each layer name in the group.                                                                                                                  |
| `LIVE_LAYER`          | Layer      | `true` or `false` (a bare keyword is `true`) | Shows the info icon and makes the layer interactive for identify.                                                                                                              |
| `DISPLAY_NAME`        | Layer      | Text                                         | Sets the layer name used in Identify results and shared map layer lists.                                                                                                       |
| `OPACITY`             | Layer      | Number from 0 to 1                           | Sets the starting opacity. A value of 0 is ignored and the default of 1 is used.                                                                                               |
| `DOWNLOAD`            | Layer      | `true` or `false`                            | Adds a download option to the layer.                                                                                                                                           |
| `WARNING`             | Layer      | Text                                         | Shows a disclaimer with this message before the layer can be turned on.                                                                                                        |
| `DISCLAIMER_TITLE`    | Layer      | Text                                         | Sets the title of the disclaimer dialog. Acceptance lasts for the session.                                                                                                     |
| `DISCLAIMER_URL`      | Layer      | URL                                          | Adds a link to more information in the disclaimer dialog.                                                                                                                      |
| `STATIC_IMAGE_LEGEND` | Layer      | `true` or `false`                            | Resizes the legend image to the size declared by the layer's style.                                                                                                            |
| `REFRESH_INTERVAL`    | Layer      | Seconds                                      | Sets the timed refresh interval. Values under 5 are raised to 5. A zero or missing value turns off timed refresh, except on layers with a time dimension, which use 5 seconds. |

### ArcGIS Keywords

Keyword names are not case-sensitive. Values cannot contain `#` or `=`.

| Keyword       | Value                           | Effect                                                                                                                                                                                                 |
| ------------- | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `CATEGORY`    | Group names separated by commas | Places the layer in each named Table of Contents group. Underscores display as spaces. For ArcGIS services, untagged layers use their parent Group Layer name; otherwise they go to **Uncategorized**. |
| `VISIBLE`     | `TRUE` or `FALSE`               | Turns the layer on or off when the map loads. Overrides the service default.                                                                                                                           |
| `LIVELAYER`   | `TRUE` or `FALSE`               | Shows the info icon and makes the layer interactive for identify.                                                                                                                                      |
| `DESCRIPTION` | Text                            | Sets the abstract shown in Layer Info.                                                                                                                                                                 |
| `REFRESH`     | Seconds                         | Sets the timed refresh interval, with the same rules as `REFRESH_INTERVAL`.                                                                                                                            |

---

## Developer Guide

### Setup

```bash
npm install
npm run dev
```

### Scripts

| Command              | Description                                                 |
| -------------------- | ----------------------------------------------------------- |
| `npm run dev`        | Start the development server.                               |
| `npm run build`      | Create a production build.                                  |
| `npm start`          | Start the production server.                                |
| `npm run lint`       | Run ESLint.                                                 |
| `npm test`           | Run unit tests with Vitest, React Testing Library, and MSW. |
| `npm run test:watch` | Run unit tests in watch mode.                               |
| `npm run test:ui`    | Run tests with the Vitest UI.                               |
| `npm run e2e`        | Run Playwright end-to-end tests.                            |

### Docker

The app ships as a multi-stage [Dockerfile](Dockerfile) (deps → builder → runner) plus two Docker Compose files:

- [docker-compose.yml](docker-compose.yml) — the web viewer only. It reads `.env` and connects to your own PostgreSQL and GeoServer.
- [docker-compose.demo.yml](docker-compose.demo.yml) — a demo stack that also runs the bundled PostGIS, GeoServer and the Config app.

The production image uses the Next.js `standalone` output and runs as a non-root user on port 3000.

#### Prerequisites

- Docker Desktop (or Docker Engine + Compose v2).
- A `.env` file in the repo root (see `env.sample`) — runtime secrets are read from it; it is **not** baked into the image.
- [.env.demo](.env.demo) (committed, secret-free; demo stack only) — Docker-specific settings that **override** `.env`: the bundled PostGIS/GeoServer credentials and ports, the internal `DATABASE_URL` / `PG_*` connection settings, `NEXTAUTH_URL`, and the build-time `NEXT_PUBLIC_*` values. It sets `NEXT_PUBLIC_PROPERTY_REPORT_ENABLED=false`, which hides the property popup's "More Information" button because the report needs SQL Server, which the demo stack does not run. Set it to `true` (the default when unset) to show the button.

#### Viewer only (docker-compose.yml)

```bash
npm run docker:up      # docker compose --env-file .env up -d --build
npm run docker:build   # build only
npm run docker:down    # stop
```

Then open <http://localhost:3000>. Database and GeoServer connections come from `.env`, so point `DATABASE_URL` / `PG_*` and `NEXT_PUBLIC_MAP_URL_*` at your own services there.

`NEXT_PUBLIC_*` variables are inlined into the client bundle **at build time**. Edit them in `.env` (or pass `--build-arg`) and rebuild:

```bash
docker compose --env-file .env build --build-arg NEXT_PUBLIC_BASE_PATH=/viewer
```

#### Demo stack (docker-compose.demo.yml)

Always pass both env files, `.env` first, so `.env.demo` wins. The `app` container loads them at runtime too:

```bash
npm run docker:demo        # up -d --build, then runs geoserver-init (one-shot, removed on exit)
npm run docker:demo:build  # build only
npm run docker:demo:down   # stop (add -v to the compose command to also delete DB/GeoServer data)
```

Then open <http://localhost:3000>.

`NEXT_PUBLIC_*` values in the demo stack come from `.env.demo`. Edit them there (or pass `--build-arg`) and rebuild:

```bash
docker compose -f docker-compose.demo.yml --env-file .env --env-file .env.demo build --build-arg NEXT_PUBLIC_BASE_PATH=/viewer
```

#### Building behind a TLS-inspecting corporate proxy

If `npm ci` or `prisma generate` fail with `self-signed certificate in certificate chain`, place your proxy's root CA in the `certs/` folder and pass two build args:

```bash
docker compose build --build-arg CORP_CA=true --build-arg CORP_CA_FILE=<your-ca-file>.pem
```

(Or set `CORP_CA=true` and `CORP_CA_FILE=<your-ca-file>.pem` in the environment or `.env`; `.env.demo` doesn't set them.) Leave them unset outside the corporate network.

#### Local development with hot reload

Use the dev override to run the Next.js dev server in a container with your source bind-mounted (file watching uses polling, required on Windows):

```bash
# Viewer only
docker compose --env-file .env -f docker-compose.yml -f docker-compose.dev.yml up

# Demo stack, with the viewer dev server
docker compose -f docker-compose.demo.yml -f docker-compose.dev.yml --env-file .env --env-file .env.demo up
```

Edits on the host hot-reload inside the container. Container `node_modules` are kept in a named volume so Linux binaries aren't shadowed by the Windows host install.

#### Demo stack: bundled PostGIS and GeoServer

`docker-compose.demo.yml` (with the env files above) also starts:

| Service          | Image                                       | Host port (override)      | Purpose                                                                                                                               |
| ---------------- | ------------------------------------------- | ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `postgis`        | `postgis/postgis:17-3.5`                    | `5433` (`POSTGIS_PORT`)   | PostgreSQL + PostGIS for the API (`tabular` and `weblive` DBs).                                                                       |
| `geoserver`      | `docker.osgeo.org/geoserver:2.28.2`         | `8080` (`GEOSERVER_PORT`) | GeoServer at <http://localhost:8080/geoserver> (CORS enabled).                                                                        |
| `geoserver-init` | `curlimages/curl`                           | —                         | One-shot (`init` profile, started by `npm run docker:demo`): creates workspace `simcoe` and PostGIS datastores `tabular` / `weblive`. |
| `config`         | built from `../SimcoeCountyWebViewerConfig` | `3100` (`CONFIG_PORT`)    | Map configuration editor at <http://localhost:3100/config> (see below).                                                               |

**Database initialization** runs once, the first time `postgis` starts with an empty volume (scripts in [docker/postgis/initdb](docker/postgis/initdb)):

1. `00-init-databases.sh` — creates the app login role (`APP_DB_USER` / `APP_DB_PASSWORD`), the `tabular` and `weblive` databases, and the `postgis`, `uuid-ossp`, `pg_trgm` and `pgcrypto` extensions.
2. `10-schema.sh` — applies the PostgreSQL scripts from [scripts](scripts) (tables and `usp_*` functions) to `tabular`, then grants the app role access to both databases.
3. `15-config-schema.sh` — adds what the Config app needs on top of that (`tbl_municipality_lookup`, the `is_advertised` map column), using the scripts from `../SimcoeCountyWebViewerConfig/scripts`.
4. `20-seed.sh` — seeds a default `public` map. If `SEED_ADMIN_GROUP_ID`, `AZURE_AD_TENANT_ID` and `AZURE_AD_CLIENT_ID` are set, it also seeds `admin` and `saveToServer` roles mapped to that Azure AD group, plus `admin` and `editor` roles for the Config app's Azure AD app (`CONFIG_AZURE_AD_CLIENT_ID`). The admin location row is named by `NEXT_PUBLIC_ADMIN_LOCATION_NAME` (default `COUNTY OF SIMCOE`).
5. `25-seed-sidebar-components.sh` — seeds the sidebar tools and themes in `tbl_opengis_sidebar_components` (only while the table is empty).

#### Config app (map configuration editor)

The `config` service builds the sibling [SimcoeCountyWebViewerConfig](../SimcoeCountyWebViewerConfig) project (its `Dockerfile.compose`) and shares the `tabular` database with the viewer, so maps saved in the editor show up in the viewer. It must be checked out next to this repository.

- Served at <http://localhost:3100/config> (`CONFIG_PORT`, `CONFIG_BASE_PATH`). `CONFIG_BASE_PATH`, `CONFIG_VIEWER_URL` (the viewer opened by Preview) and the ArcGIS values are build-time; rebuild after changing them.
- Sign-in is Azure AD only. Use the viewer's app registration (the default) or set `CONFIG_AZURE_AD_TENANT_ID`, `CONFIG_AZURE_AD_CLIENT_ID` and `CONFIG_AZURE_AD_CLIENT_SECRET` in `.env`. Add the redirect URI `http://localhost:3100/config/api/auth/callback/azure-ad` to the registration.
- Only users in an Azure AD group mapped to the `admin` or `editor` role in `tbl_security_roles` for that app id can sign in. Set `SEED_ADMIN_GROUP_ID` before the first start to seed an admin group, or insert rows manually. Set a random `CONFIG_NEXTAUTH_SECRET` in `.env` for anything shared.
- The service only receives the `CONFIG_*` values (no `env_file`), so the viewer's secrets are not passed to it.
- Hot reload: `docker compose -f docker-compose.demo.yml -f docker-compose.demo.dev.yml --env-file .env --env-file .env.demo up config postgis` bind-mounts the Config source.

To re-run initialization (this **deletes all local data**): `docker compose -f docker-compose.demo.yml --env-file .env --env-file .env.demo down -v`, then `npm run docker:demo`. Credentials and ports come from [.env.demo](.env.demo); the defaults are for local development only — change `GEOSERVER_ADMIN_PASSWORD` and the DB passwords for anything shared. Keep `APP_DB_PASSWORD` URL-safe (letters/digits/`_-.`), and keep `DATABASE_URL` / `PG_*` in step with `APP_DB_USER` / `APP_DB_PASSWORD` if you change them.

In the demo stack, the `app` container reads `.env` then `.env.demo`, so `DATABASE_URL` and `PG_*` point at the bundled `postgis` service. To use external databases instead, remove those entries from `.env.demo` (the values in `.env` then apply). Connect from the host with e.g. `psql -h localhost -p 5433 -U opengis tabular`.

Limitations:

- The `weblive` database only gets the extensions and grants. The spatial tables and functions used by the property/planning reports (for example `usp_get_arn_municipality`) are not in this repo and must be loaded separately.
- SQL Server scripts in [scripts](scripts) are not applied; they target the external SQL Server databases, which still come from `.env`.
- The app has no environment variable for the GeoServer URL: layers come from `src/config.json`, or from the `GEO_URL` URL parameter. To use the local GeoServer, open the viewer with `?GEO_URL=http://localhost:8080/geoserver`. `NEXT_PUBLIC_MAP_URL_*` in `.env.demo` are set to the local GeoServer for the build args.
- Seeded GeoServer datastores are empty until you publish layers, and the seeded `public` map only sets a title, center and zoom (other settings fall back to `src/config.json`). Edit `tbl_map_settings_json` to customize it.

#### Database connectivity

- By default the demo stack's `app` container uses the bundled PostGIS service (above). The viewer-only stack uses whatever `DATABASE_URL` / `PG_*` are set in `.env`.
- To reach a database running **on the Docker host**, use `host.docker.internal` (already mapped via `extra_hosts`).

### Notes

- Tests run in JSDOM.
- Global test setup lives in `src/test/setup.ts` with MSW support in `src/test/testServer.ts`.
- The `@/*` path alias is available in both the app and tests.

---

## Revision History

### v2.0.14 (2026-12-21)

- **Active Road Closures** — The Blocks, Detours, and Closures layers show only road closures that are active now. Closures that have not started yet or have already ended are hidden, and closures with no start or end time stay visible.
- **Left-Click Identify** — Left-click identify is enabled in the default map configuration.
- **General Maintenance** — Bug fixes and package dependencies were updated.

### v2.0.13 (2026-12-14)

- **Loading and Error Handling** — Improved how the app handles startup loading and errors.
- **Config Option Loading** — Fixed map configuration options not loading correctly.
- **General Maintenance** — Updated dependencies.

### v2.0.12 (2026-12-07)

- **Hatch Fill Symbols** — ArcGIS fill symbols that use hatch patterns now render on the map.
- **Search Scope** — Search returns tools and themes only from the current map's menu that you have access to. Adds a `tbl_search` table and indexes to the database schema.
- **Attribute Table Actions** — The Actions menu is hidden when a layer is not downloadable.
- **Docker Demo Stack** — Added a Docker Compose demo with PostGIS, GeoServer initialization, seeded default data, and the Config app.
- **General Maintenance** — Package dependencies were updated.

### v2.0.11 (2026-11-12)

- **Basemap Attribution** — The visible basemap's data source credits show along the bottom-right of the map, and can be turned on or off with the new Basemap Attribution option in Settings. Attribution text can be set on basemap, street, imagery, and World Imagery services in the basemap configuration.
- **2026 Imagery** — Added the 2026 imagery service to the Basemap Switcher. The default imagery is configurable with `defaultImageryName` (2025 by default), and any saved imagery selection is reset on upgrade.
- **Legacy Public API** — Added CORS support for the legacy `/api_v2/public` endpoints, limited to an allowlist of origins, and trailing-slash requests are handled without redirects.

### v2.0.10 (2026-11-05)

- **Legacy Standalone Pages** — The retired `/legend`, `/layerInfo`, and `/featurereports` pages are available again, and their legacy URLs work regardless of letter case. Feature reports cover Real Estate, Forestry, and Child Care.
- **Legacy API Endpoints** — Added the public property report PDF, parcel, planning, land value, and MLS image, condo children, and embedded report endpoints so links from the legacy viewers keep working.
- **Report Map Images** — Report maps use a configurable ortho year, and failed image generation returns detailed error messages.
- **Precinct Zoning** — Properties in a precinct show Precinct wording, results, and by-law link in the Zoning theme and the property popup.
- **MyMaps** — Fixed geometry icons in the MyMaps item list, and EsriJSON import handles projection errors without failing.
- **Security Hardening** — User object IDs are validated before group lookup, and server action scanner probes are rejected.
- **General Maintenance** — Database connections are shared across requests, menu and sidebar callbacks were simplified, and package dependencies were updated.

### v2.0.9 (2026-10-29)

- **Table of Contents Grouping** — Groups from primary sources stay together ahead of other sources, and groups are sorted by their display name so related groups groups sit side by side.
- **Feature Layer Labels** — Feature layers can display labels from a configured label field.
- **Feature Layer Identify** — Improved query handling and response normalization for feature layers in Identify.
- **Bag Tag Locations** — Added a URL parameter to open bag tag purchase locations directly.
- **Current Location Marker** — Updated the location marker and geolocation handling.
- **Legacy Viewer Links** — URL rewrites keep links from the legacy API v2 viewer working.
- **Revision History on Update** — The revision history is shown when the app version changes, with storage migrations run on upgrade.
- **MyMaps Buffer** — Fixed buffer handling for negative distances and improved error handling.
- **Right-Click Menu** — Fixed context menu handling so the browser's default menu no longer appears over the map.

### v2.0.8 (2026-10-20)

- **MyMaps Import** — Import KML, EsriJSON, and GeoJSON files into MyMaps.
- **MyMaps Reordering** — Drag and drop MyMaps items to change their order.
- **Follow Location** — Follow your location on the map, with a point marker and a track line.
- **Favourites and Recent Layers** — Mark layers as favourites in the Table of Contents, and reopen recently used layers from a dropdown in the TOC header.
- **Feature Search** — Search returns features from WFS and ArcGIS layers, not only places.
- **Table of Contents Grouping** — Folder headers can be given a custom colour, and untagged ArcGIS layers group under their parent Group Layer name.
- **Splash Logo** — The loading screen can show a splash logo from configuration, with a fallback when none is set.
- **ArcGIS Feature Layers** — ArcGIS feature layers can be displayed directly on the map, including layers with a time dimension.
- **General Maintenance** — Responsive mobile layout for the map and MyMaps button bar, map max zoom can be set from the API configuration, and package dependencies were updated.

### v2.0.7 (2026-10-16)

- **MyMaps Keyboard Entry** — Draw MyMaps geometries by typing bearings and distances, with segment tracking and submission handling.
- **MyMaps Rotate** — Rotate MyMaps features, with undo support for geometry changes.
- **Related Records** — Results, Identify, and the Attribute Table show related ArcGIS records, with report details loaded on demand.
- **Basemap Imagery** — Removed the 2026 imagery service and restored the 2025 imagery service in the Basemap Switcher due to quality issues.

### v2.0.6 (2026-10-15)

- **Timed Layer Refresh** — Layers with a refresh interval or time dimension get play/pause controls, and Folder headers and List group selectors control every refreshable layer in that group.
- **WMS Time Slider** — WMS layers with a time dimension show a slider that steps through available times, and dragging the slider pauses playback.
- **Layer Setup Keywords** — Added `REFRESH_INTERVAL` and `CATEGORY` keyword support for publishers, documented in [Layer Setup](#layer-setup).
- **2026 Imagery** — Added the 2026 imagery service to the Basemap Switcher.

### v2.0.5 (2026-10-09)

- **Box Select Results** — Added a map control to draw a box and view results for layers and parcels within the selected area, with a Settings toggle to show or hide it.
- **Show All Fields Option** — Layers and sources can now be configured to show system fields that are hidden by default in Identify, the Results popup, CSV export, and the Attribute Table.
- **General Maintenance** — Fixed search result zoom so the map centers on the located place, and updated package dependencies.

### v2.0.4 (2026-10-02)

- **511 Live Feeds Road Closures** — Added public road closures (Blocks, Detours, and Closures) into the 511 Live Feeds theme with layer toggles, distinct line indicators, and feature popup details.
- **Custom Coordinate Projections** — Added support for custom EPSG projections (including EPSG:32190 / MTM Zone 9) for coordinate transforms and layer reprojection.
- **Grid Layout for Results & Identify** — Modernized the Results popup and attribute info rows to a structured grid layout with preserved field alias casing.
- **General Maintenance** — Updated Waze symbology and applied general stability fixes.

### v2.0.3 (2026-09-28)

- **Sidebar Navigation & Deep Linking** — Added sidebar shortcut URL parameters to navigate directly into specific tools and themes.
- **Waze Event Information** — Expanded Waze traffic feed popup content with richer event details and formatted descriptions.
- **ArcGIS Token Print Support** — Enhanced Print Tool request handling with ArcGIS token management to support printing secured map and basemap services.
- **Search Usability Improvements** — Added automatic whitespace trimming to search inputs and keywords to improve match accuracy.
- **General Maintenance** — Proactive token refresh buffer tuning, session stability enhancements, and bug fixes.

### v2.0.2 (2026-09-18)

- **ArcGIS Token Management** — Enhanced ArcGIS token handling with proactive token renewal and immediate refresh on expired credentials.
- **Municipality Search Matching** — Added string normalization for municipality matching to improve accuracy in spatial queries and search filters.
- **Header Layout Refinement** — Cleaned up header branding and removed legacy overlay text from app configuration.
- **General Maintenance** — Layer loading gating and stability bug fixes across map services.

### v2.0.1 (2026-09-17)

- **Attribute Table Column Resizing** — Added interactive column resizing in the Attribute Table grid along with column type formatting (dates, URLs) and automatic system field filtering.
- **Direct Property Links** — Added a direct shareable link button in the property popup for quick sharing of specific parcels.
- **ArcGIS Field Metadata & Aliases** — Enhanced Identify and feature popups with support for ArcGIS field metadata, aliases, and formatted values.
- **Basemap Switcher UI Upgrade** — Refreshed Basemap Switcher with improved button styling, options panel positioning, and updated iconography.
- **Property Report Multi-Record Handling** — Enhanced Property Report handling to support multiple records per Assessment Roll Number (ARN) with fallback municipality lookup.
- **Docker Containerization** — Added production Docker support with a multi-stage Dockerfile and Docker Compose configurations.
- **General Maintenance** — Migrated token persistence to localStorage for improved session handling, updated package dependencies, and improved dark mode loading placeholders in layer legends.

### v2.0.0 (2026-07-07)

Major upgrade from the legacy viewer to the Next.js platform.

- Delivered a fully upgraded [Attribute Table](#attribute-table) experience with multi-layer tabs, map-linked row selection, better filtering workflows, and CSV export support.
- Added stronger Attribute Table data handling across service types, including both WFS and ArcGIS-backed layers where configured.
- Introduced a **unified map interaction and popup handler** so click results and popup behavior are more consistent across identify, parcel, and tool-driven map interactions. ![Map Click Results](images/documentation/map-results-popup.gif)
- Expanded right-click and map action workflows, including cleaner handoff from context actions to Reports and My Maps.
- Improved **URL sharing and deep linking** so shared links more reliably restore map extent, visible layers, basemap, and active app context. ![Share Map](images/documentation/share-map.gif)
- Enhanced mobile and tablet workflows with responsive layouts and touch-friendly behavior for side panels and map-first tasks.
- Expanded core map workflow coverage with modern automated testing to improve release stability across tools, layers, and reporting flows.
- Modernized the application foundation to support continued feature growth across the viewer, tools, themes, and reporting experiences.
- Added **dark mode** and user theme preference toggle ![Dark Mode](images/documentation/dark-mode.gif)
