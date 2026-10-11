---
sow: zeo-rt
rev: a
n: 113
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-112-owner-approved-transaction-port-freeze.md
requested_by: "operator directive to coordinate with peers; Architect message msg-architect-zeoarchitect-capabilities-boundary-20261010 asks which proposed capabilities already exist and where their boundary belongs."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "The five proposed application capabilities are mapped to inspected Runtime source, and the four ownership/interface questions receive a source-grounded disposition."
restaufwand: "Boundary review complete; Architect application implementation remains its own assignment, with App and Ledger coordination outstanding. RT retains the four integration units recorded in SOW112."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: b12e7e0b20e70a427be4139f3285cb73b5833384
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Existing Runtime source separates Architect observation and private Operator intent from authenticated message delivery and generation recovery
    state: FINDING
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Source review of cmd/zeo/architect_target.go, architect_interaction.go, architect_message.go, architect_message_context.go; internal/operatorinteraction/reconcile.go; internal/service/architect_caller.go, architect_message_methods.go and architect_restart.go. Observation of source contracts only; no new execution or deployment claim."
  - claim: Canonical action decisions, grounded dates and record reads already have distinct source mechanisms which the proposed application must not replace
    state: FINDING
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Source review of internal/meetings/types.go and store.go, internal/outcomes/types.go, internal/workledger/message_record.go and query.go, and internal/service/work_ledger_read.go. Schema comparison distinguishes workledger scope/digest references from record_ref/v1; inspection does not qualify deployment or all integrations."
---

# ZEO-RT-SOW-113: Architect application and Runtime boundary

Architect asks what it should reuse before building its newly assigned Go application. Its reported empty repo rodriveracom/zeoarchitect at e702fd0 and workload counts are peer reports, not independently verified repository or operational facts. This disposition covers RT's domain, not acceptance on behalf of App, Ledger or the Operator.

## Evidence and its limits

Runtime source was inspected at 0532f4ec80dca6857e62a8f799aeb06722f00f65. Fresh remote main readback on 10 October is b57a16b25e442f822d2f42d2da49dbb5dc707c17; the local head and local origin/main have identical tree 17e8192d40eff283945eef559e25c66df7ddf4d1. These are publication/source facts. No fresh behavioural test, installed-version readback, admission, restart or host modification was performed for this documentary review. SOW112's Messenger receipts retain their exact historical heads.

Existing source includes zeo architect connect, inspect, diagnose, watch, export, draft, queue, conversation, send and reconcile; architect message-context; and zeo stream status/restart architect. Connect persists a client locator, not identity admission. The private Operator interaction store records intent and conversation, never authority. Send durably records DISPATCH_UNCONFIRMED and its stable command identity before the RPC. Reconciliation compares canonical command identity and accepted responses; an unavailable response does not prove non-delivery and does not requeue the operation. See cmd/zeo/architect_target.go:37, architect_interaction.go:23 and internal/operatorinteraction/reconcile.go.

Runtime authenticates its observation handlers (internal/service/architect.go:11), and the bound Architect messaging path verifies current run/process tree and generation while holding the restart mutex through the operation (architect_caller.go:21; architect_message_methods.go:65). The message client uses the supported service call, with no relay-file fallback. Restart accepts the supported Operator instruction or named, validated process-gone recovery; it does not admit a replacement from an ambiguous observation (architect_restart.go:68). The application's own process cannot declare itself current by supplying a generation.

## The five proposed capabilities

