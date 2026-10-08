// Measure each variant's neck and shoulder line from its art (org#730 Am. 11 Q4):
// rasterize the SVG at 1024 px, then scan the silhouette's width row by row from
// the (hand-authored) head box's bottom down. Neck = the narrowest row in the
// first 0.35 head heights below the chin; shoulder top = the first row below the
// neck whose width reaches the neck's width plus 0.6 head widths (the shoulders
// have spread). Widths are measured within 1.25 head widths of the head's centre,
// so a raised or held-out arm does not count as shoulder.
import { readFileSync, readdirSync, writeFileSync } from "node:fs";
import path from "node:path";
import { chromium } from "playwright";
const REPO = process.argv[2], OUT = process.argv[3];
const REG = { mator: "MatorRegistry", profrod: "ProfRodRegistry", quackster: "QuacksterRegistry" };
const cells = [];
for (const [char, reg] of Object.entries(REG)) {
  const src = readFileSync(path.join(REPO, `packages/assets/src/characters/${reg}.ts`), "utf8");
  const imports = Object.fromEntries([...src.matchAll(/import (\w+) from "\.\.\/assets\/([^"]+\.svg)"/g)].map((m) => [m[1], m[2]]));
  const entries = Object.fromEntries([
    ...[...src.matchAll(/^\s*"?([\w-]+)"?:\s*(\w+),\s*$/gm)].filter((m) => imports[m[2]]).map((m) => [m[1], imports[m[2]]]),
    ...[...src.matchAll(/^\s*(\w+),\s*$/gm)].filter((m) => imports[m[1]]).map((m) => [m[1], imports[m[1]]]),
  ]);
  const dir = path.join(REPO, `content/definitions/characters/${char}/variants`);
  for (const f of readdirSync(dir).filter((f) => f.endsWith(".anchors.json")).sort()) {
    const variant = f.replace(".anchors.json", "");
    cells.push({ id: `${char}/${variant}`, a: JSON.parse(readFileSync(path.join(dir, f), "utf8")), svg: readFileSync(path.join(REPO, "packages/assets/src/assets", entries[variant]), "utf8") });
  }
}
const browser = await chromium.launch();
const page = await browser.newPage();
const out = {};
for (const c of cells) {
  const r = await page.evaluate(async ({ svg, head }) => {
    const img = new Image();
    img.src = "data:image/svg+xml;base64," + btoa(unescape(encodeURIComponent(svg)));
    await img.decode();
    const cv = document.createElement("canvas"); cv.width = 1024; cv.height = 1024;
    const g = cv.getContext("2d"); g.drawImage(img, 0, 0, 1024, 1024);
    const d = g.getImageData(0, 0, 1024, 1024).data;
    const cxH = head.x + head.w / 2, half = 1.25 * head.w;
    const x0 = Math.max(0, Math.floor(cxH - half)), x1 = Math.min(1024, Math.ceil(cxH + half));
    const width = (y) => { let n = 0; for (let x = x0; x < x1; x++) if (d[(y * 1024 + x) * 4 + 3] >= 128) n++; return n; };
    const chin = Math.round(head.y + head.h);
    let neckY = chin, neckW = Infinity;
    for (let y = chin; y < Math.min(1024, chin + 0.35 * head.h); y++) { const w = width(y); if (w < neckW) { neckW = w; neckY = y; } }
    let shoulderY = null;
    for (let y = neckY; y < 1024; y++) if (width(y) >= neckW + 0.6 * head.w) { shoulderY = y; break; }
    return { chin, neckY, neckW, shoulderY };
  }, { svg: c.svg, head: c.a.head });
  out[c.id] = { ...r, headH: c.a.head.h, dropHeads: r.shoulderY === null ? null : +((r.shoulderY - (c.a.head.y + c.a.head.h)) / c.a.head.h).toFixed(3) };
}
await browser.close();
writeFileSync(OUT, JSON.stringify(out, null, 1));
for (const [k, v] of Object.entries(out)) console.log(k.padEnd(40), `chin ${v.chin} neck ${v.neckY} (w ${v.neckW}) shoulder ${v.shoulderY} drop ${v.dropHeads} head heights`);
