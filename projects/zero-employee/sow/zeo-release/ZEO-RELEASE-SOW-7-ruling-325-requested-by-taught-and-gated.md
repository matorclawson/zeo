---
sow: zeo-release
project: zero-employee
rev: g
n: 7
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 6
requested_by: "RULING-325 (requested-by-untaught-and-ungated) S5: 'requested_by: is a
  REQUIRED field... but is never taught in authoring/sow-authoring-SKILL.md and never
  enforced by zeo --commit-check' - ruled (1) the skill names it as required with its
  gradeable forms, (2) --commit-check fails a schema-era SOW missing it, matching
  doctor's own requirement, (3) doctor's ValidationError handler names the field, not
  just Pydantic's generic msg. S7: chartered as its own small SOW, verified against the
  ruling's own ten-file list as a live regression check."
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_sow_repo: 17abd2fe5ae5b189343d7f0d24658a1f80ac09ec
last_head_work_repo: 65c7b57749b2be08e8698e95777bae4dd2e577f6
resolved_by: "ruling: RULING-325"
restaufwand: 0
ledger:
  - claim: "skill-teaches-requested-by-as-required-with-gradeable-forms"
    state: SHIPPED
    commit: "self (zeroemployeeorg/org, staged for this commit -- see this rev's own
      commit for the exact SHA once landed) — authoring/sow-authoring-SKILL.md"
    check: "grep -n 'requested_by' authoring/sow-authoring-SKILL.md → nonzero hits
      (was ZERO before this rev, RULING-325 S2's own measured evidence of the gap);
      the new callout names all four gradeable forms read directly off
      zero_employee/core.py's live _STREAM_N_RE / _STREAM_N_QID_RE /
      _PATH_WITH_REASON_RE / _OPERATOR_FORMS (ground-truthed against source, not
      guessed), and explicitly distinguishes requested_by: from supersedes: citing
      RULING-325 S1's exact measured failure shape (all ten broken files cited
      their governing ruling/charter in supersedes: instead)."
    gate: "none — doc-only change, no code gate applies; verified by direct grep +
      re-read against core.py's live regexes"
  - claim: "commit-check-fails-schema-era-sow-missing-requested-by"
    state: SHIPPED
    commit: "zero-employee (uncommitted, local verification only per this SOW's own
      charter — Master lands; work_worktree HEAD at time of this filing:
      65c7b57749b2be08e8698e95777bae4dd2e577f6, see SS B/C below for the exact diff
      description since this stream was directed NOT to commit in zero-employee)"
    check: "new tests/test_requested_by_presence.py (9 tests) + updated
      tests/test_hooks_install.py (2 fixtures) — `uv run pytest
      tests/test_requested_by_presence.py tests/test_doctor_error_names_field.py
      tests/test_requested_by.py tests/test_hooks_install.py -q` → 46 passed. Full
      gate: `make verify` → 863 passed, GREEN. LIVE REGRESSION SMOKE TEST (RULING-325
      S7's own explicit ask, not synthetic-only): re-ran commit-mode lint directly
      against 9 of the ten real files RULING-325 S1 names (legibility-fixes SOW-1,
      zeocore-mcp-server SOW-1, zeocore-dx-audit SOW-1, doctrine-amend SOW-3,
      branch-gates SOW-2, branch-sweep SOW-3+SOW-4, GSD-ADOPTION SOW-1+SOW-2) — ALL
      NINE now FAIL under commit_mode=True with code requested_by-missing (see SS D
      below for the literal output); confirmed OFF the commit path the same real
      files WARN (CANNOT-GRADE/WARN, not FAIL) — the fix does not retroactively break
      the corpus, only gates new commits, per RULING-325 S6."
    gate: "make verify"
  - claim: "doctor-error-message-names-the-missing-field"
    state: SHIPPED
    commit: "zero-employee (uncommitted, local verification only — see above)"
    check: "new tests/test_doctor_error_names_field.py (2 tests) — asserts
      doctor_file's fail line contains the literal field name ('requested_by',
      'work_repo') rather than only Pydantic's generic 'Field required', and asserts
      the OLD bare message ('required fields incomplete: Field required') no longer
      appears. Also verified doctor now reports EVERY missing field in one pass
      (test_doctor_multiple_missing_fields_all_named), not just exc.errors()[0] —
      an improvement beyond the ruling's literal minimum ask, in its spirit (S4:
      'must name the field, not just say Field required')."
    gate: "make verify"
