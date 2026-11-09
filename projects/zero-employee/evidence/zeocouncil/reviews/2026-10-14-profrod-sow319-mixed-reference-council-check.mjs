import { readFileSync } from 'node:fs';
const v2 = JSON.parse(readFileSync('x/reference/scaling-fit-reference-candidate-v2.json','utf8'));
const exact = JSON.parse(readFileSync('../review-pf-dec/x/reference/decimal-reference-candidate-report-v1.json','utf8'));
const key = c => JSON.stringify([c.fit_inputs.points_used, c.fit_inputs.noise, c.fit_inputs.fit]);
const ex = new Map(exact.cases.map(c => [key(c), c]));
// round decimal string HALF_EVEN to 12 places using BigInt
const round12 = s => { if (/E/i.test(s)) { if (Number(s) === 0) s = '0'; else throw new Error('exp form ' + s); } if (s === '0') return '0.000000000000'; const [ip, fp=''] = s.split('.'); const digs = (fp + '0'.repeat(80)).slice(0, 80);
  let n = BigInt(ip + digs.slice(0,12)); const rest = digs.slice(12); const half = '5' + '0'.repeat(rest.length-1);
  if (rest > half || (rest === half && (n % 2n === 1n))) n += 1n; const t = n.toString().padStart(13,'0'); return t.slice(0,-12) + '.' + t.slice(-12); };
let bad = 0, idx = 0;
for (const c of v2.cases) { const e = ex.get(key(c)); if (e.selected_index !== c.selected_index) idx++;
  for (const k of ['floor','scale','exponent']) { const r = round12(e.parameters_decimal[k]); if (r !== c.parameter_values[k]) { bad++; console.log('MISMATCH', key(c), k, r, c.parameter_values[k]); } } }
console.log('cases', v2.cases.length, '12dp-rounding mismatches', bad, 'index mismatches vs v1 exact', idx);
// float64 independent vs mixed bound
const fit=(lx,ys,fl)=>{const ly=ys.map(y=>Math.log(y-fl));const n=lx.length,mx=lx.reduce((a,b)=>a+b)/n,my=ly.reduce((a,b)=>a+b)/n;let sxx=0,sxy=0;for(let i=0;i<n;i++){sxx+=(lx[i]-mx)**2;sxy+=(lx[i]-mx)*(ly[i]-my);}const s=sxy/sxx,ic=my-s*mx;let sc=0;for(let i=0;i<n;i++)sc+=(ic+s*lx[i]-ly[i])**2;return{p:{floor:fl,scale:Math.exp(ic),exponent:-s},score:sc};};
const xs=[1,2,4,8,16].map(v=>v*1e6),base=xs.map(x=>1.7+400*Math.exp(-0.34*Math.log(x)));let worstFrac=0,w=null;
for(const c of v2.cases){const{points_used:n,noise,fit:m}=c.fit_inputs;const ys=base.slice(0,n).map((y,i)=>noise==='none'?y:y*(1+(i%2===0?0.01:-0.01)));const lx=xs.slice(0,n).map(Math.log);let r,sel=0;
 if(m==='straight_line_in_log_log')r=fit(lx,ys,0);else{const up=Math.min(...ys)*(1-1e-9);const cand=Array.from({length:2000},(_,i)=>fit(lx,ys,up*i/1999));const mn=Math.min(...cand.map(q=>q.score));sel=cand.findIndex(q=>q.score<=mn+1e-14);r=cand[sel];}
 if(sel!==c.selected_index)console.log('INDEX MISMATCH',key(c));
 for(const k of['floor','scale','exponent']){const ref=Number(c.parameter_values[k]);const d=Math.abs(r.p[k]-ref);const bound=1e-9+1e-12*Math.abs(ref);if(d/bound>worstFrac){worstFrac=d/bound;w=[key(c),k,d.toExponential(3),bound.toExponential(3)];}}}
console.log('float64 worst fraction of mixed bound', worstFrac.toFixed(4), JSON.stringify(w));
