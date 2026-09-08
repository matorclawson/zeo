---
sow: always-on-book-recon
n: 8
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

# Delegation and restore contract

The full overhaul remains active. This follows SOW-07. Sovereign Agent commit ee13f30 implements bounded catering delegation and migration 22. Its pre-push gate is running; verify origin containment before delivery claims. PR88 remains draft. Fifteen focused tests and make verify passed: 581 tests, fifteen live deselected; archived clean installation 576 passed with five Git-only skips. Tested tree f5b1870597c61f7962029a7ea18d152df6d558ec. Core 48 modules / 9700 nonblank lines; all installed source 64 modules / 12211 lines. Receipt construction-checkpoint-8.json.

## Delegation evidence

One immutable child per shop parent, distinct worker session, shared parent daily model allowance, durable per-assignment call/cost budget, deadline, no recursive delegation, no purchasing authority, and no result without verified quote evidence. Cancellation also works after the parent completed its stock task without rewriting that completed business result. Graceful stop requeues eligible work without resetting consumed allowance. CLI research-work and serve --research-worker invoke the actual worker; separate Linux service configuration uses research.env.

The first qwen3 construction run supplied SKU and guest arguments to a no-argument tool; strict validation refused it and work remained BLOCKED. The final tool declares Inquiry arguments and checks equality to the immutable assignment. The second run verified five tubs for forty-one guests at GBP 25.00, two model calls, one tool call, 130 output tokens, about 4.3 seconds. The direct function took about ten microseconds in that measurement. Both full transcripts and source/model digests are retained in delegation-live-construction-v1.json. This is construction evidence, not a reliability rate. The fixed calculation still favors a plain function; independently authored tests grade the arithmetic.

## Linux work in progress

The isolated Colima profile sovereign-teaching-sap3 is Ubuntu 24.04.4 LTS, aarch64, with a running user systemd manager and Linger=yes. Production colima-coolify remains untouched. Guest home is /home/rodbot.guest, verified through getent; an initial /home/rodbot probe failed before mutation. Installed uv 0.12.2 from the official release, Linux archive SHA256 19b7f1f66895261fbaa07f8ea91da0f86337ad4e47efa594e87641c1718ffc52 verified against GitHub release metadata. It installed managed Python 3.14.7. The frozen runtime-only installation uses the staged tested tree f5b1870 under /home/rodbot.guest/sovereign-teaching/releases. State is /home/rodbot.guest/sovereign-teaching/state. Both main and research user services were installed with separate empty 0600 environment files and reported active/running. Restart and reboot experiments are in progress; no final operational acceptance yet.

## Restore contract for the next implementation

Use migration 23 after committed migration 22. Bind the simulated supplier endpoint to a durable account UUID and account epoch before initial purchasing. Do not silently bind an unrecognized account when historical orders already exist. Normal sends carry that account and epoch; old clients fail after rotation. The independent supplier database owns its account identity, retained orders and idempotent rotation records.

While local restored state is paused, use its authority epoch as the stable rotation identity. The supplier fences prior epochs before exporting a complete account snapshot. Its serialized request handler ensures a prior admitted order either precedes the fence and appears in the export or is refused after it. Bound exports and refuse truncation. A repeated rotation returns the same epoch; a later competing rotation makes the older export unusable. The supplier is loopback-only and single-account: this is an explicit teaching contract, not a universal guarantee from HTTP.

Recovery must validate all previously conclusive local receipts against the complete account, import accepted or rejected operations newer than the snapshot, preserve stable external operation IDs, recompute spending and release obsolete local reservations. Missing previously confirmed or delivered receipts, changed proposals, a changed account, or incomplete discovery leave the runtime paused. An uncertain operation absent after a valid fence and complete export may be closed as unsent; it must not be retransmitted from the old approval.

Accepted-order receipts cannot reconstruct physical deliveries lost after backup. Require an explicit current inventory recount for every SKU and an explicit received/not-received observation for every accepted order, with references for received deliveries. Preserve known delivered observations and refuse contradictions. Bind the recovery plan to the restored authority epoch, supplier account, operator and exact file digest; stale or incomplete observations cannot resume. Apply imported evidence, delivery observations, stock counts, spending, the new supplier epoch and renewed runtime authority in one local transaction, rechecking the authority marker and paused epoch after network I/O.

Cancel pre-restore pending work and revoke old approvals; fresh schedules or rearmed stock conditions create new work under current policy. Never infer external consistency from SQLite integrity alone. Implement an inspection/template command so the operator can review the external account before supplying observations; unknown counts must remain visibly unknown, never be prefilled from the old backup as current facts.

Continue the remaining twelve chapters, publisher proposal, pinned comparisons, Linux account-recovery and integrated-day proof, exact-source site migration and rendered review. Four sample chapters remain DRAFT; the full overhaul is not complete.
