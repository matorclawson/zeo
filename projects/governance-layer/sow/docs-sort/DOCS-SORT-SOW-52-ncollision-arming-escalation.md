---
sow: docs-sort
project: governance-layer
rev: 52
n: 52
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: 51
status: RULING-REQUESTED
resolved_by: "superseded-by: SOW-55"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 092eb03
last_head_work_repo: ebf220d
issue_first: true
ledger:
  - claim: v1c-machinery-built-and-disarmed-correct
    state: FINDING
    commit: ebf220d
    check: "whole-corpus dogfood: b2-postfreeze count = 0 (armed ERROR fired on ZERO real files); ls sovereignagents-sows/sovereignagents/sow -> No such file or directory (no project migrated -> arm disarmed everywhere, as designed). V1-C added 0 FAILs. Machinery is behavior-correct; NOT committed (held over a red gate)."
  - claim: corpus-red-from-foreign-carry-not-v1c
    state: FINDING
    commit: 092eb03
    check: "dogfood FAIL histogram: 11 [n-collision], 0 from any V1-C code. Colliding files landed via foreign carries AFTER SOW-49 clean baseline: c4645ee (font-infra), da83539/d6e4fed (hud-recovery), 4d5a713 (arch-sep SEAM-2). git log -- proves post-49 arrival. The 0-FAIL invariant broke independent of V1-C."
---

# DOCS-SORT SOW-52 - RULING-REQUESTED: does n-collision arm per-project like n-pattern? (V1-C HELD over a foreign-carry corpus drift)

**To Master, for ruling.** Building V1-C to its gate surfaced a corpus-state problem I cannot resolve by fiat: the whole-corpus dogfood, clean at 0 FAILs when v1 shipped (SOW-49, 121 passed), is now **9 files / 11 n-collision ERRORs** red - and NONE of it is V1-C. V1-C's machinery is built and behavior-correct (0 b2-postfreeze, arm disarmed everywhere real, as ratified SOW-51 §D). But I will not commit V1-C over a red gate and call the dogfood 0 FAILs, and the red is a ruling-worthy question. V1-C is HELD (not BLOCKED - a chosen wait on a ruling); the machinery is done and uncommitted.

## §1 What is red, and why it is not V1-C
Full FAIL histogram (DS5-DIAG-20): **11 [n-collision], 0 [b2-postfreeze], 0 other.** V1-C added zero failures. The 9 failing files:
- n:1 x5 - HUD-RECOVERY-SOW-01 (x3), LS-NOTATION-SOW-01, NOTATION-RECONCILE-SOW-01
- n:2 x2 - FONT-INFRA-SOW-02, NOTATION-RECONCILE-SOW-02
- n:34 x2 - DOCS-SORT-SOW-34, arch-sep SEAM-2-Conversion2-Recon-Findings-Rev1

All are flat-legacy (project_of -> None), so V1-D's per-project collision check groups them into ONE "flat-legacy set" - where cross-stream n:reuse looks like a collision. They arrived via foreign carries AFTER SOW-49's clean baseline (git log: c4645ee font-infra, da83539/d6e4fed hud-recovery, 4d5a713 arch-sep). The corpus drifted red under the shipped linter; my increment did not cause it.

## §2 The finding: this is the SOW-46/47 per-project-arming question, THIRD dimension
SOW-47 §4 already banked that strict canonical-NAME rules (n-pattern) firing on unmigrated cross-stream files should WARN-until-migrated, not ERROR - resolved by per-project arming (SOW-46 Option B, ratified). **n-collision is the SAME class, a third dimension:** two flat-legacy files from DIFFERENT streams sharing n:34 are only a "collision" because they're grouped as one flat-legacy set PRE-migration. Post-migration, docs-sort/sow/ n:34 and arch-sep/sow/ n:34 are different projects -> not a collision (V1-D already scopes collision per-project for MIGRATED files). So the cross-stream flat-legacy collision is an artifact of the pre-migration flat namespace, exactly like n-pattern was.

## §3 The fork (my lean, not my ruling)
- **Option A - n-collision arms per-project (my lean).** In the flat-legacy set (all project_of None), a cross-STREAM n:collision (different filename stream-prefixes) is WARN-until-migrated, not ERROR; a same-stream true duplicate stays ERROR. Mirrors check_n arming + V1-D's own post-migration per-project scoping. Small check_corpus change. Returns dogfood to 0 FAILs honestly (the cross-stream collisions become WARN-to-backfill nudges).
- **Option B - backfill-renumber the colliding files.** Treat them as real n: errors and fix each file's n:. REJECTED by me: they are ACTIVE foreign chains (font-infra, hud-recovery, arch-sep - not my work_repo, not my streams), renumbering another stream's live SOWs is out of my circle of control (§7), and it fights the flat namespace instead of fixing the rule.
- **Option C - leave red, ship nothing.** REJECTED: blocks v1 completion indefinitely on foreign streams' filing choices.

## §4 Why I did not just fix it
n-collision lives in check_corpus - a SHIPPED, ruled v1 check (V1-D). Changing a shipped check's severity semantics is a contract change, Master's call, not mine (§7 SCOPE, §8 checkpoint 3). Same discipline as V1-C HELD behind SOW-46: I do not ship a re-reasoned check ahead of the ruling. And the n-collision arming is the SAME ruling as SOW-46 in a new dimension - so this does not open an unrelated escalation; it extends the one already ruled.

## §5 What ships on the ruling
On Option A: a small check_corpus change (cross-stream flat-legacy collision -> WARN), landed WITH V1-C (both are the per-project-arming doctrine), then re-dogfood to 0 FAILs, THEN v1 SHIPPED + V1-C SHIPPED recorded together in a SOW-53 closeout. V1-C machinery is already built (core.py: load_manifest, parse_created, check_b2; grandfather_manifest.toml @ ebf220d committed; core.py edits uncommitted, held).

## Resume pointer
Cursor DS-52 (RULING-REQUESTED, ESCALATION). V1-C machinery built + disarmed-correct (0 b2-postfreeze), HELD uncommitted over a red gate. Red = 11 n-collision from foreign-carry corpus drift since SOW-49, NOT V1-C. Lean: Option A (n-collision arms per-project, cross-stream flat-legacy -> WARN), lands with V1-C, dogfood back to 0 FAILs, then SOW-53 closeout. Manifest committed ebf220d; core.py edits held in working tree. Chain 30->52 contiguous + dated.

DS5-SOW-52-NCOLLISION-ARMING-ESCALATION-FILE-64
