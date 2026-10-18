// Shoulder-line check sheet: each pose at 320 px with a red line at shoulder.y
// (art px of 1024). Usage: node shoulder-sheet.mjs <repo> <out.png> '<json {id: y}>'
import { readFileSync } from "node:fs";
import path from "node:path";
import { chromium } from "playwright";
const [REPO, OUT, WANT] = process.argv.slice(2);
const want = JSON.parse(WANT);
const REG = { mator: "MatorRegistry", profrod: "ProfRodRegistry", quackster: "QuacksterRegistry" };
const cells = Object.entries(want).map(([id, y]) => {
  const [char, variant] = id.split("/");
  const src = readFileSync(path.join(REPO, `packages/assets/src/characters/${REG[char]}.ts`), "utf8");
  const imports = Object.fromEntries([...src.matchAll(/import (\w+) from "\.\.\/assets\/([^"]+\.svg)"/g)].map((m) => [m[1], m[2]]));
  const m = [...src.matchAll(/^\s*"?([\w-]+)"?:\s*(\w+),\s*$/gm)].find((m) => m[1] === variant);
  const file = imports[m ? m[2] : variant];
  return { id, y, svg: readFileSync(path.join(REPO, "packages/assets/src/assets", file), "utf8") };
});
const s = 320 / 1024;
const html = `<body style="margin:0;background:#fff;display:flex;flex-wrap:wrap;width:1280px">${cells.map((c) => `<div style="position:relative;width:320px;height:350px;font:13px sans-serif"><div style="position:absolute;inset:0 0 30px 0">${c.svg.replace(/<svg/, '<svg width="320" height="320"')}</div><div style="position:absolute;left:0;right:0;top:${c.y * s}px;border-top:2px solid red"></div><div style="position:absolute;top:326px;left:4px">${c.id} y=${c.y}</div></div>`).join("")}</body>`;
const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 1280, height: 720 } });
await p.setContent(html); await p.screenshot({ path: OUT, fullPage: true }); await b.close();
