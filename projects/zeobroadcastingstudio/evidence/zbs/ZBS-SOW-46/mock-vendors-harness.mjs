// Scratch-only: the full (non-dry) path against mocked vendors. Synthetic images: a flat silhouette, not a person.
import { chromium } from 'playwright-core';
import { run } from './run.mjs';
const b = await chromium.launch({ executablePath: process.env.BROWSER_PATH });
const p = await b.newPage();
const draw = (w, h, mode) => p.evaluate(({ w, h, mode }) => {
  const c = document.createElement('canvas'); c.width = w; c.height = h; const g = c.getContext('2d');
  if (mode !== 'cutout') { const gr = g.createLinearGradient(0, 0, w, h); gr.addColorStop(0, '#efe6d8'); gr.addColorStop(1, '#6b5a4c'); g.fillStyle = gr; g.fillRect(0, 0, w, h); }
  if (mode !== 'bg') { g.fillStyle = '#2b2522'; g.beginPath(); g.ellipse(w * 0.7, h * 0.34, w * 0.07, h * 0.16, 0, 0, 7); g.fill(); g.beginPath(); g.ellipse(w * 0.7, h * 0.95, w * 0.2, h * 0.42, 0, 0, 7); g.fill(); }
  return c.toDataURL(mode === 'scene' ? 'image/jpeg' : 'image/png').split(',')[1];
}, { w, h, mode });
const img = { scene: await draw(3840, 2160, 'scene'), cutout: await draw(3840, 2160, 'cutout'), bg: await draw(1344, 768, 'bg') };
await b.close();
process.env.GEMINI_API_KEY = 'mock'; process.env.RECRAFT_API_TOKEN = 'mock';
globalThis.fetch = async (url, init) => {
  const ok = j => ({ ok: true, status: 200, json: async () => j });
  if (url.includes('interactions')) return ok({ id: 'mock', model: 'gemini-3.1-flash-image', steps: [{ type: 'model_output', content: [{ type: 'image', mime_type: 'image/jpeg', data: img.scene }] }] });
  if (url.endsWith('/generations')) return ok({ data: [{ b64_json: img.bg }] });
  if (url.endsWith('/removeBackground')) return ok({ image: { b64_json: img.cutout } });
  if (url.endsWith('/crispUpscale')) return ok({ image: { b64_json: img.bg } });
  throw Error('unexpected ' + url);
};
const photo = process.argv[2];
const r = await run({ id: process.argv[3], photos: [photo], cap: 1 });
console.log(JSON.stringify({ dir: r.dir }));
