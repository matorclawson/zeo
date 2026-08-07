---
sow: ds-6
n: 6
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 5
issue_first: true
requested_by: ruling/RULING-204-ghost-gate.md
done_when: "a `git commit` staging a ruling whose `requested_by` names a nonexistent file is REJECTED by .git/hooks/pre-commit, proven by a red trial commit reverted clean; and a commit whose target resolves (or is prose) PASSES — both demonstrated in the SOW, not asserted"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: f0b6f377
last_head_work_repo: f0b6f377
ledger:
  - claim: ruling-204-item1-ghost-gate-wired-and-proven
    state: SHIPPED
    commit: add02c7
    check: "live git commit trial against the INSTALLED hook in an isolated worktree — RED (ghost target) BLOCKED rc=1, HEAD unchanged, index reverted clean; GREEN (resolving target) real commit 15d15a6 landed rc=0; GREEN (prose target) real commit ced109c landed rc=0; throwaway branch + worktree destroyed after, org main never touched — full transcript in body SS-C"
  - claim: commit-check-unit-tests-backfilled
    state: SHIPPED
    commit: "sow-lint@710adf5"
    check: "cd sow-lint && make verify -> 311 passed (5 new in tests/test_commit_check.py), closing the tests-included gap 647dba6's own commit message claimed and did not pay (git show 647dba6 --stat: cli.py + core.py only, zero test files)"
---

# DS6-SOW-06 — the ghost gate, wired AND proven (RULING-204 item 1, closed)

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** SHIPPED

Execution model: **AGENT** (RULING-206). Resuming from SOW-05 (DESIGN, read to
EOF) on a NEW host — SOW-05's identity block (`ENG-UK-0006`, `/Users/riverar/…`)
is stale; this SOW is authored fresh on `matormini-01`, `n: 6` derived off disk
via `zeo --locate ds-6` at filing time (`YOUR NEXT n: 6 supersedes: 5`), not
taken from any spawn text.

## A. WHAT WAS ALREADY TRUE AT BOOT (measured, not assumed)

- The verb shipped: `sow-lint --commit-check` at sow-lint `647dba6`
  (merged `5fb956a`), confirmed live at installed `sow-lint` 0.33.0
  (`=== sow-lint 0.33.0 · canonical Rev 17 ===`, matching source
  `pyproject.toml` `version = "0.33.0"` at HEAD `de1af34`).
- `--commit-check` is a **modifier on the same lint pass**
  (`lint_file(..., commit_mode=commit_check)`, `cli.py:754`), not a second
  call: `core.py:458-463` shows `commit_mode` touches exactly ONE thing — a
  `requested_by-ghost` finding on a **ruling-genre** file is `Finding(ERROR,…)`
  instead of `Finding(WARN,…)`. Every other genre and every landed ghost
  (checked with `commit_mode=False` at corpus-lint time) is untouched.
- `tools/hooks/pre-commit` (38 lines) was byte-identical to the installed
  `.git/hooks/pre-commit`, and NEITHER called `--commit-check` — the shipped
  verb was wired nowhere. RULING-204 §3's whole content: a check that exists
  but cannot change a decision is the same nothing as no check.
- `ds-6-SOW-06` had never landed on this host (`git log -- projects/…/ds-6/`
  had no SOW-06); the SOW-05 identity block's host (`ENG-UK-0006`) and
  `sow_worktree` (`/Users/riverar/…`) do not exist here — SOW-06 is
  **re-authored**, not recovered.

## B. THE BUILD — one flag, folded into the existing per-file call

`tools/hooks/pre-commit`, the per-file loop (previously `"$SOWLINT" "$f"`) now
reads `"$SOWLINT" --commit-check "$f"`. No second call, no second loop: since
`commit_mode` is a no-op for every genre but `ruling`, applying it uniformly
to every staged `sow/`+`ruling/` `.md` file is behaviourally identical to the
old call for everything except a staged ruling's ghost `requested_by`, which
is exactly the one case RULING-204 §3 wants gated. Landed at org commit
`add02c7`; `tools/hooks/pre-commit` and `.git/hooks/pre-commit` verified
byte-identical after (`diff` exit 0).

