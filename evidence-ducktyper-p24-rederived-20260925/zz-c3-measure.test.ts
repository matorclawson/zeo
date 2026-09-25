// C3 measurement probe (org#730 Am. 4 C3, Am. 8 K3): for every panel the camera
// refuses, try the ruled ladder with the render's own bridge and solver:
// step 2, split the panel greedily at the first utterance that no longer frames
// (Comic Chat §6.1), across candidate layouts and casts; step 3, split the
// failing balloon's text with ellipses at the R1 floor. Prints JSON; copied
// into src/ to run, never committed.
import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { splitUtterance } from "@sa/comic-primitives/layout/textSplit";
import { TEXT_WIDTH_FRACTIONS } from "@sa/comic-primitives/layout/solver";
import { R1_FLOOR_FONT_PX } from "@sa/comic-primitives/legibility";
import { anchorsKey, trySolveSingleSpeakerPanel, trySolveMultiSpeakerPanel } from "./compositions/helpers/solverBridge";
import { trySolveComicChatPanel } from "./compositions/helpers/comicChatBridge";
import { slideShowsCtaLockup } from "./compositions/helpers/chromeOccupancy";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW } from "./compositions/helpers/panelGeometry";

const C3 = /^(camera:|layout:|baked-outside)/;
const isEdge = (d: any) => d.type === "caption" || d.type === "narrator";
const LAYOUTS: Record<number, string[]> = { 1: ["single"], 2: ["split-v", "split-h"], 3: ["trio", "feature"] };
const font = (layout: string) => Math.round(baseFontPx(1080, layout as any) * (layout === "single" ? 1.05 : 0.9));

function cell(panel: any, layout: string, i: number, cta: boolean) {
  const a: any = {};
  for (const c of panel.characters) a[anchorsKey(c.id, c.variant)] = loadAnchors(c.id, c.variant);
  const w = panelW(layout as any, i, 1080), h = panelH(layout as any, i, 992), f = font(layout);
  const chat = trySolveComicChatPanel(panel, w, h, f, a, { ctaLockupBand: cta });
  if (chat.ok) return { how: "camera", s: +chat.camera.s.toFixed(2), shot: chat.camera.shot, bound: chat.camera.bound };
  if (chat.reason === "no-speaking-lines") return { how: "no-dialogue" };
  let solver = "n/a";
  try {
    const s = trySolveSingleSpeakerPanel(panel, w, h, "1x1", f, a) ?? trySolveMultiSpeakerPanel(panel, w, h, f, a);
    solver = s ? "ok" : "n/a";
  } catch (e: any) { solver = "throws"; }
  return { how: solver === "ok" ? "solver" : "fail", chat: chat.reason, solver };
}
const good = (r: any) => r.how !== "fail";

/** The panel with only `lines` (dialogue objects) and the chosen cast. */
function piece(panel: any, lines: any[], cast: string) {
  const speakers = new Set(lines.filter((d) => !isEdge(d)).map((d) => d.character));
  let characters = panel.characters;
  if (cast !== "authored") characters = characters.filter((c: any) => speakers.has(c.id));
  if (cast === "speakers-centred" && characters.length === 1) characters = [{ ...characters[0], x: "centre" }];
  return { ...panel, characters, dialogue: lines };
}

it("c3", () => {
  const out: any[] = [];
  for (const md of process.env.MDS!.split(",")) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    slides.forEach((slide: any, si: number) => {
      const cta = slideShowsCtaLockup({ cta: fm.cta, slides } as any, si);
      slide.panels.forEach((panel: any, pi: number) => {
        const now = cell(panel, slide.layout, pi, cta);
        const c3 = now.chat !== undefined && C3.test(now.chat);
        if (!c3 && now.how !== "fail") return;
        const row: any = { deck: md.split("/").pop()!.slice(0, 3), slide: si + 1, panel: pi + 1, layout: slide.layout, now, splits: [], textSplits: [] };
        const top = panel.dialogue.filter((d: any) => isEdge(d) && d.position === "top");
        const bottom = panel.dialogue.filter((d: any) => isEdge(d) && d.position !== "top");
        const lines = panel.dialogue.filter((d: any) => !isEdge(d));
        const n = slide.panels.length;
        for (const cast of ["authored", "speakers", "speakers-centred"]) {
          // Greedy (§6.1): the longest prefix that frames in its own cell starts panel A.
          for (const layout of LAYOUTS[n + 1] ?? []) {
            let k = lines.length - 1;
            const tryPrefix = (k: number) => {
              const A = piece(panel, [...top, ...lines.slice(0, k)], cast);
              const B = piece(panel, [...lines.slice(k), ...bottom], cast);
              const panels = [...slide.panels.slice(0, pi), A, B, ...slide.panels.slice(pi + 1)];
              return panels.map((p: any, i: number) => cell(p, layout, i, cta));
            };
            let best: any = null;
            for (; k >= 1; k--) {
              const r = tryPrefix(k);
              if (good(r[pi])) { best = { k, cells: r }; break; }
            }
            row.splits.push({ cast, layout, at: best?.k ?? null, allOk: best ? best.cells.every(good) : false, cells: best?.cells ?? null });
          }
        }
        // Step 3: each over-long line split with ellipses at the R1 floor, in the same panel.
        const w = panelW(slide.layout, pi, 1080);
        const splitLines = panel.dialogue.flatMap((d: any) => {
          if (isEdge(d)) return [d];
          const r = splitUtterance(d.text, { fontSize: R1_FLOOR_FONT_PX, maxWidthPx: TEXT_WIDTH_FRACTIONS.wide * w, maxLines: 2 } as any);
          return r.ok ? r.pieces.map((t: string) => ({ ...d, text: t })) : [{ ...d, tooWide: (r as any).word }];
        });
        row.textSplits.push({ pieces: splitLines.filter((d: any) => !isEdge(d)).length, tooWide: splitLines.filter((d: any) => d.tooWide).map((d: any) => d.tooWide), cell: cell({ ...panel, dialogue: splitLines }, slide.layout, pi, cta) });
        out.push(row);
      });
    });
  }
  writeFileSync(process.env.OUT!, JSON.stringify(out, null, 1) + "\n");
});
