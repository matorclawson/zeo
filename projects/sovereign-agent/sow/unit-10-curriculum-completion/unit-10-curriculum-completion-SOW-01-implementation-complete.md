---
sow: unit-10-curriculum-completion
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: c6416037
created: 2026-08-29
updated: 2026-08-29
supersedes:
requested_by: "Master spawn (unit-10/curriculum-completion), binding docs/sows/sovereign-agent-v1-unit10-curriculum-completion.md"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /tmp/org-unit10-curriculum-completion-sow
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-10/curriculum-completion
last_host: rodbot-desktop
last_head_sow_repo: c6416037d98393c09e482ff31ba5283124ccc8ef
last_head_work_repo: 472b26b
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "full gate green at 472b26b (uv lock --check, make verify: ruff format/check clean, mypy clean, pytest 332 passed/9 deselected, verify_runtime_dependencies -> pydantic, verify_source_budget -> 27/40|6139/6250|7/30 UNCHANGED from Unit 9 baseline, CLI --help/doctor/demo all exit 0; verify_curriculum.py run twice consecutively -> 8 chapters/8 exercises/links resolve both times; git diff --check -> exit 0; clean wheel build installed into a fresh isolated venv outside the source tree, --help/doctor/demo all exit 0 there too) -- every command re-run and read directly this session, not assumed from a prior turn"
next_three_acts: ["Master independently reads the four new chapters and reproduces at least the four mutation checks named in the governing SOW's review ritual (fabricated pulse.* event, early-chapter Pulse claim, missing INSTRUCTOR.md section, wrong forward link)", "Master opens the PR (this stream did not) and names its exact head per the governing SOW's review-and-merge ritual", "Sparring reviews that exact head against the governing SOW's seven resolved questions before any merge; no merge over CHANGES_REQUESTED, and docs/v1-unit10-curriculum-completion.md's status stays PROPOSED until a separate, later, reviewed change flips it to ACCEPTED"]
ledger:
  - claim: four-new-chapters-teaching-already-accepted-units-7-9-behavior
    state: SHIPPED
    commit: sovereign-agent@253c776
    check: "each of ch04/ch05/ch06/ch07's solution.py run directly against a fresh organization root, real output captured and pasted into its own README; scripts/verify_curriculum.py's execute-not-merely-import check runs all four automatically"
    gate: "python scripts/verify_curriculum.py"
  - claim: instructor-note-machinery-all-eight-chapters
    state: SHIPPED
    commit: sovereign-agent@253c776
    check: "book/INSTRUCTOR.md indexes all eight chapter notes; every chNN_*/INSTRUCTOR.md carries all seven required sections (teaching intent, prerequisite knowledge, likely misconceptions, observation checkpoints, discussion prompts, facilitation timing, exercise debrief/assessment), including retroactively for ch00-ch03"
    gate: "python scripts/verify_curriculum.py"
  - claim: verify-curriculum-extended-to-8-chapters-plus-instructor-and-sequence-and-frontmatter-checks
    state: SHIPPED
    commit: sovereign-agent@6fcfb96
    check: "REQUIRED_CHAPTERS/RUNNABLE/RUNNABLE_ARGS extended; new check_instructor_notes, check_chapter_sequence, check_no_frontmatter functions; curriculum sound: 8 chapters, 8 exercises executed, all links resolve, run twice consecutively"
    gate: "python scripts/verify_curriculum.py (run twice)"
  - claim: pulse-guard-chapter-scoped-not-removed-durable-evidence-required
    state: SHIPPED
    commit: sovereign-agent@6fcfb96
    check: "check_pulse_claims: chapters 0-6 keep the unconditional prohibition; chapter 7 may claim Pulse only when its own already-run exercise's database has a real pulse.* event AND a traceable pulse_origins->pulse_wake_decisions chain naming a real source_signal_id, re-derived by a fresh sqlite3 connection, never trusted from the exercise's own printed summary"
    gate: "python scripts/verify_curriculum.py"
  - claim: content-source-documents-instructor-contract-and-new-guarantees
    state: SHIPPED
    commit: sovereign-agent@410d02b
    check: "book/CONTENT-SOURCE.md gains the INSTRUCTOR.md file/contract row, the seven-section table, the four new 'what is guaranteed' entries, and an explicit 'what is deliberately NOT mechanically checked' section naming additive-only Chapters 0-3 editing as a review-discipline requirement, not a mechanical check"
    gate: "python scripts/verify_curriculum.py"
  - claim: andrea-evaluation-extended-genuine-post-unit-9-task-7
    state: SHIPPED
    commit: sovereign-agent@ece7916
    check: "docs/andrea-alpha-evaluation.md preserved exactly (title/Task7/scoring key untouched) plus one additive link; docs/andrea-chapters-0-7-evaluation.md is new with its own complete replacement Task 7 (independently verifying the pulse_origins chain via a fresh sqlite3 connection, not trusting the script's own summary); scripts/evaluate_andrea_chapters_0_7.py mechanically validates it, confirmed green (7a and 7c both PASS); scripts/evaluate_andrea_alpha.py unmodified and confirmed still green"
    gate: "python scripts/evaluate_andrea_chapters_0_7.py; python scripts/evaluate_andrea_alpha.py"
  - claim: mutation-checks-for-every-new-mechanical-guarantee
    state: SHIPPED
    commit: sovereign-agent@6fcfb96
    check: "six mutation checks run this session (not landed in any commit -- each reproduced, confirmed caught by the gate, confirmed landed via diff against a pristine copy, restored byte-identical, gate reconfirmed green): fabricated pulse.* event with no traceable chain; Chapter 7 exercise ran but never invoked run_pulse_once; early-chapter (ch00) Pulse claim; missing ch02 INSTRUCTOR.md section (Facilitation timing); ch04 forward link retargeted to the wrong chapter; injected frontmatter on ch01's README -- all six caught, all six restored clean"
    gate: "python scripts/verify_curriculum.py (green before and after every mutation cycle)"
  - claim: budget-unchanged-zero-new-src-sovereign-agent-code
    state: SHIPPED
    commit: sovereign-agent@472b26b
    check: "git diff 7958f74..HEAD --stat -- src/ is EMPTY -- confirmed directly, not assumed; verify_source_budget.py reads 27/40 modules, 6139/6250 lines, 7/30 exports before and after, byte-identical to the Unit 9 baseline"
    gate: "python scripts/verify_source_budget.py; git diff 7958f74..HEAD --stat -- src/"
  - claim: documentation-deliverable-and-changelog
    state: SHIPPED
    commit: sovereign-agent@472b26b
    check: "docs/v1-unit10-curriculum-completion.md added, status PROPOSED (not flipped), every command in its own 'how to check this document' block re-run and confirmed working before being written in, including a fresh wheel-build+venv+CLI check outside the source tree; CHANGELOG.md gains an Unreleased entry in the established per-unit style"
    gate: "every command in docs/v1-unit10-curriculum-completion.md's own check block, re-run live this session"
  - claim: full-gate-green
    state: SHIPPED
    commit: sovereign-agent@472b26b
    check: "uv lock --check; make verify (ruff format/check, mypy, pytest 332 passed/9 deselected, verify_runtime_dependencies -> pydantic, verify_source_budget -> 27/40|6139/6250|7/30, CLI --help/doctor/demo); verify_curriculum.py run twice consecutively both green; git diff --check exit 0; clean python -m build --wheel, installed into a fresh isolated venv, --help/doctor/demo all exit 0 from that installed console script outside the source tree -- all read directly from this session's own command output"
    gate: "make verify"
