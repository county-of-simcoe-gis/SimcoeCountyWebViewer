import { describe, it, expect, vi, beforeEach } from "vitest";
import { render, screen, fireEvent, act, cleanup } from "@testing-library/react";
import Search from "@/components/Search";
import { useAppStore } from "@/stores/appStore";
import { useSidebarStore, type SidebarItem } from "@/stores/sidebarStore";
import { searchActiveLayerFeatures } from "@/utils/featureSearch";

const mockUseSession = vi.fn();
vi.mock("next-auth/react", () => ({
  useSession: () => mockUseSession(),
}));

// Mock all external dependencies to prevent infinite loops
vi.mock("@/hooks/useConfig", () => ({
  useConfig: () => ({
    config: null, // Start with null config to avoid triggering useEffects
    isLoading: false,
    error: null,
  }),
}));

vi.mock("@/lib/axiosInstance", () => ({
  default: { get: vi.fn(async () => ({ data: [] })) },
}));

vi.mock("@/utils/featureSearch", () => ({
  searchActiveLayerFeatures: vi.fn(async () => []),
}));

vi.mock("@/utils/helpersHttp", () => ({
  getJSON: vi.fn().mockResolvedValue([]),
}));

vi.mock("@/utils/storage", () => ({
  appendToStorage: vi.fn(),
  getItemsFromStorage: vi.fn().mockReturnValue([]),
}));

vi.mock("@/stores/eventStore", () => ({
  useEventStore: () => ({ emit: vi.fn() }),
}));

vi.mock("@/stores/appStore", () => ({
  useAppStore: vi.fn(() => ({
    urlParameters: {},
  })),
}));

// Mock window.location to prevent URL parameter issues
Object.defineProperty(window, "location", {
  value: {
    search: "",
    href: "http://localhost/",
  },
  writable: true,
});

describe("Search component", () => {
  beforeEach(() => {
    localStorage.clear();
    vi.clearAllMocks();

    // Reset useAppStore mock
    const mockUseAppStore = vi.mocked(useAppStore);
    mockUseAppStore.mockReturnValue({
      urlParameters: {},
    });
    mockUseSession.mockReturnValue({ data: null });
    useSidebarStore.setState({ tools: [], themes: [], hideTools: false, hideThemes: false });
  });

  describe("tool and theme search", () => {
    const item = (over: Partial<SidebarItem>): SidebarItem => ({ id: over.name ?? "x", name: "x", type: "tool", imageName: "a.png", enabled: true, ...over });

    const searchFor = async (text: string) => {
      render(<Search />);
      fireEvent.change(screen.getByRole("textbox"), { target: { value: text } });
      await act(async () => {
        await new Promise((r) => setTimeout(r, 400));
      });
      // The matched text is highlighted in separate elements, so compare the rendered text content
      return document.body.textContent ?? "";
    };

    it("finds tools and themes available in the menu", async () => {
      useSidebarStore.setState({ tools: [item({ name: "Measure" })], themes: [item({ name: "Zoomer Theme", type: "theme" })] });
      expect(await searchFor("measure")).toContain("Measure");
      cleanup();
      expect(await searchFor("zoomer")).toContain("Zoomer Theme");
    });

    it("does not find disabled, secure (without session) or hidden-section items", async () => {
      useSidebarStore.setState({
        tools: [item({ name: "Measure Off", enabled: false }), item({ name: "Measure Secure", secure: true })],
        themes: [item({ name: "Measure Theme", type: "theme" })],
        hideThemes: true,
      });
      const text = await searchFor("measure");
      expect(text).not.toContain("Measure Off");
      expect(text).not.toContain("Measure Secure");
      expect(text).not.toContain("Measure Theme");
    });
  });

  it("renders search input without crashing", () => {
    render(<Search />);
    const input = screen.getByRole("textbox");
    expect(input).toBeInTheDocument();
    expect(input).toHaveAttribute("placeholder", "Search...");
  });

  it("renders with custom placeholder", () => {
    render(<Search placeholder="Custom search..." />);
    const input = screen.getByRole("textbox");
    expect(input).toHaveAttribute("placeholder", "Custom search...");
  });

  it("handles URL parameters properly", () => {
    // Mock useAppStore with URL parameters
    const mockUseAppStore = vi.mocked(useAppStore);
    mockUseAppStore.mockReturnValue({
      urlParameters: {
        SEARCH: "test search term",
        MUNICIPALITY: "Barrie",
      },
    });

    const { container } = render(<Search />);

    // Test passes if component renders without crashing when URL parameters are present
    expect(container).toBeDefined();
    expect(mockUseAppStore).toHaveBeenCalled();

    // Search input should still exist and function normally
    const input = screen.getByRole("textbox");
    expect(input).toBeInTheDocument();
  });

  it("shows layer feature results in their own group", async () => {
    vi.mocked(searchActiveLayerFeatures).mockResolvedValue([{ name: "Orchard Road", type: "Feature", layerName: "Parcels", featureKey: "parcels:1", geojson: "{}" }]);

    render(<Search />);
    fireEvent.change(screen.getByRole("textbox"), { target: { value: "main" } });

    expect(await screen.findByText("Orchard Road", {}, { timeout: 2000 })).toBeInTheDocument();
    expect(screen.getByText("Layer features")).toBeInTheDocument();
    expect(searchActiveLayerFeatures).toHaveBeenCalledWith("main", expect.anything(), expect.any(AbortSignal));
  });
});
