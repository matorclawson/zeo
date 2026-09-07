---
sow: tmux-seat-identity-runtime
n: 21
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 reaffirmed Judge Dredd execution authority
---

# Pending launch cancellation and reservation recovery

Continues SOW-20. The Operator reaffirmed solo deciding/executing authority. Proceed
through restoration work without treating every engineering unit as a fresh human
approval request. Independent evidence and real credential/platform constraints
retain their meaning; full restoration is not yet claimed.

Read-byte finding at c5b649d: Store.Begin reserves target/workspace forever, even
for failed or stopped intents. Existing Advance cannot reverse a failed launch;
challenge loss and child deadline exhaustion strand the reservation. A blind
release on process-observation failure would confuse unknown with dead. Instead,
implement explicit CANCELLED before activation: cancel and Redeem compete under
the same cross-process journal lock. Only INTENDED, TARGET_RESERVED, CHILD_STARTED,
or pre-activation RECOVERY_REQUIRED with empty verification/provider evidence
may cancel. If redemption won first, cancellation refuses. It never signals,
deletes or adopts any process, pane, checkout or organizational binding.

Cancellation appends a durable terminal event, leaves the old ID/spec/nonce hash
permanently consumed, and frees only the target/workspace uniqueness claim for a
new launch ID and fresh nonce. The original ID never becomes spawnable again.
A late old launcher may finish creating a pending pane but cannot advance or
redeem; normal new-session conflict handling preserves it. Cancellation is a
revocation of pending launch permission, not a claim the physical target is free.
Unknown/occupied resources stay preserved. Activated/provider-started/stopped
launches retain their reservations and require the separate stop/recovery unit.

Expose an explicit authenticated-owner terminal cancel-pending operation and CLI.
Report CANCELLED truthfully. Keep existing API/process owner trust boundary; this
operation grants no organizational authority. Replay validates the same transition
invariants. Older runtime readers do not understand the new state and fail closed;
no production journal is changed during development and mixed-version rollout
must be addressed by the existing cutover/rollback gate.

Required proof: expired pending cancellation; same-ID/no-nonce-reuse; fresh ID
reuse of target/workspace; replay after restart; cancelled old child cannot redeem;
cancel versus redeem race admits exactly one winner; activated and post-activation
recovery refuse; write/sync/link faults converge on old or cancelled state and
permit idempotent reconciliation. API/CLI input boundaries and live provider
preservation must be exercised. Run full gate and isolated canaries before code
commit delivery, then continue remaining lifecycle/provider/cutover work.

The historical Claude auth checkpoint still reports loggedIn false and awaits
Operator login completion; do not turn this authorization reminder into evidence
that login happened. Continue implementation independent of that credential step.
All findings and decisions in this unit are filed here.
