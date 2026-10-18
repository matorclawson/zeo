# DECISION: what pomar must do before it replaces tmux (acceptance criteria, v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Implements:** RULING-seats-in-pomar-environments-v1-2026-10-14 · **Decided by:** the Architect, at the operator's request; the council owns the test

## The operator's words (2026-10-14, about 13:05 UTC)

"this means that we need to make sure that pomar has everything needed for this, that it can be for our use cases a credible replacement for tmux, you and the council must make sure that this is the case"

## Our actual tmux uses today (each one must have a pomar equivalent)

These come from how the seats run now: tmux on the default socket and on `-L zeo2`, plus Terminal windows.

1. **Attach and detach.** A person (the operator, from the iMac or locally) opens a seat's live session, watches it, types, and leaves, while the seat keeps running.
2. **Survives disconnects and closed windows.** A seat keeps working when nobody is attached, for days.
3. **Send a line into a seat.** The operator types an instruction into a seat's prompt (as with the council pane), and `zmsg wake` / `zmsg-codex-wake` deliver heartbeats and wakes into an idle seat.
4. **Read the screen.** Today's screen and scrollback can be read without attaching (tmux capture-pane), for monitoring and for diagnosing a stuck seat.
5. **List everything.** Every running seat can be listed in one place, with where it runs. The orgchart reads this.
6. **Clean stop, start and restart with resume.** Same identity, same working state, and the agent's conversation resumes without replaying any side effect: no repeated send, push, merge or paid call.
7. **Per-seat environment.** The working dir, TMPDIR, caches, ZEO_WORK_DIR, the seat's own user and credentials, and the model and effort the seat runs.
8. **Survives host reboot.** Seats come back after a reboot in a known state: running, or cleanly stopped and listed as stopped.
9. **Both tools.** Claude Code and Codex, interactive, with their own login state kept per seat.
10. **Services too.** Long-running non-agent processes such as zbs-studio, zbs-recwatch and wake loops, with logs, restart-on-failure, and LAN or tailnet ports where needed. Or a named alternative for services, such as launchd, with its own rule.
11. **Capacity.** A seat is admitted only within ENG-UK's measured budget, and usage is visible.
12. **Logs.** A seat's session output is kept, bounded, and readable afterwards.
13. **Copy and paste for the operator.** Pasting a multi-line heredoc into a seat's session works as it does in a terminal today.

## Acceptance (the council owns the test; nothing moves before it passes)

- **Source review by the council** of `pomar seat up/stop`, the session layer and the guest broker, against items 1 to 13. Above all: idempotency, op-ID dedupe, resume without replaying a side effect, and per-seat isolation.
- **A real pilot on ENG-UK** with the three new seats (profrod-book, profrod-profiles, zeonewsroom-scout):
  - each runs for at least 24 hours inside a pomar environment;
  - each is attached, detached, sent a line and read without attaching;
  - each is stopped and resumed once, and survives one planned host or VM restart;
  - each is listed correctly by `zeo orgchart` with its live model and effort.
  The council writes the test record with evidence for each item.
- **The operator's own check:** he attaches to one pilot seat from the iMac and types into it. If it doesn't feel at least as easy as tmux, it doesn't pass.
- **Only after a PASS on all 13:** existing seats move one at a time, by pomar's method. Any item that fails stops the move and goes back to pomar-cc or pomar as a requester-implements gap with a date.

## Owners

- **pomar-cc:** the session layer (items 1 to 4, 12 and 13).
- **pomar:** environments, capacity, reboot and services (items 6 to 11).
- **zeo-rt:** registration and the orgchart (item 5).
- **The council:** the review and the test record.
- **The Architect:** sequencing, and the PASS decision on the council's record.
