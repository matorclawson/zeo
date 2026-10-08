// Outline vs its own box: per balloon, the SVG outline path's bbox (user units =
// CSS px of the body box) against the SVG's own viewBox (the estimated body box),
// and that box against the placed text box. Copied into packages/image/src.
import { readFileSync } from "node:fs";
import { createRenderContext, destroyRenderContext, withRenderedPage } from "./renderer/playwrightRenderer.js";
const [run, ...idx] = process.argv.slice(2);
const inputs = JSON.parse(readFileSync(`${run}/carousel.inputs.json`, "utf8"));
const ctx = await createRenderContext();
try {
  for (const i of idx) {
    const out = await withRenderedPage(ctx, inputs[Number(i)], async (page) => page.evaluate(`(() => Array.prototype.map.call(document.querySelectorAll('[data-dt-primitive^="bubble:"]'), function (tag) {
      var svg = tag.querySelector("svg"); if (!svg) return null; var path = svg.querySelector("path"); var pb = path.getBBox();
      var vb = svg.viewBox.baseVal; var box = svg.parentElement; var cs = getComputedStyle(box);
      return { id: tag.getAttribute("data-dt-primitive"), viewBox: [vb.x, vb.y, vb.width, vb.height].map(Math.round), pathBBox: [pb.x, pb.y, pb.width, pb.height].map(Math.round), boxMaxWidth: box.style.maxWidth, boxSizing: cs.boxSizing };
    }).filter(Boolean))()`));
    console.log("SLIDE " + i + " " + JSON.stringify(out));
  }
} finally { await destroyRenderContext(ctx); }
