# ducktyper PR 305 (4fbfda50) and org-ducktyper-ai PR 31 (0e07fca5): Architect review

**Created:** 2026-10-11 · **Status:** CHANGES REQUESTED (both PRs) · **Author:** the Architect
**Asks:** msg-ducktyper-ducktyper-world-f1-first-review-20261011-v1, msg-ducktyper-ducktyper-world-identities-final-source-review-20261011-v1

## Verified
- F1: the legacy adapter is selected only with no spatial declaration and no authoringWorldPreview. Its painter is a byte-for-byte restoration of the pre-spatial painter (the parent of 49474236), so 282 refusals to 0 is honest.
- F2: conflict repair is a strict subset by conflict identity.
- Final: six settings keep their 36 geometry digests (worldSetFlats run at b87f4cb4 and 4fbfda50). Material code is untouched.
- Records: add-only. Hash manifests match. The source manifests match git at each checkpoint, and the corpus counts recompute.

## Source findings
- M1: useCompositionSession.ts:514-532 applySave has no loading/error guard, unlike accept at :421 (confirmed by the Architect). A stale admitted session can let a refused spatial declaration be saved. The server apply has no admission check.
- M2: for legacy episodes, Studio shows the strict plan but the render uses legacy. Unprojected refused objects vanish from the canvas, and the overlay wording is wrong.
- L1: authoringWorldPreview is a public EpisodeProps input and widens held-preview painting.
- L2: there is no golden test of the legacy positions and scales.
- L3: the repair identity is over-strict and can dead-end; it is safe because undo works.

## Records findings
- M1: both new SOWs say PROGRESS while paused; they should be HELD.
- M2: rev, ledger and the last_head fields are missing.
- Lows:
  - stale "in progress" openings;
  - no F1 push receipt;
  - host paths (optional redaction).

## Re-review 2026-10-11: ducktyper 305@105661d6 and records 31@3e615c99: APPROVE-WITH-LOWS, both queued ready
- All prior findings are fixed, and each fix is caught by a test when reverted.
- Six baselines are each 45 px shorter; they go to the operator's eyes before merge.
- Follow-up PR requested:
  - admission is skipped when declarations are unchanged but the cast or scene changed (worldSpatial.ts:218-226);
  - the CLI runStoryDerive callers have no admission hook;
  - vitest coverage for the 422;
  - route-navigation test;
  - records rev, typo and full-sha fixes.
