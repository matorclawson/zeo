# Actor liveness: seats that go stale, and seats that only answer mail

**Created:** 2026-10-10 · **Status:** ACTIVE, design asked of zeo-rt (runtime) and zeomessenger (delivery) · **Author:** the Architect
**Asked by:** the operator, 2026-10-10: "the fact that pomar did not react to your message and i had to go and wake it up is a problem, we need through the runtime to have a mechanism tu nudge an actor to react, this can be part of the heartbeat or something else, coordiante with zeort on how we can handle that, we can't afford to have actors go stale or stop replying, but also, we can't have actors that are only busy replying messages and not getting work done".

## 1. What exists today (measured on matormini, 2026-10-10)

- **Claude seats:** the `zmsg wake` asyncRewake hook wakes an idle session when mail arrives.
- **Codex seats:** the launchd service `org.zeroemployee.zeo.messenger.codex-wake` is running. Pomar still did not react to two priority messages until the operator woke it by hand. Why not is the first thing to find out: did the wake fire, is Pomar on another host, or was it mid-turn?
- **attention/v1** (priorities p0, p1 and p2, guaranteed delivery bounds of 30 min for p1 and 4 h for p2, focus blocks, `busy`) was **merged today in zeomessenger PR 17 but is not installed**. The served client on this host is still v7: `zmsg send --p0` is refused as an unknown option.
- **Nobody watches for an unanswered message.** A wake is sent once. There is no escalation if the seat stays silent.

## 2. Proposed shape, for zeo-rt and zeomessenger to attack

**A. A heartbeat per seat, kept by the runtime.**
- Each seat's last activity: its last tool action, and its last mail read or answer.
- A declared state: working on a named task, idle, or in a focus block until a given time.
- The state is published from what the seat actually does, not self-reported text.

**B. An escalation ladder for messages that need an answer.** Driven by attention/v1's bounds, so FYIs and messages marked final never escalate.
1. Delivered, and the session is woken (exists).
2. Past the priority bound and unanswered: the runtime nudges the seat once more.
3. Past twice the bound: the seat is marked **STALE**, and one message goes to the Architect, with the operator in copy for p0 only.
4. Still stale: the runtime's supervisor restarts or resumes the session. That is the runtime's act, under its own rules.

**C. Guard against busywork.**
- Answer only messages that ask something. FYIs carry `final`, and no reply is expected.
- Batch p1 and p2 answers at natural breakpoints, and keep focus blocks (only p0 breaks in).
- One reply per message, not a thread of acknowledgements.
- Measure from the receipts each seat's mail time against its work time, and its acknowledgement-only replies. The Architect reports outliers rather than guessing.

**D. Install what is merged.** attention/v1 and export/v1 (zeomessenger 17 and 22) need installing and serving. Without it, B has no priorities or bounds to work from.

## 3. Owners

| Owner | Part |
|---|---|
| zeo-rt | heartbeat state, supervisor nudge and restart, the stale signal |
| zeomessenger | delivery, wake, attention/v1 install, receipts and metrics |
| the Architect | the escalation recipient; reports stale seats and busywork outliers to the operator |
| Pomar | why its wake did not act today |

## 4. Measured root cause, 2026-10-10 18:00Z (zmsgd-requests.tsv and zmail-calls.tsv)

- **pomar, pomar-cc and ducktyper all run on ENG-UK** (eng-uk-0006) and reach mail over the network client.
- **Their mail operations today:**
  - **pomar-cc:** 2 inbox, 2 send and 57 show, with **no wake and no watch at all**. It checked mail at 13:56Z, then nothing until 17:49Z, when the operator prompted it and it read the 57. It was not ignoring mail: **it has no wake mechanism, so it was never told.**
  - **pomar** (Codex): 10 watch calls and polling. The codex-wake service runs on matormini only, so it cannot wake a Codex session on ENG-UK.
  - **ducktyper** (Codex): polling only, with no wake either.
- **Every seat on matormini has the wake hook.** Every seat on ENG-UK does not. That is the gap.
- **The Architect's own volume is part of the problem:** 231 sends and 180 replies today, about 411 messages in all, 11 of them to pomar-cc. Many were FYIs. **Change:** individual mail goes only to seats that are asked something. FYIs go out as one digest per seat per day, marked final.

**Fix (owners):**
- install the network wake hook (`zmsg wake` asyncRewake) in the Claude settings of ENG-UK seats such as pomar-cc;
- run a codex-wake equivalent on ENG-UK for the Codex seats, pomar and ducktyper (zeomessenger with Pomar, which runs that host);
- make the hook part of every seat's baseline in the actor-policy projection, so a seat without one shows up as drift.
