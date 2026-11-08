---
created: "2026-10-20"
done_when: Exact-head required Messenger gates and meaningful atomic mailbox request replay/alias collision/unauthorized/recovery/client authentication tests exit0 in admitted worker; Council accepts service capability and both components demonstrate all seven verbatim onboarding acceptance cases below
genre: sow
lifecycle: DESIGN-MEMO
"n": 32
project: zeomessenger
requested_by: operator directive 2026-10-20 Architect msg-architect-20261020T022257Z-a0b08a exact onboarding decision0bfd8fc0c767
restaufwand: 4
rev: 1
schema_rev: 17
seat: zeomessenger
sow: zeomessenger
sow_repo: rodriveracom/org-zeroemployeeorg
status: HELD
updated: "2026-10-20"
work_repo: rodriveracom/zeomessenger
your_next: Inspect existing service identity/registry/relay-register/store/SDK/CLI interfaces and active writer; bind versioned mailbox ensure/inspect/doctor contract and exact source partition with Runtime owner; implement one authoritative transactional service path.
---

# zeomessenger-SOW-32 — service mailbox provisioning API, SDK and CLI

sow: zeomessenger-SOW-32

## Actual allocation and one-repository boundary

Architect msg-architect-20261020T022257Z-a0b08a at2026-10-20T02:22:57.833825Z directs a NEW zeomessenger SOW for mailbox API, SDK, CLI and mailbox.provision enforcement, one work_repo rodriveracom/zeomessenger, independent Council review. Supported installed mint actually returned reserved:true n32 and this path. No identity number was hand-selected. Runtime owner zeo-rt-seats implements connected onboarding under SAMEzeo-rt-seats-SOW-01rev3, lifecycle receiving zeo-rt; this Messenger SOW does not authorize Runtime repository edits or transfer durable identity authority.

Read full6329B operator decision SHA2560bfd8fc0c767c61a209ab931bc6527e51e146bcf847ab8544761e0545023435f at /Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-operator-2026-10-20-seat-onboarding-and-mailbox-provisioning-v1.md. It supersedes the00:39 route requiring operator to type authorization in another seat's conversation. That step is withdrawn; the supported operation replaces it, not a new manual registration path. Documentary HELD is the issued active mandate handoff, not protected activation or an extra permission prerequisite. No implementation exists merely because its intended command is named.

## Service-owned provisioning contract

Owner zeomessenger delivers versioned API and maintained SDK backing intended zmsg mailbox ensure --seat-id <id> --alias <name> --request-id <op> --json, zmsg mailbox inspect --seat-id <id> --json, zmsg doctor --seat-id <id> --json. These commands DO NOT EXIST at issuance. Inspect actual service/storage/client/CLI identity interfaces and existing relay register logic; move/reuse the actual logic behind the service when present, no duplication or direct client database/file mutation. Bind exact versioning/framing/errors and compatible Runtime SDK use with Seats/Root, normal service owner architectural receiving and Council independent review. Do not guess live schema or bypass active work; record actual immutable base/current source partition/no-competing-writer before changes, preserving existing Messenger31 and other owners' active operations.

The service verifies registered durable seat ids from existing Runtime issuer/registry authority. Mailbox creation is never identity issuance. Atomic service transaction creates mailbox plus aliases or returns unchanged, without deleting/merging mail, delivery state or existing resources. Alias held by another identity and unknown seat fail without changing ownership. Same request id+same exact payload replays recorded result; same id+different payload conflicts. Define meaningful request scope/identity and concurrency serialization against actual maintained store; tests cover crash/partial writes/retry/concurrent alias contention, not only a happy-path CLI wrapper. No silent alias transfer, inbox merge or recreation. No running session is necessary to provision; launch failure elsewhere never deletes mailbox/mail.

Caller authenticates through established service identity. Enforce a bounded mailbox.provision capability for organization and registered seats, granted to Runtime provisioning identity only through existing approval mechanism, reviewed once by Council. A tmux name, environment variable or 'operator here' text confers no authority. Ordinary seats cannot selfgrant/create identities/read foreign inboxes. Provisioning gives no inbox-read right; authenticated seat/session binding governs recipient access. SDK/CLI are service clients, never an alternate identity/privilege/store authority. No credential/key/actor grant occurs through issuance. A genuinely required one-time platform permission change is prepared exactly with existing approval ref and Runtime resumes the same scoped operation, not another conversation or resubmitted parameters; no denial evasion.

