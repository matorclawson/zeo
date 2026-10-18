import { it } from "vitest";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
it("lanes", () => {
  for (const [id, v] of [["profrod", "default"], ["quackster", "default"], ["mator", "default"]]) {
    const a = loadAnchors(id, v);
    for (const frame of [{ w: 1080, h: 992 }, { w: 1080, h: 493 }]) for (const lane of ["near", "mid", "far"]) for (const size of ["lg", "md", "sm"]) {
      const r = resolve({ lane, x: "centre" } as any, a as any, DEFAULT_GROUND_PLANE, frame, size as any);
      console.log("LANE", id, `${frame.w}x${frame.h}`, lane, size, "headTop", Math.round(r.head.y), "headH", Math.round(r.head.h), "shown", (r.head.h * 0.268).toFixed(1), "feet", Math.round(r.tight.y + r.tight.h));
    }
  }
});
