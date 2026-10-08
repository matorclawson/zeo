// True-reach validation (org#730 Am. 10 P1): per balloon, the painted body's
// overshoot past its drawn box (observer body box, frame px) vs outline reach
// computed from the renderer-exact bake of the same placement.
import { it } from "vitest";
import { readFileSync, writeFileSync } from "node:fs";
import { bakeLegacyBubblePlacement, reachOfBaked } from "@sa/comic-primitives/layout/bakeBubble";
import { trySolveComicChatPanel } from "./compositions/helpers/comicChatBridge";
import { trySolveMultiSpeakerPanel, trySolveSingleSpeakerPanel } from "./compositions/helpers/solverBridge";
import { slideShowsCtaLockup } from "./compositions/helpers/chromeOccupancy";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW, SLIDE_CHROME_BOTTOM_PX, SLIDE_CHROME_TOP_PX } from "./compositions/helpers/panelGeometry";
it("reach vs paint", () => {
  const rows: any[] = [];
  for (const run of process.env.RUNS!.split(",")) {
    const inputs = JSON.parse(readFileSync(`${run}/carousel.inputs.json`, "utf8"));
    const report = JSON.parse(readFileSync(`${run}-raster/raster.report.json`, "utf8"));
    inputs.forEach((req: any, i: number) => {
      if (req.kind !== "comic-slide") return;
      const { protocol, slideIndex, width, height, aspectRatio } = req.props;
      const slide = protocol.slides[slideIndex];
      const rs = report.slides.find((s: any) => s.index === i);
      const bodies = rs?.readingOrder?.bodies ?? {};
      const contentH = height - SLIDE_CHROME_TOP_PX - SLIDE_CHROME_BOTTOM_PX;
      const font = Math.round(baseFontPx(width, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      const cta = slideShowsCtaLockup(protocol, slideIndex);
      slide.panels.forEach((panel: any, pi: number) => {
        const w = panelW(slide.layout, pi, width), h = panelH(slide.layout, pi, contentH);
        const chat = trySolveComicChatPanel(panel, w, h, font, protocol.anchorsByKey, { ctaLockupBand: cta });
        let placements: any[] = chat.ok ? chat.placements : [];
        if (!chat.ok) {
          const context = { slideType: slide.type, isFirstSlide: slideIndex === 0, panelContext: { layout: slide.layout, panelIndex: pi } };
          const single = trySolveSingleSpeakerPanel(panel, w, h, aspectRatio, font, protocol.anchorsByKey, context);
          placements = single ? panel.dialogue.map((d: any) => (d.type === "caption" || d.type === "narrator" ? null : single.placement)) : (trySolveMultiSpeakerPanel(panel, w, h, font, protocol.anchorsByKey, context)?.placements ?? []);
        }
        const pbox = rs?.characterCrops?.measured.find((c: any) => c.id.startsWith(`character:${slideIndex}:${pi}:`))?.panel;
        placements.forEach((pl: any, li: number) => {
          const body = bodies[`bubble:${slideIndex}:${pi}:${li}`];
          if (!pl || !body || !pbox) return;
          const baked = bakeLegacyBubblePlacement({ rect: pl.rect, tailDir: pl.tailDir, tailAnchorX: pl.tailAnchorX, tailAnchorY: pl.tailAnchorY, text: panel.dialogue[li].text, fontSize: pl.fontSize ?? font, maxW: pl.maxW ?? pl.rect.w, headHard: { x: -1e4, y: -1e4, w: 1, h: 1 } } as any);
          const box = { x: pl.rect.x, y: pl.rect.y, w: baked.boxW, h: baked.boxH };
          const reach = reachOfBaked(baked, box);
          const ox = pbox.x, oy = pbox.y;
          const painted = { left: ox + box.x - body.x, top: oy + box.y - body.y, right: body.x + body.w - (ox + box.x + box.w), bottom: body.y + body.h - (oy + box.y + box.h) };
          rows.push({ id: `${run.split("/").pop()!.slice(0, 3)} S${slideIndex} P${pi + 1} L${li}`, path: chat.ok ? "camera" : "solver", box: [box.w, box.h].map((v) => +v.toFixed(1)), reach: Object.values(reach).map((v: any) => +v.toFixed(1)), painted: Object.values(painted).map((v: any) => +v.toFixed(1)) });
        });
      });
    });
  }
  writeFileSync(process.env.OUT!, JSON.stringify(rows, null, 1));
  for (const r of rows) console.log(`RV ${r.id} ${r.path} box ${r.box.join("x")} reach L/T/R/B ${r.reach.join("/")} painted ${r.painted.join("/")}`);
});
