# Seat work ledger: every seat on one SOW, every task switch recorded (requirement v1, 2026-10-13)

**Created:** 2026-10-13 · **Status:** ACTIVE requirement · **From:** the operator, through the Architect

## The operator, verbatim (about 02:50 UTC)

"every time we send a message to a seat, it distracts it, it makes it stop their work and do something else, and rarely, they recover and go back to what they were doing, we need to evolve our board, where every sit reports their tasks, and when they get a message, they report what they are doing now, basically, every time they change tasks, they report it, and we keep track also on what is missing from the paused task, etc, such that we can then chase them and recover it. One reason why we might be filling the drive so fast are all those distractions that force them to create new worktrees and this accumulates, we need ways to hold them accountable, that's why we also have the SOW. A seat should be working on a specific SOW at any given time, and we must know which SOWs are open, which ones are paused, etc. This way you can also remind them and chase them"

## What it must do

1. **One active SOW per seat.** Each seat has at most one ACTIVE SOW at any time; the rest are PAUSED, HELD, BLOCKED or DONE. Each SOW names its worktree(s).
2. **Every task switch is a recorded event:** `start`, `pause`, `resume`, `done`, `block`. A `pause` must carry what is left (remaining steps, the next command, the worktree and branch, uncommitted state). A pause without "what is left" is refused.
3. **An interruption forces a record before any new work.** When a message arrives that the seat acts on, the runtime asks the seat first: keep going (the message waits) or switch (record the pause of the current SOW with what is left, then start or resume the other one). Only p0 interrupts at once. p1 and p2 wait for the seat's next breakpoint (the attention model already exists; enforce it).
4. **Worktrees bind to SOWs.** A new worktree must name its SOW. A worktree whose SOW is DONE or closed is cleanup-eligible (ties into `zeo work clean`, leases and expiry). This is the drive-filling fix.
5. **The board reads the ledger:** per seat, the active SOW and since when, the paused SOWs with their age and what is left, and blocked SOWs with their blocker. The Architect gets a "stale paused" list (paused for more than N hours) to chase. The operator window (zeoapp) shows the same.
6. **Append-only and machine-written.** Events are written by the runtime command, never hand-edited. Each event has the seat, SOW id, time, kind, and the "left" text.

## Who builds what

- **zeo-rt (runtime):** the ledger and its CLI (`zeo sow start|pause|resume|done|block`, `zeo sow status`), the worktree-to-SOW binding, and the cleanup tie-in.
- **zeomessenger:** delivery at breakpoints. A p1 or p2 never interrupts mid-task. The hook asks "keep going or switch" and refuses a switch without a pause record.
- **zeoarchitect:** the board view and the stale-paused chase list. The Architect runs it each tick.
- **zeoapp:** the operator's view of it, read-only.

Order: a design note to the council first, then one PR per product. No product builds a parallel ledger.
