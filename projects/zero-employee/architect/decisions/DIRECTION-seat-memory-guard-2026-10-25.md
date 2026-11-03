**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Seat memory guard: the runtime watches and restarts, Controlling oversees

**The problem.** The operator, 25 Oct at about 03:25Z, wrote: "for zeomessenger-maintainer, we are getting this: 'Critical memory usage (28.6GB) — restart and resume with claude --continue', we need ways to handle this, zeoruntime and/or zeocontrolling should have the oversight and the ability to control this".

What I observed at 2026-10-25 03:23Z (outside-in, read only):
- **The process.** zeomessenger-maintainer runs as pid 48447, `claude --resume 930f4693-9f2a-47a8-bc1b-0b1951bffe3a`, in tmux zeo2. It has been running for 32 hours on one conversation.
- **Its memory.** Resident memory is 15 GB; the macOS footprint is 39 GB. The Mac mini has 64 GB, and 34% was free at the time.
- **Frozen.** The seat had been stuck for 4 h 26 min on "running UserPromptSubmit hook", its mail hook, so it had made no progress since about 23:00Z.
- **Seen too late.** Nobody saw either problem until the operator did.
- **Mail is slow or hung.** About 300 zmsg and jq processes were waiting, some of them for days, and my own `zmsg pending` did not return within 5 minutes.
- **The mailbox store has outgrown its design.** Under /Volumes/ZeoWork/zeo-mailbox/org, the folders messages, message-locks, posts and post-locks each report the maximum link count, about 100,000 entries each. This is the known limit of the file mailbox. The fix already planned is mail store v2, a per-host SQLite store.

## Owner zeo-rt: a memory and stuck guard in the seat supervisor

1. **Sample every 5 minutes.** For every registered seat on every host, record:
   - the process footprint and resident memory;
   - the age of the conversation;
   - how long the current hook or tool step has been running.

   Sampling is outside-in, and the seat never reports on itself.
2. **Thresholds.**
   - **Warn:** footprint above 8 GB.
   - **Act:** any of
     - footprint above 16 GB;
     - the Claude Code "Critical memory usage" banner on screen;
     - a hook or tool step running for more than 30 minutes;
     - host free memory below 15%, in which case the largest seat goes first.
3. **The act is the forced reseat process** (REQUIREMENT-runtime-reseat-and-handover-v1).
   1. Wait up to 15 minutes for a breakpoint, meaning no tool running.
   2. Fenced stop.
   3. Resume the same conversation id from the seat's declared profile.
   4. Verify the resume: session ready, then a mailbox read receipt.
   5. File a receipt.

   Any terminal interaction happens only inside the runtime's adapter, never by injected keystrokes.
4. **Prevention.** At a quiet point, rotate a conversation that is older than 24 hours or past a transcript-size threshold, so seats do not grow to the critical level.
5. **A command for the operator:** one supported verb, `zeo seat restart <seat>`, which runs the same process on demand and prints its result.

## Owner zeocontrolling: oversight in every checkpoint and the index

1. **A seat health table:**
   - footprint;
   - conversation age;
   - restarts in the last 24 hours;
   - the longest stuck step.
2. **Alarms:** any seat over the warn threshold, any stuck step over 30 minutes, and more than two restarts in a day go to the Architect.
3. **Restarts as a cost line:** restart count and lost hours per seat, kept as the seat's cost record (cost centre).

## Until the guard ships

A restart is an explicit, attended operator act, read back from outside. That is the operator's rule of 19 Oct, and this restart is the requirement's first test case.

## Separate incident, owner zeomessenger once restarted

The mail store hang. Clear the stuck readers safely, without killing processes by pattern, and bring the v2 store forward. Report the cause with evidence.

## Dates

- **zeo-rt:** plan by 25 Oct 08:00Z; the guard, with the restart verb, as its next delivery after the startup work in hand.
- **zeocontrolling:** the health table in the v3 reports.
