# SOW — Phase BR — Rev AD · (V-a) COMMITTED + RENDER-VERIFIED SMOOTH; delivery-step incident banked; (V-b) tail-join teed up

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree — cannot flip) · **Supersedes:** Rev AC (immutable).
**Status:** (V-a) the edgeStyle smooth-body foundation is **DONE — committed `f5397b8b`** (exactly 3 BR files via the
hardened branch-gated installer), tsc-clean, 20/20 tests, and **render-verified on all three ON fixtures: the
bodies read as confident continuous hand-drawn waviness, the jagged independent kinks GONE.** The lumpiness fix
(correlated low-freq harmonics + Catmull handles, replacing independent jitter + jittered-ring-handles) is the
program's first ON-render aesthetic PASS since the (A) regression. This rev records the verdict, banks the
delivery-step incident that cost two round-trips (a stale/wrong tarball on disk that the installer's idempotency
guard masked) and its structural fix, and tees up **(V-b): the tail-join, rebuilt on the now-clean foundation.**

---

## 0. LINEAGE
… → AA ((V-0) committed; (V-a) specified) → AB (worktree fix; shared-log ruling) → AC (session handoff — (V-a)
built, render-verdict pending) → **AD ((V-a) committed `f5397b8b` + render-verified smooth; delivery-step
incident + SHA-gate fix banked; (V-b) recon-next)**. Rev D–AC immutable.

---

## 1. (V-a) DONE — committed + gated + render-verified

`f5397b8b` on `feat/br-bubble-redesign` (3 files, +142/−17): `organicBubbleGeometry.ts` (parameterized
`boxOrganicPath` with `edgeStyle: "smooth" | "spiky" | "cloud"` + `buildAnchors`/`anchorsToControlPoints`
helpers + the `EdgeStyle` type), `organicBubbleBody.tsx` (5 surgical seed-wiring edits — `edgeStyle` into the
seed key + passed to `boxOrganicPath`), `organicBubbleBody.test.ts` (the `edgeStyle` sibling golden). Landed
through the hardened installer's `--commit` mode, which printed **"✅ committed EXACTLY 3 files on
feat/br-bubble-redesign"** — apply-before-commit (backups present), branch == BR, and staged-set == exactly the
3 files all enforced. The gate was **proven fail-closed THIS session** via `--selftest-gate`: ST1 wrong-set →
abort, ST2 exact-set → pass, ST3 wrong-branch → abort, "✅ GATE PROVEN FAIL-CLOSED." In-container: `tsc -p
packages/comic-primitives --noEmit` clean; 20/20 vitest (19 committed + the `edgeStyle` sibling golden); eslint
one acceptable `sonarjs/no-duplicate-string` WARNING on the golden, no errors.

## 2. THE RENDER VERDICT — the only verdict (PASS)

The three ON fixtures rendered through the real `SpeechBubble` (Space Grotesk 600, Chromium):
- **short ("Yes.")** — a small rounded blob with a few gentle low-amplitude waves; reads as a confident marker
  outline, not a seismograph.
- **multi-line ("Line one. / Line two. / Line three.")** — gentle correlated waviness on all four sides;
  confident, continuous.
- **validate-18 ("Acknowledged here.")** — the wide box (more anchors); the most "characterful" (a slight
  top-centre notch, mild corner flares) but unmistakably organic, no jagged kinks.

The "like a small child drew it" lumpiness is GONE on all three. Each body also casts its own clean
paper-cutout shadow (the (V-0) drop-shadow tracking the spline) — that fix holds under the new body.

**The PROXY-vs-RENDER note (banked).** A fresh-session independent re-verification (a standalone harness
porting `buildAnchors`/`anchorsToControlPoints` with a stub RNG) confirmed the load-bearing structural
invariants by FX's own measurement, not the SOW's word: `3k+1` by construction on every fixture, closed loop
(first==last), determinism, enclosure 1000/1000 across random seeds, amp = irregularity×0.55 = 0.099 ≈ 0.10. It
also surfaced a real k-dependent nuance: the "neighbours move together" mechanism is only low-frequency when
`k` is large. On the small near-square fixtures (`short`/`multi-line`, k=8–9) the freq-5 harmonic sits ABOVE
the ring's Nyquist (k/2), so it aliases and the ANCHOR perturbation goes anti-correlated (lag-1 ≈ −0.4) — more
zigzag than random; on the wide fixtures (k=18–35) it is genuinely correlated (+0.37…+0.81). The proxy
therefore flagged possible busyness on exactly the small bubbles. **The render (the verdict) ruled it clean:**
the Catmull handles carry C1 smoothness through whatever anchors exist, so `short`/`multi-line` read smooth to
the eye. Lesson, in the phase's idiom: a derived proxy can be AMBER while the render is GREEN; the proxy's
correct job is to DIRECT THE EYE to the right fixtures (it did — small boxes first), not to overrule it. A
ready refinement is held in reserve and **NOT applied** (the render is clean): gate the harmonic frequencies to
`k` (drop freq-5 below ~k=12, or scale max-freq ≤ ~k/3) so "low-frequency" holds at every box size. Reach for
it only if a future box renders busy.