---

# SOW — Unit 10: curriculum completion, Chapters 0-7 — Rev A (implementation complete, handed to Master)

## Mission and scope, as chartered

Spawned by Master with stream id `unit-10/curriculum-completion`, branch
`unit-10/curriculum-completion` already checked out and forked from `main`
at `7958f74c96f1e51591e631fb62a7c5af017a794f` — the exact commit the Unit 10
SOW (`docs/sows/sovereign-agent-v1-unit10-curriculum-completion.md`) was
reviewed and merged at. Confirmed directly before writing any code: `git log
-1 --format=%H` on the checked-out branch matched the assigned base commit
exactly, and `git status` showed a clean tree.

Every required document was read in full, not skimmed from the spawn
prompt's summary: the governing SOW, `docs/v1-unit9-pulse-proactive-work.md`,
`docs/v1-unit8-supervisor-fencing-recovery.md`,
`docs/v1-unit7-workspace-lifecycle.md`, `docs/units-0-6-contract.md`,
`book/CONTENT-SOURCE.md`, `book/README.md`, all four existing chapters'
`README.md`/`solution.py`, `scripts/verify_curriculum.py`, and
`docs/andrea-alpha-evaluation.md`. Every production source file the spawn
prompt cited (`workspace.py`, `fencing.py`, `supervisor.py`, `pulse.py`,
`pulse_gate.py`, `demo.py`, `cli.py`, relevant `models.py`/`organization.py`
sections) was independently re-read against the actual repository rather
than trusted from the citation.

