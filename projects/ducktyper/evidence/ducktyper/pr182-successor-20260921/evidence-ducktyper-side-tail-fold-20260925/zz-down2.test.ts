import { it } from "vitest";
import * as NEW from "./organicBubbleGeometry";
import * as OLD from "./zz-old-geom";
import { flattenBezierControlPoints, segmentsIntersect } from "./layout/polygon";
import { splitSeed } from "@sa/dynamics";
const parse = (d: string) => { const n = d.match(/-?\d+(\.\d+)?(e-?\d+)?/g)!.map(Number); const p = []; for (let i = 0; i < n.length; i += 2) p.push({ x: n[i], y: n[i + 1] }); return p; };
const crosses = (d: string) => { const poly = flattenBezierControlPoints(parse(d)); const m = poly.length; for (let i = 0; i < m - 1; i++) for (let j = i + 2; j < m - 1; j++) { if (i === 0 && j === m - 2) continue; if (segmentsIntersect(poly[i], poly[i + 1], poly[j], poly[j + 1])) return true; } return false; };
it("down census", () => {
  let n = 0, changed = 0, xo = 0, xn = 0;
  for (let s = 0; s < 30; s++) for (const [W, H] of [[160, 70], [243.6, 274], [300, 120], [360, 200], [480, 110], [200, 260], [540, 180]]) for (const c of [0, 0.2, 0.5, 0.8, 1.1]) for (const reach of [18, 60, 179]) {
    const o = { seed: splitSeed(NEW.BR_SEED_BASE, `dc-${s}`), boxW: W, boxH: H, tailReach: reach, lean: "right" as const };
    const dn = NEW.boxOrganicPath({ ...o, tail: NEW.resolveDownTail(W * c, W) });
    const d0 = OLD.boxOrganicPath({ ...o, tail: OLD.resolveDownTail(W * c, W) });
    n++; if (dn !== d0) changed++; if (crosses(d0)) xo++; if (crosses(dn)) xn++;
  }
  console.log(`DOWN n=${n} changed=${changed} crossing old=${xo} new=${xn}`);
});
