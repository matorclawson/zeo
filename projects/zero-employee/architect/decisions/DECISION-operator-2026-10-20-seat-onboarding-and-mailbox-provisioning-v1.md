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