Use structured results for operation id, stable seat/mailbox ids, canonicalname+aliases, created/unchanged/conflict/failure, completed/pendingsteps and nextaction, with typed unknownidentity/aliasconflict/insufficientauthority/unavailableservice/incompatibleconfiguration. Never expose credentials in output/logs. Distinguish mailbox provisioned, client authenticated, inbox accessible, assignment delivered, seat acknowledged and work started. Owning an API mailbox record is not usable seat acceptance.

## First use, validation and independent receiving

First delivery provisions zeocontrolling-maintainer, dt-comic-slides-maintainer, dt-hud-maintainer and dt-animated-comics-maintainer through the supported operation. If zeocontrolling was already assigned, preserve it as compatibility alias of the canonical controlling seat, no second Controlling identity. Existing approved names/ownership/mail remain; do not contact guessed aliases or register by conversation. Runtime prepares workspace/profiles/launch and assignments under its separate SOW; Council/merger actual registers and Messenger wake/session binding retain their owners. This service supports future onboarding as the standard path, not a one-off four-row patch.

Inspect current repository AGENTS/contribution/gates and actual source interfaces, create isolated worktree/branch, coordinate exact writer partition and SDK contract, run required exact-head tests/gates only in admitted worker. Meaningful tests cover no-session ensure, samepayloadreplay/differentpayloadconflict, unknownseat, aliascollision/concurrency, unauthorized and selfgrant refusal, original messages/delivery-state preservation, transaction crash recovery and authenticated recipient access. Required integration demonstrates all seven verbatim acceptance cases below with Runtime. No source/test/native run, service migration/config/register/grant/session/host effect or actual credential handling claimed by issuer.

Every applicable implementation commit and PR description includes standalone sow: zeomessenger-SOW-32. Normal governed source publication and independent Council review/signature/receiving apply; no selfapproval, trusted-source direct push or actor/tool/session/path change after refusal. Existing work/resources remain; follow actual supported capability approval for any one-time permission and retain precise denial otherwise. Continue covered investigation and reviewable nonconflicting implementation while a concrete external dependency is resolved. A missing caller adapter/capability is coordinated implementation work, not a reason for repeated operator authorization.

## Governing decision retained in full — acceptance verbatim

**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# Operator decision, 2026-10-20 about 02:20Z: seat onboarding is a supported operation; mailboxes are provisioned by software, never by conversation

Recorded by the Architect at 02:22Z from the operator's message in chat. **Supersedes** the Architect's 00:39Z route, which asked the operator to type an authorization into the zeomessenger session to register four mailboxes. That step is withdrawn from his page.

## The operator's words (core)

> "Replace this conversational mailbox-registration process with a supported CLI/API operation. I already instructed you to create these seats. Mailbox provisioning is part of that onboarding. Do not ask me to visit the Messenger maintainer's session and repeat the instruction." ... "The commands below specify the intended interface; do not claim they exist until implemented."

## What is decided

### 1. Runtime owns complete seat onboarding

The intended entry point is `zeo seat onboard --spec seats/new-product-seats.json --json`; it does NOT exist yet. The spec names the canonical seat ids, names, roles, approved mandates, profiles and host assignments. Runtime performs or reconciles each of these steps:
1. register the durable seat identity;
2. provision its Messenger mailbox;
3. apply its permitted aliases and access policy;
4. prepare its workspace and effective environment profile;
5. bind and launch its session through the supported adapter;
6. verify authenticated inbox access and deliver the initial assignment.

Rules:
- It uses the existing identity issuer and registry contracts; mailbox creation never becomes a second identity authority.
- A mailbox can be provisioned while the seat has no running session.
- A launch failure never destroys the seat or its mail.
- Runtime records onboarding progress durably, and a rerun resumes at the incomplete step.
- There is no distributed transaction across services, and successful resources are never deleted as an automatic rollback.

### 2. Messenger exposes mailbox provisioning directly

