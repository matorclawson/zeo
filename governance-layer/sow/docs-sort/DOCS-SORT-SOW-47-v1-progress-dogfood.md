---
sow: docs-sort
project: governance-layer
rev: 47
n: 47
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 46
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 0aa9d70
last_head_work_repo: 2d92287
issue_first: true
ledger:
  - claim: v1-five-features-shipped-57-green
    state: SHIPPED
    commit: sow-lint@2d92287
    check: "uv run --group dev python -m pytest -q -> 57 passed rc 0. V1-A 64ec4d2 (project_of, 40) + V1-B 28495de (B1 checksum wired, 47) + V1-D 1fe4c8d (per-project n:, 55) + V1-E aa9aeaa (F-A fix, SOW-28 cleared, 50) + V1-F 2d92287 (CLI-ordering, 57). Additive: 31->57, no prior test regressed."
  - claim: sow-tree-dogfood-clean-behavioral
    state: SHIPPED
    commit: sow-lint@2d92287
    check: "uv run sow-lint on the real sow/ tree -> 83 passed, 0 FAILED, 279 skipped (DS4-DOGFOOD-47). SOW-28 spurious FAIL cleared (F-A). WARN histogram classifies the prior-silent 82%: 83 project-backfill + 39 n-missing + 17 schema-stale. Behavior on real files, not a green count."
  - claim: full-repo-dogfood-surfaced-npattern-grandfather-gap
    state: FINDING
    commit: sow-lint@2d92287
    check: "uv run sow-lint on all 9 areas -> 4 FAILs, ALL n-pattern, ALL in quackverse/track-a (DS4-SCOPE-GAP-49). NOT a v1 bug (check_n strict works as written) and NOT a real defect - a grandfather-coverage gap: Rev-11-era files (declare n:/schema_rev:12) using a pre-canonical filename scheme. Folds into the SOW-46 per-project arming ruling."
---

# DOCS-SORT SOW-47 - sow-lint v1 PROGRESS: five features shipped, one gap surfaced by the full-repo dogfood

**Genre: PROGRESS / DECISION-RECORD.** v1 five independent features (V1-A/B/D/E/F) are SHIPPED and durable in the sow-lint work_repo; the sow/ tree dogfoods clean. The full 9-area dogfood surfaced ONE finding - an n-pattern grandfather-coverage gap on 4 track-a files - which is the SAME per-project-arming question already open in SOW-46, so it folds there rather than opening a new escalation. V1-C remains HELD (SOW-46). Author: DOCS-SORT-4.

## §1 What shipped (durable, sow-lint work_repo, 31->57 tests)
- V1-A 64ec4d2 - project_of path-derivation (40 green).
- V1-B 28495de - B1 project: checksum, wired through lint_file+cli (47 green). The migration per-move safety check.
- V1-D 1fe4c8d - per-project n: scope: collision + gap scoped to project_of; same n in two projects is not a collision; gaps do not bleed; pre-migration all-None preserves prior behavior (55 green).
- V1-E aa9aeaa - F-A fix: n-revsuffix case-sensitive (capital-R chain-marker only). SOW-28 descriptive -rev11 no longer false-flags; 125 true suffixes preserved; SOW-28 dogfooded to PASS on the live file (50 green).
- V1-F 2d92287 - CLI-ordering unit test: governance block prints before corpus (57 green). Closes Fold-1 honest coverage gap (SOW-39).
All additive/anchored; no whole-file rewrite of core.py; the 31->57 progression proves no prior test regressed.

## §2 The dogfood (behavioral proof, and what it caught - DS4-DOGFOOD-47 / DS4-SCOPE-GAP-49)
Per SOW-44 §4, v1 real proof is the whole-corpus run, not a green count. Two layers:
- sow/ tree: CLEAN. 83 passed, 0 failed, 279 skipped. SOW-28 spurious FAIL is gone (F-A confirmed on the whole tree). The prior-silent 82% is now CLASSIFIED, not dropped: 83 project-backfill (B1 nudge), 39 n-missing (legacy), 17 schema-stale.
- full 9-area repo: 4 FAILs, all n-pattern, all quackverse/track-a. This is the finding.

## §3 The finding: an n-pattern grandfather-coverage gap (NOT a v1 bug, NOT a real defect)
The 4 files (SOW-TrackA-core-fs-completion-Rev18..21) declare n:/schema_rev:12 (Rev-11-era, so check_n applies STRICT), but their filenames use track-a pre-canonical scheme (SOW-TrackA-<slug>-RevN) - no <stream>-SOW-<n>- prefix, and a descriptive -RevN. So strict check_n fires n-pattern. This is correct-by-code but wrong-by-intent: these files fall between two rulings -
- the grandfather ruling (SOW-40) covered pre-Rev-11 files LACKING n: (WARN-to-backfill);
- these files HAVE n: (too new for that grandfather) but use a NON-canonical filename scheme (too old for strict) - the exact class as arch-sep grandfathered SEAM-2-*-Rev* naming.
They are an ACTIVE track-a chain (RULING-REQUESTED / PROGRESS / CLOSEOUT states, core-fs work), not abandoned - so ERRORing them mid-flight is premature.

## §4 Why this folds into SOW-46 (same arming question, one ruling resolves both)
SOW-46 asks: when does B2 freeze-ERROR arm - globally on the calendar, or per-project on migration-completion? This n-pattern gap is the SAME question in a second dimension: should canonical-SHAPE strictness (B2 freeze) AND canonical-NAME strictness (n-pattern) fire on a project that has not migrated yet? My lean is the same for both: NO - WARN-to-backfill until the project migrates, then arm the ERROR per-project. One Master ruling on per-project arming resolves both the B2-freeze timing (SOW-46) and the n-pattern strictness timing (this finding). So this does not open a new escalation; it is banked as a second instance of SOW-46 question.

Concrete lean for the n-pattern dimension: in a project that has NOT migrated to canonical shape (project_of -> None for its files), n-pattern should be WARN-to-backfill (nudge toward the canonical filename), not ERROR. The ERROR arms per-project when that project canonical <project>/sow/ exists. This mirrors V1-C two-layer plan (SOW-46 §3) and V1-B era-gating (WARN legacy, ERROR canonical). It is a small check_n change, HELD behind the same ruling.

## §5 What is NOT done / NOT decided here
- v1 is NOT declared fully SHIPPED - the full-repo dogfood is not clean (4 n-pattern FAILs), and I will not claim clean over an un-resolved ERROR. v1 FIVE features are shipped; the n-pattern-arming and V1-C B2-arming are HELD behind SOW-46.
- I did NOT rename the track-a files (not my work_repo; their chain is active - one-work_repo).
- I did NOT change check_n strictness yet (the arming model is Master ruling; building before the ruling risks rework - same discipline as V1-C HELD).

## §6 Resume pointer
Cursor DS-47 (PROGRESS). sow-lint HEAD 2d92287 (57 green). v1 five features durable; sow/ tree dogfoods clean. HELD behind SOW-46 per-project-arming ruling: V1-C (B2 freeze-arming) AND the n-pattern strictness-arming (this finding, §4). On the ruling: land V1-C two layers + the n-pattern WARN-until-migrated change, then re-dogfood the full repo to 0 FAILs, then v1 SHIPPED. Then the migration-design SOW (B3 chain-integrity; F-D live-manifest-regeneration; F-E relay-notes-are-not-SOWs) uses v1 B1 check per-move. Rev-13 amendment set still convergent across SOW-40/42. Chain 30->47 contiguous + dated.

DS4-SOW-47-V1-PROGRESS-DOGFOOD-FILE-50
