import { describe, it, expect, vi, beforeEach } from "vitest";

const mockState = vi.hoisted(() => ({ json: "{}" as string }));

const mockLocalConfig = vi.hoisted(() => ({
  useMapConfigApi: true,
  mapId: "",
  headerLogoImageName: "header.png",
  splashLogoImageName: "",
  toc: {
    tocType: "LIST",
    geoserverLayerGroupsUrl: "",
    geoserverLayerGroupsUrlType: "",
    esriServiceUrl: "",
    keywords: {},
    sources: [],
    default_group: "",
    helpLink: "",
    layerInfoURL: "",
  },
  sidebarToolComponents: [],
  sidebarThemeComponents: [],
}));

vi.mock("@/config.json", () => ({ default: mockLocalConfig }));
vi.mock("@/lib/axiosInstance", () => ({
  getAxiosClient: () => ({ get: async () => ({ data: { json: mockState.json } }) }),
}));

import { loadConfig } from "@/utils/config";

const loadWithMapJson = async (json: Record<string, unknown>) => {
  mockState.json = JSON.stringify(json);
  return loadConfig();
};

describe("loadConfig applies map JSON saved by the config tool", () => {
  beforeEach(() => {
    mockState.json = "{}";
  });

  it("maps bare right-click menu keys to the context menu item ids", async () => {
    const config = await loadWithMapJson({ rightClickMenuVisibility: { identify: false } });
    expect(config.rightClickMenuVisibility["sc-floating-menu-identify"]).toBe(false);
  });

  it("reads drawing-tool visibility from the top-level key the config tool writes", async () => {
    const config = await loadWithMapJson({ drawingOptionsToolsMenuVisibility: { "sc-floating-menu-buffer": false } });
    expect(config.drawingOptionsToolsMenuVisibility["sc-floating-menu-buffer"]).toBe(false);
  });

  it("applies the default imagery year from baseMapServices", async () => {
    const config = await loadWithMapJson({ baseMapServices: { defaultImageryName: "2025" } });
    expect(config.baseMapServices?.defaultImageryName).toBe("2025");
  });

  it("applies the mailing labels partner data option", async () => {
    const config = await loadWithMapJson({ mailingLabelUsePartnerData: true });
    expect(config.mailingLabelUsePartnerData).toBe(true);
  });

  it("applies the default search type", async () => {
    const config = await loadWithMapJson({ search: { defaultSearchType: { label: "Map Layer", value: "Map Layer" } } });
    expect(config.searchDefaultType).toEqual({ label: "Map Layer", value: "Map Layer" });
  });
});
