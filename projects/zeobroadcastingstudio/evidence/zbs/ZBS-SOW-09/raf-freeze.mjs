// Render cues with the animation clock frozen (requestAnimationFrame never fires), as an offscreen embedded browser may do.
import { createRequire } from 'node:module';
const { chromium } = createRequire('/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs/package.json')('playwright-core');
const [base, tag, ...cues] = process.argv.slice(2);
const b = await chromium.launch({ executablePath: process.env.BROWSER_PATH });
for (const frozen of [false, true]) {
  const ctx = await b.newContext({ viewport: { width: 1920, height: 1080 } });
  if (frozen) await ctx.addInitScript(() => { const real = window.requestAnimationFrame.bind(window); let n = 0; window.requestAnimationFrame = cb => (++n <= Number(localStorage.getItem("rafBudget") ?? 2) ? real(cb) : 0); });
  const p = await ctx.newPage();
  for (const n of cues) {
    await p.goto(`${base}/preview/profrod/2026-09-24-vector-databases/${n}`, { waitUntil: 'load' });
    await p.waitForTimeout(3000);
    const visible = await p.evaluate(() => [...document.querySelectorAll('.matrix-value, .vec-pop')].filter(e => Number(getComputedStyle(e.closest('[data-enter]') ?? e).opacity) > 0.5).length + '/' + document.querySelectorAll('.matrix-value, .vec-pop').length);
    await p.screenshot({ path: `/Volumes/ZeoWork/tmp/zbs/shots/raf-${tag}-${frozen ? 'frozen' : 'normal'}-${n}.png` });
    console.log(tag, frozen ? 'FROZEN' : 'normal', 'cue', n, 'visible values:', visible);
  }
  await ctx.close();
}
await b.close();
