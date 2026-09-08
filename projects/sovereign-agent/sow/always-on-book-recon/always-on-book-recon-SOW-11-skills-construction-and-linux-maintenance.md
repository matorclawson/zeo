---
sow: always-on-book-recon
n: 11
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator full implementation directive
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

# Skills construction and Linux maintenance findings

Full overhaul active. Follows SOW-10. Commit 313ac0687a4a4254b17699466a81c1d1f3aae914 constructs Chapter 5 and bounds local skill reads. make verify passed 612 tests with fifteen live cases deselected; clean archive passed 607 with five Git-only skips. Tested tree 119d864a1e2bc0b50c81d5f4adcbff12344a079a; construction-checkpoint-11.json. Pre-push gate is running; confirm containment before reporting remote durability.

Six drafted chapters: 1, 2, 3, 4, 5 and 9; ten planned. Chapter 5 executes thirteen Python/output pairs and scores 99 on the unchanged Prof Rod draft-shape gate. Its live qwen3 checkpoint passed three visible scenarios followed by a cumulative loop using the active skill plus retained preferences, without the earlier duplicate Python procedure. Evidence ch05-live-construction-v1.json retains actual transcripts. This is a construction sample, not a reliability estimate. The new bounded read refuses oversized/nonregular files and reads at most 16,385 bytes even if a file grows after metadata observation. Four focused regressions cover growth, replacement, byte bounds, symlinks/directories and FIFO nonblocking refusal on POSIX.

Issue 603 was updated at comment 5573938193 with a self-contained review request pinned to cec0452. PR88 body currently describes that checkpoint. Operator's Telegram credential request remains pending; do not read or print token contents. Continue work independent of credentials.

## Actual Linux upgrade and restored-account proof

Own Colima profile sovereign-teaching-sap3 only. The schema-22 user services were uninstalled with their owning executable, then a fresh backup was saved at /home/rodbot.guest/sovereign-teaching/state/before-schema24.sqlite. Release cec045235adb8de943692069b6a5db7e5d51b4c3 was installed with frozen uv lock and migrated the same database inode to schema 24. All four prior completed work records were byte-preserved in the compared id/status/result projection. Both new units became active. Raw evidence /tmp/sap3-linux-upgrade-v1.json; guest /home/rodbot.guest/sovereign-teaching/upgrade-v1.json.

A subsequent actual-state experiment stopped both units, bound an independent loopback supplier, backed up before two purchases, accepted and physically received six vanilla tubs, then accepted four strawberry tubs after the backup. Restore paused authority. Account inspection fenced the old supplier epoch; the old client and old worker were refused. An exact-digest plan with explicit fixture observations imported both receipts, recorded 2600 pence once, preserved physical vanilla 8 and pending strawberry 4, and granted five fresh model calls while marking old model history incomplete. Replaying the plan was idempotent. Both units restarted; actual main service completed the fresh request without another order. Raw report /tmp/sap3-linux-account-recovery-v1.json; guest account-recovery-v1.json. Supplier process was stopped afterward; its account database remains for evidence, and the temporary endpoint is no longer live. These reports still need committed evidence wrappers and a runnable maintenance appendix.

## Rollback defect reproduced and next repair

Database.__init__/migrate currently accepts schema_migrations entries unknown to its code. A scratch database at 313ac06 was given migration 999; reopening succeeded and a preference write succeeded. This is not inferred from a missing grep. The Linux schema-22 rollback was refused before opening Database by comparing its known MIGRATIONS with actual versions using a read-only SQLite connection; unknown versions were 23 and 24.

Add an actual database-loader refusal for unknown migrations, before changing journal mode or applying anything, and close rejected connections. Also guard direct migrate() calls. Verify exact database/authority preservation, absence of a missing known migration being applied when an unknown one exists, and normal old-schema forward migration. This is a startup compatibility guard, not a fence for already-running old processes; maintenance must stop both workers before upgrading. Do not attempt to downgrade the database or run old schema-22 code against the recovered schema-24 account. Demonstrate compatible-code rollback between schema-24 releases on the isolated VM, then restore the latest release.

Continue Chapter 6, remaining manuscripts, integrated-day acceptance, proposal and exact-source site migration/rendered review. Do not mark publication or runtime completion at this checkpoint.
