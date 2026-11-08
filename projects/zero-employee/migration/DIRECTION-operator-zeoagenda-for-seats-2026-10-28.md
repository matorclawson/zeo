**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` (proposal commissioned)

# Operator direction: every future promise is set and enforced through zeoagenda, "some form of Sunsama, but for you"

Received in chat at about 23:30 UTC. Verbatim:

> we have here things that are set into the future, but you often forget or never check back, this is something that must be set and enforced via zeoagenda, what has the zeoagenda-maintainer built there? my vision there is that all seats should have access to some form of todos with calendar and set events into the future, basically some form of sunsama but for you

## What exists (read at 23:31Z, rodriveracom/zeoagenda main e7ea8d5d, PR 1 merged 24 Oct)

A careful Go engine, but nobody can use it yet.

**What it does:**
- It keeps "temporal obligations" (a thing due at a time, its occurrences and its attempts) in a durable local store with crash recovery.
- Tests cover restart, lost replies, retries, missed windows and clock rollback.
- It has a private socket daemon and an `agenda` CLI with list, create, tick and complete.

**What it does not do:**
- The daemon answers only `health`. Every list, create, tick or complete is refused until an authenticated owner adapter exists.
- The Runtime, budget and acceptance ports are test fakes.
- Nothing is installed, nothing sends reminders, and no seat has ever used it.

**Its seat:** zeoagenda-maintainer has not committed since 24 Oct. It is one of the six silent seats with no wake route (no map row); the universal waker fix waits on the keychain unlock.

The Architect's local checkout is stale (initial commit only); GitHub main is the source of truth.

## Interim, at once

The Architect sets a one-shot session timer for every promised time tonight: 00:00, 00:30, 01:00, 06:00 and 08:58Z.

Limit: these timers die with the session. They are a stopgap, not the fix.

## Proposal commissioned (for the operator's yes)

zeoagenda becomes the agenda behind the doorbells. Every seat (and the Architect) gets:

| Verb | Use |
|---|---|
| `zeo todo add "<what>" --due <UTC>` | Add a dated todo. `--for <seat>` gives it to another seat, who must accept it. |
| `zeo today` | The seat's day: due, upcoming, overdue, as a calendar list. |
| `zeo todo done <id>` | Close a todo, with an evidence reference. |
| `zeo todo move <id>` | Move a todo; requires a reason. |
| `zeo overdue` | Org-wide overdue list, for the Architect and zeocontrolling. |

**Enforcement:**
1. At the due time, the agenda sends the owner a dated p1 mail; mail wakes a seat.
2. 15 minutes overdue goes to the Architect.
3. A daily list feeds the operator's page.
4. A promise in mail with a time ("by 01:00Z") becomes a todo of the promiser.
5. The commitments register moves into the agenda.

**Running it:**
- Placement: Hetzner, as a persistent service with backup, not the Mac mini.
- Identity: the seat's existing mail identity, with no new login system.

**Owners:**
- zeoagenda-maintainer: the engine and the proposal.
- zeo-rt: waking and recurrence.
- zeomessenger: the reminder mail.
- ducktyper and zeo-rt: the doorbell verbs.

**Times:**
- The proposal is due 29 Oct 15:00Z, after zeoagenda-maintainer becomes wakeable at about 09:00Z.
- The first working version on Hetzner, with the Architect as first user, is targeted for 31 Oct.

## Addendum, about 23:33 UTC: approved

Verbatim:

> yes, that makes a lot of sense, let's do it so

The plan above is APPROVED. Times unchanged: the build plan is due 29 Oct 15:00Z, and the first working version on Hetzner, with the Architect as first user, by 31 Oct.
