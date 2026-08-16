---
sow: ds-6
project: zero-employee
n: 26
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 25
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: Master, this archaeology session, live board bug found while auditing editorial-recon and chartered ad hoc for a fix (not from a filed ruling)
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_sow_repo: 9dfb265
last_head_work_repo: b71d9fc
ledger:
  - claim: latest-rev-of-n-tie-fix
    state: SHIPPED
    commit: zero-employee@b71d9fc631c39d4ef445af5d5286216f643e9042
    gate: "make verify (test target); zeo --board live diff for behavioral verification"
    check: "cd org && zeo --board (before fix, code stashed) vs zeo --board (after fix) diffed line by line across the full ~85 stream corpus: exactly one line changes, ducktyper editorial-recon 1 RULING-REQUESTED 2026-07-11 to ducktyper editorial-recon 1 FINDING 2026-08-16, matching EDITORIAL-RECON-SOW-01-findings-rev-z.md frontmatter rev z status FINDING updated 2026-08-16 exactly; zero-employee gate cd zero-employee && .venv/bin/python -m pytest tests/ -q -> 609 passed including 5 new regression tests in tests/test_board.py"
  - claim: latest-rev-of-n-tie-fix-format-and-lint-clean
    state: SHIPPED
    commit: zero-employee@b71d9fc631c39d4ef445af5d5286216f643e9042
    gate: "make verify (format-check + lint targets, scoped to the two changed files)"
    check: "cd zero-employee && .venv/bin/ruff format --check src/zero_employee/core.py tests/test_board.py -> 2 files already formatted; .venv/bin/ruff check src/zero_employee/core.py tests/test_board.py -> All checks passed"
---

# ds-6-SOW-26 — `latest_rev_of` silently mis-ranked chains that tie on `n`, fixed and shipped

## 0 — what this SOW records

Master found a live board bug while running chain archaeology this session: `zeo --board`
showed the `editorial-recon` stream at a stale `1 RULING-REQUESTED 2026-07-11` row when the
chain's true tail (`EDITORIAL-RECON-SOW-01-findings-rev-z.md`, `rev: z`, `status: FINDING`,
`updated: 2026-08-16`) is 27 files newer. Master chartered this stream to raise the bug and
fix it, not just report it. This SOW records the bug, the reproduction, the fix, the tests,
the gate results, and the cross-repo commit that shipped it.

## 1 — the bug, exact location

`zero-employee/src/zero_employee/core.py`, function `latest_rev_of`, at commit `052441b`
(tag `v0.1.7`, the tip before this fix), lines 2617-2631:

```python
def latest_rev_of(entries):
    # Binding 4 (CONSERVATIVE RENDER): ... [comment block, unchanged by this fix]
    numbered = [e for e in entries if isinstance(e.get("n"), int)]
    if not numbered:
        return None
    return max(numbered, key=lambda e: e["n"])
```

The existing comment (Binding 4) explains and defends the `if not numbered: return None`
guard — a chain with NO integer-`n` entries renders `UNKNOWN` rather than a confident wrong
row, proven necessary by a prior letter-rev incident (`DS5-SCRATCH-140`). That guard is
correct and untouched by this fix.

The bug is what happens AFTER that guard, when `numbered` is non-empty but multiple entries
share the same `n`. `max(numbered, key=lambda e: e["n"])` ties on `n` and Python's `max`
returns the FIRST maximal element it encounters in the input list's order. For a chain that
mints `n` once (e.g. every file `n: 1`) and encodes true revision order in `rev:` letters
instead (`a, b, c, ... z`), EVERY entry ties, so the "latest" returned is effectively
whichever entry the caller (`board_rows`, `core.py:3574`) happened to build first — which
depends on file-scan order, not true chain order.

## 2 — how `entries` is built (traced before designing the fix)

The only call site is `core.py:3574`, `top = latest_rev_of(streams[sid])`, inside
`board_rows()` (`core.py` around line 3550-3565 at the pre-fix tip). Each entry dict is
built per-file as:

```python
{
    "project": project_of(path) or "-",
    "n": fm.get("n"),
    "rev": fm.get("rev"),
    "status": str(fm.get("status", "") or ""),
    "lifecycle": str(fm.get("lifecycle", "") or "-"),
    "updated": str(fm.get("updated", "") or "?"),
    "file": p.name,
}
```

So every entry reliably carries `rev` (raw YAML value, may be `None`) and `updated` (a
string, `"?"` when absent) — but NOT reliably a real `created` field (not read at this call
site) and NOT a git-derived timestamp. `rev:` and `updated:` are the only two signals
actually available at the real call site, which shaped the fix: rank by `rev:` first (the
field this chain's own convention uses to encode true order), fall back to `updated:` (with
`created:` also honored for direct unit-test callers that pass it), and only then give up.

