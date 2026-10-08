// J3: nearest emoji-head pairs at 22 / 33 / 44 px displayed head-box height, for the operator's thresholds.
import fs from 'node:fs';
import * as L from '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/rigging/profrod-native-kit-20260926-v1/tools/lib.mjs';
const sharp = L.sharp; const [listFile, pairsFile, OUT] = process.argv.slice(2);
const LIST = JSON.parse(fs.readFileSync(listFile, 'utf8')); const P = JSON.parse(fs.readFileSync(pairsFile, 'utf8')).nearest.slice(0, 12);
const HEAD = {left: 336, top: 284, width: 340, height: 300};
const at = async (id, h) => sharp(await sharp(LIST[id].png).extract(HEAD).png().toBuffer()).resize({height: h, kernel: 'lanczos3'}).flatten({background: '#fff'}).png().toBuffer();
const items = [];
for (const p of P) {
  const comps = []; let x = 8;
  for (const h of [22, 33, 44]) { const a = await at(p.a, h), b = await at(p.b, h); const w = (await sharp(a).metadata()).width;
    comps.push({input: a, left: x, top: Math.round(60 - h / 2)}, {input: b, left: x + w + 3, top: Math.round(60 - h / 2)}); x += 2 * w + 22; }
  const cell = await sharp({create: {width: 310, height: 110, channels: 3, background: '#ffffff'}}).composite(comps).png().toBuffer();
  items.push({png: cell, label: `${LIST[p.a].emoji} ${LIST[p.a].label}  vs  ${LIST[p.b].emoji} ${LIST[p.b].label}`, sub: `22 px · 33 px · 44 px (pair side by side at each size) — ${p.pixelsOver40} px differ at 22 px`});
}
fs.writeFileSync(OUT + '/legibility-pairs-22-33-44.png', await L.sheet(items, {cols: 4, cell: 310, title: 'Nearest emoji-head pairs at 22 / 33 / 44 px (displayed head-box height)', subtitle: 'Amendment 26 J3: for each pair, the smallest size at which the two read as different sets that head\'s alias threshold. Displayed at 1:1 — view at 100% zoom. The pixel metric only orders the pairs; the eye decides.', bg: '#f7f3ea'}));
await L.closeBrowser(); console.log('ok');
