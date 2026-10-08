// Every character pose on one sheet, each SVG in its own <img> document so
// gradient ids in one file cannot paint another (org#730 Am. 21 B2).
// Usage: node pose-sheet.mjs <repo> <out.png>
import { readFileSync, readdirSync } from "node:fs";
import path from "node:path";
import { chromium } from "playwright";
const [REPO, OUT] = process.argv.slice(2);
const REG = { mator: "MatorRegistry", profrod: "ProfRodRegistry", quackster: "QuacksterRegistry" };
const cells = [];
for (const [char, reg] of Object.entries(REG)) {
  const src = readFileSync(path.join(REPO, `packages/assets/src/characters/${reg}.ts`), "utf8");
  const imports = Object.fromEntries([...src.matchAll(/import (\w+) from "\.\.\/assets\/([^"]+\.svg)"/g)].map((m) => [m[1], m[2]]));
  const entries = Object.fromEntries([
    ...[...src.matchAll(/^\s*"?([\w-]+)"?:\s*(\w+),\s*$/gm)].filter((m) => imports[m[2]]).map((m) => [m[1], imports[m[2]]]),
    ...[...src.matchAll(/^\s*(\w+),\s*$/gm)].filter((m) => imports[m[1]]).map((m) => [m[1], imports[m[1]]]),
  ]);
  for (const f of readdirSync(path.join(REPO, `content/definitions/characters/${char}/variants`)).filter((f) => f.endsWith(".anchors.json")).sort()) {
    const v = f.replace(".anchors.json", "");
    const b64 = Buffer.from(readFileSync(path.join(REPO, "packages/assets/src/assets", entries[v]))).toString("base64");
    cells.push({ id: `${char}/${v}`, src: `data:image/svg+xml;base64,${b64}` });
  }
}
const html = `<body style="margin:0;background:#f4efe6;display:flex;flex-wrap:wrap;width:1320px">${cells.map((c) => `<div style="width:220px;height:250px;font:12px sans-serif;text-align:center"><img src="${c.src}" width="210" height="210"><div>${c.id}</div></div>`).join("")}</body>`;
const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 1320, height: 800 } });
await p.setContent(html); await p.waitForLoadState("networkidle"); await p.screenshot({ path: OUT, fullPage: true }); await b.close();
console.log(cells.length, "poses");