**Genre scope, verified against the shipped verb, not assumed:** `core.py:448`
calls `check_requested_by` only inside `if genre == "ruling":`. A `sow`-genre
file's `requested_by` is not ghost-checked at all (not even WARN) — this is a
**pre-existing scope of the already-shipped verb**, not something item 1
chartered me to widen. RULING-204 §1 measured the 17-ghost / 14% wound by
scanning `ruling/` directories only (`requested_by_ghosts`, `core.py:1948`,
`for d in [root/"ruling", …]`), so the shipped verb's ruling-only scope
matches what was actually measured. Named here per Chesterton's-fence /
circle-of-control — not fixed in this stream, flagged for whoever owns the
next widening.

## C. THE LIVE TRIAL — three real `git commit` calls against the INSTALLED hook

**Fixture relocation, per Master's mid-task ruling.** The three fixtures were
first authored untracked inside this live SOW chain dir — Master(via the
launching agent) corrected this: a well-formed `genre: ruling` file with a
fake `TEST-RED-999` sitting in a directory the board walks is manufactured
ghost precedent, BOOT-MASTER §0's founding failure. **Resolution proposed and
executed:** the three fixtures are now COMMITTED, permanently, at
`sow-lint@710adf5` (`tests/fixtures/commit_check/`), pushed on branch
`ds-6/commit-check-fixtures` — reusable test data for the tool, not filings.
Their design is deliberately **repo-agnostic** so the same bytes exercise both
a synthetic unit-test corpus (sow-lint's own tests, root = the fixtures dir,
no `claude-md/CLAUDE.md` ancestor found) and the live org corpus (root = org
repo root): the RED target (`ruling/RULING-999999-does-not-exist-anywhere.md`)
never resolves in any corpus by construction; the PROSE target
(`operator directive 2026-08-04`) bypasses path resolution entirely
(`_OPERATOR_FORMS`, `core.py:1320`); the GREEN-resolve target names its own
sibling fixture (`commit-check-prose.md`) by filename — resolution is a plain
filesystem stem-match (`iter_sow_files`, `core.py:1104`, an `rglob("*.md")`),
so as long as the three fixtures are co-located wherever they are scanned,
the sibling reference holds regardless of which repo's corpus surrounds them.

**Isolation, so the trial never touches the shared main checkout.** Other
seats push to this repo's `main` mid-session (confirmed live: `a4ca8a2` →
`f0b6f37` landed between my own boot and this filing). Running throwaway
`git commit`s directly on the checked-out `main` risked colliding with that
concurrent work, so the trial ran in a **linked worktree**
(`git worktree add <scratch> -b ds-6-trial-throwaway HEAD`), which — verified
before use — shares the SAME installed hook (`git rev-parse --git-path
hooks/pre-commit` inside the worktree resolves to
`/Users/rodbot/code/sovereignagents/org/.git/hooks/pre-commit`, `diff`-checked
byte-identical to `tools/hooks/pre-commit`) via git's common `.git` dir. The
worktree and its throwaway branch were destroyed after
(`git worktree remove --force` + `git branch -D`); org `main` was never
checked out away from and never reset.

**RED — ghost target, staged alone:**
```
$ git add projects/governance-layer/sow/ds-6/commit-check-ghost.md
$ git commit -m "TRIAL RED …" -- projects/governance-layer/sow/ds-6/commit-check-ghost.md
-- sow-lint rejected: projects/governance-layer/sow/ds-6/commit-check-ghost.md
FAIL: projects/governance-layer/sow/ds-6/commit-check-ghost.md
COMMIT BLOCKED: staged SOW/ruling file(s) failed sow-lint (FAIL or CANNOT-GRADE). Fix and re-stage.
EXIT=1
```
Verified after: `git log --oneline -1` still `add02c7` (nothing landed);
`git reset HEAD -- <file>` + confirmed clean index (`git diff --cached
--name-only` empty). **Reverted clean, as `done_when` requires.**

**GREEN — resolving target, staged alone:**
```
$ git add projects/governance-layer/sow/ds-6/commit-check-resolve.md
$ git commit -m "TRIAL GREEN resolve …" -- projects/governance-layer/sow/ds-6/commit-check-resolve.md
[ds-6-trial-throwaway 15d15a6] TRIAL GREEN resolve throwaway commit, requested_by target resolves, must pass the ghost gate
 1 file changed, 21 insertions(+)
EXIT=0
```

