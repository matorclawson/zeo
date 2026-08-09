---
sow: ds-6
n: 7
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 6
issue_first: true
requested_by: ruling/RULING-210-genre-visibility.md
done_when: "zeo <unknown-genre-file> prints a genre-unknown WARN and a `skipped (genre not graded)` summary count where a hardcoded `skipped (no frontmatter)` label previously lied; zeo --triage renders an OPEN row for an OPEN intake/ file and no row for CHARTERED/DECLINED/SUPERSEDED; both proven by running the modified source against the real org corpus, before/after, not asserted from a diff"
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 48d3805
last_head_work_repo: f4f755e
ledger:
  - claim: ruling210-item1-summary-counter-split-by-named-cause
    state: SHIPPED
    commit: "sow-lint@f4f755e"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_ruling210_skip_causes.py -> 10 passed, including the conformance-rule test that a zero-valued cause prints NO skip clause at all, and the mixed-corpus test that every nonzero cause is named simultaneously"
  - claim: ruling210-item2-genre-unknown-warn-rendered
    state: SHIPPED
    commit: "sow-lint@f4f755e"
    check: "the ruling's own measurement, reproduced before/after: `zeo intake/2026-08-07-zeo-release.md | grep -c genre-unknown` against the INSTALLED zeo 0.33.0 -> 0 (matches RULING-210 s2's measured zero exactly); the same file against this checkout's modified source via `uv run python -c \"from sow_lint import cli; cli.main([...])\"` -> 1. --quiet added and tested to suppress the per-file block while the named count still prints (a stated flag, not a silent decision, per s6 item 2's instruction)"
  - claim: ruling210-item3-intake-open-board-row
    state: SHIPPED
    commit: "sow-lint@f4f755e"
    check: "`zeo --triage <org-root> | grep -ic intake` against installed zeo 0.33.0 -> 0 (matches RULING-210 s4's measured zero); against this checkout's modified source -> 1, rendering BOTH real OPEN intake files (2026-08-07-schema-and-classA-migration, 2026-08-07-unattended-sessions) and correctly excluding the CHARTERED 2026-08-07-zeo-release. Unit-proven in tests/test_ruling210_intake_row.py (9 tests: OPEN renders, CHARTERED/DECLINED/SUPERSEDED do not, no-intake-dir does not error, case-insensitive status, wrong genre ignored)"
  - claim: gate-green-full-depth
    state: SHIPPED
    commit: "sow-lint@f4f755e"
    check: "cd sow-lint && make verify -> 325 passed (306 pre-existing + 19 new across the two new test files), zero red"
---

# DS6-SOW-07 - RULING-210, genre visibility, three items shipped

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** SHIPPED

Execution model: **AGENT** (RULING-206). Resuming from SOW-06 (SHIPPED, RULING-204
item 1 closed) per `zeo --locate ds-6` at boot: `YOUR NEXT n: 7 supersedes: 6`.
`zeo --inbox ds-6` at boot showed 0 open / 0 answered-by-ruling / 0 resolved — the
spawn message itself carried the charter (RULING-210, `binds: [ds-6]`), and I read
the ruling in full off disk before touching code, per its own s0 conformance rule.

## A. WHAT THE RULING CHARTERED, READ FROM `ruling/RULING-210-genre-visibility.md`

Three items, s6, one SOW:
1. Split the hardcoded `n_skip` counter (`cli.py:797`) into named-cause buckets —
   wording mine, the binding part is the conformance rule: *a summary line names
   the cause of every count it prints, or prints no cause at all; a zero-valued
   cause prints nothing.*
2. Print the `genre-unknown` WARN `lint_file` already manufactures at
   `core.py:472-479` and the CLI was discarding — "this is the fix; item 1 is the
   symptom." A `--quiet` decision if too loud, stated not silent.
3. The intake OPEN board row: an `intake/` file with `status: OPEN` renders on
   `--triage`; `CHARTERED`/`DECLINED`/`SUPERSEDED` do not. A projection
   (RULING-208 s2), never evidence.

Hard fences named in s1/s7 and honored, verified by diff after the build (below):
the open-world genre default at `core.py:466-479` is untouched; `_SKIP_GENRES` at
`core.py:1270` is untouched; `intake` was never added to any closed genre list; no
corpus file is regraded; this is a reporting fix end to end.

## B. RECON BEFORE BUILD — the two sites, read before editing

`cli.py:746-799` (the lint-mode summary loop) and `core.py:428-496` (`lint_file`,
its four SKIP branches). Traced each SKIP branch back to what distinguishes it,
since the CLI's own `has_fm[path] = status != "SKIP"` boolean collapses all four
into one bucket before the tally loop ever runs:

