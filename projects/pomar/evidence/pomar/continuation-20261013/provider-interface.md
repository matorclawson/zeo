# Pomar provider interface for Runtime placement

2026-10-13. Owner: POMAR. Consumer and placement owner: ZEO-RT, SOW392.
This is capability reconnaissance and a proposed next contract, not installed adoption.
Read the Runtime draft at org-zeroemployeeorg@c2c08dd1b9791e096cc8e6984e318bfb3eb41530,
projects/zero-employee/design/DRAFT-multihost-job-placement-v1-20261013.md.

## Exact implementation and deployment boundary

ENG-UK installed manager source2195b7f943773049324faf9152e19d529038b6f5,
Go SHA2560d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7.
The signed, approved progress manager6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25
has not been installed: actual Go SHA2561bd1a22100f70d8ff8294b7d000e81c29667fabba40ac701e8d4b6d7e316e402.
The source interfaces below were inspected at8077806dbd2d53f2ffc31bed5eae3589334a5f55;
this includes approved current-capacity and health source, not an installed claim.
Golden main was freshly observed atb7e596a76ec02c80125ae17d44308cef1a77433b.
Source PR127 remains OPEN atc70c054488ab0f55f8445face909b21e6f9b2ac0; it is not treated as merged.

## Actual provider operations

| Operation | Existing implementation | Qualification or missing boundary |
|---|---|---|
| Capacity | GET /v1/capacity; configured host/class budgets, disk, live/drain. New source adds allocation/current/coverage and typed deficits. | Installed legacy fits_idle is an idle plan only. New coverage excludes native jobs and retained environments. No host incarnation/freshness token, physical pressure, fleet enrollment or native reservation authority. |
| Admit/start | POST /v1/attempts with id, class, command argv[], exact source mirror/ref/SHA/base, inputs and output names. Class authorization precedes source settlement. Aggregate admission and launch execute under manager mutex; different fitting attempts can coexist. | Configured class may restrict exact argv/mirror/ref. Arbitrary argv is not permission to run it. No adopted general native development runner on ENG/Mat. ProfRod production fixed caller freezes main/make hetzner-ci. Runtime pomarci's fixed make verify must stay narrow. |
| Reservation | Start integrates claim-time admission against nonterminal attempt resource claims. | No separate reserve/renew/release endpoint or durable pre-dispatch claim token. Never use fits_current as a reservation. No host-exclusive execution lock in the proposed provider contract. |
| Lookup | GET /v1/attempts/{id}, and caller-filtered GET /v1/attempts. Existing ID returns409 on another POST. | Duplicate refusal is not replay-safe idempotency. Helper cmd.Start precedes table save in manager.go; ambiguous start plus missing record cannot prove no execution. Do not retry elsewhere or choose a new ID. |
| Reconcile | GET /v1/reconcile and GET /v1/vm-orphans are host-wide owner/fully authorized reads; startup uses saved PID/start identity. | Not an admitted cross-host scheduler route. No durable pre-launch request digest plus incarnation/result lookup proof sufficient for lost-start failover. |
| Live progress | Approved6e13 adds progress to existing authorized GET /v1/attempts/{id}; pomar.attempt-progress/v1, bounded16KiB provisional log tail, bounded256KiB registry observation, observed_at, offsets/quiet age, explicit unknowns. | Pending installation. Snapshot tail is not a lossless sequenced streaming log, signed result or stall proof. Workload marker sequence is untrusted workload data. |
| Final logs | GET /v1/attempts/{id}/log after terminal recording, signed served-byte digest/truncation metadata. | Final-only; live404 is not empty output. No replay cursor stream implemented. |
| Results/artifacts | GET /v1/attempts/{id}/result returns original signed document bytes encoded in reply; outputs/{name} returns named bytes with digest/size bound by terminal result. | Consumer independently pins manager public key and exact inputs/tools/source/class. Invalid/missing signature is incomplete, never green. Outputs are guest /pomar/outputs files, not an arbitrary host artifact directory. |
| Stop | POST /v1/attempts/{id}/stop is class-authorized on ordinary API. | A fixed caller can expose a narrower operation set. Cancellation must target owned attempt and wait for terminal observation; no broader grant inferred. |
| Accounting | created/ended, exit/reason/source/pins, local started_by_uid, informational peaks. | No stable organisational seat/SOW field or measured process-tree user/system CPU settlement. Requested vCPU times wall is an estimate, not CPU consumption. Missing CPU must be null/unavailable, never0. |

Transport is HTTP over local Unix sockets, with kernel peer UID and class allow-list authorization;
shared UID503 is not a seat principal. There is no adopted remote Tailscale HTTP runner merely
because a host is reachable. An approved fixed remote broker/recipient binding and its independent
identity remain an owner provisioning boundary. This contract supplies no private socket route,
credential, new grant or production activation. Mat signing is not a Mat installed runner.

## Proposed first provider increment for review

Runtime owns provider registry, host selection, fair placement/wait reasons, protected-window
policy and durable job journal. Pomar owns atomic per-host resource claims and execution.
Use one durable reserve-and-start operation initially: persist original attempt ID, request digest,
caller principal/SOW/source/resource envelope and provider incarnation BEFORE launch; reconcile
that original identity without replay. Reject the same ID with different digest. Reserve against
CPU/memory/scratch plus enrolled native and retained workloads under a short claim mutex, not
an execution lock. Every start rechecks generation, policy and actual fit.

Provider identity/freshness is an explicit independently bound host/incarnation plus observation
time and expiry. Unknown physical or external demand is a named incomplete-capacity refusal,
not an optimistic zero. Return stream frames with attempt/sequence/byte-offset and bounded
replay, terminal signed result/artifact digests, and measured process-tree CPU when supported.
Missing CPU accounting remains explicitly unavailable. Preserve original execution status
separately from transport failure and ledger settlement once per actual attempt.

First effectful implementation requires this interface's owner/Council review and a named
adopted native development runner binding. Until then Runtime should return unsupported-runner,
unsupported-command, unknown-capacity or unknown-start as appropriate. The former dt-host-lock
wrapper is not this scheduler. Do not silently fall back to Mat. Enforce Runtime's protected
[2026-10-13T12:45:00Z,2026-10-13T14:45:00Z) window and predicted timeout overlap there.
Do not expose production ProfRod classes to unreviewed development sources.

Acceptance: two fitting jobs run concurrently, competing starts cannot oversubscribe; stale
incarnation/disk/identity refusals; unreachable pre-start alternate or named refusal; lost-start
reconciliation without duplicates; stream replay bounds; signature/artifact rejection; independent
seat/SOW accounting and protected-window refusal. Mock tests establish source behavior only.
