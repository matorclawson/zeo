// Split a vectorized parts sheet into one SVG per piece: each top-level path's
// bounding box is measured in the browser, overlapping boxes are unioned into
// pieces, and each piece is written with its own tight viewBox.
// Usage: node split-parts.mjs <sheet.svg> <out-dir> [minArea]
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import path from "node:path";
import { chromium } from "playwright";
const [SRC, OUT, MIN] = process.argv.slice(2);
const svg = readFileSync(SRC, "utf8");
mkdirSync(OUT, { recursive: true });
const b = await chromium.launch(); const p = await b.newPage();
await p.setContent(`<body style="margin:0">${svg}</body>`);
const info = await p.evaluate(() => {
  const root = document.querySelector("svg");
  const vb = root.viewBox.baseVal;
  const els = [...root.querySelectorAll("path")];
  return { vb: [vb.x, vb.y, vb.width, vb.height], paths: els.map((e, i) => { const bb = e.getBBox(); return { i, x: bb.x, y: bb.y, w: bb.width, h: bb.height, fill: e.getAttribute("fill") }; }) };
});
await b.close();
// Drop the page-sized background path(s), if any.
const [, , VW, VH] = info.vb;
const paths = info.paths.filter((q) => !(q.w > VW * 0.9 && q.h > VH * 0.9));
const pad = 2;
const groups = paths.map((q) => ({ ids: [q.i], x0: q.x - pad, y0: q.y - pad, x1: q.x + q.w + pad, y1: q.y + q.h + pad }));
let merged = true;
while (merged) {
  merged = false;
  for (let a = 0; a < groups.length && !merged; a++)
    for (let c = a + 1; c < groups.length && !merged; c++) {
      const A = groups[a], C = groups[c];
      if (A.x0 <= C.x1 && C.x0 <= A.x1 && A.y0 <= C.y1 && C.y0 <= A.y1) {
        A.ids.push(...C.ids); A.x0 = Math.min(A.x0, C.x0); A.y0 = Math.min(A.y0, C.y0); A.x1 = Math.max(A.x1, C.x1); A.y1 = Math.max(A.y1, C.y1);
        groups.splice(c, 1); merged = true;
      }
    }
}
const min = Number(MIN ?? 2000);
const pieces = groups.filter((g) => (g.x1 - g.x0) * (g.y1 - g.y0) > min).sort((g, h) => g.y0 - h.y0 || g.x0 - h.x0);
// Re-emit each piece: keep the sheet's <defs> and the piece's paths in document order.
const pathTags = [...svg.matchAll(/<path\b[^>]*\/>|<path\b[^>]*>[\s\S]*?<\/path>/g)].map((m) => m[0]);
const defs = (svg.match(/<defs>[\s\S]*?<\/defs>/) ?? [""])[0];
const report = pieces.map((g, k) => {
  const ids = new Set(g.ids);
  const body = pathTags.filter((_, i) => ids.has(i)).join("\n");
  const w = g.x1 - g.x0, h = g.y1 - g.y0;
  const file = path.join(OUT, `piece-${k}.svg`);
  writeFileSync(file, `<svg xmlns="http://www.w3.org/2000/svg" viewBox="${g.x0.toFixed(1)} ${g.y0.toFixed(1)} ${w.toFixed(1)} ${h.toFixed(1)}" width="${Math.round(w)}" height="${Math.round(h)}">${defs}\n${body}\n</svg>\n`);
  return { file: path.basename(file), box: [g.x0, g.y0, w, h].map((v) => Math.round(v)), paths: g.ids.length };
});
writeFileSync(path.join(OUT, "pieces.json"), JSON.stringify({ source: SRC, viewBox: info.vb, pieces: report }, null, 1));
console.log(JSON.stringify(report));