**Zero new production behavior.** Every chapter exercise imports and runs
existing, already-ACCEPTED code from Units 7, 8, and 9. Confirmed directly
at completion: `git diff 7958f74..HEAD --stat -- src/` is empty.

## What shipped, in commit order

1. **`sovereign-agent@253c776`** — Chapters 4-7 (`ch04_work_stays_inside_its_
   boundary`, `ch05_authority_needs_a_fence`, `ch06_the_organization_
   recovers`, `ch07_the_organization_wakes_itself`), each with a
   `solution.py` importing and running real production code (workspace
   lifecycle, fencing, real-SIGKILL supervisor recovery, and genuine
   `run_pulse_once` respectively) and a `README.md` with real, captured
   output. Instructor-note machinery: `book/INSTRUCTOR.md` plus all eight
   chapters' own `INSTRUCTOR.md`, including retroactively for ch00-ch03.
   ch03 gained a forward link (previously the last chapter); `book/
   README.md`'s index and "What is not here yet" section updated
   additively.
2. **`sovereign-agent@6fcfb96`** — `scripts/verify_curriculum.py` extended:
   8 required chapters, `check_instructor_notes`, `check_chapter_sequence`,
   `check_no_frontmatter`, and the chapter-scoped Pulse guard
   (`check_pulse_claims`) replacing the prior chapter-blind one. Also fixed
   a real, unrelated macOS `/tmp`-symlink path-resolution bug in ch04's own
   `solution.py` (an unresolved tempfile root against `safe_join`'s own
   resolve-then-compare produced a spurious `ValueError`) — found while
   running the new gate, not anticipated.
3. **`sovereign-agent@410d02b`** — `book/CONTENT-SOURCE.md` updated to
   document the instructor-note contract and every new mechanical
   guarantee, plus an explicit "what is deliberately NOT mechanically
   checked" section for additive-only Chapters 0-3 editing.
4. **`sovereign-agent@ece7916`** — `docs/andrea-alpha-evaluation.md` gains
   one additive link (title/Task 7/scoring key untouched);
   `docs/andrea-chapters-0-7-evaluation.md` is new, with its own complete
   replacement Task 7; `scripts/evaluate_andrea_chapters_0_7.py` is new and
   mechanically validates it.
5. **`sovereign-agent@2100b50`** — lint fixes surfaced by `make verify`
   (ruff format line-wrapping only, one unused import, one unused loop
   variable) — each re-verified to produce byte-identical exercise output
   before and after.
