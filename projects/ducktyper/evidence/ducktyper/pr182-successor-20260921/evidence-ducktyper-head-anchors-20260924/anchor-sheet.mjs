// Contact sheet of every character variant with its derived anchors drawn on:
// tight box (green) and head box (red), in the art's own 1024 px space.
import { readFileSync, readdirSync, existsSync, writeFileSync } from "node:fs";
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
    const a = JSON.parse(readFileSync(path.join(dir, f), "utf8"));
    const svg = entries[variant];
    const file = svg ? path.join(REPO, "packages/assets/src/assets", svg) : null;
    cells.push({ id: `${char}/${variant}`, a, svg: file && existsSync(file) ? readFileSync(file, "utf8") : null });
  }
}
const S = 0.25; // 1024 → 256
const html = `<html><body style="margin:0;background:#fff;font:12px sans-serif;display:flex;flex-wrap:wrap;width:${6 * 270}px">` + cells.map((c) => {
  const b = (x, col) => `<div style="position:absolute;left:${x.x * S}px;top:${x.y * S}px;width:${x.w * S}px;height:${x.h * S}px;border:2px solid ${col};box-sizing:border-box"></div>`;
  const img = c.svg ? `<img style="position:absolute;left:0;top:0;width:256px;height:256px" src="data:image/svg+xml;base64,${Buffer.from(c.svg).toString("base64")}">` : `<div style="position:absolute;left:0;top:100px;width:256px;text-align:center;color:#c00">no art mapped</div>`;
  return `<div style="position:relative;width:256px;height:276px;margin:7px;border:1px solid #ddd"><div style="position:relative;width:256px;height:256px">${img}${b(c.a.tight, "#0a0")}${b(c.a.head, "#e00")}</div><div style="position:absolute;bottom:2px;left:4px">${c.id} (${c.a.source})</div></div>`;
}).join("") + "</body></html>";
writeFileSync(OUT.replace(/\.png$/, ".html"), html);
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 6 * 270, height: 800 } });
await page.setContent(html, { waitUntil: "load" });
await page.screenshot({ path: OUT, fullPage: true });
await browser.close();
console.log(OUT, cells.length, "variants;", cells.filter((c) => !c.svg).map((c) => c.id).join(", ") || "all mapped");
