// R5 set between two evidence runs: changed slides (sha256) with each changed
// slide's camera claims, and the observer checks on both sides.
import { readFileSync, existsSync } from "node:fs";
import { createHash } from "node:crypto";
const [B, A, ...decks] = process.argv.slice(2);
const sha = (f) => createHash("sha256").update(readFileSync(f)).digest("hex");
const slides = (root, d) => { const r = `${root}/${d}/carousel.receipt.json`; return existsSync(r) ? JSON.parse(readFileSync(r, "utf8")).slides.map((s) => ({ index: s.index, sha: sha(`${root}/${d}/${s.file}`) })) : null; };
const report = (root, d) => { const f = `${root}/${d}-raster/raster.report.json`; return existsSync(f) ? JSON.parse(readFileSync(f, "utf8")) : null; };
const checks = (r) => r && Object.fromEntries(r.checks.map((c) => [c.id, c.value === null ? null : Math.round(c.value * 100) / 100]));
const claim = (r, i) => (r?.slides.find((s) => s.index === i)?.cameraClaims ?? []).map((c) => `P${+c.panel.split(":")[2] + 1} ` + (c.claim.refused !== undefined ? `refused ${c.claim.refused}` : `s=${c.claim.s.toFixed(2)} ${c.claim.shot}/${c.claim.bound}`)).join("; ");
const d1nc = (r) => r ? Math.max(0, ...r.slides.flatMap((s) => s.primitives.filter((p) => p.kind !== "character").map((p) => p.outsidePixels))) : null;
const out = {};
for (const d of decks) {
  const sb = slides(B, d), sa = slides(A, d), rb = report(B, d), ra = report(A, d);
  const changed = sb && sa ? sa.filter((s, k) => !sb[k] || sb[k].sha !== s.sha).map((s) => s.index) : null;
  out[d] = { base: sb ? sb.length : "refused", branch: sa ? sa.length : "refused", changed: (changed ?? []).map((i) => ({ slide: i, base: claim(rb, i), branch: claim(ra, i) })), checksBase: checks(rb), checksBranch: checks(ra), d1NonCharacter: [d1nc(rb), d1nc(ra)] };
}
console.log(JSON.stringify(out, null, 1));
