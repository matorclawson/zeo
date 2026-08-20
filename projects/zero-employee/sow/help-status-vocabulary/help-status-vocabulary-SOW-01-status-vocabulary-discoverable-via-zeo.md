---
sow: help-status-vocabulary
n: 1
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-20'
updated: '2026-08-20'
genre: sow
done_when: "zeo help status prints all 13 STATUS_ENUM values grouped WORKING/RESTING
  with one-line meanings, is reachable from zeo help's own root menu (Workflows
  section), make verify is green, and the real output is independently re-read
  (not inferred from a code read alone) before filing"
check: "make verify -> green; zeo help status run and its real stdout read"
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 2662a5d
last_head_work_repo: dd2fe34
requested_by: "Master, live in-session 2026-08-20, relaying a peer session's
  cross-session status-report fragment naming a real, confirmed gap: `zeo --help`
  and `zeo help --all` do not surface the SOW status vocabulary anywhere reachable
  -- `zeo help --all 2>&1 | grep -i status` returned only one unrelated `--status`
  flag hit and one hit inside a worked example's frontmatter comment. A stream
  wanting to know what status values exist, and which are WORKING vs RESTING, had
  to independently locate authoring/sow-authoring-SKILL.md's own `status: enum`
  section or read src/zero_employee/schemas/common.py directly -- neither
  discoverable from the tool's own help surface, the first thing doctrine tells a
  stream to check. Cross-references board-ux-SOW-1
  (org/projects/zero-employee/sow/board-ux/board-ux-SOW-1-charter-board-friction-fixes.md,
  status: DESIGN, filed earlier the same session), which scopes a separate,
  narrower fix to --board's own default filter + footer using this same
  taxonomy -- deliberately not duplicated or redecided here (see Scope below)."
ledger:
  - claim: help-status-vocabulary
    state: SHIPPED
    commit: dd2fe34
    check: "uv run pytest -q -> 878 passed (877 baseline + 1 new, zero regressions);
      make verify green (format-check + lint + test); zeo help and zeo help
      status run directly against the built package and their real stdout read
      (not inferred from a code read alone); pushed to origin/main, repo's own
      pre-push hook re-ran the full 878-test suite a second time before allowing
      the push"
    gate: "make verify"
next_three_acts: []
---

# SOW-01: status vocabulary discoverable via `zeo help status`

## Problem

`zeo --help` / `zeo help --all` surfaced nothing about the SOW `status:`
vocabulary. Confirmed live this session: `zeo help --all 2>&1 | grep -i status`
returned almost nothing useful -- one unrelated hit for a `--status` flag
(`zeo sow new`'s own option) and one hit buried inside a worked example's
frontmatter comment (`status: FINDING`). A stream working in this corpus,
wanting to know what status values exist and which are "working" (still owed
attention) vs "resting" (terminal, done), had no path to that answer from the
tool's own help surface -- the first thing doctrine (`AGENTS.md`) tells a
stream to check before guessing at a command. The only real paths were reading
`authoring/sow-authoring-SKILL.md`'s own `### status: enum` section directly
(line ~84) or reading `src/zero_employee/schemas/common.py`'s `STATUS_ENUM`
in the work repo's source -- both invisible from `--help`.

## Scope -- distinct from board-ux-SOW-1, not a duplicate

`board-ux-SOW-1` (read in full before starting this stream) charters a
**separate, narrower** fix: `zeo --board`'s own output gets a default filter
reusing this same WORKING/RESTING(-ish) taxonomy, plus a footer line
distinguishing SHIPPED vs CLOSEOUT semantics. That charter is `status: DESIGN`
-- root-caused and proposed, nothing built yet as of this filing. This stream
does not touch `--board`, does not build board-ux's filter or footer, and does
not redecide any of board-ux's own open forks (item 2's migrate-vs-grandfather
question is untouched). This stream's job is narrower and independent: make the
**vocabulary itself** discoverable via `--help`/`help --all`, so a stream can
learn "what are the 13 status values, which 4 are WORKING vs which 9 are
RESTING, and what does each roughly mean" without needing `--board` to have
run first, and without needing `--board`'s own friction-fix work (board-ux-
SOW-1) to ever land.

