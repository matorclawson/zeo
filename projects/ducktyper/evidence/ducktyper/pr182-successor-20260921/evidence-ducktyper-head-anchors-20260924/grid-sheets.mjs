// Grid sheets for drafting head boxes: each variant at 480 px (1024 art px),
// gridlines every 64 art px labelled in art units, derived head box in red.
import { readFileSync, readdirSync, existsSync, mkdirSync } from "node:fs";
import path from "node:path";
import { chromium } from "playwright";
const REPO = process.argv[2], OUT = process.argv[3];
const DRAFTS = process.argv[4] ? JSON.parse(readFileSync(process.argv[4], "utf8")) : {};
mkdirSync(OUT, { recursive: true });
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
    const file = path.join(REPO, "packages/assets/src/assets", entries[variant]);
    cells.push({ id: `${char}/${variant}`, a, svg: readFileSync(file, "utf8") });
  }
}
const S = 480 / 1024;
const cell = (c) => {
  let grid = "";
  for (let v = 0; v <= 1024; v += 64) {
    const p = v * S, major = v % 256 === 0;
    grid += `<div style="position:absolute;left:${p}px;top:0;width:1px;height:480px;background:${major ? "#06f" : "#9cf"};opacity:${major ? 0.7 : 0.45}"></div>`;
    grid += `<div style="position:absolute;top:${p}px;left:0;height:1px;width:480px;background:${major ? "#06f" : "#9cf"};opacity:${major ? 0.7 : 0.45}"></div>`;
    grid += `<div style="position:absolute;left:${p + 1}px;top:0;font:9px monospace;color:#036">${v}</div>`;
    grid += `<div style="position:absolute;top:${p + 1}px;left:0;font:9px monospace;color:#036">${v}</div>`;
  }
  const h = c.a.head;
  const box = `<div style="position:absolute;left:${h.x * S}px;top:${h.y * S}px;width:${h.w * S}px;height:${h.h * S}px;border:2px dashed #e00;box-sizing:border-box"></div>`;
  const d = DRAFTS[c.id];
  const drafted = d ? `<div style="position:absolute;left:${d.head[0] * S}px;top:${d.head[1] * S}px;width:${d.head[2] * S}px;height:${d.head[3] * S}px;border:3px solid #0a0;box-sizing:border-box"></div><div style="position:absolute;left:${d.mouth[0] * S - 5}px;top:${d.mouth[1] * S - 5}px;width:10px;height:10px;border-radius:5px;background:#0a0;border:2px solid #fff"></div>` : "";
  return `<div style="position:relative;width:480px;height:500px;margin:6px;display:inline-block"><div style="position:relative;width:480px;height:480px;border:1px solid #ccc"><img style="position:absolute;left:0;top:0;width:480px;height:480px" src="data:image/svg+xml;base64,${Buffer.from(c.svg).toString("base64")}">${grid}${box}${drafted}</div><div style="font:13px sans-serif">${c.id}</div></div>`;
};
const browser = await chromium.launch();
for (let i = 0; i < cells.length; i += 6) {
  const group = cells.slice(i, i + 6);
  const html = `<html><body style="margin:0;background:#fff;width:${3 * 494}px">${group.map(cell).join("")}</body></html>`;
  const page = await browser.newPage({ viewport: { width: 3 * 494, height: 1100 } });
  await page.setContent(html, { waitUntil: "load" });
  await page.screenshot({ path: path.join(OUT, `grid-${String(i / 6 + 1).padStart(2, "0")}.png`), fullPage: true });
  await page.close();
  console.log(`grid-${i / 6 + 1}:`, group.map((c) => c.id).join(", "));
}
await browser.close();
