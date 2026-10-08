// Amendment 11 Q4: for every panel the camera refuses, which K2 constraint
// binds, at today's type size and at the R1 floor. Copied into src/ to run.
import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { anchorsKey } from "./compositions/helpers/solverBridge";
import { trySolveComicChatPanel } from "./compositions/helpers/comicChatBridge";
import { slideShowsCtaLockup } from "./compositions/helpers/chromeOccupancy";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW } from "./compositions/helpers/panelGeometry";
it("q4", { timeout: 120000 }, () => {
  const SHOULDERS: Record<string, number> = process.env.SHOULDERS ? JSON.parse(process.env.SHOULDERS) : {};
  const rows: any[] = [];
  for (const md of process.env.MDS!.split(",")) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    slides.forEach((slide: any, si: number) => slide.panels.forEach((panel: any, pi: number) => {
      const a: any = {};
      for (const c of panel.characters) { const k = anchorsKey(c.id, c.variant); const an: any = loadAnchors(c.id, c.variant); a[k] = SHOULDERS[k] !== undefined ? { ...an, shoulder: { y: SHOULDERS[k] } } : an; }
      const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, 992);
      const font = Math.round(baseFontPx(1080, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      const cta = slideShowsCtaLockup({ cta: fm.cta, slides }, si);
      const at = (regionFontPx: number) => {
        let diag: any[] | null = null;
        const r = trySolveComicChatPanel(panel, w, h, font, a, { ctaLockupBand: cta, regionFontPx, onCameraRefused: (d) => (diag = d) });
        if (r.ok) return { camera: `s=${r.camera.s.toFixed(2)} ${r.camera.shot}/${r.camera.bound}` };
        if (!diag) return { refused: r.reason };
        const legal = (diag as any[]).filter((d) => d.sides && d.faceFloor && d.deficitPx !== null);
        const best = legal.sort((p, q) => p.deficitPx - q.deficitPx)[0];
        const anySides = (diag as any[]).some((d) => d.sides), anyFace = (diag as any[]).some((d) => d.sides && d.faceFloor);
        return { refused: r.reason, best: best ? { s: best.s, deficitPx: Math.round(best.deficitPx), lower: best.lower, upper: best.upper } : null, sidesAnywhere: anySides, faceFloorAnywhere: anyFace };
      };
      if (!panel.dialogue.some((d: any) => d.type !== "caption" && d.type !== "narrator")) return;
      rows.push({ deck: md.split("/").pop()!.slice(0, 3), slide: si + 1, panel: pi + 1, layout: slide.layout, speakers: panel.characters.map((c: any) => `${c.id}/${c.variant}`), today: at(font), r1: at(57) });
    }));
  }
  writeFileSync(process.env.OUT!, JSON.stringify(rows, null, 1));
});
