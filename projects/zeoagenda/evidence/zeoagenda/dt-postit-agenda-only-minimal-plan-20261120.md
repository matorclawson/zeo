# Agenda-only minimal one-shot callback: fastest honest plan

November 20, 2026, 18:50 UTC direction. Status: proposed implementation plan;
checkpoint dates are targets conditional on the stated inputs, not promises or
claims of running code. Agenda is the only scheduling path. All Buffer, Postiz
and other third-party scheduler proposals are WITHDRAWN, including a stopgap.

## Smallest coherent delivery

One authenticated consumer, one fixed callback destination, one-shot explicit
UTC instant with a validated IANA display zone, and one immutable job/delivery
identity. API: create and inspect a job; no reschedule, recurrence, account-wide
batching or full calendar planner in this first slice. No hidden Todo/message
bridge and no social credentials in Agenda. dt-postit owns post revisions,
approvals and its publication inbox. Connect owns social-network calls.

Agenda will implement in Go: typed bounded job persistence and strict reopen
validation; original request replay/conflict handling; a durable due/attempt
state machine; fixed-route callback delivery with bounded timeout/retries and
unknown-outcome preservation; create/inspect and fixed worker entrypoints; unit,
race and crash-boundary controls; a CHANGELOG entry in the behavior PR. Preserve
existing tasks, journal ownership and budget/error semantics. The binding to a
real caller/host is separate from a passing source fixture.

An OS timer owned by Runtime/Scheduler invokes the fixed programmatic Agenda
worker/dispatch entrypoint. It does not wake a seat or run a model. dt-postit
runs no cron. If the worker connects to the Agenda daemon, that private command
must have its own admitted service-caller binding; a path or same UID is not a
grant. If the journal is single-writer, the worker must use that writer instead
of opening a second concurrent direct store. No arbitrary executable or callback
URL enters a job payload.

Callback acknowledgement follows a durable dt-postit inbox commit keyed by
consumer+delivery_id+digest; retries replay the same event and original receipt.
Timeout/response loss stays unknown. First slice can safely refuse new jobs if
unavailable rather than claim scheduling accepted. Due-time expiry and unknown
previous effects are distinct; do not label an uncertain post as missed and
create another logical post. callback-delivered is not socially-published.

## Dated checkpoints (all UTC)

| Target checkpoint | Inspectable result | Dependency / fail condition |
|---|---|---|
| Fri Nov 20, 19:15 | Freeze minimal create/inspect/event schemas, expiry/duplicate rules and who owns each source slice | Builder supplies fixed callback and durable inbox contract; Runtime/Connect identify actual auth/timer bindings. If absent, freeze pure domain types only and report missing inputs. |
| Fri Nov 20, 20:30 | Concrete implementation claim and revised critical path, with received owner inputs and source progress | Existing readiness deadline. Do not conceal missing service principal, callback verification or publication permission behind a code estimate. |
| Fri Nov 20, 23:30 | Review-ready Agenda one-shot source branch/PR with meaningful controls and CHANGELOG | Target if schema/auth boundaries are frozen by19:15; source may use mocked ports, but mocks are labeled. No build/test on Mac; exact source sent once to Connect Linux gate. |
| Sat Nov 21, 02:00 | Original exact Linux gate receipt plus independent two-vendor source review receiving | Target subject to admitted gate capacity and reviewers. Failures require repair and new-head evidence; no skip or inherited gate. |
| Sat Nov 21, 07:00 | Signed/merged source plus Runtime-owned installed binary, config and OS timer receipts | Earliest deployment checkpoint, not a maintainer install promise. Only after gates/readers/signature/merger and actual principal/state/auth acceptance. |
| Sat Nov 21, 09:00 | Real authenticated non-public-effect callback: new job, firing, durable inbox receipt, duplicate/restart/down-consumer controls | Acceptance must use real transport and installed worker, not only mocked source. No human/seat required for scheduling, timing or callback receipt. |
| Sat Nov 21, 12:00 | Earliest supervised real-post trial, if Connect account/operation and approval are available | Callback receipt alone is not acceptance. Human approval at fire time may remain required by current Connect policy; actual publication receipt is needed. |

These targets are aggressive. At19:15/20:30 report the exact missing item and
revise the next checkpoint rather than treating time passage as admission. The
previous assessment remains true: no existing adopted generic callback service
can simply be enabled. This plan builds a narrow new one; it is not "already
works tomorrow". No second review queue or unadmitted gate is created here.

## What is needed to start tonight

**Runtime and Scheduler — actual hosting/binding inputs, not only rendered files:**

- The approved service host and service principal/user; private canonical state
  root, Unix listener/caller ownership, storage behavior and installer owner.
- A fixed OS-timer-to-worker invocation and bounds, overlap/lease policy,
  restart/catch-up and clock-health behavior; schedule activation independent
  of any seat. Existing message-only guarded timer is not an activated callback
  engine. Owner may adopt a new fixed worker slice; do not open arbitrary scripts.
- Concrete callback authentication/profile and private credential/reference
  provisioning if needed. A minimal standard-library per-consumer integrity key
  or an existing protected transport is a design option only after owner accepts
  it; no secret is sent in mail. The builder must verify the actual profile.
- Who installs, rolls back and supplies the first fire/readback receipts and
  observed restart/down-consumer result. No agent self-installs a live service.

**Connect — identity/operation contract and actual publication boundary:**

- Exact supported caller proof for dt-postit's own paired-device grant reaching
  the Agenda create/inspect service, or a narrowly scoped forwarding operation
  with an owner claim if it is new. Do not forward an owner string as authority
  or pretend a device token is automatically accepted by Agenda.
- Per-consumer callback transport compatibility; Connect currently reports no
  generic caller webhook, so new code/binding must be named rather than assumed.
- Supported social operation, allowlist/account/grant and actual owner approval
  workflow. The18:41 credential ruling allows dt-postit's own Connect device
  credential under its own user; social credentials and storage keys remain
  outside the app. No provider is invoked as part of planning.

**dt-postit builder / Architect — consumer inputs and scope confirmation:**

- Fixed callback route, event schema, durable atomic inbox/outbox, same-event
  acknowledgement/reconciliation behavior, current post revision and approval
  checks. A mock route is useful for development but not installation evidence.
- One tiny approved non-posting test event for first live callback, followed by
  a specifically authorized real account/post trial. No guessed target/account.
- Prioritize this source slice and owning bindings tonight. Full reschedule,
  recurrence and generic multi-consumer features stay outside the first PR.

Requests for these exact inputs are STORED to Runtime/Scheduler and Connect
under the existing dt-postit case. No new installation, secret, social call or
source gate has been requested without a frozen artifact.

## Current approval limit, kept explicit

A native Agenda callback can fire unattended and enqueue a publish intent.
It cannot make an old content approval authorize a new social write at T under
Connect's present five-minute per-request human approval policy. A supervised
first post may require the owner at T, then the SAME Connect request/key after
approval. That is attended publication, not an invented unattended class.
If the operator requires unattended social posting, that is a separate explicit
Connect policy/implementation decision. It does not block source-level job and
callback work, but it blocks claiming unattended publication is delivered.

## Registration and acceptance

Next source work is isolated in zeoagenda from actual gold main, under one
registered new source SOW and branch, after the minimal interface partition is
fixed. This plan itself is a records-only SOW. No callback API, installed timer,
new service credential or supported endpoint is claimed by writing it. Existing
contracts and exact source/qualification evidence are preserved. The current
normal records carry remains separate from source authorization and cannot be
bypassed; the permitted directive-reference route remains available where needed.