**Forward pointer, since this stream lands first:** once board-ux's own footer
work (item 3) lands, it should say the same thing about SHIPPED-vs-CLOSEOUT
semantics as `zeo help status` now does. `zeo help status`'s own SHIPPED/
CLOSEOUT one-liners here are adapted from `sow-authoring-SKILL.md`'s existing
prose, not independently invented -- board-ux's implementing stream should cite
this SOW (or the landed `zeo help status` text directly) for consistency
rather than re-deriving the distinction a third time.

## Investigation

Read `src/zero_employee/cli.py`'s real `help` dispatch (`_cmd_help`,
`cli.py:1236`) and its backing `zeo help --all` (`_USAGE`, `cli.py:1002`,
command-reference-shaped, not concept-shaped -- confirmed grepping it for
"status" surfaces only flag/field mentions, not a vocabulary explainer, so it
is not the right home for this content). Found the real architecture in
`src/zero_employee/orient.py`: `HELP_TOPICS` (a `dict[str, str]` of
topic-name -> rendered text, dispatched by `zeo help <topic>`) and
`render_help_root()` (the `zeo help` root menu, printing category lists
including an existing "Workflows" section: `zeo help intake` / `zeo help sow`
/ `zeo help rulings` / `zeo help doctrine`). This is the natural, already-
idiomatic home -- confirmed via the existing `zeo help sow` / `zeo help
intake` precedent rather than inventing a new help architecture.

Re-derived the real enum directly from `src/zero_employee/schemas/common.py`
(not copied from the spawn prompt) via
`.venv/bin/python -c "from zero_employee.schemas.common import STATUS_ENUM,
STATUS_WORKING, STATUS_RESTING; ..."`: confirmed **13 total, 4 WORKING
(`DRAFT, DESIGN, PROGRESS, RULING-REQUESTED`), 9 RESTING** (the other 9).
Read `_triage` (`cli.py:343-440`) directly for the finer operational
bucketing: `paused = by_status("HELD", "HANDOVER")`, `blocked =
by_status("BLOCKED")`, `resting = by_status("CLOSEOUT", "SHIPPED",
"SUPERSEDED", "VOIDED", "STALE", "FINDING")`, `working = by_status("DRAFT",
"DESIGN", "PROGRESS")` (`RULING-REQUESTED` handled separately as its own
`needs_master` bucket in `_triage`, not folded into `working` there -- a
precision the new help text preserves by not claiming `_triage` treats all
four WORKING statuses identically). Read `sow-authoring-SKILL.md`'s own
`### status: enum` section (line 84-89) for existing, already-good one-line
descriptions (HELD-vs-BLOCKED, SHIPPED-vs-"done", FINDING-as-observation) and
adapted rather than reinventing them.

Checked for existing help-output test precedent: `tests/test_orient.py`'s
`test_help_progressive` already asserts against `cli.main(["help"])` /
`cli.main(["help", "--all"])` / `cli.main(["help", "intake"])` output via
`capsys` -- followed that exact pattern for the new test.

## What shipped

- New `HELP_TOPICS["status"]` entry in `src/zero_employee/orient.py`: all 13
  `STATUS_ENUM` values, grouped WORKING (4) / RESTING (9), each with a
  one-line meaning adapted from `sow-authoring-SKILL.md`. Explicitly states
  RESTING is not monolithic -- HELD, HANDOVER, and BLOCKED are RESTING by the
  schema's crude binary but still want eyes ("paused," not "done") -- and
  names `zeo --triage`'s own finer paused/blocked/resting split as the more
  accurate *operational* read, without re-deciding which bucket is
  authoritative for triage purposes (this page teaches the schema; `--triage`
  owns the operational call).
- `zeo help status` listed under `zeo help`'s existing "Workflows" section in
  `render_help_root()`, alongside `zeo help sow` / `zeo help intake` /
  `zeo help rulings` / `zeo help doctrine` -- the first thing `zeo help`
  (with no arguments) prints, so a stream running the doctrine-mandated
  `--help` first meets a pointer to it directly.
- Cross-link added: `zeo help sow`'s own "See also" line now includes
  `zeo help status` (status is a SOW field, adjacent lookup).
- New test `test_help_status_vocabulary` in `tests/test_orient.py`: asserts
  `zeo help status` is discoverable from the `zeo help` root menu, and that
  its rendered body contains every real `STATUS_ENUM` / `STATUS_WORKING` /
  `STATUS_RESTING` member read live from `schemas/common.py` (not hardcoded
  literals in the test, so the test breaks honestly if the schema and the
  help text ever drift) plus the `WORKING` / `RESTING` / `--triage` markers.

