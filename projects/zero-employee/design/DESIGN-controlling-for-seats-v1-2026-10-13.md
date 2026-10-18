# Controlling for seats: bringing back sow-lint's instruments (design note v1, 2026-10-13)

**Created:** 2026-10-13 · **Status:** DESIGN, for the council · **Author:** the Architect · **Companion to:** REQUIREMENT-seat-work-ledger-v1-2026-10-13.md

## Why

The operator, about 03:00 UTC: "we are trying to take ideas from German controlling and Kostenstellenrechnung and similar and adapting them to our organization, we had a lot of that in our original sow-lint, and it is time to bring this back to hold the seats accountable and have an oversight of what is going on". Tonight showed what happens without it:
- seats lost work when interrupted;
- the drive filled with abandoned worktrees;
- 75 PRs sat open, many of them stale;
- the Architect's view was centred on PRs and mail, not on the work itself.

## What we already have, and nobody looks at

Our controlling layer came from RULING-202 (controlling), RULING-278 (Ist-Aufnahme before Soll), RULING-279 (Nutzwertanalyse, in tokens) and the Sparring challenge of 2026-08-30. Go `zeo` 0.13 kept almost all of it (internal/corpus/command.go:38-43):
- `--soll-ist` / `--drift`: plan (rev n's next acts) against actual (rev n+1), with an `abweichung:` code and a materiality threshold;
- `--restaufwand`: remaining work per rev, giving a FALLING, FLAT or RISING trend (a milestone-trend analysis);
- `--progress`: idle streams;
- `--waste`: retractions, abandoned plans and churn;
- `--kosten`: the fixed context tax and artifact tokens;
- `--priority`: Nutzwert = (0.30 urgency + 0.30 impact + 0.15 risk) / restaufwand.

A run today on org-architect gave:
- soll-ist: 850 comparisons, 149 variances, **145 with no stated reason**;
- restaufwand: 117 FLAT, 14 RISING, **136 undeclared**;
- progress: 31 streams not at rest, **26 of them idle for more than 7 days**;
- fixed tax: about 73k tokens per cold boot.

What decayed or was never built:
- **actual cost isn't recorded:** no session-costs.jsonl exists;
- **`abweichung:` isn't enforced:** free text has crept in;
- **only 77 of 182 SOWs updated in October declare `restaufwand:`;**
- **Kostenstellen and Kostenträger were never built.**

## The model

| Controlling term | Here |
|---|---|
| **Kostenstelle** (cost centre) | a seat |
| **Kostenträger** (cost object) | a mandate, a SOW and, ultimately, a delivery (a merged PR, a published issue, a class) |
| **Kostenarten** (cost types) | model tokens (split warm and cold), compute and CI minutes, disk (worktrees and runs), review time (council and Architect), operator minutes |
| **Soll** (plan) | a SOW's `next_three_acts`, `done_when` and `restaufwand` at start |
| **Ist** (actual) | the ledger events (start, pause, resume, done), the recorded cost, and the delivery |
| **Abweichung** (variance) | a required code per variance. The existing codes are SCOPE-CHANGED, ESTIMATE-WRONG, BLOCKED-EXTERNAL, DISCOVERED-WORK and AS-PLANNED. To these we add the Sparring codes INTERRUPTED (new: a switch caused by a message), REWORK, RECOVERY-REPLAY, IDLE-STALL, FIXED-CONTEXT-TAX and QUALITY-BAR-ESCALATION |
| **Innerbetriebliche Leistungsverrechnung** (internal service allocation) | review and rework are charged to the Kostenträger that caused them (a re-review after CHANGES REQUESTED is the author's cost) |
| **Deckungsbeitrag** (contribution margin) | per masthead: deliveries published, set against their full cost. A question to ask, never a target |
| **Kennzahlen** (KPIs) | five on the board: open SOWs per seat (target 1 ACTIVE), stale paused (more than 24h), unstated variances, cold boots per seat per day, cost per delivery |

## What to build (each a small PR, after the council approves this note)

1. **zeo-rt, the ledger:** the seat work ledger is the Ist. Every event carries the seat (Kostenstelle) and the SOW and mandate (Kostenträger). `pause` requires `restaufwand` and "what is left".
2. **zeo-rt, the cost:** the Stop hook writes session-costs.jsonl (seat, SOW, tokens split warm and cold) so that actual cost exists. Count cold boots per seat. RULING-202 A1 found the cost driver is cold-boot frequency, which interruptions drive.
3. **zeo lint:** enforce the `abweichung:` enum, adding the new codes. `restaufwand:` and `done_when:` become blocking for working SOWs at the merge gate.
4. **zeoarchitect, the board:** per seat it shows the ACTIVE SOW, soll-ist, the restaufwand trend, idle time and cost. Each tick it produces a chase list: FLAT or RISING over 3 revs, idle for more than 24h, paused with nothing left recorded, or variance unstated.
5. **zeoapp:** the operator sees the same board, read-only.
6. **The Architect:** the tick is driven by the chase list and Nutzwert `--priority`, not by the inbox.

## Guardrails (RULING-202 §6, kept)

- No token target is ever set on a seat.
- A self-correction is never counted as waste.
- Economy is a question to ask, never a target.
- Interruptions are measured so we can remove them, not to blame the seat that was interrupted. The cost goes to the sender's Kostenträger.
