---
sow: docs-sort
project: governance-layer
rev: 55
n: 55
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 54
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: ffc1876
last_head_work_repo: d4b22c8
issue_first: true
ledger:
  - claim: v1c-b2-grandfather-manifest-shipped
    state: SHIPPED
    commit: sow-lint@d4b22c8
    check: "68 tests green; whole-corpus dogfood 0 FAILs; b2-postfreeze count = 0 (armed ERROR fires on zero real files - no project migrated, arm disarmed everywhere); manifest-as-data (grandfather_manifest.toml @ ebf220d) tomllib-loaded, freeze-date/area-map is a data edit not code. Behavior, not presence."
  - claim: ncollision-per-project-arming-shipped
    state: SHIPPED
    commit: sow-lint@d4b22c8
    check: "Master SOW-52 Option A landed + proven: cross-stream flat-legacy collision -> WARN (10 n-collision-premigration in live dogfood); unlinked same-stream dup -> ERROR. test_ncollision_arming both cases green. The 9-FAIL foreign-carry drift resolved by fixing the RULE, not the foreign files."
  - claim: revchain-refinement-optionb-shipped
    state: SHIPPED
    commit: sow-lint@d4b22c8
    check: "Master SOW-53 Option B landed + proven: collision keys on (stream/proj, n, rev). rev-chain a/c/d -> PASS (test_revchain_same_stream_same_n_passes); repeated-rev -> ERROR (test_real_duplicate...same_rev_errors); no-rev pair -> ERROR. HUD-RECOVERY n:1 chain passes in live dogfood -> the last 3 FAILs cleared honestly (schema-correct chain no longer misread)."
  - claim: sowlint-v1-COMPLETE
    state: SHIPPED
    commit: sow-lint@d4b22c8
    check: "v1 complete across all dimensions: V1-A project_of (64ec4d2), V1-B B1 checksum (28495de), V1-E F-A fix (aa9aeaa), V1-D per-project n (1fe4c8d), V1-F CLI-ordering (2d92287), n-pattern arming (d566781), V1-C B2 + collision-arming + rev-refinement (d4b22c8). Whole 9-area corpus: 108 passed 0 failed HONESTLY; 68 unit tests. Per-project-identity doctrine correct across shape+name+cross-stream-collision+rev-chain."
---

# DOCS-SORT SOW-55 - CLOSEOUT: sow-lint v1 COMPLETE (the last dormant piece landed; dogfood honestly green)

**Genre: CLOSEOUT-RECORD.** sow-lint v1 is complete. V1-C (the one dormant piece at handover) landed together with two Master-ruled refinements it surfaced, and the whole-corpus dogfood is honestly 0 FAILs - green because the rules are correct, not because anything was suppressed. Author: DOCS-SORT-5. Bound to sow-lint@d4b22c8.

## A. What shipped, and the doctrine it completes
The per-project-IDENTITY model is now correct across FOUR dimensions - strictness that only makes sense post-migration WARNs-until-migrated, then arms per-project:
- **Shape** (B2 grandfather-manifest, V1-C): a new flat file after the freeze, outside canonical shape, ERRORs only once its target project has migrated (disk `.is_dir()` arm signal, SOW-51 §D). Disarmed everywhere today (0 b2-postfreeze).
- **Name** (n-pattern, shipped d566781): pre-canonical filename WARNs until the project migrates.
- **Cross-stream collision** (SOW-52 Option A): two flat-legacy files from different streams sharing an n are a namespace artifact -> WARN (migration gives each its own n-space).
- **Rev-chain** (SOW-53 Option B): one identity's revisions correctly share n with distinct revs -> collision keys on (stream, n, rev), so a rev-chain does not collide; a repeated rev is a real duplicate -> ERROR.

All four are the SAME doctrine (per-project arming, migration-keyed) in different dimensions - landed as one coherent commit (d4b22c8) because separating them would be artificial.

