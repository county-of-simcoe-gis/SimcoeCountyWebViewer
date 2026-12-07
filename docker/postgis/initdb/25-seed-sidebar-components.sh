#!/bin/bash
# Seeds the sidebar tools and themes listed by the viewer and edited in the Config app.
# Runs only while the table is empty, so it never overwrites edited rows.
set -euo pipefail

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname tabular -v app_user="$APP_DB_USER" <<'SQL'
-- id is GENERATED ALWAYS, so the explicit ids need OVERRIDING SYSTEM VALUE (viewer code references them)
INSERT INTO public.tbl_opengis_sidebar_components (component_type, name, is_secure, description, image_url, component_id, id, component_name)
OVERRIDING SYSTEM VALUE
SELECT * FROM (VALUES
  ('TOOL',  'Add Data', false, 'Add data to your map by importing layers for multiple sources.', 'addlayer.png', 9, 4, 'AddData'),
  ('TOOL',  'Search Addresses', false, 'This tool allows you to search Addresses.', 'searchAddresses.png', 4, 5, 'SearchAddresses'),
  ('TOOL',  'Search History', false, 'This tool provides users with a list of their 25 most recent searches.', 'searchHistory.png', 5, 6, 'SearchHistory'),
  ('TOOL',  'Lot And Concession', false, 'This tool allows you to search Lot and Concessions.', 'lotAndConcession.png', 6, 7, 'LotAndConcession'),
  ('TOOL',  'External Services (Street View)', false, 'This tool links a map location to many other External Map Services.', 'externalServices.png', 7, 8, 'ExternalServices'),
  ('THEME', 'Solid Waste Facilities', false, 'Provides information about waste facilities, and information as to where to purchase bag tags.', 'solidWasteFacilities.png', 1, 11, 'SolidWasteFacilities'),
  ('THEME', 'Local Real Estate', false, 'View listings by categories and view photos for the listing with the option to link to the Realtor.ca listing', 'localrealestate.png', 3, 13, 'LocalRealEstate'),
  ('THEME', 'Road Construction', false, 'View this year''s road and bridge construction locations.', 'roadsConstruction.png', 4, 14, 'RoadConstruction'),
  ('THEME', 'Child Care Facilities', false, 'Provide users with a list of Child care facilities as well as additional information about each facility.', 'childCareFacilities.png', 5, 15, 'ChildCareFacilities'),
  ('THEME', 'Immigration Services', false, 'Explore resources to help newcomers to the County.', 'immigrationServices.png', 6, 16, 'ImmigrationServices'),
  ('THEME', 'Commercial Real Estate', false, 'Search commercial real estate throughout the County of Simcoe.', 'commercialRealEstate.png', 7, 17, 'CommercialRealEstate'),
  ('THEME', '211 Community Services', false, 'Explore 211 Community Services across the County of Simcoe.', '211communityServices.png', 8, 18, 'TwoOneOne'),
  ('TOOL',  'Measure', false, 'This tool will allow for the measurement of distance and areas in various units.', 'measure.png', 1, 1, 'Measure'),
  ('TOOL',  'Coordinates', false, 'Get coordinates throughout the map in a variety of different coordinate systems.', 'coordinates.png', 2, 2, 'Coordinates'),
  ('TOOL',  'Print', false, 'This tool allows users to print their map view in a variety of formats such as pdf and jpeg.', 'print.png', 3, 3, 'Print'),
  ('TOOL',  'Weather', false, 'Radar and Weather forecast from Environment Canada.', 'weather.png', 8, 9, 'Weather'),
  ('TOOL',  'Settings', false, 'Customize for your preferences', 'settings.png', 10, 10, 'Settings'),
  ('THEME', 'Forestry', false, 'View County Forests and Recreation features, conservation, provincial and municipal parks.', 'forestry.png', 2, 12, 'Forestry'),
  ('THEME', 'Zoning', false, '', 'zoning.png', 9, 19, 'Zoning'),
  ('THEME', 'Broadband', false, '', 'broadband_icon.png', 10, 20, 'Broadband'),
  ('THEME', '511 Live Feeds', false, 'View Live Feeds from the MTO and Waze.', '511.png', 11, 21, 'Five11LiveFeeds'),
) AS v(component_type, name, is_secure, description, image_url, component_id, id, component_name)
WHERE NOT EXISTS (SELECT 1 FROM public.tbl_opengis_sidebar_components);

-- Next generated id continues after the seeded ones
SELECT setval(pg_get_serial_sequence('public.tbl_opengis_sidebar_components', 'id'),
              (SELECT COALESCE(MAX(id), 1) FROM public.tbl_opengis_sidebar_components));

GRANT ALL ON ALL TABLES IN SCHEMA public TO :"app_user";
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO :"app_user";
SQL