**Not (V-a)'s concern, flagged so it isn't mistaken for a regression:** all three stills show the COMMITTED CSS
tail (the thin V-strokes / two-polygon triangle) rendering on the wavy organic bottom edge. (V-a) is body-only;
the tail is untouched. Its poor fit on a curved edge (the seam-cover assumes a straight bottom) is precisely
the −3px-seam problem **(V-b)** exists to fix.

## 3. THE DELIVERY-STEP INCIDENT + its structural fix (banked — a step UPSTREAM of apply)

(V-a) was correct in the shipped tarball (`phase-br-edgestyle-smooth-1.tar.gz`, sha256 `20bfd1e9…b94d8`) yet
failed TWICE on the machine — not a code bug, a DELIVERY bug, and instructive because it is the same
failure-class one step further upstream than the commit-rigor lesson (Rev X §4):
- **A stale/wrong artifact held the canonical filename.** `~/Downloads/phase-br-edgestyle-smooth-1.tar.gz` was
  an OLDER buggy cut (sha `431cc3db…`, the version whose test-edit injected duplicate imports). The re-download
  didn't overwrite it (the browser saved the new copy under a deduped name), so `tar xzf …tar.gz` kept
  extracting the buggy bytes. `shasum` is what exposed it (`431cc3db` ≠ `20bfd1e9`).
- **The installer's idempotency guard MASKED a polluted state.** The worktree's geometry already had `EdgeStyle`
  (from a prior apply), so the installer hit `grep -q "export type EdgeStyle" → no-op` and reported "already
  applied" — while the TEST file still carried the old buggy installer's duplicate imports (`splitSeed`,
  `BR_SEED_BASE`, `normalizeBubbleText` ×2). Result: `tsc` failed (6× TS2300) while vitest passed 20/20 (it
  strips types and runs) and the installer claimed success. A green check on ONE file's marker masked a broken
  sibling file — the all-layers-green trap, now inside the installer's own idempotency.

**Structural fixes (both applied this session):**
- **(a) A SHA gate as a hard pre-condition before extract/apply.** The recovery block computed `shasum` and ran
  the destructive steps ONLY inside `if [ "$GOT" = "$WANT" ]`. Applying the wrong bytes is now impossible by
  construction, not "remember to re-download" — the structural-over-behavioral move applied to delivery. **FX
  folds this into every future cut's apply block.**
- **(b) The recovery for ANY partial/polluted state is: reset the cut's files to the clean committed base, then
  fresh-apply the verified artifact** — never trust a half-applied cut. `git checkout -- <the 3 BR files>` +
  scrub stale `.sa-bak-*` + de-log, then apply from the SHA-verified tarball. This re-derives the cut
  deterministically and tsc-clean.
- **Banked for future installers:** idempotency must verify the cut's FULL end-state (all files), or be safely
  re-applying/repairing — a single-marker no-op can certify a broken state. And `tsc` must run before the gated
  commit: the gate checks branch + staged-set, NOT type-correctness, so it would happily commit type-broken
  code (it did not here only because we ran tsc first).

## 4. (V-b) — the tail-join, rebuilt on the clean smooth foundation (recon-first)

