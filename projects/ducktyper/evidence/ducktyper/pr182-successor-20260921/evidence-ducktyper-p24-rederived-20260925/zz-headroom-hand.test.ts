import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import { bubbleRectForText } from "@sa/comic-primitives/bubble";
import { MIN_TAIL_LENGTH_FRACTION, FRAME_SAFE_MARGIN_FRACTION, edgeReadingBox, outlineReachAnyDownTail } from "@sa/comic-primitives/layout/solver";
import { widestBalloonContent } from "./authoring/balloonBudget";
import { baseFontPx } from "./compositions/helpers/fontSize";
const G = 6;
const panelH = (l: string, i: number, c: number) => l === "split-h" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c * 0.55 - G : c * 0.45 - G) : l === "feature" ? (i === 0 ? c : (c - G) / 2) : c;
const panelW = (l: string, i: number, c: number) => l === "split-v" || l === "quad" ? (c - G) / 2 : l === "trio" ? (i === 0 ? c : (c - G) / 2) : l === "feature" ? (i === 0 ? c * 0.58 - G : c * 0.42) : c;
const R1_FONT = Math.ceil(30 / 0.533); // x-height >= 30 px at 1080, measured x-height/font 0.533
it("headroom", { timeout: 300000 }, () => {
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
      for (const c of panel.characters) {
        try { const a = loadAnchors(c.id, c.variant ?? "default"); const r = resolve({ lane: c.lane, x: c.x } as any, a as any, DEFAULT_GROUND_PLANE, frame, c.size ?? "md"); headTop = Math.min(headTop, r.head.y); } catch (e: any) { headless.push(`${c.id}/${c.variant}`); }
      }
      const topBoxes = panel.dialogue.filter((d: any) => (d.type === "caption" || d.type === "narrator") && d.position === "top");
      const cur = Math.round(baseFontPx(1080, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      const topBoxH = (f: number) => topBoxes.reduce((s: number, d: any) => s + edgeReadingBox({ text: d.text, type: d.type, position: "top", fontSize: f, frame }).h, 0);
      const gap = MIN_TAIL_LENGTH_FRACTION * w;
      // Re-derived on the hand head boxes (org#730 Am. 11 Q5): each balloon's
      // TRUE outline reach, never the retired constant budget.
      const need = (f: number) => speaking.map((d: any) => { const box = bubbleRectForText({ text: d.text, maxWidthPx: widestBalloonContent(w, h, d.text, f), fontSize: f }); const r = outlineReachAnyDownTail(d.text, box.w, box.h); return box.h + r.top + r.bottom; });
      const row = (f: number) => { const hs = need(f); const H = headTop - safeTop - topBoxH(f); return { H: Math.round(H), tallest: hs.length ? Math.round(Math.max(...hs) + gap) : 0, stacked: hs.length ? Math.round(hs.reduce((a: number, b: number) => a + b, 0) + gap) : 0 }; };
      rows.push({ protocol: md.split("/").pop()!.split("-")[0], slide: si + 1, panel: pi + 1, layout: slide.layout, frame: `${Math.round(w)}x${Math.round(h)}`, lines: speaking.length, edge: panel.dialogue.length - speaking.length, bgCaption: Boolean(panel.background?.caption), headTop: Math.round(headTop), headless, cur: { font: cur, ...row(cur) }, r1: { font: R1_FONT, ...row(R1_FONT) } });
    }));
  }
  writeFileSync(process.env.OUT!, JSON.stringify(rows, null, 1));
  console.log("HEADROOM rows", rows.length);
});
