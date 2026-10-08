import { it } from "vitest";
import { boxOrganicPath, resolveSideTail, resolveDownTail, BR_SEED_BASE } from "./organicBubbleGeometry";
import { flattenBezierControlPoints, segmentsIntersect } from "./layout/polygon";
import { splitSeed } from "@sa/dynamics";
const parse = (d: string) => { const n = d.match(/-?\d+(\.\d+)?(e-?\d+)?/g)!.map(Number); const p = []; for (let i = 0; i < n.length; i += 2) p.push({ x: n[i], y: n[i + 1] }); return p; };
const selfCrossings = (poly: { x: number; y: number }[]) => { let c = 0; const m = poly.length; for (let i = 0; i < m - 1; i++) for (let j = i + 2; j < m - 1; j++) { if (i === 0 && j === m - 2) continue; if (segmentsIntersect(poly[i], poly[i + 1], poly[j], poly[j + 1])) c++; } return c; };
it("fold census", () => {
  for (const kind of ["left", "right", "down", "none"] as const) {
    let bad = 0, n = 0, bloat = 0, bsum = 0;
    for (let s = 0; s < 40; s++) for (const [W, H] of [[300, 120], [420, 160], [240, 200]]) for (const frac of [0.5, -0.8, 1.6]) {
      const seed = splitSeed(BR_SEED_BASE, `fold-${s}`);
      const d = kind === "none" ? boxOrganicPath({ seed, boxW: W, boxH: H }) : kind === "down"
        ? boxOrganicPath({ seed, boxW: W, boxH: H, tail: resolveDownTail(W * 0.3, W), tailReach: 60 })
        : boxOrganicPath({ seed, boxW: W, boxH: H, sideTail: resolveSideTail(H * 0.2, H, kind), tipFrac: frac, tailReach: 60 });
      const poly = flattenBezierControlPoints(parse(d));
      const bx = Math.max(-Math.min(...poly.map(q=>q.y)), Math.max(...poly.map(q=>q.y)) - H, kind==='left' ? Math.max(...poly.map(q=>q.x)) - W : kind==='right' ? -Math.min(...poly.map(q=>q.x)) : Math.max(Math.max(...poly.map(q=>q.x)) - W, -Math.min(...poly.map(q=>q.x)))); bloat = Math.max(bloat, bx); bsum += bx;
      n++; if (selfCrossings(poly) > 0) { bad++; if (kind === 'left' || kind === 'right') console.log('X', kind, s, W, H, frac); }
    }
    console.log(kind, `self-crossing ${bad}/${n} overhang max ${bloat.toFixed(1)} mean ${(bsum/n).toFixed(1)}`);
  }
});
