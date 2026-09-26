// Machado, Oliveira & Fernandes (2009) severity 1.0 matrices, applied in linear sRGB; CIE76 ΔE in Lab (D65).
const M = {
  protanopia:   [[0.152286,1.052583,-0.204868],[0.114503,0.786281,0.099216],[-0.003882,-0.048116,1.051998]],
  deuteranopia: [[0.367322,0.860646,-0.227968],[0.280085,0.672501,0.047413],[-0.011820,0.042940,0.968881]],
  tritanopia:   [[1.255528,-0.076749,-0.178779],[-0.078411,0.930809,0.147602],[0.004733,0.691367,0.303900]],
};
const lin = c => (c /= 255) <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4;
const hex = h => [1,3,5].map(i => parseInt(h.slice(i, i + 2), 16));
const lab = ([r,g,b]) => { const X=(0.4124*r+0.3576*g+0.1805*b)/0.95047, Y=0.2126*r+0.7152*g+0.0722*b, Z=(0.0193*r+0.1192*g+0.9505*b)/1.08883;
  const f=t=>t>0.008856?Math.cbrt(t):7.787*t+16/116; return [116*f(Y)-16, 500*(f(X)-f(Y)), 200*(f(Y)-f(Z))]; };
const clamp = v => Math.min(1, Math.max(0, v));
const sim = (c, m) => m ? m.map(row => clamp(row[0]*c[0]+row[1]*c[1]+row[2]*c[2])) : c;
const dE = (a, b) => Math.hypot(a[0]-b[0], a[1]-b[1], a[2]-b[2]);
const pairs = { 'board new: sage vs clay': ['#c1c497','#d79781'], 'board old: provisional': ['#a8d5ba','#f2a38f'] };
for (const [name, [g, b]] of Object.entries(pairs)) {
  const G = hex(g).map(lin), B = hex(b).map(lin);
  const out = { normal: dE(lab(G), lab(B)) };
  for (const [k, m] of Object.entries(M)) out[k] = dE(lab(sim(G, m)), lab(sim(B, m)));
  const L = [lab(G)[0], lab(B)[0]];
  console.log(name, Object.fromEntries(Object.entries(out).map(([k, v]) => [k, +v.toFixed(1)])), 'L*', L.map(x => +x.toFixed(1)));
}
