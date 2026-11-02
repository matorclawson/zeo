**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE` · supersedes the dates in DIRECTION-messenger-store-first-then-hetzner-2026-10-25 (store v2 27 Oct, Hetzner 29 Oct)

# Operator direction, 25 Oct evening: mail first, then ITAM, the Rasa issue and Prof Rod

Written at 2026-10-25T17:19Z by the Architect.

## The operator's words (about 17:10 to 17:25 UTC)

> "we have our itam class tomorrow, so zbs should finish what we had discuss, we had said that we want to see memory in practice, with the same type of problems, how they will be stored and used in different types of agentic memories, etc. Also, we wanted to have the first issue of the rasa newsletter with the latest data, we also wanted to deploy zeomessenger in hetzner, and also in profrod we need the ideas that someone needs to know if they had been in a comma for the last 7 years"

> "also, we need urgently to fix our mail, without good mail, the zeo is sluggish and bad, we are just as good as we can communicate between the org"

## Measured before deciding (17:24Z)

- zmsgd /v1/health: 200 in 2.6 ms.
- One `zmsg inbox --all`: still running after 180 s.
- jq processes on the Mac mini: 147.
- zeomessenger's latest work: digest cap slice 0 at d048e76 (16:55Z), not store v2.

## Decided and sent (17:2xZ)

| Item | Seats | Due |
|---|---|---|
| Mail: store v2 is zeomessenger's only job; digest cap parked at d048e76 | zeomessenger, zeo-rt | plan 18:30Z; store v2 live, inbox reads under 1 s, 26 Oct 12:00Z |
| Hetzner: an existing host (hetzner-02) or one VPS spec to order | zeo-rt, zeomessenger | answer 18:30Z; cutover 27 Oct 12:00Z |
| ITAM 26 Oct 13:00Z: one event, many memories (BRIEF-itam-class-2026-10-26-one-event-many-memories-v1) | zbs, profrod-ops, zeocouncil | state 18:30Z; draft 26 Oct 00:00Z; writing pass and council 04:00Z; contact sheet to the operator 06:00Z |
| Rasa newsletter issue 1 with the latest data, to the operator's approval link | zeonewsroom, rasa-ops, dt-library, dt-proofreader | plan and link time 18:30Z |
| Prof Rod: woke-from-a-coma ideas (RULING-profrod-plan-v3-accepted-widen-candidates-2026-10-14) | profrod-ops, profrod | state and delivery time 18:30Z |

Message ids: msg-architect-architect-mail-urgent-store-v2-hetzner-20261025, msg-architect-architect-itam-1026-finish-20261025, msg-architect-architect-rasa-issue1-latest-data-20261025, msg-architect-architect-profrod-coma-ideas-20261025.

## Next check

18:30Z: every reply read; a missing reply is chased that minute. A slip comes to the operator with its reason the same day.

## Found after sending (17:3xZ)

The two student notebooks for Monday already exist, from 20 Oct 17:59: /Volumes/ZeoWork/profrod/itam-1026-publication-20261020/itam/2026-10-26-one-event-many-memories/ (part 1 build, part 2 ask). Not found: the episode's slides. zbs states their state at 18:30Z.
