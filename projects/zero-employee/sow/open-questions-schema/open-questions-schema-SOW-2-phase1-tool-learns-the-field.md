---
sow: open-questions-schema
project: zero-employee
rev: 2
n: 2
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 1
status: PROGRESS
lifecycle: DESIGN-MEMO
execution_model: AGENT
issue_first: true
done_when: "Phase 2 (fixture-chain proof, read-only against SOW-25/34/259 shape) and Phase 3 (one live pilot SOW revision) land, each closed by its own SOW rev citing this one; until then this rev's own done_when is Phase 1's: `make verify` green in zero-employee with new tests covering shape/addressing/inbox-rollup/byte-identical regression -> MET this rev, see ledger"
restaufwand: 2
write_set: "zero_employee/src/zero_employee/{cli.py,core.py,schemas/{__init__.py,common.py,sow.py}} + zero_employee/tests/test_open_questions_*.py + test_resolves_addressing.py, plus this stream's own chain. Zero corpus SOW/ruling files touched (Phase 1 scope, per charter)."
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-a5122878287cc918c
branch: worktree-agent-a5122878287cc918c
last_host: matormini-01
last_head_sow_repo: a934eb2
last_head_work_repo: c257b95c82f746d1e3893d21f2289d8281cb2a9d
next_three_acts: ["Phase 2: build the fixture version of the SOW-25/34/259 chain (three questions, two answered by one ruling, the third by a later one) under the tool's own test fixtures, read-only against the real landed files", "Phase 2 continued: assert --inbox reports PARTIAL (2/3) after the first ruling and RESOLVED (3/3) after the second, using the real Phase 1 tooling just shipped", "Phase 3: search zeo --triage plus reading candidates to EOF for ONE genuinely live multi-question SOW to pilot open_questions: on its next rev"]
ledger:
  - claim: "open_questions-shape-validation"
    state: SHIPPED
    commit: zero-employee@c257b95c82f746d1e3893d21f2289d8281cb2a9d
    check: ".venv/bin/python -m pytest tests/test_open_questions_schema.py -q -> 10 passed; grade_sow surfaces missing-id/unknown-status/duplicate-id as ERROR code open-questions-shape, absent field produces zero findings"
    gate: "make verify"
  - claim: "resolves-stream-n-question-id-addressing"
    state: SHIPPED
    commit: zero-employee@c257b95c82f746d1e3893d21f2289d8281cb2a9d
    check: ".venv/bin/python -m pytest tests/test_resolves_addressing.py -q -> 7 passed; covers ghost stream#n, ghost question-id, the lands-together rule (citing an OPEN row is flagged resolves-missing-landed-closure), and confirms a bare stream#n entry (no #question-id) is left alone as check_requested_by's/check_resolved_by's grain, not this one"
    gate: "make verify"
  - claim: "inbox-partial-rollup"
    state: SHIPPED
    commit: zero-employee@c257b95c82f746d1e3893d21f2289d8281cb2a9d
    check: ".venv/bin/python -m pytest tests/test_open_questions_inbox.py -q -> 6 passed; end-to-end cli.main([\"--inbox\", stream, root]) on a 3-question fixture (2 resolved, 1 open) prints 'PARTIAL (2/3)' in the new OPEN QUESTIONS section"
    gate: "make verify"
  - claim: "byte-identical-regression-for-files-without-open-questions"
    state: SHIPPED
    commit: zero-employee@c257b95c82f746d1e3893d21f2289d8281cb2a9d
    check: ".venv/bin/python -m pytest tests/test_open_questions_byte_identical.py -q -> 6 passed, including a verbatim rerun of test_triage.py's resolved_by-precedence fixture asserting every pre-existing output line is byte-identical plus the new section prints '(none)'; full suite .venv/bin/python -m pytest tests/ -q -> 651 passed, 1 skipped (baseline 622 + 29 new = 651, zero regressions) [FINDING corroborating this claim, not itself the SHIPPED evidence]"
    gate: "make verify"
  - claim: "full-gate-green"
    state: SHIPPED
    commit: zero-employee@c257b95c82f746d1e3893d21f2289d8281cb2a9d
    check: "make verify -> [1/3] format-check 97 files already formatted, [2/3] lint All checks passed!, [3/3] test 651 passed 1 skipped -> '=== make verify GREEN ==='"
    gate: "make verify"
---

# open-questions-schema SOW-2 — Phase 1 shipped: the tool learns `open_questions:`

> Rev 2 supersedes the SEED (rev 1, `HELD`). Implements `RULING-268` Phase 1 exactly as
> `CHARTER-open-questions-schema.md` scopes it: **the tool learns the field, zero corpus
> files touched.** Phases 2 (read-only fixture proof against the real SOW-25/34/259 shape)
> and 3 (one live pilot) are carried forward as this rev's `restaufwand: 2`, not attempted
> this session — a real, fully-tested, gate-green Phase 1 is worth more than a rushed
> three-phase attempt, per the spawning Master's own framing.

## 0 — what I read, in the order the charter demanded