The intended commands are `zmsg mailbox ensure --seat-id <id> --alias <name> --request-id <op> --json`, `zmsg mailbox inspect --seat-id <id> --json` and `zmsg doctor --seat-id <id> --json`; they do NOT exist yet.
- They call a versioned Messenger API through its SDK, and the service writes the authoritative mailbox records. No client touches mailbox files or databases directly.
- If `zeo relay register` already holds the logic, it moves behind this service interface. It is not duplicated.

### 3. Idempotent and transactional

`ensure`:
- creates a missing mailbox for a registered seat;
- returns `unchanged` when the configuration already exists;
- preserves every message and all delivery state;
- rejects an alias held by another identity;
- rejects unknown seat ids;
- never merges mailboxes or transfers aliases silently.

The mailbox and its aliases are created atomically inside Messenger. A repeated request id with the same payload returns the recorded result; the same request id with a different payload is a conflict.

### 4. Authorize the operation, not a conversation

- The caller authenticates through the established service identity mechanism.
- A bounded capability, for example `mailbox.provision`, is scoped to the organization and to registered seats. It is granted to Runtime's provisioning identity through the existing approval mechanism.
- Messenger enforces that capability. A tmux name, an environment variable or the text "operator here" grants nothing.
- Ordinary seats cannot create identities, read other inboxes or grant themselves provisioning rights.
- Creating a mailbox gives no right to read it; recipient access follows the authenticated seat and session binding.
- If the execution platform truly needs a one-time permission change, that exact change is prepared once, for the supported operation. There are no per-mailbox conversational approvals, and the CLI is never a way around an existing denial.

### 5. Structured results and typed failures

**Results** contain:
- the operation id;
- the stable seat and mailbox ids;
- the canonical name and aliases;
- one of `created`, `unchanged`, `conflict` or a failure;
- the completed and pending onboarding steps;
- the next actionable step.

**Typed failures:** unknown identity, alias conflict, insufficient authority, unavailable service, incompatible configuration.

Credentials never appear in output or logs. Where approval is truly required, the result carries an approval reference bound to the exact operation and scope, and Runtime resumes after approval; the operator never resends parameters in another session.

### 6. Provisioning is not readiness

These six are reported separately: mailbox provisioned, client authenticated, inbox accessible, assignment delivered, seat acknowledged, work started.

### 7. First use: the four pending seats

The four seats are zeocontrolling-maintainer, dt-comic-slides-maintainer, dt-hud-maintainer and dt-animated-comics-maintainer.
- `zeocontrolling` becomes a compatibility alias of zeocontrolling-maintainer if that name was already assigned. There is no second Controlling seat.
- After this delivery, the operation is the standard provisioning path for every future seat.

## Acceptance (all must be demonstrated, not asserted)

1. All four mailboxes are provisioned through the supported operation.
2. A rerun creates no duplicate identities or mailboxes.
3. An alias collision is rejected without changing existing ownership.
4. An unauthorized caller is refused.
5. Onboarding recovers after an interruption.
6. Each seat authenticates and receives its assignment.
7. None of it requires the Messenger maintainer's conversational session.

## Owners

- **Runtime**: zeo-rt-seats implements `zeo seat onboard` under zeo-rt-seats-SOW-01, extended by this record; zeo-rt receives the lifecycle part.
- **Messenger**: zeomessenger implements the mailbox API, the SDK, the CLI and the `mailbox.provision` capability enforcement.
- **The council**: reviews both components, and the one capability grant through the existing approval mechanism.
- **zeo-rt-ledger**: issues the SOW coverage.
- **The Architect**: tracks the work and reports demonstrated acceptance, never a claim before it.


## Receiving checkpoint

All seven acceptance items above are copied verbatim and must be demonstrated, not asserted. Owner next receives this actual new SOW32, binds current source/one writer/API+SDK+CLI/capability contract with RuntimeSeats/Root and produces a reviewable authoritative service implementation. Independent documentary receiving is separate from code, capability, installed service and consuming-seat readiness. All decisions/ruling requests in this filing are in this SOW chain: yes. No duplicateidentity, new account, actor/host/credential grant, test receipt or live effect inferred from this record.