Surveyed the real corpus (`grep -rh '^rev:' --include='*.md' /Users/rodbot/code/zeroemployeeorg/org`)
before picking a tiebreak shape. Confirmed `rev:` is NOT one convention — both are live on
disk:
- pure letters, single AND multi-character past `z`: `a`(120x) `b`(54x) ... `z`, then
  `aa`, `ab`, `ac` (archaeology streams)
- pure integers, as YAML int or digit-string: `1`(36x) `2`(24x) ... up to `35`+
- unorderable free text that must NOT be guessed at: `charter`, `charter-7`, `pm1`,
  `archaeology-recon-1`, and one value with a trailing `# this revision` comment fragment

A tiebreak hardcoded to only the alphabet (as the task's own framing worried) would have
been wrong for the numeric-`rev:` chains; a tiebreak hardcoded to only integers would have
been wrong for `editorial-recon` itself. Both had to be handled generically, with a defined
"give up cleanly" path for the free-text case.

## 3 — the fix

Added two small helpers and a tiebreak stage, `core.py` (post-fix, `zero-employee@b71d9fc`):

- `_rev_rank(rev)`: returns `("int", N)` for an int or digit-string `rev`, `("alpha", N)`
  for a pure-letter `rev` ranked via base-26 (so `aa`, `ab`, `ac` order correctly past `z`,
  not just single letters), or `None` if `rev` is any other shape (missing, free text,
  compound id).
- `_orderable_date(entry)`: returns `entry["updated"]` or `entry["created"]`, whichever is
  present and matches an ISO `YYYY-MM-DD` prefix (rejects the `"?"` placeholder
  `board_rows` fills in for a missing `updated`, and rejects non-date free text), else
  `None`.
- `latest_rev_of` now: finds `max_n` among int-`n` entries (unchanged first guard); if more
  than one entry carries `max_n`, ranks the tied set by `_rev_rank` when EVERY tied entry
  has a mutually orderable rank of the SAME kind (all-int or all-alpha — never compares an
  alpha rank against an int rank as if they were on one scale); else ranks by
  `_orderable_date` when EVERY tied entry has one; else falls back to the PRIOR behavior
  (first-encountered wins) as the final, explicitly-documented last resort, rather than
  raising or guessing.

This mirrors Binding 4's own conservative-fail-closed spirit (defined in the surrounding
comment, kept verbatim) at the tie level rather than the whole-stream level: prefer a real
signal, degrade gracefully, never invent an ordering the data doesn't actually encode.

Diff stat: `src/zero_employee/core.py | 65 ++++++++++++++++++++++++++++++++++++++++++++++-`
(the function grew from 15 lines to the guard clause plus two helpers and the tiebreak
stage; the original Binding-4 comment block and its `if not numbered: return None` guard
are untouched).

## 4 — tests added

`zero-employee/tests/test_board.py`, five new tests (existing two `latest_rev_of` tests
`test_latest_rev_grandfathers_unnumbered_legacy` and
`test_latest_rev_unknown_only_when_nothing_orderable` untouched and still pass):

- `test_latest_rev_breaks_n_tie_by_letter_rev` — the exact editorial-recon shape (all
  `n: 1`, letter `rev:`), built with the TRUE latest entry deliberately FIRST in the input
  list so a first-wins fallback (the pre-fix behavior) would fail this test.
- `test_latest_rev_breaks_n_tie_by_multiletter_rev` — `z`, `aa`, `ab`, `ac` rank correctly
  past the single-letter alphabet.
- `test_latest_rev_breaks_n_tie_by_numeric_rev` — numeric `rev:` chains rank as numbers
  (`10` beats `9`, not `"10" < "9"` lexically).
- `test_latest_rev_falls_back_to_date_when_rev_unorderable` — free-text `rev:` (`charter`,
  `charter-7`, `pm1`) falls back to `updated:` date rather than guessing.
- `test_latest_rev_ties_truly_indistinguishable_keep_first` — nothing orderable at all
  preserves the prior file-scan-order behavior, not a crash or a new guess.

Pass output (`cd zero-employee && .venv/bin/python -m pytest tests/test_board.py -v -k latest_rev`):

