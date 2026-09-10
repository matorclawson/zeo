---
sow: runtime-unattended-bridge
n: 17
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 16
resolved_by: "ruling: RULING-442"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master relaying root's executed-CI finding (isolated controller-recovery/receiver-result harness, request aea8564159be9374252b7f974d26534c41a37f2e0f9fc99de87f74a4e375b46f, evidence receiver-result-v1-verified-receipt.json, full log read): ack_bound at relay.py 2390-2423 unconditionally rewrote acked_at and consumption_receipt_recorded_at even on an identical repeat, which the RULING-442 combined submit-result path (ack_bound then submit_business_result in one call) exposed as a second-instance case the SS2.2 combined-operation requirement itself created; then Master's follow-up relaying root's same-head repeat run (fee6217e, full log read) narrowing the fix to consumption_receipt_recorded_at only, confirming business_result_recorded_at and the full business payload were already stable and must not be touched; then Master's scope-narrowing message removing internal/lifecycle/controller.go and its StateControlConsumed recovery repair from this stream, handed to supervisor owner aebd0545c3601cdf4 after verifying git status --short internal/lifecycle/ was empty in this worktree"
binds: [operator-runtime-restoration]
done_when: "the native courier transport and the canonical endpoint-to-relay-instance mapping are wired end to end with an executed roundtrip proof, courier-exit then receiver-submit then watcher-restart then completion -- not true yet, restaufwand below"
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 2765c2af
last_head_work_repo: d2bf669e3e90259c8181059db04adc268c277e48
ledger:
  - claim: ack-bound-idempotent-on-identical-repeat-checks-ordered-before-early-return
    state: SHIPPED
    commit: "zero-employee@d2bf669e3e90259c8181059db04adc268c277e48"
    check: "env -u ZEO_RELAY_ROOT PYTHONPATH=src python3 <isolated smoke script against a scaffold.init_corpus temp corpus> -> first ack_bound records acked_at; a second, identical ack_bound call returns acked_at and consumption_receipt_recorded_at UNCHANGED (REPEAT ack_bound OK); the exact combined shape root's harness found -- ack_bound then submit_business_result, invoked twice with a real sleep between -- produces a WHOLE message_status_payload equal across both invocations (COMBINED submit-result REPEAT OK). The early-return sits AFTER all seven of ack_bound's existing refusal checks (state/attempts, incarnation-present, addressee, active-recipient, attempt-equality, occupant-incarnation-equality, delivered-status) -- Master's stated condition, checks first then the early return, never the reverse -- confirmed by re-reading the committed diff: the new block is inserted immediately before the unconditional write, after every raise."
    gate: "python3 -m py_compile + ruff format + ruff check on relay.py (all clean) plus the behavioral smoke run above"
  - claim: business-result-timestamp-and-payload-left-untouched-per-roots-narrowed-finding
    state: SHIPPED
    commit: "zero-employee@d2bf669e3e90259c8181059db04adc268c277e48"
    check: "git diff d2bf669e3e90259c8181059db04adc268c277e48^..d2bf669e3e90259c8181059db04adc268c277e48 -- src/zero_employee/relay.py -> touches only ack_bound's own function body; submit_business_result is byte-for-byte unchanged in this commit, matching root's finding that business_result_recorded_at and the full business payload were already stable and that fixing an already-correct field would have been its own defect"
    gate: "none — a scope-discipline claim verified by the diff itself, not a behavioral gate"
  - claim: controller-go-scope-removed-no-edits-existed-to-hand-back
    state: FINDING
    commit: "none — a confirmation of Master's own verification, not a change by this stream"
    check: "Master verified git status --short internal/lifecycle/ was empty in this worktree before reassigning internal/lifecycle/controller.go and its StateControlConsumed recovery repair to supervisor owner aebd0545c3601cdf4; this stream independently confirms the same at the time of this filing -- internal/lifecycle/ carries no uncommitted or stream-authored changes, so nothing needs to be handed back or reconciled"
    gate: "none — recon"
