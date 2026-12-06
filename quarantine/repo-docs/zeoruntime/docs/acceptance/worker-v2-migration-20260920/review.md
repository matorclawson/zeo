# Worker v2 migration, fourth R-8 work item

Base: merged PR135, 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2.
Authority: org issue717 comment5745752401 (2026-09-19), W-1/W-2/W-3
and four-work-item ruling. W-1 is first commit f60685ea.

This supersedes the implementation gap in the slice1 review, not its activation
hold. Qualification and independent review are pending. No live migration,
installation, source publication, controller activation or revocation is authorized
by this document. An exact-source isolated receipt is still required.

## Behavior and custody

An ordinary transition rejects differing labels or guest pins with
`ci.worker_transition_migration_required` before Fence. The explicit
`--migrate-labels` path permits only admission membership, policy identity and
one exact labels line with its complete environment digest to change. It rejects
changes to credential references, binary/unit/firewall pins, transport or resource
limits. Both immutable policies must already exist.

Under the venue reservation and certain existing ownership: verify old inputs,
fence, inventory the union of old/new repositories and prove no active guest
container, record TRANSITIONING, persist an immutable old/new-policy intent,
replace the guest environment atomically, and rewrite the same owner record.
GNU/Linux shell/coreutils and awk perform the guest replacement; no retired
interpreter dependency is introduced. No environment content leaves the guest.
Exact source/target whole-file hashes reject unplanned bytes and normalization.
Guest temp files retain private permissions; an abrupt kill can leave a private
temp file in the same guest directory. They are not adopted or deleted by recovery.

Registration starts only while provider scheduling is paused. The intermediate
check permits stale provider labels only until a fresh authenticated heartbeat;
all other identity, repository, resource, executable, environment, service and
firewall checks remain. The final ordinary Check requires exact incoming labels
and pause. An independent cleanup context fences and stops the worker before
recording completion. The claim remains incoming; no Enable occurs.

The successful outgoing chain receives SUPERSEDED with a SUPERSEDED-BY link.
`repo=*` plus `!pool` remains a pool scheduling boundary: another repository on
the same operator-managed server can consume executor time if it names that pool.
Repository admission and attestation remain separately bounded.

## Recovery and limits

A lost reply after guest replacement keeps old ownership and immutable intent.
Explicit rerun of the same transition recognizes only the exact incoming bytes
with matching intent. After an owner swap, Store reconstructs the incoming
backend while retaining the original policy for recovery and union inventory.
Unknown input bytes, missing/mismatched intent, foreign ownership, active work,
registration failure or lost pause refuse. Failures retain custody. There is
no automatic rollback or retry; reconcile the recorded phase first.

The one-shot command leaves the guest stopped. Later reconcile/serve is a
separate operator act under the merged, qualified binary and reviewed policies.
Physical SSH/provider/VM behavior and real credential custody still require
operator acceptance; fixture results cannot establish those live properties.

## Validation status

Source formatting and whitespace checks are available on the host. The final
shell implementation and all new behavioral tests require the isolated Linux
full gate. Status: NOT YET EXECUTED / UNKNOWN.

During development, fixture tests for an earlier discarded interpreter-based
implementation were executed on the host. That did not follow CONTRIBUTING.md's
isolated-candidate rule and is not qualification evidence. The interpreter path
was removed; no further candidate execution is planned on the host.

Tests exercise actual guest rename with child process death before/after rename,
whole-file pin and link/permission refusal, and host methods through a pinned
fixture SSH executable and TLS provider. Only physical transport and live storage
reservation are adapted. Cases cover lost guest reply, owner-swap recovery,
wrong intent, foreign owner, active incoming repository, stale labels and transport
failure; generic tests cover cancellation and cleanup refusal. The Linux-specific
cases explicitly skip other operating systems and must run in the Linux gate.
