# PH1 UPDATE 006 — B1 diagnosed: stale-denominator fit (hypothesis c, sharp form); fix shape for ruling

Stream: PH1. Prior docs: UPDATE-001..005 (this directory).
Branch: `feat/ph1-platform-hardening`, tip `1dd24d64` (Part A seam; certified,
double-green zero-variance). Tree dirty ONLY with the B1 evidence apparatus
(uncommitted overwide harness case + registry entry). Equation.tsx at
committed bytes (instrumentation applied and reverted in block 026).
Filed: 2026-07-07, after blocks 024-026.

## 1. Experiment (block 025) + discriminator (block 026)
Overwide single-line display equation, fontSize 42, maxWidth 700, rendered in
the notation harness (1080x1080@30): still + mp4, frames 0/30 extracted.
Result: still ≡ frame0 ≡ frame30, equation painted at ~837px against the
700px band. (a) paint race DEAD — nothing heals by frame 30.
Discriminator (temporary logging inside the fit effect, 8 render workers,
identical numbers in every worker):
  at effect time:  fontsStatus="loading", .katex scrollWidth=1682,
                   .katex-display scrollWidth=1682 (same), matched=true
  scale applied:   700/1682 = 0.416 (transform real and painted)
  post fonts.ready: true natural=2013; painted rect 836.83 = 2013 x 0.416
(b) wrong-element DEAD: .katex was correct; all width sources agreed.

## 2. Verdict — hypothesis (c), sharper than hypothesized
The fit ENGAGES but with a STALE DENOMINATOR: it measures fallback-font
metrics before KaTeX's webfonts settle (fonts "loading" at mount in 100% of
workers), applies scale = maxWidth/fallbackNatural, and the deps array
[html, maxWidth] freezes it — when fonts settle and true natural is ~20%
wider (2013 vs 1682), the effect never re-runs. Output exceeds the band by
exactly trueNatural/fallbackNatural = 1.197. Insidious property: glyphs look
perfect (fonts DID settle before paint), the transform is visibly applied,
and the result is silently 19.7% over-band. CORRECTION ON THE RECORD: PH1's
image-only read was "fit never engaged" — wrong; the discriminator's bytes
show engaged-with-stale-input. The 835px visual width IS the scaled width.

## 3. Proposed fix shape (ruling requested before commit, per SOW Part B)
Font-settle-gated, render-blocking measurement in the existing fit effect:
  - if document.fonts.status === "loaded": measure + apply immediately
    (current behavior, now correct because the precondition holds);
  - else: handle = delayRender("Equation fit: awaiting fonts");
    document.fonts.ready.then(() => { measure .katex scrollWidth; apply
    scale; continueRender(handle); }).
Properties: Remotion captures NO frame until the settled measurement is
applied — still and mp4 correct by construction (the SOW's ruled
deterministic-pre-paint direction, generalized to the (c) mechanism it also
cures). One effect changed; no API change; no new package (remotion already
a dependency); cleanup path clears the handle on unmount. Verification plan:
re-render the overwide case, expect painted rect <= 700 (exact number
reported); re-run the three-artifact comparison; full standard per commit.

## 4. Sequencing after ruling
B1 fix commit (Equation.tsx only) → B2 canary commit (the block-025 overwide
case + registry entry, promoted from evidence apparatus to committed
regression gate, header comment rewritten accordingly) → B3 TheoremBox
width-proportional typography (seam already confirmed: hardcoded 15/13 with
an existing width prop) with its own recon-then-fix. Render-verify per the
SOW at each visual change.

## 5. Ledger notes
- The harness root's own comment documents the fallback-font hazard for
  GLYPHS; B1 shows the same hazard corrupts MEASUREMENT even when glyphs
  end up correct — worth a line in the notation README when B1 lands.
- Wart list otherwise unchanged (materializer churn; vitest 2.x/3.x
  per-workspace drift; tokens.dead/; stale theorem-box header).
