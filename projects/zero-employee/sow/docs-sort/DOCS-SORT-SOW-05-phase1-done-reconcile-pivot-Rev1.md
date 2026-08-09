# DOCS-SORT · SOW-05 · PHASE-1 DONE + SOW-RECONCILE PIVOT · Rev1
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** ACTIVE — Phase 1 verified-done; Phase 2 (audit) opening (§13)

## PHASE 1 — RELOCATION COMPLETE (verified, not just committed)
- Platform docs-removal commit: **f24095db** (D2-B rebases onto this). 12 files: 9 docs deleted + 3 comment-path repairs. 1181 deletions, 12 insertions.
- Verified in committed tree: 3 comments now target sovereignagents-sows/... homes (sceneEngine.ts, sceneSpec.ts, facing.ts); 9 sources gone; phase-wp/README.md STAYS (tracked, untouched); tree clean.
- Balanced move: every mover exists in sows (added f990395) and is removed from platform (f24095db). Zero in neither.
- **OPEN RULING (Master): leave f24095db vs amend.** Commit hook (lint-staged/Prettier) reformatted sceneEngine.ts (24-line) + sceneSpec.ts (9-line) diffs — VERIFIED COSMETIC (array element-order + values byte-identical; only wrapping/blank-lines). Rec: LEAVE (amend changes the SHA D2-B rebases onto = coordination hazard for a cosmetic blame-smudge). Banked finding: this repo's hook reformats staged files -> a "one-line" commit can absorb Prettier changes; docs/comment-only .ts commits should format-first or --no-verify with intent.

## PHASE 1 CLOSEOUT HYGIENE — DEFERRED (not lost; do after audit baseline or on nod)
- docs/README.md arbiter rule (the ONE rule where the next stream reads it).
- sows .gitignore (.DS_Store, ._*, Thumbs.db) + untrack 3 .DS_Store (root, next-tasks/, sow/).
- AmendmentA "no audio/voice dir" structure note.
- both-desktops sync note; final DoD check.

## PHASE 2 — SOW-RECONCILE (audit; charter read in full)
Principle held as gate on my OWN output: DONE is an instrument; a finding is claim -> falsifiable check -> actual result -> class, evidence shown (file:line/grep-count). A summary of claims is the failure, not the deliverable.
Taxonomy: CLEAN | OVERCLAIM | DANGLING | INCOMPLETE | STALE-BUT-LIVE | ORPHANED-CLAIM.
Baseline discipline: audit the SETTLED sows tree at a PINNED HEAD (captured in the inventory block). The 9 SOWs I just relocated are in-motion this session -> audited last / post-closeout. SEAM excluded (SEAM-2 owns it). Read-only; zero mutation except §13 STALE status-header hygiene.
NEXT BLOCK (read-only): SOW census -> per SOW: path, claimed status, has-stated-DoD? (no DoD = finding #1 unauditable), + blast-radius signal (does the master doc / a later SOW cite it?). Ranked inventory to Master BEFORE any check is spent.

uid: DS-05-RECONCILE-PIVOT-Rev1
