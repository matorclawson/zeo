---
sow: always-on-book-recon
n: 9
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

# Restored account recovery and next memory construction

The full overhaul remains active. This follows SOW-08. Commit e5306f0 adds migration 23 and restored-account recovery. Its pre-push gate is running; confirm origin containment. make verify passed 603 tests with fifteen live cases deselected; clean archived onboarding passed 598 with five Git-only skips. Tested tree 3ffa5d9b898242ea8291306f9e96d415aaa74e49. Core 48 modules / 9743 nonblank lines; installed 65 modules / 12742 lines. Receipt construction-checkpoint-9.json. PR88 remains draft.

## Recovery now has an executable boundary

The one loopback supplier account owns a durable UUID, monotonically increasing epoch and idempotent rotation records. New runtime configuration binds an empty account before first purchasing, refusing to invent historical bindings. Sends check account and epoch; lookups check account identity. Inspection of paused restored state uses its authority marker as the stable rotation ID, then fetches a complete bounded account export. Prior-epoch writes are refused. Previously conclusive receipts must agree; accepted or rejected orders newer than the backup are imported with their stable external IDs and explicit synthetic-work provenance.

An exact-digest recovery plan supplies current per-SKU counts and explicit delivery observations for every accepted order. No old count is prefilled as a current fact. Observations must be recent and cannot contradict retained delivery references. One local transaction rechecks paused authority, imports evidence, installs the recount, recomputes spending, revokes approvals, cancels old pending work, suppresses uncertain old output, rearms conditions, advances schedules, records the supplier epoch and resumes. Repeated exact recovery is idempotent.

Supplier history cannot reconstruct missing model usage. Recovery closes the old current-day remaining allowance and marks model history incomplete. The reviewed plan may authorize a bounded additional model_grants mapping; an empty mapping grants no fresh model calls. This is renewed authority, not inferred zero prior cost. Repeating the plan cannot refill it. Normal per-session UTC daily policy resumes the next day.

Twenty-two tests use an independent supplier process/database to cover newer orders and deliveries, late old requests before/after fencing, idempotent rotation, plan identity, incomplete/stale observations, transaction rollback and retry, changed accounts, missing conclusive receipts, contradictory receiving, duplicate/incomplete exports, a newer competing fence, actual CLI inspection/recovery, missing historical binding, and durable explicit fresh model grants. Earlier process-shutdown tests also pass with account binding enabled.

## Linux proof completed for the prior tree

The isolated VM actually rebooted: boot ID changed from 6723ac35-bf7b-4e92-b67b-3ae985cdd0c5 to 7387bef7-9b7f-4050-b778-cce85b55a7cd. Both enabled user services came back active; the pending scheduled job completed. Main PID changed from 2458 to 2502 after a prior SIGKILL, with NRestarts=1. After reboot main/research PIDs were 476/475. Both services then independently completed a stock assignment and a catering quote, with no purchases. A backup exists at /home/rodbot.guest/sovereign-teaching/state/before-upgrade.sqlite. Evidence linux-operation-v1.json is committed; it pins the migration-22 tested tree f5b1870597c61f7962029a7ea18d152df6d558ec. Final Linux migration-23 account recovery and upgrade/rollback proof are still required. The own profile remains running; production colima-coolify is untouched.

## A memory defect was reproduced before Chapter 4

Live bytes: assistant_context.forget deletes preference revisions, but assistant_context.context selects older DONE work results for the same session. A behavioral reproduction created an Example Creamery preference, finished work whose result repeated it, forgot the preference, and assembled new context. Preference rows were zero, while forgotten_value_reintroduced_by_context was True. This is an actual data-flow defect in future memory assembly, despite the documented distinction between preference deletion and historical audit retention. It must be repaired before drafting the memory chapter.

Use migration 24 after committed migration 23. Introduce a durable per-session context revision and stamp each newly enqueued work record with the current revision. Forgetting deletes preference revisions and advances that session's context revision atomically. Context assembly selects past work only from the current context revision. This prevents old summaries, including work enqueued before forgetting but completed afterwards, from reintroducing forgotten content. Keep operational evidence/transcripts/backups as separately scoped records; do not claim secure erasure or deletion from a remote provider. A duplicate old intake retains its old identity and revision. Ordinary corrections retain provenance and one active preference version. Do not conflate the memory revision with worker ownership generations.

Then construct Chapter 4 with a runnable checkpoint, useful cross-restart preference retrieval, correction, explicit forgetting scope, bounded context selection, failure experiments, provenance and the unchanged Prof Rod scoring gate. Current new-edition drafts remain Chapters 1, 2, 3 and 9; twelve are still planned. The mandatory gate is scripts/verify_always_on_v1.py, not a guessed verify_always_on_book filename.

Continue all remaining manuscripts, final Linux account-recovery and integrated-day proof, publisher proposal, pinned comparisons and exact-source site integration with rendered review. Preserve all old labs, other site principals' worktrees and current main. Do not mark the overhaul or the book complete at this checkpoint.
