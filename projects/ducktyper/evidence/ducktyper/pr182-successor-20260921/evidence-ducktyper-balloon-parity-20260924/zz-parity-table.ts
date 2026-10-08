// Parity acceptance probe (org#730 Amendment 9 N2): for every balloon of a
// rendered deck, the painted BODY (the raster observer's tail-free body box) vs
// the rect it was placed as, and the placed line count vs the rendered one.
// Placements are recomputed Node-side exactly as PanelCore.computePlacements
// does (the Comic Chat bridge first, then the C1 solver), on the recorded
// request. Rendered lines come from the live page: the balloon <p>'s height over
// its computed line height. Copied into packages/image/src to run; never committed.
import { readFileSync, writeFileSync } from "node:fs";
import { createRenderContext, destroyRenderContext, withRenderedPage } from "./renderer/playwrightRenderer.js";
import { trySolveComicChatPanel } from "@sa/comic-slides/src/compositions/helpers/comicChatBridge";
import { trySolveMultiSpeakerPanel, trySolveSingleSpeakerPanel } from "@sa/comic-slides/src/compositions/helpers/solverBridge";
import { slideShowsCtaLockup } from "@sa/comic-slides/src/compositions/helpers/chromeOccupancy";
import { baseFontPx } from "@sa/comic-slides/src/compositions/helpers/fontSize";
import { panelH, panelW, SLIDE_CHROME_BOTTOM_PX, SLIDE_CHROME_TOP_PX } from "@sa/comic-slides/src/compositions/helpers/panelGeometry";
import { BUBBLE_OUTLINE_INSET_PX } from "@sa/comic-primitives/layout/solver";
import { BOX_PAD_X, estimateLineCount } from "@sa/comic-primitives/organicBubbleGeometry";

const [outPath, ...runs] = process.argv.slice(2);
// Lines = distinct line-box tops of the ghost <p> (the one that sizes the
// balloon), from a Range: invariant under the page's supersampling transform.
const DOM = `(() => Array.prototype.map.call(document.querySelectorAll('[data-dt-primitive^="bubble:"]'), function (tag) {
  var p = tag.querySelector("p"); if (!p) return null; var r = document.createRange(); r.selectNodeContents(p);
  var tops = {}; Array.prototype.forEach.call(r.getClientRects(), function (q) { tops[Math.round(q.top)] = 1; });
  return { id: tag.getAttribute("data-dt-primitive"), lines: Object.keys(tops).length };
}).filter(Boolean))()`;

const rows: any[] = [];
const ctx = await createRenderContext();
try {
  for (const run of runs) {
    const deck = run.split("/").pop()!.slice(0, 3);
    const inputs = JSON.parse(readFileSync(`${run}/carousel.inputs.json`, "utf8"));
    const report = JSON.parse(readFileSync(`${run}-raster/raster.report.json`, "utf8"));
    for (let i = 0; i < inputs.length; i++) {
      const req = inputs[i];
      if (req.kind !== "comic-slide") continue;
      const { protocol, slideIndex, width, height, aspectRatio } = req.props;
      const slide = protocol.slides[slideIndex];
      const bodies = report.slides.find((s: any) => s.index === i)?.readingOrder?.bodies ?? {};
      const dom: any[] = await withRenderedPage(ctx, req, async (page) => page.evaluate(DOM));
      const contentH = height - SLIDE_CHROME_TOP_PX - SLIDE_CHROME_BOTTOM_PX;
      const font = Math.round(baseFontPx(width, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      const cta = slideShowsCtaLockup(protocol, slideIndex);
      slide.panels.forEach((panel: any, pi: number) => {
        const w = panelW(slide.layout, pi, width), h = panelH(slide.layout, pi, contentH);
        const chat = trySolveComicChatPanel(panel, w, h, font, protocol.anchorsByKey, { ctaLockupBand: cta });
        let placements: any[] = [];
        let path = "camera";
        if (chat.ok) placements = chat.placements;
        else {
          path = "solver";
          const context = { slideType: slide.type, isFirstSlide: slideIndex === 0, panelContext: { layout: slide.layout, panelIndex: pi } };
          const single = trySolveSingleSpeakerPanel(panel, w, h, aspectRatio, font, protocol.anchorsByKey, context);
          placements = single
            ? panel.dialogue.map((d: any) => (d.type === "caption" || d.type === "narrator" ? null : single.placement))
            : (trySolveMultiSpeakerPanel(panel, w, h, font, protocol.anchorsByKey, context)?.placements ?? []);
        }
        placements.forEach((pl: any, li: number) => {
          if (!pl) return;
          const id = `bubble:${slideIndex}:${pi}:${li}`;
          const body = bodies[id];
          const d = dom.find((x) => x.id === id);
          const text = panel.dialogue[li].text;
          const wrap = (pl.maxW ?? pl.rect.w) - BOX_PAD_X;
          const placedLines = estimateLineCount(text, wrap, pl.fontSize ?? font);
          const renderedLines = d ? d.lines : null;
          const r = { w: pl.rect.w, h: pl.rect.h };
          rows.push({
            deck, slide: slideIndex, panel: pi + 1, line: li, type: panel.dialogue[li].type, path,
            placed: { w: +r.w.toFixed(1), h: +r.h.toFixed(1) },
            painted: body ? { w: body.w, h: body.h } : null,
            ratio: body ? { w: +(body.w / r.w).toFixed(3), h: +(body.h / r.h).toFixed(3) } : null,
            bound: { w: +((r.w + 2 * BUBBLE_OUTLINE_INSET_PX) / r.w).toFixed(3), h: +((r.h + 2 * BUBBLE_OUTLINE_INSET_PX) / r.h).toFixed(3) },
            within: body ? body.w <= r.w + 2 * BUBBLE_OUTLINE_INSET_PX && body.h <= r.h + 2 * BUBBLE_OUTLINE_INSET_PX : null,
            placedLines, renderedLines, linesMatch: renderedLines === null ? null : placedLines === renderedLines,
          });
        });
      });
    }
  }
} finally {
  await destroyRenderContext(ctx);
}
writeFileSync(outPath, JSON.stringify(rows, null, 1) + "\n");
const n = rows.length, within = rows.filter((r) => r.within).length, lines = rows.filter((r) => r.linesMatch).length;
console.log(`PARITY balloons=${n} within=${within} linesMatch=${lines} inset=${BUBBLE_OUTLINE_INSET_PX}`);
for (const r of rows) console.log(`${r.deck} S${r.slide} P${r.panel} L${r.line} ${r.type} ${r.path} placed ${r.placed.w}x${r.placed.h} painted ${r.painted ? r.painted.w + "x" + r.painted.h : "-"} ratio ${r.ratio ? r.ratio.w + "/" + r.ratio.h : "-"} bound ${r.bound.w}/${r.bound.h} ${r.within ? "OK" : "OVER"} lines ${r.placedLines}/${r.renderedLines}`);
