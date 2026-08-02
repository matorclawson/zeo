# DOCS-SORT · SOW-02 · CLASSIFICATION + MOVE-PREP SCAN · Rev2
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** AWAITING-MASTER-NOD-TO-EXECUTE (§13)
**Supersedes:** SOW-02-Rev1 (classification+plan) — Rev2 appends Master's rulings + the step-0 cross-ref scan result. Rev1 verdicts unchanged.

## MASTER RULINGS RECEIVED (2026-07-09)
- ASK1 phase-wp/README.md = (c) SPLIT. Binding: the draw-neutrality invariant NEVER leaves the code repo unhomed. DOCS-SORT moves the PROGRAM-NOTES to worldprops/, reduces README to ONLY the invariant + header note "pending extraction to docs/decisions/ — do not remove until ADR exists". DOCS-SORT does NOT author the ADR (Master charters separately). README read IN FULL before the cut (§4).
- ASK2 F1 = removals on platform main directly, ONE docs-only commit, NO worktree. platform git rm WAITS for Master's merge window (clear of D1->D2-B). sows-side ADDs may run ahead.
- ASK3 landings confirmed: AmendmentA->master/ (flag: no audio dir, record in SOW-03 as structure note, not a blocker); AmendmentB->master/ (belongs to master SOW-Rev chain; cross-ref to T-5 is a mention, not ownership).
- ASK4 procedure approved + addition: step-0 scan returns to Master BEFORE first move (this SOW).

## STEP-0 CROSS-REF SCAN (platform @ 86ceb474, read-only; 6 hits / 5 files)
BUCKET 1 — EXTERNAL, real repair surface (3 code-comment refs; break on move; MUST repair):
| code file:line | ref -> new home | fix |
|---|---|---|
| packages/core/src/sceneEngine.ts:793 | docs/phase-wp/WP-00-CENSUS.md -> worldprops/ | rewrite comment path |
| packages/core/src/sceneSpec.ts:22 | WP-00-CENSUS.md (bare) -> worldprops/ | rewrite comment path |
| packages/assets/src/characters/facing.ts:12 | docs/phase-df/DF-00-census.md -> directional facing/ | rewrite comment path |
All three are COMMENTS only (zero behavior). Two point at STALE arxiv-retired census files -> flag: live code annotated against fossils (code-truth smell, OUT of docs-sort scope; flagged not touched).

BUCKET 2 — INTERNAL, travels with file (2 refs in docs/sow/T5-COMPLETE.md -> AmendmentA/B by bare name): all 3 land together in master/ -> links stay valid, NO rewrite. Confirms ASK3 co-location.

BUCKET 3 — SELF/expected (phase-wp/README.md:53 -> WP-00-CENSUS.md): lives in the program-notes half; moves to worldprops/ beside WP-00-CENSUS.md -> valid. Invariant stub won't carry it.

VERDICT: repair surface = 3 mechanical comment-path edits in packages/. "Relocate + fix a couple links," not a reference-repair project. No import/runtime/config refs exist.

## EXECUTION ORDER (on Master's nod; platform step gated on merge window)
1. sows-side ADDs: 9 movers + README program-notes split, each with provenance (source path + platform last-commit hash + git-follow first/last dates) + §13 header (STALE-tag on DF-00-census, WP-00-CENSUS), confirm-present, commit to sows.
2. [MERGE WINDOW] platform-side, one docs-only commit: git rm the 9; reduce phase-wp/README.md to stubbed invariant; repair the 3 code comments (paths only). Confirm dest-present BEFORE each rm.
3. SOW-03: docs/README.md arbiter rule; sows .gitignore + 3 .DS_Store untrack; AmendmentA "no audio dir" structure note; sync.

## STILL-OPEN (Master owns)
- Nod to execute + merge-window timing for step 2.
- (recorded, not blocking) live code comments referencing arxiv-retired census files.

uid: DS-02-MOVEPREP-Rev2
