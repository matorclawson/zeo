# DOCS-SORT · SOW-03 · README-SEAM — RESOLVED (STAY WHOLE) · Rev2
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** RESOLVED — phase-wp/README.md = STAY (§13)
**Supersedes:** SOW-03-Rev1 (escalation, BLOCKED). Rev2 records Master's re-ruling.

## RE-RULING (Master, 2026-07-09)
ASK1 ruling (c) SPLIT is RETRACTED — it was made on a 30-line sniff; the full 184-line read showed >=3 live invariants (§1 draw-neutrality, §4 seeds-are-ids, §9 SceneSpec adapter contract) + 2 borderline-lean-stay (§2, §3). A reduce-to-only-§1 would have moved §4 and §9 out of docs/ — the exact binding-constraint violation (never move a live invariant out of the code reader's reach).
VERDICT: phase-wp/README.md = **STAY WHOLE, code-truth.** Untouched. Joins the STAY bucket.
RETRACTED with it: the "pending extraction to docs/decisions/" header note (nothing extracts) and the separate ADR micro-item (the file already homes its own invariants). valid_to on (c): 2026-07-09, superseded by STAY (§13 temporal-validity).

## TABLE UPDATE
- STAY: 22 -> 23 (adds phase-wp/README.md, code-truth, 3 invariants).
- MOVE: 9 (unchanged; README was never among them — it was the separate ASK1 ruling).
- OPEN RULINGS: 0.

## BUCKET-1 SHARPENED (WP owner's item, NOT docs-sort)
sceneEngine.ts:793 / sceneSpec.ts:22 comment refs to WP-00-CENSUS point at a fossil; the real SceneSpec contract is THIS README's §9. DOCS-SORT repairs the moving-file PATHS only (census files still move); "retarget the comments to §9 or nothing" is the WP owner's fix (circle of control).

## SIMPLIFICATION
README STAY removes the mid-decision dangling worry: all 9 movers remove together in the merge window; no census-file special-casing.

## STATE
Add-half committed f990395 (9 movers in sows, provenance + §13, confirm-present IDENTICAL). Platform removals HELD for Master's merge window (after D1 certifies, before D2-B). README untouched, now STAY.

uid: DS-03-README-STAY-Rev2
