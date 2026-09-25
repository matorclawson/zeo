import { createRequire } from 'node:module';
const { chromium } = createRequire('/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs/package.json')('playwright-core');
const [base, n, steps] = process.argv.slice(2);
const b = await chromium.launch({ executablePath: process.env.BROWSER_PATH });
const ctx = await b.newContext({ viewport: { width: 1920, height: 1080 } });
await ctx.addInitScript(() => { const real = window.requestAnimationFrame.bind(window); let k = 0; window.requestAnimationFrame = cb => (++k <= 2 ? real(cb) : 0); });
const p = await ctx.newPage();
await p.goto(`${base}/preview/profrod/2026-09-24-vector-databases/${n}`, { waitUntil: 'load' }); await p.waitForTimeout(2500);
for (let s = 1; s <= Number(steps); s++) {
  if (s > 1) { await p.keyboard.press('ArrowDown'); await p.waitForTimeout(2500); }
  const v = await p.evaluate(() => { const all = [...document.querySelectorAll('.matrix-value, .vec-pop')]; return all.filter(e => Number(getComputedStyle(e.closest('[data-enter]') ?? e).opacity) > 0.5).length + '/' + all.length; });
  console.log('FROZEN cue', n, 'step', s, 'visible', v);
}
await p.screenshot({ path: `/Volumes/ZeoWork/tmp/zbs/shots/raf-steps-${n}.png` });
await b.close();
