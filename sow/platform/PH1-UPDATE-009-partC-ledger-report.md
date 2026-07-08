# PH1 UPDATE 009 — PART C COMPLETE: ledger report (final merge trigger)

Stream: PH1. Prior docs: UPDATE-001..008 (this directory).
Branch: `feat/ph1-platform-hardening`, base `377add36` (Part B seam).
Filed: 2026-07-07, after blocks 035-038. This is the Part C ledger report
and, with it, the close of PH1's chartered scope (Parts A, B, C).

## 1. THE LEDGER (commits atop 377add36)
  c516ca70  C1: link-fonts also links hud Inter Regular/Bold from the vault
  8f2c0a88  C2: fonts centralized to the media vault —
            manifest + doctor pin integrity
Tree clean; lint:ci + typecheck + full workspace tests green at each
commit; doctor's new manifest check green live (71 faces).

## 2. What Part C did
C1 (E1's handoff, discharged): link-fonts extended with per-file hud Inter
links from the vault; the Inter-404 wart retired with a render-log proof
(zero font failures). C2 then retired C1's per-file scaffold itself: with
all 76 tracked binaries removed (69 hud SourceSerif4/SpaceGrotesk + 7
image installer-copies), BOTH consumer dirs became dir-level vault
symlinks — the packages/assets pattern, now uniform across all three font
consumers.

Non-negotiables, executed in order and logged: hash triangulation showed
every duplicated copy byte-identical (the SC-2 'self-contained' duplication
never drifted — consolidation provably safe); every tracked font verified
hash-identical in the vault BEFORE git rm; fonts.manifest (71 faces,
sha256) landed in the SAME commit as the removals; make doctor fails loud
on missing/drifted vault copies with the restore instruction.

Render verdict matrix (all four legs, through the new plumbing):
- Space Grotesk: 05-27 still's TheoremBox display headers (fonts.display
  per brand/src/fonts.ts) — satisfies the 'BrandFont still' leg.
- SourceSerif: 05-27 serif chrome + the Resvg probe.
- Inter: tweet-card still (Remotion) + the Resvg probe.
- Resvg re-proof per Master's ruling: probe used the PRODUCTION path
  constants with loadSystemFonts:false — correct serif + bold-sans glyphs
  were only possible if Resvg followed the symlinks. PNG on file.

Hardening found by failure: git rm prunes empty parents (fonts was
packages/image/assets/'s only tracked content), so link-fonts gained
mkdir -p — without it every fresh clone would fail to link.

## 3. Coordination fence: held
Part C touched root Makefile, .gitignore, fonts.manifest, and created
gitignored symlinks under hud-sm-shorts/public/ and image/assets/. Nothing
under hud-sm-shorts/src/ was modified (SEAM's endgame lane) — reads only.

## 4. Wart retirements + remaining ledger
RETIRED: Inter-404 (C1); SC-2/SC-8 font duplication (C2); repo carries
~20MB less binary weight. REMAINING (chartered-queue, not PH1's):
materializer formatting churn (verdict-repair-class per Master, queued
behind the ratchet); vitest 2.x/3.x per-workspace drift; tokens.dead/;
stale package-move headers; remotion-still frame-0 vs spring-entry
verification gotcha (README one-liner candidate); office-hours suite
remains skipped (TICKET-OH-REDO) — its SourceSerif references are
family-name strings, unaffected by the consolidation, and the vault
serves its redo whenever chartered.

## 5. Certification handoff (final for this stream)
Same procedure, third time: operator rebases onto current feat/54-arxiv
from the PH1 worktree, gates the rebased tree, Master's --no-ff merge
(seam from this ledger), platform verify-full FULLY GREEN, TWICE.
Prediction, now 2-for-2: zero variance between the runs.

## 6. Stream closure
With C certified, PH1's charter is complete: Part A — four baseline reds
retired with mechanisms (zero logic bugs), the dc2ce497 lore superseded by
the rule that red blocks; Part B — the stale-denominator KaTeX fit fixed
under three ruling conditions, canary committed under the probe rule,
TheoremBox width-proportional; Part C — fonts centralized under the
manifest-before-removal discipline. Fourteen substantive commits, eleven
filed documents, every fix verified by instrument or render before commit,
no pushes from the stream. The worktree is the operator's to retire after
the merge, per the E2 precedent.

## Rebase note (post-filing)
Rebased onto feat/54-arxiv tip fa7b410b (SB unified-bubble merged in during Part C). Clean; full standard green on the rebased tree. C1/C2 SHAs rewritten by the rebase: C1 c516ca70, C2 8f2c0a88. Lanes were disjoint (SB: bubble primitive; PH1: fonts/notation).
