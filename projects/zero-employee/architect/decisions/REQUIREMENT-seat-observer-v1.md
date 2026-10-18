**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** ACTIVE (an operator requirement; owner zeo-rt, the runtime; zeoarchitect writes the contract; the council reviews it)

# REQUIREMENT: a seat observer. Read what seats do; don't ask them.

## The operator's words (2026-10-16, about 02:05Z, verbatim)
> "where do we also stand with our overview of prs that you were supposed to be building, and also our overview of what each seat is doing? we have move away from you asking the seat what it is doing, and viceversa, having the seat reporting you and moving purely towards services that periodically read what the seat has been doing, not even asking, and if unclear ask "what you're doing" and make them log their progress somewhere, again, have procedural observer patterns instead of active requests"

## Today (2026-10-16, measured)
- The seat overview is the Architect's own script (seat-health-check-v5.sh), plus mail asking seats for status. The operator also broadcasts "check your work and tell the architect", which produced 25 status mails at once on 10-15 and cost a full pass to answer.
- The design pieces exist but aren't wired: the seat work ledger (design v7, approved), pomar's seat-health B contract (pomar#76), zeo-rt's health design (RT555), and the controlling design (10-13).
- **This is the same failure as the PR routing:** state lives in conversations, so it's only visible to whoever asks.

## The pattern (the same as REQUIREMENT-pr-lifecycle-observer-v1)
1. **Seats LOG; nobody asks.** Each seat appends to ONE progress log at its own pace, at natural breakpoints (a task started, a commit, a PR, blocked, done). The log is append-only and machine-readable (`zeo.seat-progress/v1`: at, seat, sow, state ACTIVE/BLOCKED/WAITING/DONE, what, next, blocked_on, evidence refs). Writing it is one command (`zeo log …`, a zeo-cli/v1 verb), never a mail.
2. **A service READS, on a schedule** (`zeo-rt`'s seat observer, every 5 to 10 minutes). It doesn't trust self-reports alone; it cross-checks them outside-in:
   - the seat's progress log;
   - its transcript or session activity (last tool use, idle time; read-only, with no message content stored);
   - its git activity (commits, pushes, open PRs, through `zeo survey`);
   - its SOW chain (the ACTIVE SOW, its status, its restaufwand);
   - its process and terminal state (alive, the right identity, attached).
3. **It writes the result to the shared store** (zeo's controlling store, the same SQLite file as `zeo survey`, so PRs and seats are one picture): per seat, the current SOW, state, last progress, idle time, and contradictions.
4. **It asks only when it's unclear,** with one fixed question, "what are you doing? log it", sent ONLY when the signals disagree:
   - the log says ACTIVE, but there's been no activity for 2 h;
   - commits are landing on a SOW that isn't the ACTIVE one;
   - there's no progress line for 4 h while the session is busy;
   - a BLOCKED state with no blocked_on.

   One nudge per contradiction, then the Architect.
5. **Views, not mail:**
   - `zeo seats` (a table: seat, SOW, state, since, last progress, idle, contradictions);
   - `zeo seats --json`;
   - `zeo seats --stale 2h`;
   - and zeoapp shows the same view to the operator.

   The Architect's ticks read it instead of polling.

## Guardrails (from the controlling rulings of 10-13)
- No token or speed targets on a seat. Idle time is a signal, not a score.
- An interruption's cost is charged to its sender, so the observer's own nudges are counted.
- Self-reports never override outside-in evidence (seat-health-outside-in); a contradiction is surfaced, never silently resolved.
- Transcripts are read for activity metadata only. No message bodies are copied into the store.

## Who and order
1. **zeoarchitect:** the contract (the progress-log schema, the observer's checks, the contradiction rules, the `zeo log` and `zeo seats` verbs), as one short design reusing zeo-cli/v1 and the survey store. The council reviews it.
2. **zeo-rt:** builds the observer and the verbs (it owns the runtime, reseat and health). pomar's health B and the seat work ledger v7 are inputs, not parallel builds.
3. **Every seat:** adopts `zeo log` at its breakpoints once the verb exists. Until then, its SOW chain is the log.
4. **The Architect:** retires seat-health-check-v5.sh and status mail once `zeo seats` matches it for one day.

## Done means
- Tested on recorded fixtures: a healthy seat, an idle seat, a seat working off-SOW, a dead process, a BLOCKED seat with no reason.
- One day live with no status mail from the Architect, and every contradiction caught by the observer before a human noticed.