| `lint_file` branch | returns | distinguishing signal available in the CLI |
|---|---|---|
| `fm is None` (core.py:434-435) | `SKIP`, `[]` | `fm_of[path] is None` |
| not schema-shaped (core.py:440-446) | `SKIP`, `[WARN preschema-block]` | finding code `preschema-block` |
| `genre in _SKIP_GENRES` (core.py:466-467) | `SKIP`, `[]` | fm is a dict, no distinguishing finding — the residual case |
| open-world unknown genre (core.py:468-480) | `SKIP`, `[WARN genre-unknown]` | finding code `genre-unknown` |

That table is the whole design: four SKIP causes, two of which already carry a
named `Finding.code` from `lint_file` itself (so I read the cause off the
instrument's own output, never re-derived it), and two that don't (distinguished
by whether `fm` parsed to a dict at all — the same `fm is None` check `lint_file`
makes at line 434, run once more in the CLI where the file's frontmatter was
already extracted for `files_fm`).

Also read: `board_rows()` (core.py:1882) filters on `"sow" in p.parts` (line
1888) — `intake/*.md` structurally cannot pass that filter, since `intake/` sits
at the repo root, not under any `<project>/sow/`. That is *why* item 3 needed a
new, separate, narrow function rather than a fix to `board_rows`' own contract —
extending `board_rows` to also mean "and intake files" would have widened a
stream-shaped function to cover a non-stream genre, the same shape of category
error RULING-210 s1 forbids at the genre-default layer. `intake_open_rows()` is a
dedicated one-directory walk instead.

## C. THE BUILD

**Item 1 + 2, `cli.py` (one region, `sow-lint@f4f755e`):** added `fm_of: dict`
alongside the existing `has_fm`/`status_of` (frontmatter was already being
extracted per-file at line 760; only the storage was missing). The tally loop's
SKIP branch now checks, in order: `genre-unknown` code present → `n_skip_genre`
and queue the findings for display; `preschema-block` code present →
`n_skip_preschema`, same; `fm_of.get(path) is None` → `n_skip_nofm`; else →
`n_skip_deliberate` (a dict-shaped `fm` with no distinguishing finding is exactly
the `_SKIP_GENRES` residual per the table above). The summary line builds a list
of `"{n} skipped ({cause})"` fragments, one per nonzero bucket, joined with
` · `, and omits the clause entirely when the list is empty — this is the literal
implementation of the conformance rule, not an approximation of it. A new
`--quiet` flag (parsed alongside the existing single-char flags, documented in
`_USAGE`) suppresses the per-file `SKIP (not graded — cause below): <path>` block
while leaving the named counts in the summary untouched, per s6 item 2's
instruction to make that a stated choice rather than silently keep discarding the
WARN.

**Item 3, `core.py` (`intake_open_rows`, `sow-lint@f4f755e`):** a new function,
independent of `board_rows`/`iter_sow_files`, that globs `<root>/intake/*.md`,
parses frontmatter, and keeps a row only when `genre` is `intake` (case-folded)
and `status` is `OPEN` (case-folded). Wired into `cli.py`'s `_triage()`: a new
`INTAKE` section prints before `NEEDS MASTER`, one line per open intake
(`project  intake-name  filed created`), a header that always prints (count 0 is
still a section, not a silent absence).

## D. THE PROOF — behavioural, before/after, against the real corpus

RULING-210 itself was found by measurement (`zeo intake/... | grep -c
genre-unknown` → 0), so the ledger's checks reproduce that exact shape rather
than trusting the diff:

**Item 2, `DS6-RULING210-PROOF-1`:**
```
$ zeo intake/2026-08-07-zeo-release.md | grep -c genre-unknown      # installed 0.33.0
0
$ uv run python -c "from sow_lint import cli; cli.main(['.../2026-08-07-zeo-release.md'])" | grep -c genre-unknown   # this checkout
1
```
The BEFORE number matches RULING-210 s2's own measured zero exactly — the same
defect, reproduced live, not assumed still present. The AFTER output carries the
real Finding message verbatim: `genre: intake has no grader — SKIPPED, not
graded as a SOW...`.

**Item 3, `DS6-RULING210-PROOF-2`:**
```
$ zeo --triage /Users/rodbot/code/sovereignagents/org | grep -ic intake   # installed 0.33.0
0
$ uv run python -c "from sow_lint import cli; cli.main(['--triage', org_root])" | grep -ic intake   # this checkout
1
```
The rendered `INTAKE` section lists both real OPEN files
(`2026-08-07-schema-and-classA-migration`, `2026-08-07-unattended-sessions`) and
correctly excludes `2026-08-07-zeo-release`, whose live `status:` is `CHARTERED`
(verified by reading the file, not assumed from its name) — a second-instance
exposure test the unit tests alone would not have forced, since a synthetic
fixture can't accidentally get the real corpus's status field wrong.

**Gate, `sow-lint@f4f755e`:** `make verify` → **325 passed** (306 pre-existing +
19 new: 10 in `tests/test_ruling210_skip_causes.py`, 9 in
`tests/test_ruling210_intake_row.py`), zero red.

**Fence verification (diff, not trust):** `git diff sow-lint@de1af34..f4f755e --
src/sow_lint/core.py` touches only lines 1874-1908 (the new
`intake_open_rows` function, inserted between `flat_dark_files` and
`entries_project`) — `core.py:466-479` (open-world default) and `core.py:1270`
(`_SKIP_GENRES`) are byte-identical before and after.

## E. WHAT WAS NOT DONE (in scope but deferred by design, or out of scope)

- **`--quiet` on `--board`/`--triage`:** not requested by s6, not built. The flag
  only affects lint-mode's per-file SKIP blocks.
- **`intake_open_rows` wired into `--board`:** the ruling names `--triage` only
  (s6 item 3, s4's measurement command is `--triage`); `--board` untouched.

## F. RULING-212 — READ, ACKNOWLEDGED, NO ACTION NEEDED IN THIS SLICE

Master's mid-task relay named RULING-212 (`ae4b221`) as forward-notice: the
schema-bump verb this stream would likely be handed next is NOT the blanket
`schema_rev: 17` stamp the intake originally asked for — that would falsify
provenance on 279 files and erase their correct `STALE-SCHEMA` WARN. I read the
ruling in full. **No blanket bump was ever built in this or any prior ds-6 SOW**
(confirmed: `git log --oneline -- src/sow_lint` on both `main` and this branch
shows no `--derive-schema-rev` or schema-stamping commit exists yet), so there is
nothing to un-land. The corrected verb (`--derive-schema-rev`, scoped to the 274
absent-`schema_rev` files, date-derived from `claude-md/CHANGELOG.md`'s Rev map,
skip-and-list on unparseable `created:`) is **not commissioned in this SOW** and
is not built here.

**Recorded per RULING-212 s5, not fixed (explicitly out of scope, Master's own
words: "record it in your SOW findings if you like; do NOT fix it in this
slice"):** `check_schema_rev`'s WARN text (`core.py:233-237`) promises "graded
against Rev {sr}'s rules, not failed" but RULING-212 measured that no code branch
in `core.py` actually grades strictness on `schema_rev`'s value — the
era-awareness CLAUDE.md s14 describes is unimplemented, and the WARN asserts a
behavior the code doesn't have. Same family as RULING-210 (a message that outruns
its ground), one layer over. This is a future ds-6 item, not this one — noted so
the next seat doesn't build against a promise this codebase doesn't keep.

## G. BRANCH — NOT MERGED, MASTER'S CALL

Landed on `sow-lint@ds-6/ruling-210-genre-visibility` (`f4f755e`, pushed to
`origin`), cut from `main` (`de1af34`). **I did not merge or push `main`** — per
CLAUDE.md's never-push-without-Master rule and the spawn message's explicit
scope. Master's merge ritual, when ready: fast-forward or `--no-ff` from
`de1af34`, `make verify` re-run post-merge as the certification-twice check.

## H. RESTAUFWAND — what is LEFT

- RULING-212's `--derive-schema-rev` verb: not chartered to this SOW, awaits its
  own commission per RULING-212 s9 ("Then the schema verb in s4's corrected
  shape").
- `check_schema_rev`'s unimplemented era-awareness (F above): recorded, unscoped,
  awaits a future ds-6 SOW or a ruling.
- The pre-existing `sow-lint@710adf5` (RULING-204 item 1's backfilled unit tests,
  `test_commit_check.py`) sits on `ds-6/commit-check-fixtures`, not an ancestor
  of `main` (`git merge-base --is-ancestor 710adf5 main` → false) — `main` is
  currently missing those 5 tests. Not this SOW's defect and not touched here
  (Chesterton's fence / circle-of-control); flagged for Master since it means the
  306-vs-311 test-count discrepancy SOW-06's ledger implied is still live on
  `main`.
- No `.gitignore` change is part of this commit: a pre-existing local
  modification (`.claude/settings.local.json` added) was present in the sow-lint
  worktree at boot, unrelated to RULING-210, and left untouched and unstaged.

`done_when` (frontmatter) is satisfied: both proofs ran and both flipped from the
ruling's own measured zero to a nonzero, behaviourally, against the real corpus,
not asserted from a diff.

restaufwand: none remaining on RULING-210 itself — all three items shipped,
proven, gated green. The items above are NEW, ruled-forward work (RULING-212),
not unfinished RULING-210 work.

DS6-SOW07-FINAL-1
