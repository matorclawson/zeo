# CHARTER - board-truth-audit

> Created: 2026-08-22 · Status: PROPOSED · Authority when cut: Master
> Requested by: operator directive 2026-08-22, live in-session, quoting a
> real Codex Master transcript: "roughly two dozen Ducktyper requests
> remain mechanically OPEN even though many of their streams later shipped
> or were ruled elsewhere... I'm treating that as a closure audit" --
> followed directly by: "the codex master can't really navigate it. We
> have to rethink completely the board, it is an essential part and is our
> most brittle and poorly done one."
> Governs: a real recon + fix, same discipline as everything else today --
> find every real case, root-cause it precisely (tool gap vs. data-quality
> gap vs. both), then fix the actual cause, not the visible symptom.

## WHY THIS IS REAL, NOT A ONE-OFF COMPLAINT

This is not the first time this exact class of problem has been measured.
`RULING-063` (2026-07-23) already found and fixed nineteen board rows that
looked OPEN but were actually closed via `resolved_by`, a later rev, or
supersession -- and tightened `sow-lint --triage`'s own rendering as a
result. `RULING-204` separately found 17 of 123 `requested_by` targets
didn't resolve, sixteen cited from memory rather than read off disk. The
mechanism to detect a real, verified `resolved_by` closure
(`_resolved_by_cites`, `check_resolved_by`, `board_rows` in
`zero_employee/core.py`) already exists and was already hardened once.

**What's new, and worth taking seriously rather than assuming "we already
fixed this once"**: a live Codex Master session, today, independently hit
the same symptom class again -- roughly two dozen ducktyper rows OPEN on
the board despite later shipping or being ruled elsewhere -- and had to do
manual chain-walking archaeology to figure out what was actually true,
exactly the cost RULING-063's own fix was supposed to eliminate. Either
the RULING-063 fix has a real gap, or a new failure mode has appeared
since (`resolved_by` not being set correctly in more recent filings; a
different closure shape RULING-063's own check doesn't cover; a genuine
tool defect in how `zeo --triage`/`--board` classifies rows today, since
this org's own `zeo` version has changed multiple times since -- confirmed
this session, PyPI moved 0.4.4 -> 0.5.0 -> today's own unreleased
`--codex` work). Find out which, precisely, before fixing anything.

## THE JOB

### Part 1 — enumerate every real ghost row, live, not from the operator's own paraphrase

The operator's own quote is a report of a report (an operator, relaying a
Codex Master's own summary) -- treat it as the STARTING POINT for
investigation, not as already-verified fact, same discipline this whole
session applied to every other claim today. Run `zeo --triage .` yourself,
live, in `org`, and walk every ducktyper-scope row currently shown as
OPEN/NEEDS MASTER/PAUSED. For each one:
- Read the row's own chain to its real latest rev, off disk.
- Determine whether it is GENUINELY still open (no later rev, no ruling,
  no shipped SOW resolves it), or a GHOST (resolved elsewhere but the
  board doesn't reflect it) -- and if a ghost, name EXACTLY why the board
  missed it: no `resolved_by` set at all; `resolved_by` set but pointing
  at something `_resolved_by_cites`/`check_resolved_by` doesn't recognize
  (a new citation shape); a genuine bug in `board_rows`/the triage
  renderer; or something else found live.

### Part 2 — root-cause the real mechanism, read the actual source

Read `zero_employee/core.py`'s real `board_rows`, `check_resolved_by`,
`_resolved_by_cites`, and `zero_employee/cli.py`'s real `_triage` function
bodies directly (not from memory, not from this charter's own
paraphrase -- these are cited above by name specifically so the recon
starts from real line numbers, not a re-derived guess). Cross-reference
against RULING-063's own original fix (what did IT actually change?) and
RULING-204's own gate. Determine: is the current classification logic
CORRECT but the DATA feeding it wrong (streams not setting `resolved_by`),
or is the LOGIC itself incomplete for a citation shape that's become common
since RULING-063 shipped?

### Part 3 — the actual fix, scoped to what Part 1/2 find

Do not assume the fix shape before Part 1/2 are done. Real candidates,
named here as hypotheses to test against evidence, not a menu to pick
from blind:
- If it's a data-quality problem (streams not setting `resolved_by`
  correctly): a real sweep filing the missing citations (RULING-063's own
  precedent shape), possibly plus a stronger self-lint check catching this
  at filing time rather than needing a later sweep.
- If it's a real gap in `board_rows`/`check_resolved_by`'s own logic: a
  real code fix in `zero_employee`, with tests proving the specific ghost
  class this charter found is now correctly classified.
- If the real problem is that the board's OWN OUTPUT SHAPE is hard for a
  session (human or agent) to navigate even when technically accurate --
  the operator's own words, "the codex master can't really navigate it" --
  that may be a presentation/UX problem distinct from a correctness
  problem, and deserves its own honest naming rather than folding into a
  data-fix that doesn't address it.

## GROUND ALREADY ESTABLISHED, DO NOT RE-DERIVE

- `RULING-063` and `RULING-204` are real, already-landed prior fixes to
  this exact problem class -- read them, don't re-discover their own
  findings from scratch.
- `zeo`'s own real, current version and location of the relevant functions
  (cited above) — confirm they still exist at approximately those
  locations before citing exact line numbers in any filing, code moves.

## EXPLICITLY OUT OF SCOPE

- A full board redesign/rewrite without first confirming what's actually
  broken -- the operator's own "rethink completely" is a real signal
  worth taking seriously, but a rewrite decision needs the same
  recon-before-ruling discipline as everything else, not an immediate
  rebuild. If Part 1-3's own findings genuinely support a larger rethink,
  name that as a recommendation for a follow-on charter, not something
  this charter's own stream builds directly.

— GOVERNANCE Master, 2026-08-22
