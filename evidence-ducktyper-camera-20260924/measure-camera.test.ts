import { it } from "vitest";
import { readFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import { BUBBLE_OUTLINE_INSET_PX, MIN_TAIL_LENGTH_FRACTION, FRAME_SAFE_MARGIN_FRACTION, TEXT_WIDTH_FRACTIONS, edgeReadingBox } from "@sa/comic-primitives/layout/solver";
import { requiredRegion } from "@sa/comic-primitives/layout/comicChat";
import { chooseCamera } from "@sa/comic-primitives/layout/camera";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW } from "./compositions/helpers/panelGeometry";
const FLOOR = 14.3 / 0.268;
it("camera", () => {
  const rows: string[] = []; const tally: Record<string, number> = {};
  for (const md of process.env.MDS!.split(",")) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    slides.forEach((slide: any, si: number) => slide.panels.forEach((panel: any, pi: number) => {
      const speaking = panel.dialogue.map((d: any, order: number) => ({ d, order })).filter(({ d }: any) => d.type !== "caption" && d.type !== "narrator");
      if (!speaking.length) return;
      const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, 992), frame = { w, h };
      const m = FRAME_SAFE_MARGIN_FRACTION * Math.min(w, h), safe = { x: m, y: m, w: w - 2 * m, h: h - 2 * m };
      const speakers = new Set(speaking.map(({ d }: any) => d.character));
      const chars = panel.characters.map((c: any) => { const r = resolve({ lane: c.lane, x: c.x } as any, loadAnchors(c.id, c.variant) as any, DEFAULT_GROUND_PLANE, frame, c.size); return { id: c.id, head: r.head, tight: r.tight, feetY: r.feetY, speaker: speakers.has(c.id) }; });
      for (const [label, font] of [["R1", 57], ["now", Math.round(baseFontPx(1080, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9))]] as const) {
        const top = panel.dialogue.filter((d: any) => (d.type === "caption" || d.type === "narrator") && d.position === "top").reduce((y: number, d: any) => Math.max(y, edgeReadingBox({ text: d.text, type: d.type, position: "top", fontSize: font, frame }).h), safe.y);
        const r = chooseCamera({ frame, characters: chars, faceFloorPx: FLOOR, lowestHeadTopFor: (_s, faceX) => { const need = requiredRegion({ frame, safe, speakers: chars.map((c: any) => ({ id: c.id, faceX: faceX(c.id), headTop: 0 })), lines: speaking.map(({ d, order }: any) => ({ order, speaker: d.character, text: d.text, fontSize: font })), regionTop: top, outline: BUBBLE_OUTLINE_INSET_PX, tailGap: MIN_TAIL_LENGTH_FRACTION * w, minChannel: MIN_TAIL_LENGTH_FRACTION * w, seed: 1, maxContentWidth: TEXT_WIDTH_FRACTIONS.wide * w }); return need ? need.lowestHeadTop : null; } });
        const key = `${label} ${r.ok ? "camera " + r.camera.shot : "C3 (" + r.reason + ")"}`; tally[key] = (tally[key] ?? 0) + 1;
        rows.push(`${md.split("/").pop()!.split("-")[0]} S${si + 1}P${pi + 1} ${slide.layout} ${label}@${font}: ${r.ok ? `s=${r.camera.s.toFixed(2)} dy=${Math.round(r.camera.dy)} shot=${r.camera.shot} bound=${r.camera.bound}` : "no camera: " + r.reason}`);
      }
    }));
  }
  console.log("CAMERA\n" + rows.join("\n") + "\nTALLY " + JSON.stringify(tally));
});
