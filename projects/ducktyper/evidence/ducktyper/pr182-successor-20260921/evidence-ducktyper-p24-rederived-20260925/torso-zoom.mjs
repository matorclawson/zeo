// Zoomed crops of chosen variants' neck and shoulder region, gridded every
// 16 art px (labels every 32), head box in green, for reading the shoulder line.
import { readFileSync } from "node:fs";
import path from "node:path";
import { chromium } from "playwright";
const [REPO, OUT, ...ids] = process.argv.slice(2);
const REG = { mator: "MatorRegistry", profrod: "ProfRodRegistry", quackster: "QuacksterRegistry" };
const html = [];
for (const id of ids) {
  const [char, variant] = id.split("/");
  const src = readFileSync(path.join(REPO, `packages/assets/src/characters/${REG[char]}.ts`), "utf8");
  const imports = Object.fromEntries([...src.matchAll(/import (\w+) from "\.\.\/assets\/([^"]+\.svg)"/g)].map((m) => [m[1], m[2]]));
  const entries = Object.fromEntries([...[...src.matchAll(/^\s*"?([\w-]+)"?:\s*(\w+),\s*$/gm)].filter((m) => imports[m[2]]).map((m) => [m[1], imports[m[2]]]), ...[...src.matchAll(/^\s*(\w+),\s*$/gm)].filter((m) => imports[m[1]]).map((m) => [m[1], imports[m[1]]])]);
  const a = JSON.parse(readFileSync(path.join(REPO, `content/definitions/characters/${char}/variants/${variant}.anchors.json`), "utf8"));
  const svg = readFileSync(path.join(REPO, "packages/assets/src/assets", entries[variant]), "utf8");
  const top = Math.max(0, a.head.y + a.head.h - 96), bot = Math.min(1024, top + 384), Z = 2; // art y range, zoom
  let grid = "";
  for (let y = Math.ceil(top / 16) * 16; y <= bot; y += 16) grid += `<div style="position:absolute;left:0;top:${(y - top) * Z}px;width:2048px;height:1px;background:${y % 32 ? "#9cf" : "#06f"}"></div>${y % 32 ? "" : `<div style="position:absolute;left:2px;top:${(y - top) * Z + 1}px;font:12px monospace;color:#036;background:#fff">${y}</div>`}`;
  const hb = a.head.y + a.head.h;
  html.push(`<div style="font:14px sans-serif;margin:6px 0">${id}: head box bottom ${hb}; proportional shoulder line ${Math.round(hb + 0.5 * a.head.h)} (red)</div><div style="position:relative;width:2048px;height:${(bot - top) * Z}px;overflow:hidden;border:1px solid #ccc"><img style="position:absolute;left:0;top:${-top * Z}px;width:2048px;height:2048px" src="data:image/svg+xml;base64,${Buffer.from(svg).toString("base64")}">${grid}<div style="position:absolute;left:0;top:${(hb - top) * Z}px;width:2048px;height:2px;background:#0a0"></div><div style="position:absolute;left:0;top:${(hb + 0.5 * a.head.h - top) * Z}px;width:2048px;height:2px;background:#e00"></div></div>`);
}
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 2060, height: 900 } });
await page.setContent(`<html><body style="margin:4px;background:#fff">${html.join("")}</body></html>`, { waitUntil: "load" });
await page.screenshot({ path: OUT, fullPage: true });
await browser.close();
