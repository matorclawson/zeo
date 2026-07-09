# DOCS-SORT · SOW-04 · SESSION CHECKPOINT (parked behind merge window) · Rev1
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** PARKED — half-executed, lossless, awaiting Master's merge window (§13)

## WHERE WE ARE (a fresh Claude resumes from here)
Classification COMPLETE + RULED: 23 STAY · 9 MOVE · 0 open rulings.
Move state: ADD-HALF DONE, REMOVE-HALF HELD. Every one of the 9 movers exists in BOTH repos — committed in sows, still live in platform. **Zero files in neither. This is the safe halfway point by design.**

## DONE (committed, durable in sows)
- f990395 — 9 movers added to sows (provenance MOVED-FROM + last-code-commit hash + §13 dated headers; confirm-present verified body=IDENTICAL for all 9). STALE-tagged: WP-00-CENSUS, DF-00-census (retired arxiv branch).
- f26f293 — SOW-03-Rev2: phase-wp/README.md RESOLVED = STAY WHOLE (Master's (c) retracted; 3 live invariants §1/§4/§9).
- 22d0ee3 / 5982292 / 433b0ec / f07c71a — SOW-03-Rev1 escalation / SOW-02-Rev2 / Rev1 / SOW-01 VOIDED tombstone.

## NOT DONE (resumes at Master's window: after D1 certifies, before D2-B rebases)
Platform-side, ONE docs-only commit, tested script, dest-confirmed-before-delete:
1. re-confirm all 9 blobs present in sows @ f990395 — abort if any missing (confirm at EXECUTION time, not just add-time).
2. git rm the 9 explicit docs/ paths.
3. repair 3 comment paths (anchored, count-checked, comment-text only, ZERO behavior): sceneEngine.ts:793 + sceneSpec.ts:22 -> worldprops/WP-00-CENSUS.md; facing.ts:12 -> "directional facing/DF-00-census.md".
4. wc -l before/after on the 3 code files (truncation guard). Commit.

## THEN SOW-05 CLOSEOUT (after removals land)
docs/README.md arbiter rule (the one rule where the next stream reads it); sows .gitignore (.DS_Store, ._*, Thumbs.db) + untrack 3 .DS_Store; AmendmentA "no audio/voice dir" structure note; both-desktops sync; final DoD check.

## RECORDED, NOT ACTED (circle of control — for their owners)
- WP owner: sceneSpec.ts/sceneEngine.ts comments should target README §9 (the live SceneSpec contract), not the WP-00-CENSUS fossil. DOCS-SORT repairs only the moving-file paths.
- Out of docs-sort scope: umbrella sovereignagents/docs/ and arch-sep-recon-*.log x3 — flagged for whoever owns the umbrella.

## THE 9 MOVERS (from docs/ -> sow/)
SOW-Rev20-AmendmentA-audio-pipeline.md, SOW-Rev20-AmendmentB-t5-acceptance.md, 0001-sow-revision-6-delta.md -> master/ · T5-COMPLETE.md -> T-5/ · phase-a-status-2026-05-23.md, V1_COMPARISON.md -> platform/ · DF-00-census.md -> "directional facing/" · 915-seed-selection.md, WP-00-CENSUS.md -> worldprops/

uid: DS-04-CHECKPOINT-PARKED-Rev1