Body before tail, foundation before variants (master's Rev V ordering): (V-a) gives a body that's already good,
so when the tail joins it the join is judged on its OWN merits — dissolving the (A) confound (a lumpy body AND a
pinched tail simultaneously, so neither could be judged). The (A) **architecture** — one-source-used-twice: the
tail becomes part of the spline `d`, no separate svg, no seam-cover — is RIGHT and returns. But (A) was built
against the OLD generator (independent jitter; jittered ring points as handles). (V-a) REPLACED that internals
with `buildAnchors` (harmonics) → `anchorsToControlPoints` (Catmull → `[A0,c1,c2,A1,…,A_K]`, length 3k+1). So
the detour must be **re-expressed on the new anchor/Catmull control-point structure** — this is why master
sequenced the tail AFTER the foundation.

**Ruled forks (Rev U, carried, restated against the new foundation):**
- **FORK 1 — down-tail-first.** Side/up tails are named follow-ons reusing a proven construction. The 1600-case
  sweep's "off-center both-axes extremes" is WITHIN the down direction: tail-attach-x across its full clamped
  range `[CORNER_INSET, w−TAIL_W−CORNER_INSET]` × the box-height range, corner-adjacent extremes (where the
  bottom edge curves up and the seam most wants to open) included.
- **FORK 2 — the CLAMPED tail-attach x enters the seed.** The detour makes `d` depend on the attach-x, so
  §0.1 requires it in the seed: `(normalizeBubbleText(text), maxWidthPx, edgeStyle, clampedTailAttachX)`. Seed
  the CLAMPED value (what the geometry consumes), not raw `tailAnchorX`. Sibling golden: "same text/maxWidth/
  edgeStyle, different clamped attach-x → different `d`."
- **FORK 3 — organic-only, rect byte-identical by construction.** The detour replaces the seam-cover + separate
  tail svg FOR THE ORGANIC body only; the rounded-rect keeps its committed CSS tail (works on a straight edge),
  via a LITERAL branch executing committed code (byte-identity because it IS the same code).

**The structural test (master Rev S §5 / Rev U §3, load-bearing acceptance):** ONE place emits the two
bottom-edge tail endpoints `(xL, yEdge)` and `(xR, yEdge)`; BOTH the body-edge-resume and the tail-spring read
those same variables. Two computations reconciled to coincide = continuity-by-alignment wearing (A)'s clothes —
refactor to a single emission before it counts. **Proof it worked:** the committed −3px seam (the
two-independent-computations failure the height gate caught) becomes UNMEASURABLE, because there is no second
computation to be 3px off from.

**Invariants (carried):** inject the detour AFTER the enclosure-repair loop (the tail extends downward OUTSIDE
the box — not a corner, so the `inPoly` corner test is unaffected and it isn't scaled by the 1.06 expansion);
preserve `3k+1` (the detour adds a KNOWN point count, VERIFIED at construction so a count violation is caught
there, not in the sweep).

**NEW design point the Catmull foundation forces (the recon must resolve):** the tail TIP must be a POINT
(sharp), but `anchorsToControlPoints` makes everything C1-smooth — so the tail cannot be expressed as extra
Catmull anchors (they'd round the tip into a bump). The tail segment's control points must be emitted DIRECTLY
as raw cubic handles (near-straight sides, a collapsed/near-zero-handle tip) spliced into the control array,
bypassing the Catmull computation for that interval while keeping the body's Catmull handles on either side.
Getting the splice to preserve `3k+1` and meet the body edge as ONE source is the heart of (V-b).

**RECON-FIRST (next action, the established pattern — Rev T recon → Rev U build):** read the committed tail
rendering in `SpeechBubble.tsx` (the tail `<svg>`, the two-polygon tail, the seam-cover, `bottom: −TAIL_H+SEAM`
positioning) + the constants (`TAIL_H`, `TAIL_W`, `SEAM`, `CORNER_INSET`, the `tailAnchorX` clamp) + the
post-(V-a) `organicBubbleBody.tsx` viewBox/box coordinate space (so the bottom-edge `yEdge` and the
attach interval `[xL,xR]` are in known path coordinates). Then design the detour + ship the cut via a
SHA-verified, branch-gated installer, render-verify (the tail joins as ONE contour, no −3px seam, on a body
still smooth), and gated-commit. No build before the recon — measure, don't reconstruct.

## 5. BUILD ORDER — current
✅ (V-0) shadow fix [`c6523971`] → ✅ **(V-a) edgeStyle smooth body [`f5397b8b`, render-verified]** →
**(V-b) tail-join rebuilt on the foundation [RECON-NEXT]** → (V-c) spiky-shout (sharp alternating radial
spikes, Dredd "YAAAH!"/"WUMP!") + tailless option → (V-d) variable-length tail → (V-e) cloud-thought (rounded
outward bumps) + stacked-oval tail. Then the deferred 1600-case continuity sweep on the finalized tail.
Enclosure sweep PER edge-style (spiky is the enclosure-RISK geometry — inward spikes). type→shape map:
speech=committed-rect (byte-identical), shout=spiky-spline (tail optional), thought=cloud.

---

**For master, in one line:** (V-a) the edgeStyle smooth-body foundation is DONE — committed `f5397b8b` (exactly
3 BR files through the branch-gated installer, gate proven fail-closed this session), tsc-clean, 20/20 tests,
and RENDER-VERIFIED on all three ON fixtures (confident continuous hand-drawn waviness; the lumpiness "like a
small child drew it" GONE; the committed CSS tail on the wavy edge is untouched and is (V-b)'s job); a
fresh-session independent re-verification confirmed 3k+1/closure/determinism/enclosure-1000-of-1000/amp-0.099
by FX's own measurement and surfaced-then-resolved a k-dependent aliasing nuance (the proxy went amber on the
small boxes, the render ruled it clean — the Catmull handles carry it; a freq-gate-to-k refinement is held in
reserve, not applied); the delivery-step incident is banked with its structural fix (a stale/wrong tarball held
the canonical filename and the installer's single-marker idempotency masked a polluted test — fixed by a hard
SHA gate before extract/apply and by always resetting-to-clean-base before re-applying a verified artifact); and
(V-b) the tail-join is teed up recon-first — the (A) one-source-used-twice architecture returns but must be
re-expressed on the new Catmull control-point structure (the tail tip needs raw direct handles spliced in, not
Catmull anchors, to stay a sharp point while preserving 3k+1), the Rev U forks carried (down-first, clamped
attach-x in the seed, organic-only), the proof being the −3px seam made unmeasurable.
