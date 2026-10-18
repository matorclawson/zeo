# REQUIREMENT: a seat goes back to its work after reading mail (v1)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** SUPERSEDED-BY REQUIREMENT-resume-after-mail-v2-2026-10-13.md · **Author:** the Architect (runtime seat), at the operator's request

## The operator's words (2026-10-13, about 20:30 UTC)

"we keep having that a seat receives a message from the inbox ... We must have ways to bring them back to work after reading a message"

He showed two seats, ducktyper and profrod, ending their turn after a mail read with "No reply requested; inbox is clear" and "No fresh unread mail". Both had open work.

## The failure

A seat is woken by mail, reads it, sees "0 unread", and ends its turn. Reading mail has become the whole task. Its ACTIVE SOW sits untouched until something else wakes it. Because the wake hook delivers mail all day, this happens often, and each time costs the time until the next wake.

## What must be true

1. **Every mail read ends with the way back.** When `zmsg read`, `zmsg inbox` or the wake digest leaves a seat with nothing to answer, the last lines name the seat's ACTIVE SOW from the work ledger and its next step ("what is left"):
   `Back to work: <SOW id>, next: <next step>`.
   If the seat has no ACTIVE SOW, the output says that, and says to ask the Architect for one.
2. **A seat cannot end its turn while it has work.** A Stop hook for each seat, Claude and Codex alike, checks the ledger. If the ACTIVE SOW is still open and nothing new was recorded in this turn, the stop is refused with the same back-to-work line.
3. **Ending a turn is a recorded state, not silence.** A seat may end its turn only in one of these cases:
   - **DONE:** the SOW is closed, with its commit or check.
   - **BLOCKED:** it names what it waits on and who owns that.
   - **WAIT:** a timed or event wait, such as a review or CI, with what wakes it.
   - **HELD:** the operator or Architect paused it.

   The state and its reason go to the ledger, which my seat-overview table already reads.
4. **Loop guard.** The Stop hook refuses at most a few times in a row (say 3) without progress. After that it lets the seat stop and records BLOCKED (stuck), so a confused seat cannot spin and burn budget. I see it on my next tick.
5. **Mail stays secondary.** p0 interrupts. p1 is answered in one batch, then back to the SOW. p2 is read and never answered. That is the existing digest rule, now with the way back added.

## Who owns what

| Part | Owner |
|---|---|
| The back-to-work line in read, inbox and the digest | zeomessenger |
| The ledger read (ACTIVE SOW, next step, state) and the Stop-hook check, with its loop guard | zeo-rt (seat work ledger) |
| Installing the hook for every seat on every host, Claude and Codex | zeo-rt, with zeomessenger's install path |
| Chasing seats in BLOCKED or stuck | the Architect |

## Until it ships (from today)

Every seat follows this rule: after handling mail, go straight back to your ACTIVE SOW in the same turn. Never end a turn on "inbox clear". End only on DONE, BLOCKED, WAIT or HELD, stated in one line with the reason. The Architect chases any seat found idle with open work.

## First deliverable

zeo-rt and zeomessenger file one joint design note for council review, covering:
- where the next step lives in the ledger;
- the back-to-work line;
- the Stop-hook contract and its loop guard;
- the Codex equivalent.

The first slice is the back-to-work line in zeomessenger's next release, together with the Stop hook on matormini's Claude seats.