**GREEN — prose target, staged alone:**
```
$ git add projects/governance-layer/sow/ds-6/commit-check-prose.md
$ git commit -m "TRIAL GREEN prose …" -- projects/governance-layer/sow/ds-6/commit-check-prose.md
[ds-6-trial-throwaway ced109c] TRIAL GREEN prose throwaway commit, requested_by is prose and unchecked, must pass the ghost gate
 1 file changed, 17 insertions(+)
EXIT=0
```

All three ran through the REAL `.git/hooks/pre-commit` on a real `git commit`
invocation — not `sow-lint --commit-check <file>` called directly (that was
also run, first, as a cheaper pre-check; Master's course-correction was
explicit that a proven exit code is not a trial commit, and is right — the
lint-time check already existed and already returned correct exit codes, and
RULING-204 exists because that was never sufficient).

## D. CONSTRAINTS FROM SOW-05 §C, RE-VERIFIED HERE

1. **Prose targets PASS** — demonstrated above (GREEN prose), and confirmed
   at the unit level (`test_prose_target_passes_commit_check_RULING_204_s3`).
2. **Landed ghosts stay WARN, never ERROR** — the hook only ever sees the
   STAGED set (`git diff --cached --name-only`); the 17 landed ghosts are
   never re-linted by this hook, by construction, and corpus-wide lint
   (`commit_mode=False`) still grades them WARN
   (`test_ghost_target_is_WARN_at_plain_lint_not_ERROR`).
3. **Idempotent** — `tools/hooks/install.sh` is a straight `cp` (overwrite),
   not an append; re-running it any number of times converges to the same
   bytes, no duplication possible by construction. Re-verified: `diff
   tools/hooks/pre-commit .git/hooks/pre-commit` → identical after the
   `add02c7` commit.
4. **Installed hook carries the change** — asserted in §B and re-confirmed
   inside the trial worktree in §C via `git rev-parse --git-path
   hooks/pre-commit` + `diff`.

## E. THE ONE-WORK-REPO TENSION, NAMED RATHER THAN HIDDEN

The charter (§3) states a hard rule: ONE `work_repo` per SOW; a deliverable
touching both the tool and the org corpus is two SOWs. This SOW's `work_repo`
is declared `same-as-sow_repo` (org) because the PRIMARY deliverable — the
hook wiring and its live-commit proof — lives here, but it also touches
sow-lint (`710adf5`, cited repo-qualified per §14). I did not split this into
two SOWs, on two grounds: (1) Master's direct mid-task instruction was that
fixture relocation "is part of item 1, not a follow-up" — read as directing
one closing record, not deferring; (2) the two halves are not independently
meaningful — the fixtures exist *for* the trial in §C, and the trial's
portability claim (§C, "repo-agnostic design") is only true *because* the
fixtures are the same committed bytes in both places. A second SOW citing
this one (or vice versa) would not have let either one alone satisfy
`done_when`. Flagged for Master rather than silently decided.

## F. NOT BUILT HERE, NAMED SO THE NEXT READER KNOWS

- **RULING-208 §8** (stream-index.md, the `binds`-resolution lint at the
  commit path, quoted globs) — still the slice after next.
- **Item 2, the staged-set cross-stream gate** (the c591b46 relay) — still
  unbuilt, still next after RULING-210.
- **RULING-210** (`ruling/RULING-210-genre-visibility.md`, landed `957b4da`,
  read to EOF) — landed mid-session, addressed to DS-6, **RECEIVED and
  sequenced above RULING-208 §8 per its own §6 SEQUENCE**: the summary-label
  fix, printing the discarded `genre-unknown` WARN, and the intake OPEN board
  row. Not started; this SOW closes RULING-204 item 1 first, per RULING-210's
  own instruction not to half-finish a gate.

## done_when — closed

- RED: a `git commit` staging a ruling whose `requested_by` names a
  nonexistent file is REJECTED by the installed `.git/hooks/pre-commit`,
  proven by a real trial commit, reverted clean. **Shown in §C.**
- GREEN (resolve) and GREEN (prose): both PASS through the same installed
  hook via real `git commit`. **Shown in §C.**

## Resume pointer

Next act: `zeo --locate ds-6` fresh (never from memory), then RULING-210's
three items, ONE small SOW, `n: 7`, `supersedes: 6`. Self-lint before filing.
