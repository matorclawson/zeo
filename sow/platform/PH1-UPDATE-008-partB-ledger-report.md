# PH1 UPDATE 008 — PART B COMPLETE: ledger report (merge trigger)

Stream: PH1. Prior docs: UPDATE-001..007 (this directory).
Branch: `feat/ph1-platform-hardening`, base `1dd24d64` (Part A seam).
Filed: 2026-07-07, after blocks 032-034. This is the Part B ledger report,
per the same merge procedure as Part A.

## 1. THE LEDGER (commits atop 1dd24d64)
  3981aa1c  B1: gate Equation fit on per-face font settle, render-blocking
  42b620eb  B2: overwide-equation canary in the notation harness
  eaf9a8b0  B3: TheoremBox typography scales proportionally
            to box width
Tree clean; lint:ci + typecheck + full workspace tests green at each commit
and on the final tree.

## 2. What each retired
B1 — the SOW's "KaTeX scale-to-fit fails" red: diagnosed to hypothesis (c)
sharp form (stale-denominator fit: fallback metrics 1682 vs settled 2013,
painted 19.7% over-band with perfect glyphs, all frames, stills and
episodes alike — the SOW's "episode first-frame exposure" question closed
as worse-but-simpler). Fixed with the ruled font-settle-gated,
render-blocking measurement; the settle SIGNAL took three instrumented
rounds (fonts.ready resolves during loading; FontFaceSet.status means "no
loads pending" and 20 lazy-unloaded faces sail through it; the measurement
itself triggers the lazy fetches). All three ruling conditions held; the
trap is documented verbatim at the call site and in the harness README.
Verified: painted exactly 700 vs the 700 band (4/4 workers), still==frames,
real consumer pixel-fine with term states advancing.

B2 — the overwide canary committed under the probe rule (header states the
predicted render-visible failure). First Part B probe under the
Sparring-adopted standard.

B3 — TheoremBox width-proportional typography, no new props. REF_WIDTH=820
(the committed harness anchor); numeric-width consumers only (recon:
harness 820, ConceptOfTheDay 860/980); non-numeric widths keep scale 1.
Verified: BYTE-IDENTICAL pre/post stills at the anchor (frame 45), ~0.61
proportional at width 500, real consumer clean at 860.

## 3. Certification handoff
Same procedure as Part A: operator rebases onto the current feat/54-arxiv
tip from the PH1 worktree (expect trivial unless integration moved), gates
on the rebased tree, Master's --no-ff merge from the platform worktree
(seam message sourced from this ledger), platform verify-full fully green
twice.

## 4. Wart-ledger additions from Part B
- remotion still defaults to frame 0; spring-entry components
  (startFrame + entry animation) are opacity-0 there, so still-based
  verification silently produces blank artifacts. Cost one round twice
  (B3 verification, and nearly misread). Candidate one-liner for the
  harness README in a docs micro-pass: "still-verify spring-entry cases
  with --frame past the entry (>= startFrame + ~30)."
- The theorem-box harness case wires no maxWidth to its hosted Equation —
  at narrow widths the equation legitimately overflows the box (observed
  at the temporary width-500 render). Not a defect at the committed 820;
  worth a maxWidth={width - 56} mirroring ConceptOfTheDay's pattern if the
  case ever parameterizes width.
- Carried from earlier: Inter-Bold.ttf 404 in fresh worktrees (E1's
  symlink; retired by Part C's first commit); materializer formatting
  churn; vitest 2.x/3.x per-workspace drift; tokens.dead/; stale headers.

## 5. Next: Part C (fonts centralization), after certification
Opening commit is E1's handed-off link-fonts Makefile extension (Inter
Regular/Bold mirroring the JetBrains Mono pattern) — also retires the 404
caveat. Then the vault consolidation: fonts.manifest (sha256) + make doctor
hash check landing in the SAME commit as any git rm; vault copy verified
and hashed BEFORE anything is removed; render-verify one consumer per face.
Symlink-under-Remotion already proven by E1's certified card render.
