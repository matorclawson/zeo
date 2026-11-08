---
design: admitted-process-projection-v1
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
---

# Read-only admitted-process evidence for AX snapshots

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT for Council; no installed reader or AX exemption.

sow: zeo-rt#666. Architect ans_33247da189419069 explicitly rejects a global exclusive lease and requests a bounded read-only existing-coordinator extension. Pomar front-door contract665 was delivered first as sequenced. Consumer source proposal e4ef2259 is static only, with reader=None; it cannot supply its own authority. No paid AX run until the exact extension/consumer are reviewed, qualified and adopted, with separate spend approval.

QUESTION:
Can the existing ENG admission service expose fresh, complete, identity-bound process membership for its RUNNING originals, allowing AX to disregard exactly other admitted work while retaining fail-closed detection of candidate escapes and unknown same-UID processes?

APPROACHES:
- name: Add a bounded read-only projection to the existing coordinator
  evidence: Source dbe1ef9952d14e5f0271b1beb1b5d4778df7328e already has authenticated Unix peer UID/PID, durable Request identity, claim lifecycle, native process_group and verify-held ancestry. It lacks a qualified process-membership view and stable consumed freshness/incarnation contract.
  tradeoff: Reuses ownership and state; needs precise native identity and temporal coverage, while preserving parallel admission. Recommended.
- name: Exempt bare PGIDs copied from current status or caller files
  evidence: Current status exposes numeric groups but PID reuse, stale state, unobserved membership and candidate escapes can invalidate the inference. GET/v1/status also calls tick and persist in server.go, so it is not a purely observational implementation to copy.
  tradeoff: Rejected as an AX cleanup exception. No invented lease, global drain, old host mutex or peer stopping.

NOT DECIDING HERE:
No source implementation, service/helper upgrade, exclusive admission, key/provider call, paid run, foreign-account access, profile change, signal or candidate binding. This is cooperative ordinary-native evidence, not hostile-UID isolation, a signed result producer or a permission to ignore arbitrary ancestry.

## Producer and read contract

Proposed interface: `zeo ci capacity admitted-processes --root ROOT --json` and the operational helper equivalent, served on the EXISTING Unix socket by a new GET projection. Name and envelope require owner/Council agreement; neither exists today. Authenticate the native peer with existing policy, scope output to that caller's actual UID, and reveal only bounded lifecycle/process metadata, never tokens, argv/env, output bodies, private paths or provider state. Requester seat text is not an authentication principal.

The handler copies relevant claim state under the existing mutex, collects bounded native observations, then checks that the relevant claim identities/state are still coherent before returning. It MUST NOT call tick, schedule, submit, persist, grant, end, retain, reconcile, signal, extend an original, create a lock or change a reservation. Existing admission/resource scheduling semantics remain intact. A durable-state fault, legacy/retained uncertainty or failed observation yields incomplete/UNKNOWN, not an empty eligible set. Expensive native reads have a finite deadline and do not hold the scheduler mutex across process enumeration.

Envelope `zeo.admitted-processes/v1` binds native host/boot identity, coordinator incarnation, schema/source implementation identity, observation start/end and monotonic clock basis, relevant mutation revision, explicit completeness/coverage/gaps, actual caller UID, and bounded rows. Proposed initial limits: at most512 claims and4096 process rows,2MiB wire response and2s collection/freshness budget. These are review proposals, not installed constants. No truncation, future timestamp, cross-host/boot/service replay or unrecognised revision/clock conversion may be accepted. A consumer checks local monotonic receipt timing as well as producer times; wall-clock correction cannot renew stale coverage. If consistent before/after proof cannot be obtained under churn, refuse conservatively rather than expanding bounds or exemptions.

## Exact claim and membership evidence

Each eligible peer claim must be RUNNING with positive registered group and bind original job/id, actual UID, authenticated request PID/native birth, command digest, stable claim generation, admitted/start occurrence and exact group leader/session identity. Native identity includes a non-ambiguous kernel birth discriminator, not a numeric PID/PGID or seconds-only display time. Missing legacy identity metadata is UNSUPPORTED/UNKNOWN, not permission to infer it from a current occupant of a reused PID.

Every returned process row binds UID, PID, PPID, PGID, SID/native session and native birth to that exact running peer claim under live native membership/parentage checks. It must be independently tied to the registered group/root; merely sharing a label, environment field or convenient ancestor is insufficient. If the leader/root disappears, reparenting loses attribution, identity changes or a row cannot be read, that row is not an eligible exemption. Native parent/group checks must guard PID recycling and races; uncertain collection/revalidation produces a named gap. Reuse existing native identity mechanisms through a reviewed provider interface; do not add a privileged process scanner or inspect other users' private stores.

If stronger root/group identity must be captured at the existing start write to support this read projection, make that additive identity metadata explicit in source review; it changes no admission/lifecycle decisions. Do not represent a new start-time observation as a read-only side effect. Existing claims without the required identity remain explicit gaps until their original lifecycle ends normally or a separately admitted observation establishes the binding; no retroactive invented birth.

## AX before/after consumption

AX obtains fresh projection evidence around each native candidate check and preserves the exact observation pair with its result. Only a row whose complete native identity matches the local observed process and belongs to ANOTHER exactly admitted RUNNING original may be classified as unrelated peer work. The AX original, candidate evaluator/worker/session and their descendants are NEVER exempted, even if they appear under the AX coordinator claim. Unadmitted or escaped/reparented processes, wrong UID/claim/session, stale/reused identities and incomplete/error coverage still yield CandidateLifecycleUnknown and stop before another provider call.

New or exiting peer work during the pair must be accounted for by fresh coherent native evidence and lifecycle observations; a bare new group in the after-set is not enough. If the process existed only outside covered observations or its ownership transition cannot be proved, refuse. A failed reader is never equivalent to no peers. No blanket UID exclusion, caller-supplied JSON/file override, catch-and-continue, arbitrary ancestor exception or synthetic snapshot substitute in the native proof. The consumer may use mocks only for clearly labelled unit tests, never as actual host coverage.

This is attribution within an admitted cooperative host policy. A same-UID hostile actor can attack shared state/processes; the projection does not create credential isolation or justify sharing a signer/provider key. Existing key transport/redaction, trusted grader, candidate cleanup/escape detection, budget and dispatch-uncertainty gates remain required. No new paid approval follows from a reader becoming available.

## Ownership, fixtures and adoption

Runtime owns existing-coordinator producer semantics, sensitive operational custody and installation. Rasa-bench may implement agreed ordinary consumer/source fixtures through requester contribution after this shape is agreed, without inventing an endpoint or exemption. Exact base is the qualified capacity654 source dbe1ef99, with any later source delta independently enumerated; helper26d1 alone is not a Runtime managed release. Council reviews producer/consumer together, including source and native gates. The native owner adopts the exact qualified helper/service change only through the existing scoped route, with originals and resource accounting preserved.

Fixtures: one admitted peer genuinely excluded; own AX group never excluded; unrelated unadmitted process; candidate setsid/setpgid escape; PID/PGID reuse; missing root/legacy birth; reparenting; wrong peer UID; stale/future/replayed clock/boot/incarnation/revision; peer starts/exits between observations; missing/incomplete/oversized response; native permission/error/timeout; durable-state fault; and simultaneous resource admissions unchanged. Prove the new GET causes zero scheduling/journal mutation and returns explicit unknowns, not false healthy emptiness. Actual integration must overlap a harmless cooperative peer and a synthetic AX candidate under one existing coordinator; no foreign jobs stopped, real key or provider used. Until those exact receipts and consumer binding exist, native AX remains NOT_RUN and no paid trial is released.
