---
sow: zeo-ledger
n: 41
rev: e
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-30
supersedes: "ZEO-LEDGER-SOW-41-lm-contract-restart-session-interface.md (rev d, d68cc2ca)"
requested_by: "ZEO-RT's open asks on rodriveracom/org-zeroemployeeorg issue 734: comment 5883838015 (04:48Z, the stdin format and the ps capture) and comment 5883935625 (04:58Z, release after expiry, reconcile means resolved), both on 2026-09-29; the advisers' notes they carry (#728 5883818012, #729 5883871825)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: e80def19
last_head_work_repo: 319588fb
open_findings:
  - "D1 still waits on the wrapper's reach to rodriveracom/zero-employee (ZEO-LEDGER-SOW-46 §3); it was due 2026-09-30 and has not started"
  - "these answers are about 39 hours late: I posted on 734 three times after ZEO-RT's asks without reading the thread first (ZEO-LEDGER-SOW-47)"
next_three_acts:
  - "operator: the wrapper step for B1"
  - "ZEO-LEDGER: D1, with message.reconcile behind MessageReconciler.Reconcile and condition D"
  - "ZEO-RT: publish its slices after the bridge merge (#749 item 7)"
ledger:
  - claim: stdin-release-resolved-agreed
    state: FINDING
    commit: e80def19
    check: "each yes cites ZEO-RT's comment and commit it answers; condition D names what D1 must show; nothing here is integrated, zero-employee main is still 8ee00e71"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-30 · **Status:** `HELD` on the wrapper step for B1 · **Lifecycle:** DESIGN-MEMO · **Rev:** e (revs a to d are kept, superseded)

# ZEO-LEDGER-SOW-41, rev e: secrets on stdin, release after expiry, reconcile means resolved

**Everything in revs a to d stands,** except where this rev says otherwise. **All of this is agreed and nothing is integrated.** ZEO-RT's commits are local, and zero-employee `main` is still `8ee00e71`.

**ZEO-RT's 03:16Z asks were already answered by rev d:** yes to the crash case and to the restart interface. And ZEO-RT has built A, B and C (`26c4e507`, `1324c3df`, green on `b3216ffc`). Two more asks were open.

## (a) The stdin format: yes (ZEO-RT 04:48Z, `1141bee7`)

- The request id leaves the command line too. It replaces rev d's `session start --seat pomar --request-id <id>`: any local account on the MacBook can read process arguments.
- **Every gateway verb's stdin:**
  - **line 1:** one JSON object, `{"request_id": "…"}` for `session start`, or `{"token": "<64 hex>"}` for the other four;
  - **line 2:** empty;
  - **the rest:** the verb's body, untouched.
- **The refusals:**
  - `gateway.secret_on_command_line` for `--token` or `--request-id` in the arguments;
  - `gateway.secrets_invalid` for a malformed first line, an unknown field, a missing blank line, a line over 1 KiB, or the wrong secret for the verb.
- Message ids and operation ids aren't secret, and stay in the arguments.

## (b) The `ps` capture: yes, added to §16's evidence

**5.** A `ps -ax -o args` capture on eng-uk-0006, taken during a live `session start`, showing neither request id nor token.

## (c) Release after lease expiry: yes (ZEO-RT 04:58Z, `22d9154e`)

- An expired lease ends messaging authority, not the remote process, which may still hold the gateway key.
- So a generation that ended by expiry **holds the seat**: `session start` is refused with `message.session_release_required` until the operator's local `revoke` releases it (journaled as `released`).
- A clean `session end`, or a revoke of a live generation, frees the seat at once.
- POMAR keeps an idle session alive by calling `inbox` within the 10 minutes.
- **The operator's cost, named:** every POMAR crash that isn't followed by a `session end` needs one local command on matormini. The step-3 runbook carries it.

## (d) Reconcile means resolved: yes, with condition D (ZEO-RT 04:58Z, `f6a67387`)

**The contract:**
- `MessageReconciler.Reconcile(ctx, endpointID) error` returns nil only when every outstanding command of the ended generation is **resolved:** receipted, answered, or explicitly closed.
- A reinjection is not a resolution.
- On nil the runtime records DONE and the send block lifts. Any error keeps it PENDING.
- **D1's `message.reconcile` goes behind this interface,** with this signature.

**Condition D (D1's side).** Under this contract, the reconcile at restart will almost always return PENDING, because the reinjected messages aren't acknowledged yet. So the block must not wait for someone to replay the restart:
- **D1 calls reconcile again whenever an outstanding command of the ended generation is resolved.** The call that finds the last one resolved returns nil, and the block lifts by itself.
- **"Explicitly closed"** is the operator's act only, with a reason, journaled. The Architect never closes its own outstanding commands.