6. **`sovereign-agent@472b26b`** — `docs/v1-unit10-curriculum-completion.md`
   (status `PROPOSED`) and the `CHANGELOG.md` entry.

## The mutation-check log (this unit's own falsification discipline)

Run live this session, not landed in any commit — reproduced against a
pristine copy saved to the scratchpad first, confirmed the gate caught the
break, confirmed the mutation actually landed via `diff` against the
pristine copy, restored via `cp` from that pristine copy, confirmed
byte-identical via `diff`, then reconfirmed the gate green:

1. **Fabricated `pulse.*` event, no traceable chain.** A `pulse.work_
   created` event committed directly via `append_event` (inside a real
   transaction, bypassing `run_pulse_once` entirely) against a fresh
   organization with a Chapter-7-shaped Pulse claim. `check_pulse_claims`
   correctly refused: "a pulse.* event exists, but no traceable
   pulse_origins -> pulse_wake_decisions chain backs it."
2. **Chapter 7 exercise ran, but Pulse was never invoked.** A real sale
   committed against a fresh organization, `run_pulse_once` never called.
   Correctly refused: "its own exercise's database has no durable pulse.*
   event."
3. **Early-chapter Pulse claim, live end-to-end.** A Pulse-fired sentence
   appended to `ch00_first_shift/README.md`'s actual file. The full gate
   caught it; restored, confirmed byte-identical via `diff`, gate green
   again.
4. **Missing required `INSTRUCTOR.md` section, live.** "Facilitation
   timing" removed from `ch02_work_needs_governance/INSTRUCTOR.md`'s actual
   file. Caught; restored, confirmed byte-identical, gate green again.
5. **Wrong-pointing forward link, live.** `ch04`'s own "Next:" link
   retargeted from Chapter 5 to Chapter 7 in the actual file. Caught
   ("forward link does not point at the next chapter"); restored, confirmed
   byte-identical, gate green again.
6. **Injected frontmatter, live.** A leading `---`/`---` YAML block
   prepended to `ch01_organization_remembers/README.md`'s actual file.
   Caught ("begins with a site frontmatter block"); restored, confirmed
   byte-identical, gate green again.

All four failure modes the governing SOW's §3 names explicitly for the
Pulse guard are covered: (a) Pulse claim in Chapters 0-6 — mutation 3; (b)
Chapter 7 stops invoking production Pulse — mutation 2; (c) Chapter 7's
exercise runs but leaves no durable evidence — same shape as mutation 2;
(d) simulated/fabricated evidence — mutation 1.

## Stop conditions — none triggered

Re-checked each one explicitly before reporting back:

- No requirement needed new `src/sovereign_agent/` production code —
  confirmed by `git diff 7958f74..HEAD --stat -- src/` being empty at
  completion, not merely by intention during writing.
- The Pulse-guard's durable-evidence check needed no weakening of any
  existing Unit 9 fencing/attribution guarantee — it reads the same
  `pulse_origins`/`pulse_wake_decisions` tables Unit 9 already built and
  never writes to them.
- No genuine policy fork was hit that the governing SOW did not already
  resolve. Two judgment calls were made and are documented, not escalated,
  per the spawn's own "make a reasonable, well-justified choice" guidance:
  (1) Chapter 6's hard-kill demonstration uses a REAL child process and REAL
  SIGKILL, reusing the project's own already-proven fixture and
  deterministic polling discipline, rather than a gentler simulated crash —
  chosen because the SOW explicitly asked for a mechanism that does not
  fabricate the underlying failure, and this project's own test suite had
  already proven this exact approach non-flaky; (2) the exact prose/wording
  of each `INSTRUCTOR.md`'s seven sections beyond the topic names — no
  ratified document specified more than the seven topic names, so this was
  this stream's own reasonable choice, named explicitly as such in
  `docs/v1-unit10-curriculum-completion.md`'s own "What this unit did not
  resolve" section.
