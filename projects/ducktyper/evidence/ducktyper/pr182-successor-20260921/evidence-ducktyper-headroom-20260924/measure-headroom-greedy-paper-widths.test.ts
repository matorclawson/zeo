import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import { bubbleRectForText } from "@sa/comic-primitives/bubble";
import { BUBBLE_OUTLINE_INSET_PX, MIN_TAIL_LENGTH_FRACTION, FRAME_SAFE_MARGIN_FRACTION, TEXT_WIDTH_FRACTIONS, edgeReadingBox } from "@sa/comic-primitives/layout/solver";
type B = { x: number; y: number; w: number; h: number };
/** C1 greedy (Comic Chat §5.2): each line in reading order, over its speaker's face centre, as high as C1 allows. */
function greedyRegion(lines: { text: string; faceX: number }[], f: number, frame: { w: number; h: number }, safe: B, top0: number): number {
  const I = BUBBLE_OUTLINE_INSET_PX, placed: B[] = [];
  for (const l of lines) {
    let best: B | null = null;
    for (const frac of [...Object.values(TEXT_WIDTH_FRACTIONS), 0.75, (safe.w - 2 * I) / frame.w]) {
      const r = bubbleRectForText({ text: l.text, maxWidthPx: frac * frame.w, fontSize: f });
      const w = r.w + 2 * I, h = r.h + 2 * I;
      for (let x = safe.x; x + w <= safe.x + safe.w + 1e-9; x += 4) {
        if (l.faceX < x + I || l.faceX > x + w - I) continue; // part of the body over the face centre
        let y = top0;
        for (const e of placed) y = Math.max(y, e.x + e.w <= x ? e.y : e.y + e.h);
        const c = { x, y, w, h };
        if (!best || c.y < best.y || (c.y === best.y && c.y + c.h < best.y + best.h)) best = c;
      }
    }
    if (!best) return Infinity;
    placed.push(best);
  }
  return placed.length ? Math.max(...placed.map((b) => b.y + b.h)) - top0 : 0;
}
import { baseFontPx } from "./compositions/helpers/fontSize";
const G = 6;
const panelH = (l: string, i: number, c: number) => l === "split-h" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c * 0.55 - G : c * 0.45 - G) : l === "feature" ? (i === 0 ? c : (c - G) / 2) : c;
const panelW = (l: string, i: number, c: number) => l === "split-v" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c : (c - G) / 2) : l === "feature" ? (i === 0 ? c * 0.58 - G : c * 0.42) : c;
const R1_FONT = Math.ceil(30 / 0.533); // x-height >= 30 px at 1080, measured x-height/font 0.533
it("headroom-greedy", () => {
  const rows: any[] = [];
  for (const md of (process.env.MDS ?? "").split(",")) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    slides.forEach((slide: any, si: number) => slide.panels.forEach((panel: any, pi: number) => {
      const speaking = panel.dialogue.filter((d: any) => d.type !== "caption" && d.type !== "narrator");
      if (!panel.dialogue.length) return;
      const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, 1080 - 48 - 40);
      const frame = { w, h };
      const safeTop = FRAME_SAFE_MARGIN_FRACTION * Math.min(w, h);
      let headTop = h, headless: string[] = [];
      const faceX: Record<string, number> = {};
      for (const c of panel.characters) {
        try { const a = loadAnchors(c.id, c.variant ?? "default"); const r = resolve({ lane: c.lane, x: c.x } as any, a as any, DEFAULT_GROUND_PLANE, frame, c.size ?? "md"); headTop = Math.min(headTop, r.head.y); faceX[c.id] = r.head.x + r.head.w / 2; } catch (e: any) { headless.push(`${c.id}/${c.variant}`); }
      }
      const safe = { x: FRAME_SAFE_MARGIN_FRACTION * Math.min(w, h), y: FRAME_SAFE_MARGIN_FRACTION * Math.min(w, h), w: w - 2 * FRAME_SAFE_MARGIN_FRACTION * Math.min(w, h), h: h - 2 * FRAME_SAFE_MARGIN_FRACTION * Math.min(w, h) };
      const topBoxes = panel.dialogue.filter((d: any) => (d.type === "caption" || d.type === "narrator") && d.position === "top");
      const cur = Math.round(baseFontPx(1080, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      const topBoxH = (f: number) => topBoxes.reduce((s: number, d: any) => s + edgeReadingBox({ text: d.text, type: d.type, position: "top", fontSize: f, frame }).h, 0);
      const gap = MIN_TAIL_LENGTH_FRACTION * w;
      const need = (f: number) => speaking.map((d: any) => bubbleRectForText({ text: d.text, maxWidthPx: w - 2 * safeTop - 2 * BUBBLE_OUTLINE_INSET_PX, fontSize: f }).h + 2 * BUBBLE_OUTLINE_INSET_PX);
      const row = (f: number) => { const hs = need(f); const H = headTop - safeTop - topBoxH(f); const g = speaking.length ? greedyRegion(speaking.map((d: any) => ({ text: d.text, faceX: faceX[d.character] ?? w / 2 })), f, frame, safe, safeTop + topBoxH(f)) + gap : 0; return { H: Math.round(H), tallest: hs.length ? Math.round(Math.max(...hs) + gap) : 0, stacked: hs.length ? Math.round(hs.reduce((a: number, b: number) => a + b, 0) + gap) : 0, greedy: Math.round(g) }; };
      rows.push({ protocol: md.split("/").pop()!.split("-")[0], slide: si + 1, panel: pi + 1, layout: slide.layout, frame: `${Math.round(w)}x${Math.round(h)}`, lines: speaking.length, edge: panel.dialogue.length - speaking.length, bgCaption: Boolean(panel.background?.caption), headTop: Math.round(headTop), headless, cur: { font: cur, ...row(cur) }, r1: { font: R1_FONT, ...row(R1_FONT) } });
    }));
  }
  writeFileSync(process.env.OUT!, JSON.stringify(rows, null, 1));
  console.log("GREEDY rows", rows.length);
});
