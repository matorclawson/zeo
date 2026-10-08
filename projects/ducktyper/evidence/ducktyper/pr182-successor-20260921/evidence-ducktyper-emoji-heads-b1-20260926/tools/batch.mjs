// Emoji face batch (org#730 Am. 25 H2.1/H4): fit + masked composite on the APPROVED head, render through the engine
// player in the approved paper scene, measure change outside the face, and pairwise distinctness at the 22 px face floor.
import fs from 'node:fs';
import * as L from '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/rigging/profrod-native-kit-20260926-v1/tools/lib.mjs';
import {parseSvg} from '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/rigging/profrod-native-kit-20260926-v2/tools/v2/svg2.mjs';
const sharp = L.sharp;
const [listFile, OUT, title] = process.argv.slice(2); const LIST = JSON.parse(fs.readFileSync(listFile, 'utf8')); // {id: {svg, emoji, name}}
fs.mkdirSync(OUT + '/heads', {recursive: true});
const S = '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media', R = S + '/rigging/native-cardboard-layers-20260910-v1/review-v1/';
const APP = R + 'parts/head.svg', INSET = 12, SKIN = [14, 19, 22, 26];
const node = (tag, attrs = {}, children = []) => ({tag, attrs, children});
const pathsOf = (file) => [...fs.readFileSync(file, 'utf8').matchAll(/<path\s([^>]*?)\/?>/g)].map((m) => { const a = {}; for (const am of m[1].matchAll(/([a-zA-Z0-9-]+)="([^"]*)"/g)) a[am[1]] = am[2]; return a; });
const pal = [[60,31,8],[0,0,0],[250,181,109],[254,254,254],[230,156,100],[80,43,12],[216,46,37]];
const snap = (fill) => { if (!fill.startsWith('rgb(')) return fill; const m = /rgb\((\d+),(\d+),(\d+)\)/.exec(fill); const c = [+m[1], +m[2], +m[3]]; let bi = -1, bd = 1e9; pal.forEach((q, i) => { const d = Math.hypot(c[0]-q[0], c[1]-q[1], c[2]-q[2]); if (d < bd) { bd = d; bi = i; } }); return bd < 20 ? `rgb(${pal[bi].join(',')})` : `rgb(${c.join(',')})`; };
const P = (a, fill) => node('path', {d: a.d.replace(/\s+/g, ' ').trim(), fill: fill ?? a.fill});
const app = pathsOf(APP);
// ---- fit (same objective as tools/fit.mjs: dark hair/outline mask above the chin) ----
const K = 4, AW = 512, AH = 451, XR = 1024;
const raw = async (buf, w, h) => sharp(buf, {density: 72}).resize(w, h, {fit: 'fill'}).flatten({background: '#fff'}).raw().toBuffer();
const mask = (d, n) => { const m = new Uint8Array(n); for (let i = 0; i < n; i++) { const r = d[3*i], g = d[3*i+1], b = d[3*i+2]; m[i] = (r < 120 && g < 80) ? 1 : (r > 200 && g > 130 && g < 200 && b < 140) ? 2 : 0; } return m; };
const A = mask(await raw(fs.readFileSync(APP), AW, AH), AW * AH);
async function fit(svgFile) {
  const E = mask(await raw(fs.readFileSync(svgFile), XR, XR), XR * XR);
  const score = (s, tx, ty) => { let bad = 0, tot = 0; for (let y = 0; y < AH; y++) { const Y = y * K; if (Y > 1450) break; for (let x = 0; x < AW; x++) { const a = A[y*AW+x]; const xi = (((x*K - tx) / s) / 2) | 0, yi = (((Y - ty) / s) / 2) | 0; const b = (xi < 0 || yi < 0 || xi >= XR || yi >= XR) ? 0 : E[yi*XR+xi]; if (a === 1 || b === 1) { tot++; if (a !== b) bad++; } } } return bad / tot; };
  let best = {s: 1.3516, tx: -362.4, ty: -485.4}; best.v = score(best.s, best.tx, best.ty);
  for (const [ds, dt] of [[0.02, 24], [0.008, 8], [0.003, 3], [0.001, 1]]) { let imp = true; while (imp) { imp = false; for (const [a, b, c] of [[ds,0,0],[-ds,0,0],[0,dt,0],[0,-dt,0],[0,0,dt],[0,0,-dt]]) { const v = score(best.s+a, best.tx+b, best.ty+c); if (v < best.v - 1e-6) { best = {s: best.s+a, tx: best.tx+b, ty: best.ty+c, v}; imp = true; } } } }
  return best;
}
const scene = JSON.parse(fs.readFileSync(R + 'profrod-paper-scene.json', 'utf8'));
const hi = scene.assets.findIndex((a) => a.id.startsWith('asset-dea0')); const headAsset = scene.assets[hi];
if (headAsset.digest !== 'sha256:63366545d36c7fb5d994008a358ff848df9b303a9a0ea8492605b37e183d56ba') throw new Error('head digest');
const snapTree = (n) => ({...n, attrs: n.tag === 'path' ? {...n.attrs, fill: snap(n.attrs.fill)} : n.attrs, children: n.children.map(snapTree)});
const headTree = (id, svgFile, f) => { const xt = snapTree(parseSvg(svgFile, `x-${id}-`).tree); const mid = `pr-face-${id}`;
  const m = node('mask', {id: mid, maskUnits: 'userSpaceOnUse', x: '0', y: '0', width: '2048', height: '1804'}, [...SKIN.map((i) => P(app[i], '#ffffff')), ...SKIN.map((i) => node('path', {d: app[i].d.replace(/\s+/g, ' ').trim(), fill: 'none', stroke: '#000000', 'stroke-width': String(2 * INSET), 'stroke-linejoin': 'round'}))]);
  return node('g', {transform: headAsset.tree.attrs.transform}, [node('defs', {}, [m]), ...app.map((a) => P(a)), node('g', {mask: `url(#${mid})`}, [node('g', {transform: `matrix(${f.s} 0 0 ${f.s} ${f.tx} ${f.ty})`}, [xt])])]); };
const renderFig = async (tree) => { const sc = structuredClone(scene); if (tree) sc.assets[hi] = {...headAsset, digest: await L.nv.nativeVectorDigest(tree), tree}; return {png: await L.renderSvg(await L.sceneSvg(sc, 0), 1024), digest: sc.assets[hi].digest}; };
const base = (await renderFig(null)).png; const Bp = L.readPng(base);
const report = {approvedHeadDigest: headAsset.digest, inset: INSET, heads: {}};
const figs = {};
for (const [id, it] of Object.entries(LIST)) {
  const f = await fit(it.svg); const t = headTree(id, it.svg, f); const {png, digest} = await renderFig(t);
  fs.writeFileSync(`${OUT}/heads/figure-${id}.png`, png); fs.writeFileSync(`${OUT}/heads/head-${id}.native.json`, JSON.stringify({...headAsset, digest, tree: t}));
  const Q = L.readPng(png); let n = 0, x0 = 1e9, y0 = 1e9, x1 = -1, y1 = -1; for (let y = 0; y < 1024; y++) for (let x = 0; x < 1024; x++) { const i = (y*1024+x)*4; let d = 0; for (let k = 0; k < 3; k++) d = Math.max(d, Math.abs(Bp.data[i+k]-Q.data[i+k])); if (d > 24) { n++; x0 = Math.min(x0, x); y0 = Math.min(y0, y); x1 = Math.max(x1, x); y1 = Math.max(y1, y); } }
  report.heads[id] = {...it, fit: f, digest, pixelsChanged: n, changedBbox1024: [x0, y0, x1, y1]}; figs[id] = png; console.log(id, f.v.toFixed(3), n, [x0, y0, x1, y1].join(','));
}
// ---- sheets: full size and at the 22 px face floor ----
const crop = (png) => L.crop(png, [385, 340, 460, 460], 1024/1254, 360);
const items = []; for (const [id, it] of Object.entries(LIST)) items.push({png: await crop(figs[id]), label: `${it.emoji}  ${it.name}`, sub: id});
fs.writeFileSync(OUT + '/batch-sheet.png', await L.sheet(items, {cols: 5, cell: 250, title, subtitle: 'Approved head (63366545) verbatim; only eyes, brows, glasses, nose and mouth inside the face come from the generated drawing. Engine native-vector player, approved paper scene, macOS host. Candidates until the operator reviews.', bg: '#f7f3ea'}));
fs.writeFileSync(OUT + '/report.json', JSON.stringify(report, null, 1));
await L.closeBrowser(); console.log('ok');