```
tests/test_board.py::test_latest_rev_grandfathers_unnumbered_legacy PASSED
tests/test_board.py::test_latest_rev_unknown_only_when_nothing_orderable PASSED
tests/test_board.py::test_latest_rev_breaks_n_tie_by_letter_rev PASSED
tests/test_board.py::test_latest_rev_breaks_n_tie_by_multiletter_rev PASSED
tests/test_board.py::test_latest_rev_breaks_n_tie_by_numeric_rev PASSED
tests/test_board.py::test_latest_rev_falls_back_to_date_when_rev_unorderable PASSED
tests/test_board.py::test_latest_rev_ties_truly_indistinguishable_keep_first PASSED
7 passed in 0.14s
```

Full suite (`cd zero-employee && .venv/bin/python -m pytest tests/ -q`): `609 passed in 9.72s`.

## 5 — gate

This repo's mandated gate is `make verify` (format-check + lint + test; `Makefile` header:
"THE GATE (run before every commit)"). Scoped to the two files this fix touched:
`.venv/bin/ruff format --check src/zero_employee/core.py tests/test_board.py` →
`2 files already formatted`; `.venv/bin/ruff check src/zero_employee/core.py
tests/test_board.py` → `All checks passed!`. `make typecheck` skips (`mypy not found,
skipping typecheck` — mypy is not installed in this environment; pre-existing condition,
not caused by this fix).

**Repo-wide `make verify` is RED, but NOT from this fix** — confirmed by stashing this
fix and re-running `make verify` on the clean `052441b` tip: the SAME 5 files
(`intake_authoring.py`, `orient.py`, `scaffold.py`, `tests/test_intake_authoring.py`, and
one more) fail `ruff format --check` with the identical byte-for-byte diffs, none of which
this fix touches. Per this org's own circle-of-control doctrine ("warts outside your scope
are RECORDED in your findings, never fixed in your stream"), this is recorded here as a
FINDING for Master, not fixed in this SOW: **a pre-existing, unrelated `make verify` format
red exists on `zero-employee` main at `052441b`/now `b71d9fc`, in 4-5 files this stream
never touched.** Also noted, also NOT fixed here: `uv.lock` pins `zero-employee` at version
`0.1.5` while `pyproject.toml` (and the latest release tag) is `0.1.7` — a pre-existing
drift `uv sync`/`make verify` regenerates locally but that isn't part of this chartered fix,
so it was reverted (`git checkout -- uv.lock`) rather than committed alongside the bug fix.

## 6 — live verification

Baseline (`cd org && zeo --board | grep -i editorial-recon`, BEFORE, code stashed back to
`052441b`): `ducktyper editorial-recon 1 RULING-REQUESTED 2026-07-11`.

AFTER (fix restored, editable install takes effect with no reinstall step):
`ducktyper editorial-recon 1 FINDING 2026-08-16`.

Confirmed this matches `EDITORIAL-RECON-SOW-01-findings-rev-z.md` frontmatter exactly:
`rev: z`, `n: 1`, `status: FINDING`, `updated: 2026-08-16`.

Full-board diff (`diff board_before.txt board_after.txt`, ~85 stream rows both sides):

```
35c35
< ducktyper          editorial-recon             1  RULING-REQUESTED  2026-07-11
---
> ducktyper          editorial-recon             1  FINDING           2026-08-16
```

Exactly one line changed across the entire corpus. No other stream row was affected —
confirming the fix only changes behavior for genuinely-colliding `n` chains, and every
non-colliding chain (the other ~84) renders byte-identically to before.

## 7 — commit shipped

`zero-employee@b71d9fc631c39d4ef445af5d5286216f643e9042`, pushed directly to `origin/main`
(this repo's own history is direct-to-main, no PR merges — confirmed via
`git log --oneline -30 | grep -ci "merge pull"` → `0`, and `git branch -a` shows no
open-PR pattern). Commit message, flat prose, no parens/arrows/bangs:

`fix(core): break latest_rev_of ties on shared n by rev then date`

Base was `052441b` (tag `v0.1.7`); no version bump, no tag cut — left at `v0.1.7` per this
task's explicit scope limit; no evidence this repo auto-bumps on every merge (the last
three commits before `052441b` show version bumps land in their OWN dedicated `release(...)`
commits, not folded into feature commits).

## 8 — open items for Master, not resolved here

- The pre-existing `make verify` format-check red on `zero-employee` main (5 files,
  unrelated to this fix) — §5 above. A candidate follow-up for whichever stream owns
  `zero-employee` repo hygiene next.
- The `uv.lock` version-pin drift (`0.1.5` pinned vs `0.1.7` released) — §5 above.

Neither blocks this fix; both are recorded per circle-of-control, not actioned by this
stream.
