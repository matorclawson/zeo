// H4: each emoji head at the comic's face floor (head box 22 px displayed), pairwise distinctness.
import fs from 'node:fs';
import * as L from '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/rigging/profrod-native-kit-20260926-v1/tools/lib.mjs';
const sharp = L.sharp; const [listFile, OUT] = process.argv.slice(2); const LIST = JSON.parse(fs.readFileSync(listFile, 'utf8')); // {id:{png,emoji,label}}
const HEAD = {left: 336, top: 284, width: 340, height: 300}; // head box in the 1024 rest-frame render (hair included)
const px = {};
for (const [id, it] of Object.entries(LIST)) {
  const head = await sharp(it.png).extract(HEAD).png().toBuffer();
  for (const w of [22, 44]) { const b = await sharp(head).resize({height: w, kernel: 'lanczos3'}).flatten({background: '#fff'}).png().toBuffer(); (px[id] ??= {})[w] = b; }
}
const gray = async (b) => { const {data, info} = await sharp(b).removeAlpha().raw().toBuffer({resolveWithObject: true}); const g = new Float64Array(info.width * info.height); for (let i = 0; i < g.length; i++) g[i] = 0.299 * data[3*i] + 0.587 * data[3*i+1] + 0.114 * data[3*i+2]; return g; };
const ids = Object.keys(LIST); const G = {}; for (const id of ids) G[id] = await gray(px[id][22]);
const pairs = [];
for (let i = 0; i < ids.length; i++) for (let j = i + 1; j < ids.length; j++) { const a = G[ids[i]], b = G[ids[j]]; let s = 0, n = 0, over = 0; for (let k = 0; k < a.length; k++) { const d = Math.abs(a[k] - b[k]); s += d; if (d > 40) over++; n++; } pairs.push({a: ids[i], b: ids[j], meanAbs: +(s / n).toFixed(2), pixelsOver40: over}); }
pairs.sort((x, y) => x.pixelsOver40 - y.pixelsOver40 || x.meanAbs - y.meanAbs);
// sheet: actual 22 px, 44 px, and 22 px enlarged 6x (nearest) so the reader's view is inspectable
const items = [];
for (const id of ids) { const big = await sharp(px[id][22]).resize({height: 132, kernel: 'nearest'}).png().toBuffer();
  const cell = await sharp({create: {width: 250, height: 150, channels: 3, background: '#ffffff'}}).composite([{input: px[id][22], left: 8, top: 60}, {input: px[id][44], left: 40, top: 50}, {input: big, left: 110, top: 8}]).png().toBuffer();
  items.push({png: cell, label: `${LIST[id].emoji} ${LIST[id].label}`, sub: 'left: 22 px (floor) · 44 px · right: 22 px enlarged 6×'}); }
fs.writeFileSync(OUT + '/legibility-22px.png', await L.sheet(items, {cols: 6, cell: 250, title: 'Prof Rod emoji heads at the face floor (head box 22 px displayed)', subtitle: 'What the reader sees at the smallest legal size. Pairs that read the same here become aliases (Am. 25 H4); the operator confirms at display size.', bg: '#f7f3ea'}));
fs.writeFileSync(OUT + '/legibility-pairs.json', JSON.stringify({method: 'head box cropped from the 1024 rest render, lanczos to 22 px tall (head box height, legibility.ts F2: 22.1 px displayed), grayscale; per pair: mean abs diff and pixels differing by >40 levels (of ~25x22)', nearest: pairs.slice(0, 25), all: pairs}, null, 1));
console.log(pairs.slice(0, 14).map((p) => `${LIST[p.a].emoji}${LIST[p.b].emoji} ${p.pixelsOver40} ${p.meanAbs}`).join('\n'));
await L.closeBrowser();
