---
sow: sparring-ruling-citation-fix
project: zero-employee
n: 0
rev: 1
schema_rev: 17
seat: AGENT
incarnation: 141bfc8e
created: 2026-08-21
updated: 2026-08-21
supersedes: none
requested_by: "projects/zero-employee/sow/sparring-ruling-citation-trace/SPARRING-RULING-CITATION-TRACE-SOW-1-root-caused-not-fixed.md
  (the FINDING that root-caused this defect and named the exact fix
  shape in its §4, deliberately not landing the fix itself because a
  concurrent stream was mid-edit on core.py at the time)"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: fix/sparring-ruling-citation-shape
last_host: rodbot
last_head_sow_repo: 0128f12
last_head_work_repo: b873514
resolved_by: null
done_when: "N/A -- terminal state for this filing's own act (the fix is
  landed and tested); restaufwand below names the genuinely separate
  follow-on this filing found and did not fix"
restaufwand: 1
issue_first: true
ledger:
  - claim: check_resolved_by-ruling-branch-recognizes-SPARRING-RULING-SLUG-DATE-citations
    state: SHIPPED
    commit: "zero-employee@b873514"
    check: "Direct behavioral repro against the real org corpus, not a
      synthetic fixture alone. (1) uv run python3 -c \"from
      zero_employee.core import check_resolved_by; import pathlib;
      fm={'resolved_by': 'ruling:
      SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20'};
      print(check_resolved_by(fm, pathlib.Path('/Users/rodbot/code/zeroemployeeorg/org')))\"
      -> ('ruling', 'SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20', True,
      'ruling file present') -- flipped from ok=False pre-fix. (2)
      awaiting_ruling() row for cast-art-pipeline SOW-0 now carries
      resolved=('ruling', 'SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20'),
      was None pre-fix. (3) uv run zeo --triage
      /Users/rodbot/code/zeroemployeeorg/org (run via uv run from the
      zero-employee worktree so the LOCAL edited source is used, not
      the stale installed uv-tool wheel at ~/.local/bin/zeo v0.4.4 --
      the TOOL-RUNBOOK's own 'verify the artifact, not the source'
      warning, confirmed hit: the installed binary still showed 10 open
      pre- and post-fix until this was caught) -> NEEDS MASTER dropped
      from 10 open questions to 2. Spot-checked via awaiting_ruling()
      directly: covers-palette SOW-5/SOW-6, covers-palette-extraction-fix
      SOW-2, covers-palette-quackster-f1 SOW-1/2/3, and
      profrod-logo-normalize SOW-0 (the last carrying real trailing
      prose, '(including its own s8 amendment, landed same day)') all
      now carry a non-None resolved tuple. Full suite: uv run pytest ->
      885 passed, 0 regressions (17 in tests/test_resolvedby_paths.py,
      6 new for the SPARRING-RULING shape). make format required before
      commit (ruff format-check gate); re-ran tests green after."
    gate: "make verify equivalent: uv run pytest (full suite) + ruff
      format via the zero-employee pre-commit hook, which blocked the
      first commit attempt until make format was run -- not bypassed"
genre: sow
---

# SPARRING-RULING-CITATION-FIX SOW-0 — 8 of 10 chains closed, 2 need a different fix

## 0 — orientation and the dark-stream gap this filing closes

This stream was chartered (dispatch text, not a filed SOW) to land the fix
`SPARRING-RULING-CITATION-TRACE-SOW-1` root-caused but deliberately did not
make. `zeo --locate sparring-ruling-citation-fix` reported **NO CHAIN DIR**
before this filing — a chartered stream with no SOW is dark to every inbox
(CLAUDE.md's own warning, matched exactly). This is the genesis filing that
makes the stream visible. `zeo --inbox` on the same unfiled id returns the
same "no chain dir" — there was nothing to check in, correctly, since the
stream had never asked a question of its own.

## 1 — the defect, reproduced independently before touching code

`check_resolved_by()` (`zero-employee/src/zero_employee/core.py`, def at
line 5010, `if kind == "ruling":` branch). The line

```python
m = re.match(r"^(?:RULING-)?(\d+)\s*(.*)$", target)
```

requires a leading digit after an optional literal `RULING-` prefix. A
`SPARRING-RULING-<SLUG>-<DATE>` target (e.g.
`SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20`) starts with `SPARRING-`, not
`RULING-` and not a digit, so the whole match fails at position 0 and the
function returns `ok=False, "resolved_by ruling target has no leading
number"` even when the cited ruling genuinely exists on disk. 10 such rulings
exist in this corpus today (`find . -iname "SPARRING-RULING-*"`).

Reproduced live, pre-fix, exactly as the charter's ledger `check` specified:
`check_resolved_by({'resolved_by': 'ruling:
SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20'}, root)` →
`('ruling', 'SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20', False, 'resolved_by
ruling target has no leading number')` against the real org corpus, and
`zeo --triage .` listed `OPEN cast-art-pipeline SOW-0 asked 2026-08-20` live.
Confirmed the blocking condition (a concurrent stream mid-edit on `core.py`)
had cleared: `zero-employee` main was at `2f09c88` (one commit past the
charter's cited `4fa172a`), working tree clean, no collision risk.

## 2 — the fix, per §4's exact shape

Branch: `fix/sparring-ruling-citation-shape`. Commit `zero-employee@b873514`.

Added a `SPARRING-RULING-*` branch inside `check_resolved_by`'s `ruling` kind,
**before** the numeric regex, reusing the exact same `homes` list
(`root/ruling`, `root.glob("projects/*/ruling")`, `root.glob("*/ruling")`)
the numeric branch already builds. Key difference from the numeric branch,
found by reading the actual on-disk filenames first (all 10
`SPARRING-RULING-*.md` files, `find . -iname "SPARRING-RULING-*"`): the
numeric branch's `stem` is a PREFIX of a longer filename (`RULING-046-*.md`,
hence `stem + "-*.md"` glob), but a `SPARRING-RULING-<SLUG>-<DATE>` citation
names the file's ENTIRE stem — the date is baked into the slug, not a
separate suffix — so the glob is `stem + ".md"`, exact match, not a wildcard
suffix. Getting this wrong (reusing the numeric branch's `-*.md` glob
verbatim) would have silently matched nothing for any real target and looked
like a fix while doing nothing; caught by testing against the real corpus
before writing the regression tests, not after.

Trailing-prose handling was added deliberately, not as an afterthought: one
of the 8 live citations
(`profrod-logo-normalize`'s `resolved_by:` field) genuinely carries trailing
prose — `SPARRING-RULING-PROFROD-LOGO-2026-08-20 (including its own s8
amendment, landed same day)` — the exact same shape that made `RULING-272
(backfilled...)` a bug once before on the numeric branch. The new branch
splits the stem from a trailing `(...)` parenthetical with
`re.match(r"^(SPARRING-RULING-.+?)(\s*\(.*\))?$", target, re.I)` (non-greedy
on the stem so the parenthetical, if present, is captured separately) and
reports `"ruling file present (trailing text after the stem ignored:
...)"`, mirroring the numeric branch's own message shape.

**Failure-shape distinguishability preserved**, checked directly against
three cases: a target naming no ruling shape at all still reads `"resolved_by
ruling target has no leading number"`; a `SPARRING-RULING-*`-shaped target
whose stem is not on disk reads `"no such ruling on disk"`; a numeric target
not on disk reads the same `"no such ruling on disk"` unchanged. The
`(kind, target, ok, detail)` return contract is unchanged in shape.

**Not touched, per §4 explicit scope**: `_resolved_by_cites`, `_chain_cites`,
`check_ruling_receipts`. Confirmed via `git diff --stat` that only
`src/zero_employee/core.py` and `tests/test_resolvedby_paths.py` changed.

## 3 — behavioral proof against the real corpus, not just a diff

**Before** (installed `zeo` binary at `~/.local/bin/zeo`, v0.4.4, and
confirmed identical when re-run pre-fix via `uv run zeo --triage .` from
`zero-employee` on the pre-fix commit): `NEEDS MASTER — 10 open questions` —
`cast-art-pipeline SOW-0`, `covers-palette SOW-5`, `covers-palette SOW-6`,
`covers-palette-extraction-fix SOW-2`, `covers-palette-f1-prime-eyes-prep
SOW-1`, `covers-palette-f1-prime-eyes-prep SOW-2`, `covers-palette-quackster-f1
SOW-1/2/3`, `profrod-logo-normalize SOW-0`.

**A live measurement trap, caught and corrected before trusting a false
negative**: running `uv run zeo --triage .` from inside the `org` repo
resolves `zeo` to the globally-installed uv-tool wheel (`which zeo` →
`/Users/rodbot/.local/bin/zeo`, a CACHED ARTIFACT, per TOOL-RUNBOOK's own "the
two things that bite" — uv caches the wheel by version and a rebuild without
a version bump reinstalls the stale one). My first post-fix run showed the
same 10 open questions, unchanged — not because the fix failed, but because I
was reading the installed binary's stale behavior, not my edited source. The
correct invocation, confirmed via `uv run python3 -c "import
zero_employee.core as c; print(c.__file__)"` resolving to the local
`src/zero_employee/core.py`, is `uv run zeo --triage
/Users/rodbot/code/zeroemployeeorg/org` run **from inside the
`zero-employee` worktree** (so `uv run` picks up the local editable source,
not the PATH-installed wheel).

**After** (correct invocation): `NEEDS MASTER — 2 open questions` —
`covers-palette-f1-prime-eyes-prep SOW-1`, `covers-palette-f1-prime-eyes-prep
SOW-2`. **8 of the 10 named chains closed.**

Spot-checked directly via `awaiting_ruling()` (stronger than the triage CLI
alone — reads the `resolved` field per row): `cast-art-pipeline`,
`covers-palette` SOW-5/SOW-6, `covers-palette-extraction-fix SOW-2`,
`covers-palette-quackster-f1 SOW-1/2/3`, `profrod-logo-normalize SOW-0` all
now carry a populated `resolved: ('ruling', '<target>')` tuple, each matching
the real `SPARRING-RULING-*` file on disk it cites. `covers-palette
SOW-5`/`SOW-6` in particular is the pair `TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1`
§4 had already flagged as the pre-existing gap this fix closes — direct
continuity with that SOW's own named evidence.

## 4 — the 2 that did NOT close, and why (§5's warning taken seriously)

`covers-palette-f1-prime-eyes-prep SOW-1`/`SOW-2` remain OPEN, unaffected by
this fix in either direction (confirmed OPEN before, still OPEN after —
not a regression, a pre-existing separate gap). Read the chain directly
(`projects/ducktyper/sow/covers-palette-f1-prime-eyes-prep/`): this chain
carries **no `SPARRING-RULING-*` citation anywhere** —
`resolved_by: null` on every rev (SOW-1 through SOW-5). It closes instead via
`status: CLOSEOUT` at SOW-5, whose own `requested_by:` states plainly this is
"operator-eyes-review filings, not ruling-requests" and that SOW-1/SOW-2 were
review-prep steps answered in substance by this same chain's own SOW-3
(operator verdict) and SOW-4. Whatever keeps SOW-5's CLOSEOUT from closing
SOW-1/SOW-2 in `awaiting_ruling()`'s triage view is a **structurally
different mechanism** — a CLOSEOUT-vs-chain-walk interaction, not a
`check_resolved_by` ruling-citation-shape gap — and is explicitly OUT OF
SCOPE for this fix per the charter's §4 scope discipline. Naming this
plainly rather than claiming a false "all 10 closed," per the charter's and
the FINDING's own §5 instruction not to assume one root cause covers every
item.

## 5 — tests and full suite

6 new tests added to `tests/test_resolvedby_paths.py` (alongside the existing
11): a bare `SPARRING-RULING-*` slug+date resolves; the org-scope-root case;
the real trailing-prose case (mirroring `profrod-logo-normalize`'s actual
citation); a genuinely-absent `SPARRING-RULING-*` target still fails closed
with the distinguishable `"no such ruling on disk"` detail (not the
unrecognized-shape detail); and a check that numeric targets are unaffected
by the new branch. `uv run pytest tests/test_resolvedby_paths.py` → 17
passed. Full suite `uv run pytest` → **885 passed, 0 regressions.**

`make format` was required before the commit landed — the zero-employee
pre-commit gate blocked the first attempt on a ruff format-check failure (one
line too long in the new tests). Fixed via `make format`, re-ran the full
`test_resolvedby_paths.py` suite green after reformatting, then committed —
the hook was not bypassed (`--no-verify` was never used).

## 6 — what I did NOT do, per hard constraints

No trunk push, no merge. All work is on `fix/sparring-ruling-citation-shape`
in the `zero-employee` worktree, one commit ahead of `main` at `b873514`
(`main` still at `2f09c88`). No SOW `status:`/`resolved_by:` field was
hand-edited anywhere to work around the verifier — the fix is entirely in
`check_resolved_by`, per the FINDING's own §5 instruction. No scope beyond
§4's named branch was touched.

## 7 — resume pointer

The 2 remaining OPEN items (`covers-palette-f1-prime-eyes-prep SOW-1`/`SOW-2`)
need a **separate** trace: why does a chain-tip `status: CLOSEOUT` not close
earlier `RULING-REQUESTED` siblings the way a valid `resolved_by:` citation
does in `awaiting_ruling()`'s sibling-chain-walk? That is a genuinely
different question from this SOW's charter and is left named, not fixed,
here (`restaufwand: 1`). This branch (`fix/sparring-ruling-citation-shape`,
`zero-employee@b873514`) is ready for Master to review and merge; this SOW
does not merge it.

**Channel audit**: all decisions this session are filed in this SOW; no
ruling-request was raised (none was needed — the charter's blocking condition
was independently re-verified clear, per its own instruction, before
proceeding). No chat-only decision exists outside this record.
