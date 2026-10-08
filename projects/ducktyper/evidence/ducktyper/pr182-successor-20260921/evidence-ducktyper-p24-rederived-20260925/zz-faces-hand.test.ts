import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import { HEAD_GUTTER_FRACTION } from "@sa/comic-primitives/layout/solver";
import { trySolveMultiSpeakerPanel, trySolveSingleSpeakerPanel } from "./compositions/helpers/solverBridge";
import { baseFontPx } from "./compositions/helpers/fontSize";
const G = 6, COLUMN = 0.268;
const panelH = (l: string, i: number, c: number) => l === "split-h" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c * 0.55 - G : c * 0.45 - G) : l === "feature" ? (i === 0 ? c : (c - G) / 2) : c;
const panelW = (l: string, i: number, c: number) => l === "split-v" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c : (c - G) / 2) : l === "feature" ? (i === 0 ? c * 0.58 - G : c * 0.42) : c;
it("faces", { timeout: 300000 }, () => {
  const rows: any[] = [];
  for (const md of (process.env.MDS ?? "").split(",")) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    const anchorsByKey: Record<string, any> = {};
    for (const sl of slides) for (const pn of sl.panels) for (const c of pn.characters) { const k = `${c.id}/${c.variant ?? "default"}`; try { anchorsByKey[k] ??= loadAnchors(c.id, c.variant ?? "default"); } catch {} }
    slides.forEach((slide: any, si: number) => slide.panels.forEach((panel: any, pi: number) => {
      const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, 1080 - 48 - 40);
      const fs = Math.round(baseFontPx(1080, slide.layout as any) * (slide.layout === "single" ? 1.05 : 0.9));
      const ctx = { slideType: slide.type, isFirstSlide: si === 0, panelContext: { layout: slide.layout, panelIndex: pi } };
      let placed: { id: string; lane: string; x: string; scale: string }[] = [], how = "authored";
      try {
        const single = trySolveSingleSpeakerPanel(panel, w, h, "1x1", fs, anchorsByKey, ctx);
        if (single) { placed = [{ id: panel.characters[0].id, lane: single.resolvedLane, x: single.resolvedXSlot, scale: single.resolvedScale }]; how = "solver"; }
        else { const m = trySolveMultiSpeakerPanel(panel, w, h, fs, anchorsByKey, ctx); if (m) { placed = m.resolvedPlacements.map((r: any) => ({ id: r.characterId, lane: r.lane, x: r.x, scale: r.scale })); how = "solver"; } }
      } catch (e: any) { how = "refused"; }
      const speakers = new Set(panel.dialogue.filter((d: any) => d.type !== "caption" && d.type !== "narrator").map((d: any) => d.character));
      for (const c of panel.characters) {
        if (!speakers.has(c.id)) continue;
        const p = placed.find((q) => q.id === c.id) ?? { id: c.id, lane: c.lane, x: c.x, scale: c.size ?? "md" };
        const a = anchorsByKey[`${c.id}/${c.variant ?? "default"}`]; if (!a) continue;
        const r = resolve({ lane: p.lane, x: p.x } as any, a, DEFAULT_GROUND_PLANE, { w, h }, p.scale as any);
        const gutter = HEAD_GUTTER_FRACTION * Math.min(w, h);
        const hardH = r.head.h + 2 * gutter;
        rows.push({ protocol: md.split("/").pop()!.split("-")[0], slide: si + 1, panel: pi + 1, layout: slide.layout, character: `${c.id}/${c.variant}`, placement: `${p.lane}/${p.x}/${p.scale}`, how, headPx: Math.round(r.head.h), headHardPx: Math.round(hardH), displayedHeadPx: +(r.head.h * COLUMN).toFixed(1), displayedHeadHardPx: +(hardH * COLUMN).toFixed(1) });
      }
    }));
  }
  writeFileSync(process.env.OUT!, JSON.stringify(rows, null, 1));
  console.log("FACES rows", rows.length);
});