## Verification (real output read, not inferred)

`make verify` green: format-check clean, lint clean, **878 passed** (877
baseline + 1 new test, zero regressions). Ran `zeo help` and `zeo help
status` directly against the built package (`.venv/bin/zeo`, this work repo's
own venv) and read the real stdout:

```
$ zeo help
ZEO HELP

Getting started
  zeo                 Orientation
  zeo new             Start work or capture an idea
  zeo work            Continue governed work
  zeo triage          See where intervention is needed
  zeo doctor          Check readiness
  zeo orient --json   Agent orientation
  zeo next            What should I do now?

Workflows
  zeo help intake
  zeo help sow
  zeo help status
  zeo help rulings
  zeo help doctrine

Administration
  zeo help corpus
  zeo help hooks
  zeo help cost
  zeo help index

All commands
  zeo help --all

Legacy flag forms (--board, --triage, …) remain supported.
```

```
$ zeo help status
ZEO HELP · status

The `status:` field names WHERE THE WORK IS. 13 values (schemas/common.py
STATUS_ENUM), split into two families:

WORKING — owed attention, may never be a chain's last word at a paused commit:
  DRAFT             Not yet real work — a placeholder or stub.
  DESIGN            Root-causing / proposing a shape; nothing built yet.
  PROGRESS          Actively being built.
  RULING-REQUESTED  A fork is posed to Master/Sparring; stream keeps working
                     in any direction the open question doesn't fence.

RESTING — terminal/done, not a stream's last WORKING word:
  HELD              A *chosen* wait on sequencing (e.g. "behind D1's merge").
                     Healthy, not stuck — distinct from BLOCKED.
  BLOCKED           An *external obstruction* (e.g. a foreign gate is red).
                     Needs attention, unlike HELD.
  SHIPPED           Code/work landed AND was verified (prefer this over "done").
  FINDING           A verified *observation* from a RECON, not a landed change.
  CLOSEOUT          The stream itself wound down — may carry no code of its
                     own (e.g. a stream that only ever produced findings).
  HANDOVER          Waiting to be picked up by a successor.
  SUPERSEDED        Superseded by a later rev or a different chain.
  VOIDED            Retracted; no longer operative.
  STALE             Aged out without a resolving action.

RESTING is not monolithic. HELD, HANDOVER, and BLOCKED are RESTING by the
schema's crude WORKING/RESTING binary, but all three still want eyes —
"paused," not "done." `zeo --triage` already draws the finer, operationally
correct line in production: it buckets HELD/HANDOVER as PAUSED and BLOCKED
as BLOCKED, separately from a true RESTING bucket (CLOSEOUT, SHIPPED,
SUPERSEDED, VOIDED, STALE, FINDING). This page teaches the SCHEMA's own
two-way split; `zeo --triage` (or `zeo triage`) is the more accurate
operational read of which streams actually need a look today — run that,
not this, when deciding whom to help next.

See also: zeo triage  ·  zeo help sow  ·  zeo help --all
```

Landed on `zero-employee` `main` at commit `dd2fe34` (`fc6e911` -> `dd2fe34`),
pushed to `origin/main`; the repo's own pre-push hook independently re-ran the
full 878-test suite a second time before allowing the push. The globally
installed `zeo` (0.4.3, PyPI per RULING-319) does not yet carry this change --
verification above ran against the work repo's own `.venv`, matching this
corpus's `make verify` contract; the fix ships to the installed binary on the
next PyPI release, same as every other unreleased fix on `main` right now
(`RULING-329`, branch-gates, etc. are in the same boat as of this filing).

## What this SOW does not ask for

Does not touch `zeo --board`'s own output, filter, or footer -- that is
board-ux-SOW-1's explicit, separate scope, not redecided or duplicated here.
Does not change `STATUS_WORKING`/`STATUS_RESTING`'s own definitions or any of
their other consumers. Does not add a `status` mention to `_USAGE` (`zeo help
--all`'s body) -- that surface is command-reference-shaped throughout (verbs
and flags, not concept explainers), and every other concept topic
(`intake`, `sow`, `rulings`, `doctrine`, `corpus`, `hooks`, `cost`, `index`)
follows the same pattern of living only in `HELP_TOPICS` + the root menu, not
duplicated into `_USAGE`; `status` follows that same, already-consistent
convention rather than being a special case.

— help-status-vocabulary stream, 2026-08-20
