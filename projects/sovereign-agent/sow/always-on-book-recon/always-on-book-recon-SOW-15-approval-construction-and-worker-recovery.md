---
sow: always-on-book-recon
n: 15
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

# Approval construction and worker recovery prototype

The full overhaul remains active. Follows SOW-14. Scheduling commit 40bef8749bd08050ab5d1fba3e8a5ef0c1136f32 is pushed and the external review thread has the self-contained follow-up comment 5574662473. Approval commit a89ce6aea61aabdc3e6b41168ac8283dcb4ca8c4 is committed; pre-push gate is running under session69913 with log /tmp/sap3-stage15-push.log. Do not mutate tracked SA files until that gate ends. Confirm remote containment. PR88 remains draft.

make verify passed 673 tests with fifteen live cases deselected; clean onboarding passed 668 with five Git-only skips. Tested tree f3e2cfe30d697bef9b2dcae31650b334fdd70b17; receipt construction-checkpoint-15.json. Chapters 1–9 are now drafted, seven remain. The new-book gate runs 97 Python examples and 91 output pairs. Chapter 8 has 5353 instrument words, three figures and two tables, with draft-shape score100. Chapter9's admission listing carries the new approval-basis check and refreshed score/source hash. These are structural and executable draft observations, not publication acceptance.

## Authority repairs

The earlier reduced-automatic-allowance probe and same-product revision probe were both reproduced. Migration25 adds approval_basis with UNKNOWN, OPERATOR and AUTOMATIC. approve records basis, expiry and reservation together. execute rejects UNKNOWN and applies the current automatic allowance to AUTOMATIC grants before a new send. Existing operator allowlist, account ceiling, reservations, expiry, cancellation, target and ownership checks remain. Lookup of a prior accepted effect can still settle it after authority reduction; an empty lookup does not grant retransmission authority.

Historical grants default to UNKNOWN and need explicit reapproval before new transmission. They are not silently upgraded to operator consent. Reapproval of an eligible already-reserved order adds no second reservation. Stop all workers before migration; old running code is not made safe by the startup schema guard.

propose atomically revokes prior same-product DRAFT/APPROVED revisions, releases approved unsent reservations, records supersession and inserts the new draft. Identical old content returns its old record without restoring revoked authority. SENDING/UNKNOWN/CONFIRMED/DELIVERED effects block a new same-product proposal in the assignment; different products remain independent. Ten new lifecycle tests include real migration from24, policy reduction after reopening, discovery versus retransmission, supersession, multi-product independence, boolean basis validation and rollback after an injected supersession-event failure.

The actual ch08.py checkpoint starts the controlled HTTP supplier in a separate process and independently queries its database. All refusal paths leave zero remote orders. One explicitly approved revised seven-tub order produces exactly one purchase, zero reserved and1750 spent pence. Chapter8 shows the full proposal, approval, revocation and send checks; receipt plumbing is explicitly identified as Chapter9's construction. No real supplier or Telegram service was contacted.

## Linux state

linux-scheduled-drafts-v1.json is committed in the approval increment and records actual40bef87 systemd operation. A setup process registered clock and stock work and exited. The installed service created two DONE reports for seven vanilla tubs at£17.50. The collector restored the temporary fixture from one to eight tubs and verified original inventory, two orders and2600 spent pence. Its own clock/watch are disabled, with records retained.

Release a89ce6a is installed frozen in /home/rodbot.guest/sovereign-teaching/releases/a89ce6a. The actual switch from40bef87 runs under session95992 and writes /tmp/sap3-linux-switch-approval-v1.json. Confirm completion and current schema25. Then run the existing switch_release_v1.py toward40bef87 with a new label approval-refusal-v1 to prove the old schema24 release is refused before stopping services. Retain both receipts in the next source evidence commit. Never modify production colima-coolify.

## Chapter10 prototype and next work

Read assistant_work.claim/assert_current/observe/finish, assistant_orders.execute and store.assistant.run_once, plus test_assistant_shutdown.py and durability/review regressions. The current runtime already has actual agent-serve SIGKILL-after-supplier-commit tests with recovery priority. That older test accelerates lease expiry by fixture mutation; state that honestly if using its evidence.

A new prototype is /tmp/sap3-ch10-candidate-v2.py, with output /tmp/sap3-ch10-process-prototype-v2.log. It runs two independent real worker-process cases and an HTTP supplier per case. The old child claims for one second and writes a durable manual approval before waiting. The first case actually SIGKILLs it; the second leaves it alive. The parent observes real lease expiry without rewriting the database, then uses actual store.run_once with a model that raises if called. The replacement claims generation2 and completes the retained approved order. In the live-old case, release the old child and require PermissionError from transcript observation, completion and supplier execution. Each remote database contains exactly one original operation; no new model call occurs. Both cases passed. Prototypev1 failed before work because it passed supplier.identity instead of supplier.endpoint to SupplierClient; v2 corrects that argument. The failed prototype and output remain in/tmp, no runtime fix was needed.

After the pre-push gate finishes, copy/refine the prototype into book/always_on/checkpoints/ch10.py, format and rerun it from its final path before recording a checkpoint hash. It currently locates the prior supplier helper relative to the repository working directory, consistent with the chapter command; consider relative-to-file lookup for the installed book path if useful. Construct the claim/lease/generation/current-holder checks visibly in the chapter. Distinguish a dead process from expired authority: expiry does not prove death. Do not advertise cross-host/network-filesystem guarantees from this single-host SQLite proof. Add the existing actual service kill experiment as complementary evidence rather than pretending the manual child is the whole runtime.

Pending: Chapters10–16; sandbox host-runner SIGKILL cleanup boundary; integrated business day; publisher proposal and pinned comparisons; exact-source Prof Rod site integration and human render review. Live Telegram token/operator setup remains pending an explicit ready reply. No new real Bot API calls. Continue the full implementation without marking the task complete at this checkpoint.
