import { it } from "vitest";
import { boxOrganicPath, resolveSideTail, BR_SEED_BASE } from "./organicBubbleGeometry";
import { flattenBezierControlPoints, segmentsIntersect } from "./layout/polygon";
import { splitSeed } from "@sa/dynamics";
const parse = (d: string) => { const n = d.match(/-?\d+(\.\d+)?(e-?\d+)?/g)!.map(Number); const p = []; for (let i = 0; i < n.length; i += 2) p.push({ x: n[i], y: n[i + 1] }); return p; };
const crosses = (poly: { x: number; y: number }[]) => { const m = poly.length; for (let i = 0; i < m - 1; i++) for (let j = i + 2; j < m - 1; j++) { if (i === 0 && j === m - 2) continue; if (segmentsIntersect(poly[i], poly[i + 1], poly[j], poly[j + 1])) return true; } return false; };
it("wide census", () => {
  let n = 0, bad = 0, threw = 0;
  for (const side of ["left", "right"] as const) for (let s = 0; s < 25; s++) for (const [W, H] of [[160, 70], [220, 90], [300, 120], [360, 200], [480, 110], [200, 260], [540, 180]]) for (const c of [0, 0.15, 0.35, 0.5, 0.7, 0.9, 1]) for (const frac of [-2, 0.3, 3]) for (const reach of [18, 50, 88]) {
    n++;
    try {
      const d = boxOrganicPath({ seed: splitSeed(BR_SEED_BASE, `w-${s}`), boxW: W, boxH: H, sideTail: resolveSideTail(H * c, H, side), tipFrac: frac, tailReach: reach });
      if (crosses(flattenBezierControlPoints(parse(d)))) { bad++; console.log("X", side, frac, reach); }
    } catch (e) { threw++; if (threw < 4) console.log("THROW", side, s, W, H, c, String(e).slice(0, 120)); }
  }
  console.log(`wide: crossing ${bad}/${n} threw ${threw}`);
});