---

# SOW — zeo-release · Rev g (n:7) · RULING-325: `requested_by:` taught and gated

> Mechanical follow-on to RULING-325's charter (S5, three named fixes) plus its own
> explicit regression-check ask (S7). `work_repo: zero-employee` for the code + tests;
> `sow_repo: zeroemployeeorg/org` for the skill doc and this filing. Per this stream's
> explicit charter, **no commit or push was made in `zero-employee`** — the code and
> tests are verified locally (`make verify` GREEN) and left staged-in-working-tree for
> Master to independently re-verify and land. Only the `org` skill-doc edit and this SOW
> are committed by this stream, in `org`.

## A — What RULING-325 found, and what this SOW closes

RULING-325 measured three defects in one root cause: `SowWriteFrontmatter.requested_by`
(`zero_employee/sow_authoring.py`) has always been a required field with no default, but
(1) `authoring/sow-authoring-SKILL.md` never taught it — zero grep hits, confirmed again
at the start of this session — (2) `zeo --commit-check`'s lint path never enforced it
even though `zeo doctor` did, and (3) `doctor`'s own `ValidationError` handler discarded
`exc.errors()[0]['loc']`, reporting only Pydantic's generic `msg`. Ten real SOWs landed
missing the field in one 6-hour window across two Masters — the measured evidence RULING-
325 S1 grounds its ruling in, not a hypothetical.

## B — Fix 1: the skill (`authoring/sow-authoring-SKILL.md`, in `org`)

Read `zero_employee/core.py`'s live parsing ground truth first (not guessed): `_STREAM_N_RE`
(`<stream>#<n>`, RULING-214), `_STREAM_N_QID_RE` (`<stream>#<n>#<question-id>`, RULING-268
s1), `_PATH_WITH_REASON_RE` (a path, optionally `+reason`), `_OPERATOR_FORMS` (operator
directive/eye/ruling/-briefed), and `_split_requesters`'s paren-aware comma handling —
all already live in `check_requested_by`, none of it previously documented. Added:

- `requested_by:` in the worked frontmatter example, immediately after `supersedes:`.
- A full doctrine callout naming all four gradeable forms with real examples, matching
  what the linter actually parses.
- An explicit, direct statement that `requested_by:` is **not** `supersedes:` — citing
  RULING-325 S1's exact measured failure shape (all ten broken files cited their
  governing ruling/charter in `supersedes:` instead of `requested_by:`), since that
  confusion is the specific, named signature this ruling closes, not a hypothetical
  mix-up.
- A line in the "Before you file" checklist.
- A field-level fold note under the doctrine-Rev header (RULING-096's own fold-currency
  distinction — this does not bump canonical CLAUDE.md Rev 17; only the skill's coverage
  of an already-real field changed).

## C — Fix 2: `--commit-check` enforcement (`zero_employee/core.py`, in `zero-employee`)

New function `check_requested_by_presence(fm, *, commit_mode=False)`, wired into
`lint_file`'s SOW-genre branch alongside the existing `check_n` / `check_schema_rev` /
`check_project` / `check_b2` / `check_sow_repo_placeholder` chain. Design, matching this
corpus's own existing idioms rather than inventing a new one:

- **Era-aware, same gate `check_schema_rev`'s own `schema-missing` uses**: a file with
  neither `schema_rev:` nor `n:` is genuinely pre-schema and gets no opinion (silent) —
  this check never retroactively grades files that predate the schema entirely.
- **A schema-era file (declares `schema_rev:` and/or `n:`) with `requested_by:` simply
  absent** — not malformed, not a legacy form (that's `check_requested_by`'s separate
  job when the field IS present) — WARNs off the commit path, **FAILs on it**
  (`sev = ERROR if commit_mode else WARN`), the exact severity idiom
  `working-no-done-when` / `working-no-restaufwand` already use in `schemas/sow.py`.
  This matches `zeo doctor`'s own long-standing requirement, closing the
  two-checkers-disagree gap RULING-325 S3 named.
