import { describe, it, expect } from "vitest";
import { buildActiveRoadClosuresUrl } from "../roadClosuresUrl";

const BASE_URL = "https://maps2.simcoe.ca/arcgis/rest/services/SimcoeCounty/RoadClosures_Public/FeatureServer/6/query?outFields=*&f=geojson";

describe("buildActiveRoadClosuresUrl", () => {
  it("filters on the current UTC time, keeping closures with no start or end time", () => {
    const url = new URL(buildActiveRoadClosuresUrl(BASE_URL, new Date("2026-12-15T18:53:00Z")));

    expect(url.searchParams.get("where")).toBe(
      "(starttime IS NULL OR starttime <= TIMESTAMP '2026-12-15 18:53:00') AND (endtime IS NULL OR endtime >= TIMESTAMP '2026-12-15 18:53:00')",
    );
    expect(url.searchParams.get("outFields")).toBe("*");
    expect(url.searchParams.get("f")).toBe("geojson");
  });
});
