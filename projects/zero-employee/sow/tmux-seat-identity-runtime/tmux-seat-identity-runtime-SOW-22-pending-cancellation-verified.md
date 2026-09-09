---
sow: tmux-seat-identity-runtime
n: 22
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

# Pending cancellation implemented and verified

Continues SOW-21. Implementation commit 8c1049392a50bbec6f36a9e896df38f3770c3568
adds ten files/changes for explicit terminal cancel-pending. The code and exact
operation boundary are documented in docs/terminal-pending-cancellation-20260907.md.
Full local gate passed: 1156 Python tests, one existing skip, Go vet and uncached
race tests. An additional unexpired-nonce regression was added after the full
gate, then the whole focused cancellation suite passed again with uncached race
checking. Final-head CI remains required on normal integration.

Both clean exact-head canaries passed at 8c10493. They invoke the actual CLI twice
against a seeded unactivated predecessor on the exact same target/workspace,
verify one durable CANCELLED event, and then launch a fresh console successfully.
They also invoke cancellation against the active provider, verify refusal and
unchanged exact process/record, then run the existing coordinator SIGKILL/reconnect,
repeat-launch, server-loss no-respawn and Principal preservation checks. These
are isolated interactive probes; no real coding provider or production journal
was changed.

Store tests prove all pending eligibility states, expiry tolerance, permanent
old-ID/nonce fences, fresh reservation reuse, idempotent replay, and exactly one
winner in 32 cross-store cancel-versus-redeem races. Activated and post-activation
recovery/stopped histories refuse. Injected write/sync/link errors distinguish
prior retained reservation from committed cancellation; this is fault injection,
not actual process death at every storage instruction. Full crash coverage is
still separate. A dedicated test keeps the nonce unexpired with all other proof
checks valid and demonstrates cancellation itself refuses redemption.

The new journal state is not understood by older binaries. They fail closed;
controlled rollout/rollback must not mix versions against a cancelled journal.
Cancellation does not prove target vacancy or kill old pending children; a late
creation can remain physically present and ordinary occupied-target refusal must
preserve it. Post-activation reservations still require explicit stop/recovery.
Those limits are implementation boundaries, not unilateral removal of SOW-01 work.

Evidence lives in pending-cancel-focused-v2.log, pending-cancel-verify-v1.log and
pending-cancel-canary-8c10493.log in the preserved recovery directory. A complete
single-file source/log packet is prepared in review-packets/issue-602-pending-cancel-v1/;
generate it after final CI and publish its immutable download link on issue 602.
The normal checked runtime push is running. The live GitHub branch rules require
four checks and one approving review; use normal automatic merge if available,
without forging reviewer identity or changing branch protection.

The Operator's execution authority remains active. Continue post-activation
recovery and provider/cutover work. An asynchronous factual question asks whether
Claude login has completed since the recorded failed auth check; it is not a
request to authorize implementation. No reply has arrived at this filing, and no
auth retry was made. Full restoration is still not claimed. All findings and
decisions in this work are durable in this chain.
