import { it } from "vitest";
import { readFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { trySolveMultiSpeakerPanel, trySolveSingleSpeakerPanel } from "./compositions/helpers/solverBridge";
import { baseFontPx } from "./compositions/helpers/fontSize";
const G = 6;
const panelH = (l: string, i: number, c: number) => l === "split-h" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c * 0.55 - G : c * 0.45 - G) : l === "feature" ? (i === 0 ? c : (c - G) / 2) : c;
const panelW = (l: string, i: number, c: number) => l === "split-v" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c : (c - G) / 2) : l === "feature" ? (i === 0 ? c * 0.58 - G : c * 0.42) : c;
it("paint-vs-rect", () => {
  const out: string[] = [];
  for (const [md, rep] of JSON.parse(process.env.PAIRS!)) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    const report = JSON.parse(readFileSync(rep, "utf8"));
    const anchorsByKey: any = {};
    for (const sl of slides) for (const pn of sl.panels) for (const c of pn.characters) anchorsByKey[`${c.id}/${c.variant}`] ??= loadAnchors(c.id, c.variant);
    slides.forEach((slide: any, si: number) => slide.panels.forEach((panel: any, pi: number) => {
      const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, 992);
      const fs = Math.round(baseFontPx(1080, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      const ctx = { slideType: slide.type, isFirstSlide: si === 0, panelContext: { layout: slide.layout, panelIndex: pi } };
      let ps: any[] = [];
      try { const s1 = trySolveSingleSpeakerPanel(panel, w, h, "1x1", fs, anchorsByKey, ctx); ps = s1 ? panel.dialogue.map((d: any) => d.type === "caption" || d.type === "narrator" ? null : s1.placement) : (trySolveMultiSpeakerPanel(panel, w, h, fs, anchorsByKey, ctx)?.placements ?? []); } catch { return; }
      ps.forEach((p: any, li: number) => { if (!p) return;
        const prim = report.slides.flatMap((s: any) => s.primitives).find((q: any) => q.id === `bubble:${si + 1}:${pi}:${li}`);
        if (!prim?.bbox) return;
        out.push(`${md.split("/").pop()!.split("-")[0]} S${si + 1}P${pi + 1}L${li} rect w ${Math.round(p.rect.w)} h ${Math.round(p.rect.h)} | paint w ${prim.bbox.w} h ${prim.bbox.h} | ratio w ${(prim.bbox.w / p.rect.w).toFixed(2)} h ${(prim.bbox.h / p.rect.h).toFixed(2)}`);
      });
    }));
  }
  console.log("PAINT\n" + out.join("\n"));
});
