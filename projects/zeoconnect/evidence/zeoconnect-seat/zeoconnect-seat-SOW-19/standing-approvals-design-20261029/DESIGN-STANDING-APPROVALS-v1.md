**Created:** 2026-10-29 · **Status:** DESIGN for the council (due 18:00Z); NOT BUILT

sow: zeoconnect-seat-SOW-19. Answers the operator's direction of 2026-10-29 02:27Z (approvals by time, default 90 days, renewable, revocable; every call still logged and visible), relayed by the Architect (msg-architect-architect_time_based_grants). Replaces the episode-bundle proposal. Facts about today's code are from gold main e16e890a (read, not run).

## 1. What exists today

- An owner gives an **application** connections (`application_connections`), and those grants end at `applications.grants_expire_at` (90 days).
- An owner allows, per connection, which operations the application may ASK for (`application_operation_grants`: state, revision; rows are never deleted).
- Every write effect still needs **a person's exact browser approval per call** (`/approvals/{id}`, the preview shows the exact request), then a repeat of the call with the same key confirms. Reads need none.

So today an application that uploads four things per episode costs the operator four clicks per episode. The direction is to approve **once, by time**, not per item.

## 2. The proposal: a standing approval

A **standing approval** is an owner's recorded decision that **application A may perform operation O on connection C, within constraint K, up to R times a day, until T**.

- **Duration.** The owner chooses 7, 30 or 90 days (default 90). One decision never runs past `applications.grants_expire_at` or 90 days, whichever is first. **Renewal** is a new decision by an owner (no automatic renewal); WEB shows "ends in N days" from 14 days before, and after the end calls fall back to per-call approval.
- **Revocation.** An owner stops it at any time on the application's page (its own page, not on an overview). It takes effect on the next call: the Broker reads the decision from the database on every call, with no cache. It also ends, with no owner action, when the application, the connection or the device is revoked, when the connection's grant expires, or when the dispatch control is off.
- **Who.** Only an owner of the organisation, checked in the database function that writes it (as the operation grants are), with the actor named in the connection log.
- **Eligibility is a closed list in code.** Each eligible operation names a **constraint schema**. An operation not on the list can never be put under a standing approval, whatever an owner clicks; adding to the list is a code change with the council's read. The grant stores the constraint chosen, the Broker checks the request against it at call time.
- **A request outside the constraint is not refused; it needs the per-call approval** it needs today. Nothing is silently widened, and the application still works with an owner click.

### 2.1 Proposed first eligible list (YouTube; other channels follow the feasibility table)

| Operation | Constraint a standing approval carries | Why it is reversible/low-risk |
|---|---|---|
| `youtube.video.upload_session.create` | privacy = private; no `publish_at`; `notify_subscribers` false; size at most a stated cap | a private video is seen by nobody until the owner changes it |
| `youtube.thumbnail.upload_session.create` | image types and size as today | changes a thumbnail on a private video |
| `youtube.caption.upload_session.create` | as today | |
| `youtube.playlist.item.add` | playlist ids named in the approval | adds to a chosen list only |
| `youtube.video.status.update` | target privacy = private only | going unlisted or public stays per-call |

Making a video unlisted, public or scheduled, deleting, sending a mailing, or spending money is **never** standing-eligible in this version. Channels whose posts are public by nature (X, LinkedIn, Bluesky, Mastodon, Threads and so on) are a **council decision**, recommended as: eligible only with a low daily cap and a short hold (a posted item waits N minutes before it goes out, cancellable), because there is no private state to fall back on.

### 2.2 The call path (Broker)

1. An effect operation arrives (idempotency key as today).
2. Look for an **active** standing approval for (application, connection, operation): state active, now before its end, not past the connection grant, revision current.
3. Check the constraint against the request body, and the **daily cap** against the invocation log (calls under that approval in the last 24 hours).
4. If all hold, the Broker writes the same approval record a person's click would, with the **same exact preview text**, with `decided_by = standing:<approval id>` instead of a person, and dispatches. If any step fails, the answer is `approval_required` exactly as today.
5. The invocation log and the connection log record every call: application, device, operation, key, preview digest, and the standing approval id.

### 2.3 Visibility

- The application's page lists its standing approvals (what, until when, who gave it, calls so far, today's count against the cap).
- A page of **recent calls made under standing approvals** (time, application, operation, the preview text, outcome), kept as long as the invocation log is.
- A banner for an approval ending within 14 days. (Notifying an owner by mail or message is a later step; no sender exists for it today.)

## 3. Data model and what needs a migration

A new table `application_standing_approvals` (application, connection, operation, constraint document, daily cap, state, revision, decided_by issuer/subject, decided_at, ends_at), with row security and writes only through WEB's owner-checked function, as `application_operation_grants`; plus a column on the approval record for the deciding source. **That is a migration, so it needs the PostgreSQL venue receipt** (make verify enforces it). The venue is blocked today (native PG17 route), so the build is gated on it, not on design.

## 4. Threats and what answers them

| Threat | Answer |
|---|---|
| A stolen or compromised application device publishes for up to 90 days | constraint (private only for YouTube); daily cap; revocation effective on the next call; device/application/connection revoke ends it; every call visible on the activity page |
| A caller sends a request just inside the constraint, again and again | daily cap per approval; the cap counts from the invocation log, not from a counter the caller can reset |
| An owner approves more than meant | the approval screen states, in plain words, the operations, the constraint, the days, the cap and the connection's channel name; eligibility is a closed list |
| Someone widens a constraint later | constraints are immutable in a decision; a change is a new decision by an owner; old rows are kept |
| The approval outlives what justified it | hard end; cannot pass the connection grant; no auto-renewal |
| Confusion with the per-call approval's purpose (exact request seen by a human) | the exact request is still shown, afterwards, on the activity page; standing is offered only where the constraint makes the worst case reversible |

## 5. What the council is asked to decide

1. The principle: a standing approval within a closed, code-defined eligible list, with a constraint and a daily cap, instead of per-call approval for those operations.
2. The first eligible list (section 2.1) and that anything that exposes content publicly is excluded.
3. Public-by-nature channels: recommended low cap + a short cancellable hold, or per-call only.
4. Default 90 days, owner may pick 7/30/90, hard ceiling 90, renewal explicit.
5. The cap default (proposal: 20 effects a day per approval) and who may raise it (an owner, in a new decision).

## 6. Build and dates (honest)

- PR-S1: the migration, the Broker's call path, tests on SQLite and PostgreSQL. Blocked on the venue; source and SQLite tests are about two working days.
- PR-S2: WEB (the approval screen, the application page, the activity page), after PR-S1 merges (never a PR on an unmerged PR of mine).
- Until PR-S1 is released, the studio's calls are approved per call (the first proof is private and per call, as the Architect ruled).