- Chapters 0-3 were edited only additively — ch03's forward link, `book/
  README.md`'s index and "What is not here yet" section, and one additive
  link in `docs/andrea-alpha-evaluation.md`'s existing Unit 9 note. No
  chapter's own exercise, claim, or verification was rewritten or weakened.
- No mechanical check was built for additive-only Chapters 0-3 editing —
  the governing SOW explicitly forbids presenting a brittle heuristic as
  proof of that property; stated plainly as a review-discipline requirement
  in both `book/CONTENT-SOURCE.md` and the documentation deliverable.

## What was explicitly NOT run

Credentialed Claude/Codex/Cursor provider tests remain deselected and
unrun — the 9 `deselected` in every `pytest -q` run above are the
pre-existing Unit 6/7/8 `live`-marked smokes; this unit added none of its
own and ran none of the existing ones. `env | grep -Ei
"ANTHROPIC|CLAUDE_CODE_OAUTH|CODEX_API|CURSOR_API"` confirmed empty. The
Unit 12 Andrea soak was not run — only authored and offline-validated, per
the governing SOW's explicit boundary.

## Gate, run in full at the final commit

```
uv lock --check                                -> Resolved 20 packages
make verify                                    -> ruff format/check clean, mypy clean,
                                                   332 passed / 9 deselected, runtime-deps -> pydantic,
                                                   budget 27/40 | 6139/6250 | 7/30 (UNCHANGED),
                                                   CLI --help/doctor/demo all exit 0
python scripts/verify_curriculum.py            -> curriculum sound: 8 chapters, 8 exercises
                                                   executed, all links resolve (run TWICE, both green)
python scripts/verify_source_budget.py         -> 27/40 | 6139/6250 | 7/30, unchanged from Unit 9
git diff --check                               -> exit 0
python -m build --wheel                        -> clean build, no src/ changes since it never touched
python3.14 -m venv (fresh, isolated) + pip install the wheel
  --help / doctor / demo store --mode simulated (outside source tree) -> all exit 0
scripts/evaluate_andrea_alpha.py               -> unmodified, still green
scripts/evaluate_andrea_chapters_0_7.py        -> new, green (7a/7c both PASS)
```

## Resume pointer for whoever reads this next

Head SHA on `unit-10/curriculum-completion`: **`472b26b`** (six commits
ahead of the base `7958f74`, each named for exactly which requirement it
closed). Branch not merged, no PR opened by this stream per the spawn
instruction — Master handles PR creation, review routing, and the merge
ritual. `docs/v1-unit10-curriculum-completion.md`'s status is `PROPOSED`;
do not flip it to `ACCEPTED` without the same Master/Sparring/Principal
process Units 7-9 went through — re-read `docs/v1-unit9-pulse-proactive-
work.md`'s own acceptance-audit shape before repeating it here.

## Channel audit

All decisions and any would-be ruling-requests this session are filed in
this SOW: yes — no genuine policy fork was hit that the governing SOW did
not already resolve; the two judgment calls named above (Chapter 6's
hard-kill mechanism, instructor-note wording) were made per the spawn's own
explicit delegation to make a reasonable, well-justified choice and are
documented, not escalated. No open question is being left for Master beyond
the ordinary review/merge ritual named above.

A corpus-hygiene note, not a scope item of this unit: at the start of this
session, `/Users/rodbot/code/zeroemployeeorg/org` (the default corpus
checkout) was on a foreign branch
(`master/ducktyper-d1-evidence-clock-20260829`) with another session's
uncommitted, unrelated-project work present. Rather than commit into that
branch or disturb that state, this SOW was filed from a fresh, isolated
`git worktree` (`/tmp/org-unit10-curriculum-completion-sow`) on its own
branch, forked cleanly from `origin/main`. This SOW touches nothing outside
`projects/sovereign-agent/sow/unit-10-curriculum-completion/`.