## B. The arc (recon -> red -> diagnose -> escalate -> land, twice)
1. V1-C machinery built additively (manifest-as-data, created-date parse, check_b2 with disk-arm), scratchpad-verified against real corpus shapes before landing.
2. Wiring the check reddened the dogfood 9 FAILs - diagnosed content-addressed as NOT V1-C (0 b2-postfreeze) but foreign-carry n-collision drift since SOW-49 (font-infra/hud-recovery/arch-sep landed cross-stream n-reuse). Escalated (SOW-52) rather than ship over red or change a shipped check unilaterally -> Master ruled Option A.
3. Re-dogfood after Option A surfaced 3 residual FAILs - diagnosed as a rev-chain FALSE POSITIVE (HUD-RECOVERY n:1 a/c/d, a schema-correct supersedes-chain misread as a duplicate; check_corpus read n: not supersedes:). Escalated again (SOW-53) -> Master ruled Option B (key on rev - robust to hud-recovery's own intentional rev-b gap, where a chain-walk would have re-broken).
4. Landed all three (V1-C + Option A + Option B) together -> 68 tests, dogfood 0 FAILs honestly.

Two escalations of a shipped check I own, both rather than self-authorize - the rule-owner-is-least-checked line held twice.

## C. Discipline ledger (what the gates caught)
- The whole-corpus dogfood caught what 57, then 64, green unit tests could not (the n-pattern gap; the foreign-carry drift; the rev-chain false-positive). Second-instance-exposes, three times.
- Scratchpad-verify against real path/corpus shapes before landing caught the prefix-extraction subtlety (SEAM-2 has no -SOW- infix) and forced the per-prefix-within-n-group refinement out before code.
- Refused SHIPPED over every red gate, even foreign-caused red - a green claim over a red dogfood is the SEAM failure regardless of whose red.
- Both SOW-51 and SOW-52/53 commits got bundled into foreign trunk commits under generic messages; durable outcome correct (all tracked, content-addressed), deviation recorded not unwound (never rewrite shared history).

## D. Durability (honest state)
- **SOW chain** (51->55): committed on sows local main (ffc1876 head), rides the trunk carry to origin.
- **sow-lint v1 code: LOCAL-ONLY, 8 commits ahead of origin/main (e3e6abe).** The entire v1 arc 64ec4d2->d4b22c8 has never been pushed to sow-lint origin. This is a real durability gap (SOW-13 class) - **push is Master's call (S4); flagged here, not silently left.** A resuming Claude's first durability check: does sow-lint origin/main contain d4b22c8? Today it does NOT.

## E. Carry-forward (priority order)
1. **Diary build (SOW-54, RULED, was held-behind-v1 - NOW UNBLOCKED).** Per-project `<project>/learnings/`, schema A.2 (date/stream/sow-ref/kind/lesson/ground), cheap+optional, input-only, six seed entries + a 7th (local-over-graph-invariant, this session). Two-doors rule A.6 binding. Next-after-v1, before or alongside migration-design.
2. **Migration-design SOW.** Makes Option 1-via-3 executable: B3 chain-integrity (whole-task-chain-at-a-pause + tombstone), B1 mandatory-project bump, against a FRESHLY-REGENERATED B2 manifest (F-D: the SOW-43 snapshot is stale; regenerate from live corpus). Uses v1's B1 checksum per-move. **This is what ARMS the disarmed ERRORs** - as each project migrates, its B2/name/collision strictness arms per-project. DESIGN then scripted execution (never a pasted chain).
3. **arch-sep SEAM-2 legacy naming (SOW-53 §6).** n:34/rev:j, -RevN pre-Rev-11 scheme; cross-stream WARN vs docs-sort n:34 is correct now; the naming-scheme mismatch is a migration-design classification item, flagged-not-fixed (foreign chain).
4. **Push v1 to sow-lint origin** (Master's call) - close the durability gap in D.

## Resume pointer
Cursor DS-55 (SHIPPED / CLOSEOUT-RECORD). sow-lint v1 COMPLETE - V1-C + n-collision arming + rev-chain refinement landed (sow-lint@d4b22c8), 68 tests, whole-corpus dogfood 0 FAILs honestly. Per-project-identity doctrine correct across shape/name/collision/rev-chain. DURABILITY: v1 code is LOCAL-ONLY on sow-lint (8 ahead of origin e3e6abe) - push pending Master. NEXT (priority): (1) diary build (SOW-54 ruled, unblocked); (2) migration-design SOW (arms the disarmed ERRORs per-project); (3) arch-sep legacy-naming to migration-design; (4) push v1. Chain 30->55 contiguous + dated. v1 done; the linter is trustworthy; the migration is what uses it to move the corpus into canonical shape.

DS5-SOW-55-V1-CLOSEOUT-FILE-67
