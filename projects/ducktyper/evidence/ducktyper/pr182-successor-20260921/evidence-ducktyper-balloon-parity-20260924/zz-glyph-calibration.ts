// N1 calibration probe: in the real render page (a recorded comic-slide request,
// so the registered @font-face is live), measure the natural single-line DOM width
// of balloon texts set exactly as the balloon sets them, and compare with the
// estimator on the generated metrics and on main's frozen table.
import { readFileSync, writeFileSync } from "node:fs";
import { execSync } from "node:child_process";
import { createRenderContext, destroyRenderContext, withRenderedPage } from "./renderer/playwrightRenderer.js";

const [inputsPath, idx, geomPath, outPath, ...decks] = process.argv.slice(2);
const inputs = JSON.parse(readFileSync(inputsPath, "utf8"));
const { estimateContentWidth, BUBBLE_FACE_METRICS } = await import(geomPath);
// main's frozen table, parsed from main's source (never imported: this branch deletes it)
const oldSrc = execSync("git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper show origin/main:packages/comic-primitives/src/organicBubbleGeometry.ts").toString();
const table: Record<string, number> = {};
for (const m of oldSrc.slice(oldSrc.indexOf("const GLYPH_ADVANCES")).matchAll(/^\s*("[^"]+"|'[^']+'|\w):\s*([\d.]+),/gm)) {
  const k = m[1].replace(/^["']|["']$/g, "");
  if (!(k in table)) table[k] = Number(m[2]);
  if (Object.keys(table).length > 95 && m[1] === '")"') break;
}
const oldEst = (t: string, fs: number) => [...t].reduce((w, ch) => w + (table[ch] ?? table[" "]) * fs / 18, 0);

const texts: { text: string; fs: number; src: string }[] = [
  ["Yes.", 18], ["Got it.", 18], ["Acknowledged here.", 18], ["Line one.", 18], ["Line two.", 18], ["Line three.", 18],
].map(([text, fs]) => ({ text: text as string, fs: fs as number, src: "fixture" }));
for (const d of decks) {
  const ins = JSON.parse(readFileSync(`${d}/carousel.inputs.json`, "utf8"));
  const seen = new Set<string>();
  for (const r of ins) {
    if (r.kind !== "comic-slide") continue;
    const slide = r.props.protocol.slides[r.props.slideIndex];
    const base = Math.round(r.props.width * 0.04 * ({ single: 1, "split-v": 0.95, "split-h": 0.82, feature: 0.82, trio: 0.78, quad: 0.72 } as any)[slide.layout]);
    const fs = Math.round(base * (slide.layout === "single" ? 1.05 : 0.9));
    for (const p of slide.panels) for (const dl of p.dialogue) {
      if (dl.type === "caption" || dl.type === "narrator") continue;
      for (const line of dl.text.split("\n")) { const k = line + "|" + fs; if (!seen.has(k)) { seen.add(k); texts.push({ text: line.replace(/\*\*|\*/g, ""), fs, src: d.split("/").pop()!.slice(0, 3) }); } }
    }
  }
}
const PROBE = (items: any[]) => `(async () => { await document.fonts.ready;
  var stack = getComputedStyle(document.querySelector('[data-dt-primitive^="bubble:"] p') || document.body).fontFamily;
  var items = ${JSON.stringify(items)};
  var out = items.map(function (it) { var s = document.createElement("span");
    s.style.cssText = "position:absolute;left:0;top:0;white-space:pre;font-weight:600;font-size:" + it.fs + "px;font-family:" + stack;
    s.textContent = it.text; document.body.appendChild(s); var w = s.getBoundingClientRect().width; s.remove(); return w; });
  return { stack: stack, widths: out }; })()`;
const ctx = await createRenderContext();
try {
  const res: any = await withRenderedPage(ctx, inputs[Number(idx)], async (page) => page.evaluate(PROBE(texts)));
  const rows = texts.map((t, i) => ({ ...t, dom: +res.widths[i].toFixed(2), generated: +estimateContentWidth(t.text, 1e9, t.fs).toFixed(2), frozen: +oldEst(t.text, t.fs).toFixed(2) }));
  const err = (k: "generated" | "frozen") => rows.map((r) => (r[k] - r.dom) / r.dom);
  const stat = (e: number[]) => ({ meanPct: +(100 * e.reduce((a, b) => a + b, 0) / e.length).toFixed(2), maxAbsPct: +(100 * Math.max(...e.map(Math.abs))).toFixed(2) });
  const summary = { stack: res.stack, face: { sha256: BUBBLE_FACE_METRICS.sha256, sourceFile: (BUBBLE_FACE_METRICS as any).sourceFile }, n: rows.length, generated: stat(err("generated")), frozen: stat(err("frozen")), frozenTableGlyphs: Object.keys(table).length };
  writeFileSync(outPath, JSON.stringify({ summary, rows }, null, 1) + "\n");
  console.log(JSON.stringify(summary));
  for (const r of rows.slice(0, 3)) console.log(JSON.stringify(r));
} finally { await destroyRenderContext(ctx); }
