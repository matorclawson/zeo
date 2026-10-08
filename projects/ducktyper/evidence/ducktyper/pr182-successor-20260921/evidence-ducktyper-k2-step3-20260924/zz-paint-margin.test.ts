import { it } from "vitest";
import { readFileSync } from "node:fs";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import { panelH, panelW } from "./compositions/helpers/panelGeometry";
it("margin", () => {
  for (const f of process.env.REPORTS!.split(",")) {
    const r = JSON.parse(readFileSync(`${f}-raster/raster.report.json`, "utf8"));
    const inputs = JSON.parse(readFileSync(`${f}/carousel.inputs.json`, "utf8"));
    for (const s of r.slides) {
      const proto = inputs[s.index].props.protocol;
      for (const cl of s.cameraClaims) {
        if (cl.claim.s !== undefined) continue; // unframed only: s = 1
        const [, si, pi] = cl.panel.split(":").map(Number);
        const slide = proto.slides[si];
        for (const c of s.characterCrops.measured.filter((c: any) => c.id.startsWith(`character:${si}:${pi}:`))) {
          const ref = slide.panels[pi].characters[Number(c.id.split(":")[3])];
          const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, 992);
          const t = resolve({ lane: ref.lane, x: ref.x }, proto.anchorsByKey[`${ref.id}/${ref.variant}`], DEFAULT_GROUND_PLANE, { w, h }, ref.size).tight;
          const ox = c.panel.x, oy = c.panel.y;
          console.log(`MARGIN ${f.split("/").pop()!.slice(0, 3)} ${c.id} left=${(ox + t.x - c.paint.x).toFixed(1)} right=${(c.paint.x + c.paint.w - (ox + t.x + t.w)).toFixed(1)} top=${(oy + t.y - c.paint.y).toFixed(1)} bottom=${(c.paint.y + c.paint.h - (oy + t.y + t.h)).toFixed(1)} tightH=${t.h.toFixed(0)}`);
        }
      }
    }
  }
});
