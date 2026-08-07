# intake/ - where the OPERATOR files intent

A GENRE-DIR at the repo root, like `learnings/`. Not a project; not under `projects/`.

## WHY IT EXISTS
The corpus had four genres - CHARTER assigns, SOW records, RULING binds, LEARNINGS teaches - and
**no genre for the operator's INTENT**. So intent arrived in chat and died there unless a Master
transcribed it. That is s9's channel-discipline failure one layer ABOVE Master, and it is why the
operator was still the relay.

## THE FORM - four lines of content, and that is the whole ritual
```yaml
---
intake: 2026-08-07-zeo-release
project: zeo
genre: intake
created: 2026-08-07
status: OPEN            # OPEN | CHARTERED | DECLINED | SUPERSEDED
---
WHAT: publish zero-employee to PyPI as zeo.
WHY: the tool is the product; outside eyes are the next real check.
DONE WHEN: `uv tool install zero-employee` works from a clean machine.
NOT THIS: the docs site, the marketing.
```
**NOT-THIS is the load-bearing line.** It is the scope fence that stops a Master expanding the
intent into something the operator did not ask for. An intake without it invites scope creep and
the operator pays for it later.

**If filing costs MORE than saying it in chat, this genre has failed** - the same friction-parity
requirement the diary carries.

## HOW IT CLOSES
A Master converts an OPEN intake into a CHARTER whose `requested_by:` names the intake file.
**THAT CITATION IS THE RECEIPT** - the same mechanic as a ruling's `requested_by`, and for the
same reason: no `acked_by:` field, because a separate acknowledgment act is a kanban card that
nobody does and that rots.
The Master then sets the intake's `status: CHARTERED`. DECLINED is a legitimate verdict and
carries its reason in the body - an intent refused with a ground is closed; an intent ignored is
the failure this dir exists to end.

## WHAT IT IS NOT
- **Not a backlog.** A backlog is where ideas go to die. This is a queue a Master READS at boot.
- **Not a SOW.** It carries no ledger and makes no claim.
- **Not a ruling.** It binds nobody; it ASKS.
- **Not for streams.** A stream with an idea files a SOW or a ruling-request. `intake/` is the
  operator's channel, and keeping it narrow is what keeps it readable.

INTAKE-README-v1 - GOVERNANCE Master, 2026-08-07
