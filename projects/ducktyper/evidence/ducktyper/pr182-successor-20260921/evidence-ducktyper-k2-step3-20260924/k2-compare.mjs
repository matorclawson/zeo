// K2 evidence (org#730 Amendment 8): changed slides vs main, each panel's camera
// claim (shot, bound) or named refusal, the painted crop table, and the checks.
import { readFileSync, existsSync } from "node:fs";
import { createHash } from "node:crypto";
const R = "/Volumes/ZeoWork/tmp/ducktyper/c5";
const B = `${R}/k2-base`, A = `${R}/k2`;
const decks = ["901-seed-001-s1-reply-above-prompt", "001-memory-architecture", "973-fixture-backpressure-slides", "974-fixture-profrod-one-register-slides", "975-rasa-local-global-tools", "999-phase0-test"];
const sha = (f) => createHash("sha256").update(readFileSync(f)).digest("hex");
const slides = (root, d) => {
  const r = `${root}/${d}/carousel.receipt.json`;
  return existsSync(r) ? JSON.parse(readFileSync(r, "utf8")).slides.map((s) => ({ index: s.index, sha: sha(`${root}/${d}/${s.file}`) })) : null;
};
const report = (root, d) => {
  const f = `${root}/${d}-raster/raster.report.json`;
  return existsSync(f) ? JSON.parse(readFileSync(f, "utf8")) : null;
};
const refusal = (root, d) => {
  const f = `${root}/${d}.render.log`;
  if (!existsSync(f)) return null;
  const m = readFileSync(f, "utf8").match(/browser error: ([^\n]*?)(\. Top killer[^\n]*?\))?\./);
  return m ? m[0].slice(15, 220) : null;
};
const checks = (r) => r && Object.fromEntries(r.checks.map((c) => [c.id, c.value === null ? null : Math.round(c.value * 100) / 100]));
const bridge = JSON.parse(readFileSync(`${R}/k2-bridge.json`, "utf8"));
const out = { decks: {} };
for (const d of decks) {
  const sb = slides(B, d), sa = slides(A, d), rb = report(B, d), ra = report(A, d);
  const changed = sb && sa ? sa.filter((s, k) => !sb[k] || sb[k].sha !== s.sha).map((s) => s.index) : null;
  const cropRow = (c) => `${c.character}${c.speaker ? "*" : ""} head=${c.head.h.toFixed(1)} side=${c.sideCutPixels} neck=${c.shoulders} ankle=${c.ankles} cut=${c.bottomCutShare.toFixed(2)} headVisible=${c.headVisibleFraction === null ? "n/a" : c.headVisibleFraction.toFixed(2)}`;
  // Rendered: the render's own claims and the painted crops, by delivered slide.
  // Refused: the bridge's outcome per authored panel (frontmatter order).
  const panels = ra
    ? ra.slides.flatMap((s) => s.cameraClaims.map((cl) => {
        const [, si, pi] = cl.panel.split(":");
        const base = rb?.slides.find((x) => x.index === s.index)?.characterCrops.measured.filter((c) => c.id.startsWith(`character:${si}:${pi}:`)).map(cropRow) ?? null;
        return {
          panel: `S${si}P${+pi + 1}`, changed: changed?.includes(s.index) ?? null,
          camera: cl.claim.refused !== undefined ? `refused ${cl.claim.refused}` : `s=${cl.claim.s.toFixed(2)} dy=${Math.round(cl.claim.dy)} ${cl.claim.shot} bound=${cl.claim.bound}`,
          crops: s.characterCrops.measured.filter((c) => c.id.startsWith(`character:${si}:${pi}:`)).map(cropRow),
          baseCrops: base,
        };
      }))
    : bridge.filter((r) => r.deck === d).map((r) => ({
        panel: `frontmatter slide ${r.slide + 1} panel ${r.panel + 1}`, layout: r.layout,
        camera: r.camera ? `s=${r.camera.s.toFixed(2)} dy=${Math.round(r.camera.dy)} ${r.camera.shot} bound=${r.camera.bound}` : `refused ${r.refused}`,
      }));
  const d1NonChar = (r) => r ? Math.max(0, ...r.slides.flatMap((s) => s.primitives.filter((p) => p.kind !== "character").map((p) => p.outsidePixels))) : null;
  out.decks[d] = {
    base: sb ? `${sb.length} slides` : `refused: ${refusal(B, d)}`,
    branch: sa ? `${sa.length} slides` : `refused: ${refusal(A, d)}`,
    changedSlides: changed,
    checksBase: checks(rb), checksBranch: checks(ra),
    d1NonCharacter: { base: d1NonChar(rb), branch: d1NonChar(ra) },
    d3Inverted: ra?.slides.flatMap((s) => s.readingOrder.pairs.filter((p) => p.inverted).map((p) => `S${s.index} ${p.earlier}→${p.later}`)) ?? null,
    unmeasured: ra?.slides.flatMap((s) => s.characterCrops.unmeasured) ?? null,
    panels,
  };
}
console.log(JSON.stringify(out, null, 1));
