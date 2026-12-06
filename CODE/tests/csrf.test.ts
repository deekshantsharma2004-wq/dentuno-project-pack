import { describe, expect, it, vi } from "vitest";

vi.mock("server-only", () => ({}));

const { isSameOrigin } = await import("@/lib/auth/csrf");

function req(headers: Record<string, string>, method = "POST"): Request {
  return new Request("https://dentuno.example/api/probe", { method, headers });
}

describe("CSRF guard (M-70) — runs before any body parsing", () => {
  it("same-origin Origin passes", () => {
    expect(
      isSameOrigin(req({ host: "dentuno.example", origin: "https://dentuno.example" })),
    ).toBe(true);
  });

  it("cross-origin Origin is refused", () => {
    expect(
      isSameOrigin(req({ host: "dentuno.example", origin: "https://evil.example" })),
    ).toBe(false);
  });

  it("text/plain JSON-CSRF (simple request) is refused — content-type never bypasses the check", () => {
    expect(
      isSameOrigin(
        req({
          host: "dentuno.example",
          origin: "https://evil.example",
          "content-type": "text/plain",
        }),
      ),
    ).toBe(false);
  });

  it("missing Origin falls back to Referer; cross-origin Referer is refused", () => {
    expect(
      isSameOrigin(req({ host: "dentuno.example", referer: "https://dentuno.example/page" })),
    ).toBe(true);
    expect(
      isSameOrigin(req({ host: "dentuno.example", referer: "https://evil.example/page" })),
    ).toBe(false);
  });

  it("no Origin and no Referer on a state-changing request is refused (fail-closed)", () => {
    expect(isSameOrigin(req({ host: "dentuno.example" }))).toBe(false);
  });

  it("malformed Origin is refused; missing Host is refused", () => {
    expect(isSameOrigin(req({ host: "dentuno.example", origin: "not a url" }))).toBe(false);
    expect(isSameOrigin(req({ origin: "https://dentuno.example" }))).toBe(false);
  });
});
