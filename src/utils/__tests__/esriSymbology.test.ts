import { describe, it, expect, vi, afterEach } from "vitest";
import { Feature } from "ol";
import type { Icon, Style } from "ol/style";
import { buildEsriStyleFunction, type EsriRenderer } from "@/utils/esriSymbology";

const classBreaksRenderer = {
  type: "classBreaks",
  field: "WIND_SPEED",
  classBreakInfos: [
    { classMaxValue: 4, label: "0 - 4", symbol: { type: "esriPMS", imageData: "AAAA", contentType: "image/png", width: 4, height: 4 } },
    { classMaxValue: 12, label: "5 - 12", symbol: { type: "esriPMS", imageData: "BBBB", contentType: "image/png", width: 16, height: 8 } },
  ],
  visualVariables: [{ type: "rotationInfo", rotationType: "geographic", valueExpression: '$feature["WIND_DIRECT"] + 90' }],
} as unknown as EsriRenderer;

describe("buildEsriStyleFunction classBreaks", () => {
  const styleFunction = buildEsriStyleFunction(classBreaksRenderer);

  it("uses the symbol of the class containing the feature value", () => {
    const style = styleFunction(new Feature({ WIND_SPEED: 5, WIND_DIRECT: 0 }), 1) as Style;

    expect((style.getImage() as Icon).getSrc()).toContain("BBBB");
  });

  it("rotates by the rotationInfo expression in geographic degrees", () => {
    const style = styleFunction(new Feature({ WIND_SPEED: 5, WIND_DIRECT: 90 }), 1) as Style;

    expect((style.getImage() as Icon).getRotation()).toBeCloseTo(Math.PI);
  });

  it("draws nothing when the classified field is empty", () => {
    expect(styleFunction(new Feature({ WIND_SPEED: null, WIND_DIRECT: 0 }), 1)).toBeUndefined();
  });
});

describe("buildEsriStyleFunction fill symbols", () => {
  const fillRenderer = (style: string) =>
    ({
      type: "simple",
      symbol: { type: "esriSFS", style, color: [255, 0, 0, 255], outline: { type: "esriSLS", style: "esriSLSSolid", color: [255, 0, 0, 255], width: 2 } },
    }) as unknown as EsriRenderer;

  afterEach(() => vi.restoreAllMocks());

  it("fills a hatch style with a repeating pattern instead of solid color", () => {
    const pattern = { tag: "pattern" };
    const context = { beginPath: vi.fn(), moveTo: vi.fn(), lineTo: vi.fn(), stroke: vi.fn(), createPattern: vi.fn(() => pattern) };
    vi.spyOn(HTMLCanvasElement.prototype, "getContext").mockReturnValue(context as unknown as CanvasRenderingContext2D);

    const style = buildEsriStyleFunction(fillRenderer("esriSFSBackwardDiagonal"))(new Feature(), 1) as Style;

    expect(style.getFill()?.getColor()).toBe(pattern);
    expect(style.getStroke()?.getWidth()).toBe(2);
  });

  it("falls back to a solid fill when a pattern cannot be created", () => {
    vi.spyOn(HTMLCanvasElement.prototype, "getContext").mockReturnValue(null);

    const style = buildEsriStyleFunction(fillRenderer("esriSFSCross"))(new Feature(), 1) as Style;

    expect(style.getFill()?.getColor()).toBe("rgba(255,0,0,1)");
  });

  it("draws no fill for esriSFSNull", () => {
    const style = buildEsriStyleFunction(fillRenderer("esriSFSNull"))(new Feature(), 1) as Style;

    expect(style.getFill()).toBeNull();
  });
});