`RULING-268` to EOF, then `CHARTER-open-questions-schema.md` to EOF, then
`master-SOW-48` (ducktyper Master's stale-flag archaeology — 30 real instances, the two
failure classes `open_questions:` exists to make structural instead of archaeological),
then `CLAUDE.md §14` (the `ledger:` shape I'm matching) and `RULING-214` (the
`<stream>#<n>` addressing `#<question-id>` extends one level finer, per RULING-268 s1's
own framing — not a new scheme). I did not read the design-proposal artifact, any
workflow transcript, or prior session chat — the charter says I don't need them and
that reading them would be a defect if I did.

**Inbox checked first** (`zeo --inbox open-questions-schema` from the org repo root):
0 truly open, 0 answered, 0 resolved, 0 by-supersession. Clean start, no fence up.

## 1 — recon: how the existing tool already does the SAME shape of thing

Before writing anything I read the two functions RULING-268's addressing extends and
the charter's Phase 1 item 2 named as siblings: `check_requested_by`
(`core.py:1902`, the `<stream>#<n>` whole-file form, RULING-214's own ruled shape) and
`check_ruling_receipts` (`core.py:2058`, the lands-together receipt check RULING-214 s2
already enforces for whole-SOW `requested_by`/`resolved_by` pairs). `check_resolves`
(this rev's new function) is deliberately the SAME shape one grain finer, not an
independent design — same corpus-wide `sow_index` (`build_sow_n_index`, reused not
rebuilt), same `Finding`/severity contract, same commit-mode promotion from WARN to
ERROR, wired into the same single call site in `cli.py`'s main lint driver
(`check_ruling_receipts` and `check_resolves` sit back to back, ~line 3213).

The keystone-shape precedent (`keystone_messages`, `schemas/sow.py:75`) is what
`open_questions_messages` mirrors for the same reason: RULING-268 s1 wants a lint FAIL
on malformed shape, not a silent skip, and that is exactly `keystone_messages`'s own
contract for `ledger:` SHIPPED rows — I did not invent a second validation style.

## 2 — what shipped, mapped to the charter's four Phase-1 items

**Item 1 — schema acceptance/rejection.** `schemas/sow.py`: `OpenQuestionEntry` model
(mirrors `LedgerEntry`'s `extra="ignore"` posture — an unknown sibling field on a row
must not fail the whole file); `SowFrontmatter.open_questions: list[Any] | None`;
`open_questions_messages(fm)` — the shape gate, wired into `grade_sow` as
`Finding(ERROR, "open-questions-shape", ...)`. Three defects, each its own message:
missing `id:`, `status:` outside `{OPEN, RESOLVED}` (`schemas/common.py`'s new
`OPEN_QUESTION_STATUSES` frozenset — no third state, no free text, s1 verbatim), and a
duplicate `id:` within one file (an id must be unambiguously citable as
`<stream>#<n>#<question-id>`; two rows sharing an id break that). Absence of the field
produces zero messages — additive, proven in item 4 below.

**Item 2 — `<stream>#<n>#<question-id>` addressing.** `core.py`: `_STREAM_N_QID_RE`
(sibling of the existing `_STREAM_N_RE`), `_find_open_question` (looks up one row by id
on a resolved target's frontmatter), `check_resolves(files_fm, root, commit_mode,
sow_index)` — grades a NEW `resolves:` field (RULING-268 s4 names this as the still-open
naming question; I used the ruling's own term, per the charter's instruction not to
silently rename). Three finding codes: `resolves-ghost-stream-n` (the stream/n pair
doesn't resolve), `resolves-ghost-question-id` (the stream/n resolves but carries no
`open_questions:` row with that id), `resolves-missing-landed-closure` (the row exists
but its own `status:` isn't `RESOLVED` yet — the lands-together rule, RULING-268 s1
mirroring RULING-214 s2 one grain finer). **A bare `<stream>#<n>` entry with no
`#<question-id>` suffix is deliberately left alone by this function** — RULING-268 s1's
own backward-compat rule says it resolves every open question the file carries, and
that's `check_requested_by`'s/`check_resolved_by`'s grain, proven by
`test_bare_stream_n_with_no_question_id_is_not_this_functions_problem`. Wired into the
main lint driver in `cli.py` right after `check_ruling_receipts`, same `_sow_index`.

**Item 3 — `--inbox` PARTIAL rollup.** `core.py`: `open_questions_summary(fm)` — returns
`None` for an absent/empty field (additive), else `{tag, resolved, total}` where tag is
`OPEN`/`RESOLVED`/`PARTIAL`. `cli.py`'s `_inbox`: a new "OPEN QUESTIONS" section, scanning
`files_fm` for the stream (independent of `awaiting_ruling`'s `RULING-REQUESTED`-only
filter — `open_questions:` can live on a SOW at any status), printing `PARTIAL (n/m)`
for a mixed file. Proven end-to-end via `cli.main(["--inbox", stream, root])` against a
fixture matching RULING-268's own worked example shape (three questions, two resolved
by one ruling, one still open) — asserts the literal string `PARTIAL (2/3)` appears.

**Item 4 — "test every case RULING-268 names before inventing new ones."** The ruling's
own worked example (three questions, two answered by one ruling, the third nine days
later) is the `test_open_questions_inbox.py` acceptance fixture and the
`test_resolves_addressing.py` `THREE_Q` fixture — built as real pytest fixtures with the
ruling's own ids (`q1-seat`, `q2-acceptance-test`, `q3-queue-block`), not paraphrased
into a docstring. The full SOW-25/34/259 real-chain fixture (Phase 2's job, read-only)
is carried forward, not attempted this rev — Phase 1's own acceptance criteria only
required the SHAPE from the ruling's worked example, which is what's built.

## 3 — the load-bearing regression: byte-identical for files without the field

`tests/test_open_questions_byte_identical.py` is not a nice-to-have; it's the charter's
own DoD line, quoted: *"the tool redeployed and verified against the live corpus shows
zero regression on every file that does NOT carry `open_questions:`."* Method: rerun
`test_keystone.py`'s exact `GOOD` fixture and `test_triage.py`'s exact
`resolved_by`-precedence fixture (verbatim, not a new baseline I invented) through the
real code paths (`check_keystone`, `grade_sow`, `lint_file`, `cli.main(["--inbox", ...])`)
and assert every pre-existing assertion still holds character-for-character, PLUS the new
section prints `(none)`. Then the whole suite: **651 passed, 1 skipped** (pre-existing
baseline was 622 tests before this rev's 29 new ones — `622 + 29 = 651`, checked via
`pytest --collect-only` → 652 collected including the 1 skip). Zero regressions.

## 4 — discipline ledger (every gap a gate caught)

- **Environment wasn't set up.** No `.venv` existed in the worktree; `uv pip install
  -e ".[dev]"` (the `Makefile install` target's own primary command) silently fails on
  this repo because dev deps live in `[dependency-groups]`, not
  `[project.optional-dependencies]`, and the Makefile's own `||` fallback swallows the
  failure into a plain non-dev install. `make setup` still reported green because
  `check-env` only asserts `import zero_employee` succeeds, not that pytest is
  present. Caught by hand (`pytest: No module named pytest` on the first real test run),
  fixed with `uv sync --group dev`. **Not fixed in the Makefile** — outside this
  stream's write-set and circle of control; recorded here, not patched, per doctrine.
- **`LedgerEntry` is itself unused elsewhere in the codebase** (a typed model declared
  but `SowFrontmatter.ledger` stays `list[Any]`) — I mirrored that exact precedent for
  `OpenQuestionEntry` rather than inventing stricter typing, so the two sibling fields
  stay symmetric. Noted, not second-guessed.
- **No fork found that RULING-268 §1's shape didn't fit.** The real corpus wasn't
  searched for a genuinely-live multi-question SOW yet (that's Phase 3's job); Phase 1's
  own scope — the schema, the addressing, the inbox rollup — matched the ruling's worked
  example cleanly with no escalation needed this rev.

## 5 — what's NOT done, stated plainly (restaufwand: 2)

**Phase 2** (prove the tooling against the real, landed `ARCHIVE-ARCH-SOW-25`/`-34`/
`RULING-259` chain, read-only, via a FIXTURE copy — never touching the landed files
themselves) and **Phase 3** (one live pilot SOW revision, forward-only, no corpus-wide
migration) are both unstarted. Two units of `restaufwand`, one per phase, unchanged in
shape from the charter's own three-phase structure — this is not new scope discovery,
it's the charter's own plan followed in order and paused at the phase boundary the
spawning Master explicitly sanctioned ("Phase 1 ... is the one to actually complete and
land this session if you have the capacity — Phases 2 and 3 can be next-session work").

## 6 — resume pointer for the next Claude (or the next session of this one)

Start Phase 2 from `CHARTER-open-questions-schema.md`'s own Phase 2 section verbatim.
The tooling this rev shipped (`check_resolves`, `open_questions_summary`,
`open_questions_messages`) is what Phase 2 exercises against a **fixture** version of
the SOW-25/34/259 chain — build it under `zero_employee/tests/`, not by touching the
real landed files (RULING-268 §2 forbids retroactive backfill outright). The three
question ids to mirror are the ruling's own worked example:
`q1-seat`/`q2-acceptance-test`/`q3-queue-block`, already used as fixtures this rev in
`test_resolves_addressing.py` and `test_open_questions_inbox.py` — Phase 2 can extend
those rather than starting cold.

**Channel audit:** all decisions and findings this session are filed in this SOW; no
ruling-request was needed (no fork the charter didn't anticipate arose); nothing lives
only in chat.

**Commits:** `zero-employee@c257b95c82f746d1e3893d21f2289d8281cb2a9d` (work repo, branch
`worktree-agent-a5122878287cc918c`, not yet merged/pushed to `origin/main` — that
decision is left to Master, per this stream's own boundary on push/merge authority).
This SOW itself lands in the same commit as this filing in `zeroemployeeorg/org`.

- open-questions-schema, 2026-08-17
