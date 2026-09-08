---
sow: always-on-book-recon
n: 14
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

# Scheduling construction and approval-policy finding

The full overhaul remains active. Follows SOW-13. Phone commit eaa490e8cc740824102488bafde7f735fcef278f is pushed and PR88 remains draft. Chapter 7 commit 40bef8749bd08050ab5d1fba3e8a5ef0c1136f32 is committed; its pre-push gate is running. Confirm remote containment before calling it durable. Main remains a68da4b66be411f1d0b362bcefb0b1facf0b9bfb. No old code was merged or restored.

make verify passed 663 tests with fifteen live cases deselected. Clean onboarding passed 658 with five Git-only skips and fifteen live cases deselected. Tested tree 12336827c11c3fab1b99ccf10f33de5fcb4f5b61; receipt construction-checkpoint-14.json. Eight chapters are drafted: 1–7 and 9. Eight remain planned. New-book gate executes 89 Python examples with 83 matching output pairs. Chapter 7 is 711 lines, 6238 instrument words, four explanatory figures and two tables. Its actual unchanged Prof Rod draft-shape score is 100; structural score is not human editorial acceptance or published-site verification.

## Scheduling and reporting repairs

assistant_work.tick now honors pause inside the admission transaction and preserves a due job until resumed. schedule validates bounded identity/session/prompt and channel route before storage; duplicate identities cannot replace prior configuration. unschedule disables future ticks and retains admitted records. Periodic capacity rejection still records REJECTED work and advances; stock conditions defer and stay armed. The manuscript states UTC fixed intervals and observation-based shortage episodes; it does not claim local-calendar or event-stream semantics.

The new checkpoint starts the actual agent serve child with no prompt, no supplier endpoint and no channel credentials. It must discover the second persisted vanilla shortage and produce seven tubs at £17.50. The first live local HTTP run correctly computed 1750 pence in draft_order but narrated £15.00. The original checkpoint passed because it inspected only tool evidence. We retained that run as FAILED_EXPLANATION and expanded the checkpoint to inspect the durable displayed report.

store.agent.draft_report renders validated tool-derived quantities and integer GBP pence, taking the latest successful estimate per SKU instead of summing duplicate calculations. The store worker persists this report for completed draft turns; the raw model narration remains in its transcript and returned loop. Supplier receipt rendering stays separate. The regression forces the old wrong narration and traces the corrected amount through the SQLite work result and actual deliver_one bot payload. The second live child run passed tool and displayed-report checks. Both experiments and their source/log hashes are in ch07-live-construction-v1.json. This does not certify arbitrary free-form model statements.

The isolated Linux host now runs committed release 40bef87 in both services after a real guarded switch. It completed fresh work and preserved two orders, original inventory and 2600 pence spent. Raw host receipt /tmp/sap3-linux-switch-scheduling-v1.json awaits the next source evidence commit. A separate clock/stock service experiment is configured on the isolated state using /tmp/sovereign-agent-sandbox-sap3/linux-bootstrap-v1/scheduled_draft_v2.py setup. It temporarily sets vanilla from eight to one, records the original fixture, registers a due job and watch, then exits without executing work. After its due time, run the same script collect under the guest 40bef87 Python. It requires exactly two DONE reports at £17.50, disables its own triggers, restores vanilla to eight and verifies orders/spending/inventory. Guest output ch07-service-result-v1.json should be retained in source evidence. V1 script is unused; V2 removes an invalid nested transaction found before execution. Do not run setup twice.

## Approval finding for Chapter 8

Read assistant_orders.propose/approve/revoke/execute, store.assistant._orders and its draft wrapper, and existing approval tests. A scratch database probe automatically approves a 1500-pence vanilla proposal under an automatic limit of 2000, then executes using a policy whose automatic limit is zero. Current code calls the fake supplier once and returns ACCEPTED. approve records the automatic boolean only in its event; execute has no persisted approval basis to revalidate against the reduced automatic limit. No real supplier was contacted.

Repair should persist whether a grant is AUTOMATIC or OPERATOR and check the current automatic ceiling before any new send. Existing grants whose basis is unavailable must not silently become operator approvals during migration; leave them requiring explicit reapproval for a new send while permitting discovery of previously transmitted effects. Preserve exact digest, operator allowlist, cumulative ceiling, reservation, expiry and generation checks. Add behavioral tests for policy reduction, manual approval at zero automatic allowance, uncertainty lookup after reduction, missing historical basis and repeated approval reservation accounting.

A second hypothesis remains unverified: two different quantities for the same SKU in one work item may create independently eligible proposal identities, despite the intended one-purchase-per-product assignment semantics. Read/reproduce before deciding. Multiple different SKUs per work are intentional and tested. Do not conflate that with same-product revision or weaken the existing multi-product flow.

Live Telegram credentials and explicit ready reply remain pending; no actual Telegram calls occurred. Remaining scope is Chapters 8 and 10–16, integrated day, sandbox host-runner SIGKILL boundary, publisher proposal, exact-source Prof Rod migration and rendered review. Continue implementation; this checkpoint neither completes nor reduces the task.