---

# SOW — runtime-unattended-bridge · Rev 17 · ack_bound idempotence fixed; controller.go scope removed

## A. The fix

Root's executed-CI run against frozen `1140` (SOW-16's commit) found that
`ack_bound` unconditionally rewrote `acked_at`/`consumption_receipt_recorded_at`
on every call, including an identical repeat for the same bound attempt. This
was always non-idempotent; it was invisible while `ack_bound` was only ever
called alone, and RULING-442 §2.2's own combined-operation requirement (one
receiver call performing both consumption and result) is what put a second,
consecutive call on screen for the first time — Master named this the
second-instance rule catching a fact the ruling's own design created.

**Fixed** (`relay.py`, commit `d2bf669e3e90259c8181059db04adc268c277e48`): after
all seven of `ack_bound`'s existing refusal checks (state/attempts,
incarnation-present, addressee, active-recipient, attempt-equality, occupant-
incarnation-equality, delivered-status — every one of them still runs, in the
same order, before anything else), a new check tests whether `msg.state` is
already `"acked"` with `consumption_receipt_message_id`/
`consumption_receipt_recipient_instance`/`consumption_receipt_incarnation`/
`consumption_receipt_delivery_attempt` already equal to this call's own
values. If so, the function returns the message **unchanged** — no write, no
rewritten timestamp. This satisfies Master's stated condition precisely:
*checks first, then the early return, never the reverse* — an early return
that short-circuited past the identity checks would have turned an
idempotence fix into an authorization hole.

Root's follow-up same-head repeat run narrowed the fix further before this
stream touched anything else: only `consumption_receipt_recorded_at` (and
`acked_at`) were unstable; `business_result_recorded_at` and the full business
payload were already exact across repeats and conflicts. **Nothing in
`submit_business_result` was touched this round** — confirmed by the diff
itself (ledger claim 2 above) — because fixing an already-correct field would
have been its own defect, the same caution Master named explicitly.

## B. Scope removed: `internal/lifecycle/controller.go`

Master reassigned the `StateControlConsumed` nil-default recovery repair
(RULING-441 Amendment 3, `d26c089c`) to supervisor owner `aebd0545c3601cdf4`,
after verifying this worktree had no uncommitted edits there. Confirmed
independently at filing time: `internal/lifecycle/` carries nothing from this
stream. This SOW's `restaufwand` no longer names that item.

## C. Restaufwand (4) — the transport half, still not wired

1. `NativeCourierDriver` — not yet built.
2. The single-send-per-dispatch guard, with its digest recorded on
   `DispatchFenceRecord`.
3. Live `ListAgents`-based provider-ref resolution at dispatch time, and
   `RelayInstanceID` (added to `lifecycle.ActorEndpoint` in SOW-16's commit)
   threaded through actual endpoint registration — nothing populates it in
   production yet.
4. The RULING-442 SS2.6-required positive, EXECUTED roundtrip proof
   (courier-exit → receiver-submit → watcher-restart → completion). Root's
   receipt portion is independently proven (gate 23 passed at `1140`,
   1277 Python + Go, one known skip); the transport half does not exist yet —
   Master named this precisely as "the gap between a proven component and a
   working system."

## D. Resume pointer

Next act: begin `NativeCourierDriver`, reusing this session's earlier-proven
one-way `SendMessage` courier composition (native `claude -p` with a
`PreToolUse` guard binding exact recipient+payload, pinned executable path,
bounded `--max-budget-usd`, no session persistence). `ZEO_RELAY_ROOT` is set
in this shell's environment to the real production relay root; any direct
in-process `relay.py` exercise for verification MUST run with it unset
(`env -u ZEO_RELAY_ROOT`) against a `scaffold.init_corpus`-initialized temp
directory.

**Channel audit:** all decisions, ruling-acknowledgments, and findings from
this session are filed in this SOW chain — yes, this rev.
