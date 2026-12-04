import { readFileSync } from 'node:fs';
const ref = JSON.parse(readFileSync(process.argv[2], 'utf8'));
const rep = JSON.parse(readFileSync(process.argv[3], 'utf8'));
// independent: centered least squares with Kahan-free two-pass means
const fit = (lx, ys, fl) => {
  const ly = ys.map(y => { const r = y - fl; if (!(r > 0)) throw new Error('nonpositive'); return Math.log(r); });
  const n = lx.length, mx = lx.reduce((a, b) => a + b) / n, my = ly.reduce((a, b) => a + b) / n;
  let sxx = 0, sxy = 0; for (let i = 0; i < n; i++) { sxx += (lx[i]-mx)**2; sxy += (lx[i]-mx)*(ly[i]-my); }
  const slope = sxy / sxx, ic = my - slope*mx;
  let score = 0; for (let i = 0; i < n; i++) score += (ic + slope*lx[i] - ly[i])**2;
  return { p: { floor: fl, scale: Math.exp(ic), exponent: -slope }, score };
};
const xs = [1,2,4,8,16].map(v => v*1e6), base = xs.map(x => 1.7 + 400*Math.exp(-0.34*Math.log(x)));
let worst = 0, idxDiff = [], out = [];
for (const c of ref.cases) {
  const { points_used: n, noise, fit: method } = c.fit_inputs;
  const ys = base.slice(0, n).map((y, i) => noise === 'none' ? y : y*(1 + (i % 2 === 0 ? 0.01 : -0.01)));
  const lx = xs.slice(0, n).map(Math.log);
  let sel = 0, r;
  if (method === 'straight_line_in_log_log') r = fit(lx, ys, 0);
  else { const up = Math.min(...ys)*(1-1e-9); const cand = Array.from({length: 2000}, (_, i) => fit(lx, ys, up*i/1999));
    const mn = Math.min(...cand.map(c => c.score)); sel = cand.findIndex(c => c.score <= mn + 1e-14); r = cand[sel];
    const sorted = cand.map(c=>c.score).sort((a,b)=>a-b); out.push({n,noise,gap:sorted[1]-sorted[0], min: mn}); }
  if (sel !== c.selected_index) idxDiff.push([n, noise, method, sel, c.selected_index]);
  for (const k of ["floor","scale","exponent"]) { const d = Math.abs(r.p[k] - Number(c.parameter_values[k])); if (d > worst) { worst = d; console.log("new worst", n, noise, method, k, c.parameter_values[k], d.toExponential(3)); } }
}
console.log('cases', ref.cases.length, 'index mismatches', JSON.stringify(idxDiff), 'max |param - ref(9dp)|', worst);
console.log('float64 runner-up gaps', JSON.stringify(out.map(o=>[o.n,o.noise.slice(0,4),o.gap.toExponential(2),o.min.toExponential(2)])));
console.log('decimal report gaps', JSON.stringify((rep.diagnostics||rep.cases||[]).filter(d=>d.runner_up_gap).map(d=>[d.fit_inputs.points_used,d.fit_inputs.noise.slice(0,4),Number(d.runner_up_gap).toExponential(2),Number(d.minimum_score).toExponential(2)])));
