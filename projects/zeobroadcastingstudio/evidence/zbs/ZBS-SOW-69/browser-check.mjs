import { chromium } from '/Volumes/ZeoWork/tmp/zbs/wt-ecamm/node_modules/playwright-core/index.mjs';
import { readdirSync } from 'node:fs';
const base = 'http://127.0.0.1:4398', out = process.argv[2];
const cache = process.env.HOME + '/Library/Caches/ms-playwright', dir = readdirSync(cache).filter(d => d.startsWith('chromium-')).sort().pop();
const app = `${cache}/${dir}/chrome-mac-arm64`, bundle = readdirSync(app).find(f => f.endsWith('.app'));
const b = await chromium.launch({ executablePath: `${app}/${bundle}/Contents/MacOS/${bundle.replace(/\.app$/, '')}` });
const p = await b.newPage({ viewport: { width: 1920, height: 1080 } });
p.on('pageerror', e => console.log('PAGEERROR', e.message));
const api = (path, body) => fetch(base + '/api/' + path, { method: 'POST', headers: { 'Content-Type': 'application/json', 'X-Broadcast-Control': '1', Origin: base }, body: JSON.stringify(body) }).then(r => r.json());
const ep = await (await fetch(`${base}/episodes/rasa/concepts-01-agent-memory.json`)).json();
const idx = ep.cues.findIndex(c => c.id === '15-7-inspector'), cue = ep.cues[idx];
// test fixture: a blur region and a cursor that travels via a waypoint and clicks
cue.blur = [{ x: 0.64, y: 0.46, w: 0.2, h: 0.05, label: 'hidden' }];
cue.zoom = [null, { cx: 0.66, cy: 0.47, depth: 3, cursor: { x: 0.72, y: 0.47, click: true } }, { cx: 0.5, cy: 0.5, depth: 1, cursor: { x: 0.3, y: 0.6, click: true, path: [[0.5, 0.8]] } }];
cue.steps = 3;
await api('episode', ep);
await p.goto(base + '/overlay'); await p.waitForTimeout(1500);
await api('command', { command: 'goto', index: idx }); await p.waitForTimeout(2500);
await p.screenshot({ path: `${out}/blur-wide.png` });
// rapid presses: step, then step again 400 ms later (mid-move); record the image's position every frame
const track = p.evaluate(() => new Promise(res => { const img = document.querySelector('figure.focus .focus-inner > img'); const xs = []; const t0 = performance.now();
  const f = () => { const r = img.getBoundingClientRect(); xs.push([performance.now() - t0, r.left, r.top, r.width]); if (performance.now() - t0 < 2600) requestAnimationFrame(f); else res(xs); }; requestAnimationFrame(f); }));
await api('command', { command: 'stepNext' }); await p.waitForTimeout(400); await api('command', { command: 'stepNext' });
const xs = await track;
// velocity (px/frame) of the image's left edge: a jolt is a sudden jump in velocity
const v = xs.slice(1).map((x, i) => (x[1] - xs[i][1]) / Math.max(1, x[0] - xs[i][0]) * 16.7);
const dv = v.slice(1).map((x, i) => Math.abs(x - v[i]));
console.log('frames', xs.length, '| max |velocity change| per frame', Math.max(...dv).toFixed(2), 'px/frame², median', dv.sort((a, b) => a - b)[Math.floor(dv.length / 2)].toFixed(2));
// cursor path: back to step 1 (cursor placed), then sample while pressing into step 2 (the path via the waypoint)
await api('command', { command: 'goto', index: idx }); await p.waitForTimeout(1500); await api('command', { command: 'stepNext' }); await p.waitForTimeout(2500);
const sampling = p.evaluate(() => new Promise(res => { const el = document.querySelector('figure.focus .cursor'); const pts = []; const t0 = performance.now();
  const f = () => { pts.push([parseFloat(el.style.left), parseFloat(el.style.top), getComputedStyle(el).getPropertyValue('--lean')]); if (performance.now() - t0 < 2600) requestAnimationFrame(f); else res(pts); }; requestAnimationFrame(f); }));
await api('command', { command: 'stepNext' });
const cur = await sampling;
const lowest = cur.reduce((m, q) => q[1] > m[1] ? q : m, cur[0]);
console.log('cursor: start', cur[0].slice(0, 2), 'end', cur[cur.length - 1].slice(0, 2), '| deepest point (the waypoint is at y=80%)', lowest.slice(0, 2).map(v => v.toFixed(1)), '| lean range', Math.min(...cur.map(q => parseFloat(q[2]) || 0)).toFixed(1), 'to', Math.max(...cur.map(q => parseFloat(q[2]) || 0)).toFixed(1));
await p.waitForTimeout(600); await p.screenshot({ path: `${out}/cursor-end.png` });
await b.close();