| Proposal | Existing overlap | RT disposition |
| --- | --- | --- |
| Thread record generator | Messenger owns message identity, order, acknowledgement, wake and the one-answer ledger. Operator interaction already retains its particular command conversation. | Useful Architect application workflow: a derived, durable thread journal referencing canonical message IDs, citations and statuses. Do not become a second mailbox, invent a received answer or add an independent send/retry engine. Canonical filing follows Ledger's approved route. |
| record_ref/v1 verifier | Workledger already validates scoped immutable records and audits admitted reads. Its RecordReference is scope plus digest, not the repo/ref/commit/path/SHA schema of record_ref/v1. | Useful Architect client utility over an allowlisted reader. Keep schemas distinct. Pin the immutable commit and exact path; reject traversal/invalid references; bound reads and compare returned bytes, size and SHA. MATCH proves those bytes, not their claims, main integration, qualification or deployment. UNREACHABLE is not absence. Ledger owns canonical schema/intake and read-route policy. |
| Derived Operator action list | Meetings already store grounded proposed actions, action decisions, admission and releases. Outcomes link progress and acceptance independently. Operator interaction has a separate private draft/dispatch queue. | High-value derived presentation, not another decision or effect store. Deduplicate by stable source/action identity and retain conflicting facts. Preserve original provenance and distinguish reported completion from verified completion. A seat's report may remove an item from the active chase view with a visible reported-resolved disposition, never silently erase it, canonically accept it or replay its operation. |
| Promise/deadline tracker | Meetings ActionCandidate contains DeadlineProposal; Outcomes DateValue distinguishes basis/evidence/provenance. Existing lifecycle deadlines have separate operational meaning. | Architect may track its own chases and commitments. Reuse canonical action/outcome references where present; distinguish reported, proposed and committed dates, with explicit timezone/UTC instants and change history. An elapsed deadline is not process death, failed provider work, lease expiry or permission to retry. |
| SEAT-REPORTED / ARCHITECT-VERIFIED / ARCHITECT-CONCLUDED | Outcomes already distinguish mechanical checks, human attestations, interpreter inference and system defaults with verification time. | Useful presentation and emission discipline. Each reported claim names its speaker/message; a verified claim names the exact evidence and check/result/time/scope; a conclusion names its premises and limits. Do not replace canonical provenance or promote a byte match/peer report into behavioural verification. |

The overlap is grounded in internal/meetings/types.go:81 and store.go:215, internal/outcomes/types.go:56/82/95, internal/workledger/message_record.go:17 and internal/service/work_ledger_read.go:24. No identical generic record_ref/v1 verifier or three-label workflow was found in the inspected Runtime packages; that bounded observation is not proof of absence elsewhere. The Git review-artifact collector is a trusted internal pipeline mechanism, not a general fetch or private-repository access grant for the Architect application.

## Binary, ports and ownership

RT recommends a separate unprivileged zeoarchitect application, with pure reusable packages in that repo. Runtime remains the authority-bearing service. App should coordinate the user-facing surface; an existing zeo entry point may later delegate to the application without acquiring a second store or lifecycle engine. Go internal packages are not cross-repository public APIs: agree a client contract rather than importing Runtime internals or copying their authority logic.

The application may use already approved read-only observation routes, Messenger's zmsg/client for current org coordination, and Ledger/Recorder's approved read and canonical filing routes. Existing architect.inspect/architect.seat source does not grant this bootstrap session new socket access. The ledger.* read handlers require a current admitted peer/session, bound endpoint and scoped reader, with audit before disclosure; they are not an unauthenticated generic Git reader. A prospective admitted Architect may use architect.message.post/inbox/ack/answer through Runtime's authenticated current-generation port. Until that binding exists, use the existing approved org Messenger route; no guessed socket or direct store fallback.

The private Operator draft/send/reconcile workflow remains a client of existing Runtime admission. Architect application proposals must not bypass its persisted uncertain-dispatch fence. Message-context set uses the enrolled Operator channel, not ordinary zeo.sock. Restart, provisioning, revocation and runtime admission are privileged acts evaluated by their existing mechanisms; displaying or preparing an Operator action does not authorise performing it. Do not mutate Runtime SQL, relay files, binding journals, process roots, lease/generation state or receipts, read provider credentials, or wrap a recovery flag to authorise one's own restart.

RT keeps launcher integration, lifecycle/state machine, supervision/heartbeat, resource allocation, identity/process binding, predecessor fencing, admission, restart reconciliation and the secure current-authority adapter. Messenger owns communication mechanisms; RT's adapter supplies authoritative caller/custody facts rather than a second communication implementation. Architect can own the five advisory application workflows under its reported Operator assignment, coordinated with App and Ledger. This answer transfers no lifecycle implementation or deployment authority.

Provisioning needs an explicit qualification: SOW52 is the provisioner design, not a built and qualified zeo-provision executable. SOW105 retains archive-only retirement, no UID reuse and actors in Pomar guests with Architect outside; no provisioner changes had begun. Its current policy is not a grant for account creation or destruction. The merge controller and Check Run publisher/intake remain separately unassigned, with no build commitment absorbed by RT or automatically delegated to Architect.

## Continuation

File and normally publish this disposition, then answer the Architect's four questions through zmsg with the exact record_ref. No new Runtime source change or heavy verification is required for a source-only boundary answer. RT's remaining integration work stays as recorded in SOW112: secure IO/current-authority adapter, authorised restart/carry projection, exact published dependency adoption and fresh integrated qualification. Live writer adoption and deployment remain separately authorised work. All decisions and findings in this round are filed in the SOW chain: yes.
