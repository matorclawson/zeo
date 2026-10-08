// K2 evidence probe: runs the render's own bridge (trySolveComicChatPanel) on each
// authored panel at the render's own panel size and type size, and prints the
// camera it frames or the refusal it names. Copied into src/ to run; never committed.
import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { trySolveComicChatPanel } from "./compositions/helpers/comicChatBridge";
import { anchorsKey } from "./compositions/helpers/solverBridge";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW } from "./compositions/helpers/panelGeometry";
import { slideShowsCtaLockup } from "./compositions/helpers/chromeOccupancy";
it("k2 bridge", () => {
  const rows: unknown[] = [];
  for (const md of process.env.MDS!.split(",")) {
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slides = (ProtocolDataSchema.shape as any).slides.parse(fm.slides);
    slides.forEach((slide: any, si: number) =>
      slide.panels.forEach((panel: any, pi: number) => {
        const anchors: Record<string, any> = {};
        for (const c of panel.characters) anchors[anchorsKey(c.id, c.variant)] = loadAnchors(c.id, c.variant);
        const w = panelW(slide.layout, pi, 1080), h = panelH(slide.layout, pi, Number(process.env.CONTENT_H));
        const font = Math.round(baseFontPx(1080, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
        const cta = slideShowsCtaLockup({ cta: fm.cta, slides }, si);
        const at = (f: number) => { const r = trySolveComicChatPanel(panel, w, h, f, anchors, { ctaLockupBand: cta }); return r.ok ? { camera: r.camera } : { refused: r.reason }; };
        rows.push({ deck: md.split("/").pop()!.replace(/\.md$/, ""), slide: si, panel: pi, layout: slide.layout, font, today: at(font), r1: at(57) });
      }),
    );
  }
  writeFileSync(process.env.OUT!, JSON.stringify(rows, null, 1) + "\n");
});