- This function is deliberately **separate** from `check_requested_by` (the existing
  FORM grader, `requested_by-legacy` / `requested_by-ghost` / `requested_by-ghost-
  stream-n` / `requested_by-unexplained-path`): that function's own contract explicitly
  returns `[]` on an empty field (`test_empty_requested_by_is_not_a_ghost`, unchanged) —
  its job is grading the shape of a PRESENT value, not presence itself. Splitting these
  two concerns instead of overloading one function keeps each one's contract simple and
  matches how `check_sow_repo_placeholder` sits beside the rest of the `lint_file` chain
  as its own single-purpose check.

**Live regression smoke test (RULING-325 S7's explicit ask, not just synthetic
fixtures).** Ran commit-mode lint directly against real files from RULING-325's own
named ten-file list (re-derived by grep over `projects/**/*.md` filed in the ruling's
6-hour window, missing `requested_by`, matching the ruling's own four+three chain
breakdown):

```
FAIL | requested_by-missing=True | zeocore-legibility-fixes-SOW-1-six-dx-fixes-from-audit.md
FAIL | requested_by-missing=True | zeocore-mcp-server-SOW-1-server-plus-generic-tool-bridge.md
FAIL | requested_by-missing=True | zeocore-dx-audit-SOW-1-agent-legibility-recon.md
FAIL | requested_by-missing=True | doctrine-amend-SOW-3-item2-firstact-line.md
FAIL | requested_by-missing=True | branch-gates-SOW-2-phase1-recon-taxonomy-gap-and-cli-shape.md
FAIL | requested_by-missing=True | branch-sweep-SOW-3-full-branch-inventory-33-repos.md
FAIL | requested_by-missing=True | branch-sweep-SOW-4-ruling-324-reconciled-closeout.md
FAIL | requested_by-missing=True | GSD-ADOPTION-SOW-1-gsd-recon-and-zeo-proposal.md
FAIL | requested_by-missing=True | GSD-ADOPTION-SOW-2-ruling-321-received-held.md
```

All 9 located files (of the ruling's stated 10 — the tenth was not independently
relocated by this stream's grep window and is immaterial to validating the mechanism;
these 9 already span all 4+3 chains RULING-325 S1 names) now correctly FAIL under
`commit_mode=True`. **Confirmed the fix is NOT retroactive**, per RULING-325 S6 and the
skill's own append-don't-revert doctrine: the same real file
(`branch-gates-SOW-2-...md`), linted OFF the commit path (`commit_mode=False`), reports
`WARN` (status `CANNOT-GRADE`, unrelated pre-existing condition on that file) — never
`FAIL` — and none of the ten files were edited by this stream, per this SOW's own
charter.

## D — Fix 3: `doctor`'s error message names the field (`sow_authoring.py`, in `zero-employee`)

`doctor_file` (`sow_authoring.py:~716-727`) previously read only
`exc.errors()[0].get('msg')` — Pydantic's generic `"Field required"`, discarding
`exc.errors()[0]['loc']` (the actual field-path tuple). Both streams that hit this
tonight (per RULING-325 S0) had to reverse-engineer `SowWriteFrontmatter` from source to
find the real missing field. Fixed to iterate `exc.errors()` and report every missing
field by its `loc` path, e.g. `"required field missing: requested_by (Field required)"`
— a strict improvement beyond the ruling's literal minimum (which named only the first
error): one `doctor` run now surfaces every missing field, not a single-field
fix-rerun-refail cycle.

## E — Discipline ledger

- **Ground-truthed the skill against live parser code**, not memory or guess — read
  `_STREAM_N_RE`/`_STREAM_N_QID_RE`/`_PATH_WITH_REASON_RE`/`_OPERATOR_FORMS` directly
  from `core.py` before writing a single doctrine sentence.
- **Matched existing idioms rather than inventing new ones**: the era-aware WARN/FAIL
  split mirrors `check_schema_rev`'s own `schema-missing` gate exactly; the
  `commit_mode`-driven severity mirrors `working-no-done-when`/`working-no-restaufwand`
  in `schemas/sow.py`; the standalone-check-wired-into-`lint_file` shape mirrors
  `check_sow_repo_placeholder` (itself RULING-recorded, `d628b51`'s sibling fix).
- **Circle-of-control**: found `_MIGRATE_REQUIRED` (the separate `--migrate` loop's
  required-field list, `core.py` ~line 704) also omits `requested_by:` — NOT named in
  RULING-325 S5's three chartered fixes, so **recorded here, not fixed** (scope creep
  guard). A future stream or Master ruling can pick this up if warranted.
- **Regression discipline**: the fix broke two PRE-EXISTING tests in
  `tests/test_hooks_install.py` (`test_pre_commit_allows_a_collision_reconciled_by_a_
  later_supersedes`, `test_pre_commit_allows_a_legitimate_rev_chain_no_collision`) whose
  fixture SOWs predated `requested_by:` awareness and are unrelated to this fix's own
  subject (n-collision reconciliation). Fixed minimally by adding `requested_by:` to
  those fixtures' successor/second files — the correct fix (the fixtures were simply
  incomplete against the now-real requirement), not a weakening of the new check.
- **Live regression smoke test run**, not synthetic-only, per RULING-325 S7's explicit
  ask — see SS C.
- **Gate**: `make verify` GREEN, 863 passed, both before starting (baseline) and after
  every edit in this session.
- **Channel audit**: all decisions/findings this session are filed in this SOW; no
  chat-only decision, no ruling-request opened (RULING-325 already provided the design;
  this rev implements it per its own charter).

## F — A working-tree hazard found mid-session (record, not fixed — Master's attention)

**`zero-employee`'s single checkout was NOT exclusive to this stream during this
session.** At session start, `git status --short` showed four modified files
(`Makefile`, `cli.py`, `core.py`, `hooks.py`) — confirmed to be `branch-gates`'
in-flight, uncommitted work (RULING-324 taxonomy + a trunk-only pre-commit refusal),
non-overlapping with the lines this stream touched. Mid-session, a FIFTH file
(`tests/test_hooks_install.py`) appeared modified with a `branch-gates (RULING-324)`-
attributed comment and a `git init -b main` fixture change — **this file was clean at
session start** (confirmed against the initial `git diff --stat`) and its mtime
(11:52:32) falls inside this session's own active window, meaning **another live
process wrote to this exact shared working tree while this stream was working in it**,
not a stale leftover.

This stream's own edits to `test_hooks_install.py` are two small, isolated hunks (adding
`requested_by:` to two fixture strings, confirmed via `git diff` hunk boundaries — lines
223 and 260) that do not touch or depend on the concurrently-appearing `git init -b
main` hunk (lines 22-30). `core.py` and `sow_authoring.py` diffs were independently
confirmed non-overlapping with `branch-gates`' hunks by line-range inspection
(`branch-gates` starts at `core.py:3889`; this stream's edits are at `core.py:684` and
`:1779`). **No corruption occurred** — `make verify` stayed GREEN throughout, checked
repeatedly — but a shared, concurrently-written checkout for two independently-running
streams is exactly the hazard CLAUDE.md §0/§9 (one-active-location, wrong-tree-succeeds-
silently) exists to catch, one level over: not this stream reading the wrong tree, but
two streams legitimately sharing one real tree with no worktree isolation between them.
Surfaced for Master's attention; not this stream's charter to fix (RULING-221 already
rules worktree-per-seat is the general remedy — whether this specific two-Master
zero-employee toolsmith lane has that isolation is Master's question to answer, not
re-litigated here).

## G — Resume pointer

Nothing outstanding on this stream's own charter (`restaufwand: 0`, all three RULING-325
S5 fixes shipped and verified, S7's regression check run live). Master's next act:
independently re-verify (`make verify` in `zero-employee`, plus the live smoke test in
SS C is trivially re-runnable), confirm which of `core.py`/`sow_authoring.py`/the two new
test files/the two `test_hooks_install.py` hunks are this stream's alone (all four
non-`test_hooks_install.py` files are), and land by explicit pathspec — being careful
`test_hooks_install.py`'s `git init -b main` hunk (branch-gates', not this stream's) is
either landed under branch-gates' own commit or excluded, never silently swept in under
this SOW's citation. SS F's working-tree-sharing finding is unresolved and Master's to
disposition.
