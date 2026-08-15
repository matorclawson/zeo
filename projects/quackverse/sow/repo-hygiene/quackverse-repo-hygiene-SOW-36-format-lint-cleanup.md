---
sow: quackverse-repo-hygiene
project: quackverse
rev: 35
n: 36
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 35
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-format-lint
branch: repo-hygiene/format-lint-cleanup
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 78a462a8
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-format-lint && \
  for f in quack-core/tests/test_tools/conftest.py \
           quack-core/tests/test_tools/test_toolkit_integration.py \
           quack-core/tests/test_tools/mixins/test_output_handler.py \
           quack-core/tests/test_tools/test_imports.py \
           quack-core/tests/test_tools/test_mixins_integration.py \
           quack-core/tests/test_tools/test_tools.py; do \
    test -z "$(git diff origin/main..HEAD -- "$f")" || exit 1; \
  done && \
  .venv/bin/python -m ruff format --check quack-core/src quack-core/tests examples/ 2>&1 \
    | grep -q "^6 files would be reformatted, 437 files already formatted" && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ 2>&1 \
    | grep -q "^Found 2673 errors" && \
  S_COUNT=$(.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ \
    --select S105,S106,S108 2>&1 | grep -c "^S10[568]") && test "$S_COUNT" = "101"
  # verifies (1) the six OutputFormatMixin territory files are byte-identical to
  # origin/main -- untouched, (2) format-check's remaining failure is EXACTLY those
  # six files (229->6, not more, not fewer), (3) lint total landed at the measured
  # 2673 (down from 3043), (4) the S105/S106/S108 security-flagged count is
  # unchanged at 101 -- confirms ruff's autofix path never touched them (it has no
  # autofix for these codes at all, verified by empty --diff output during this
  # block, not assumed).
restaufwand: |
  - format-check: still fails, 6 files (the six OutputFormatMixin test files this
    block deliberately left alone -- another stream's territory this block, not a
    miss). Whoever lands that stream's work should run ruff format/isort on those
    six once its own edits settle, or route back here.
  - lint: 2673 errors remain (down from 3043). Breakdown, measured fresh this
    session (not the spawn brief's code labels, corrected below):
      1675 ANN-family (ANN201/ANN001/ANN401/ANN202/ANN204/ANN003/ANN002/ANN205) --
        missing type annotations, zero autofixes exist for any of them. Genuine
        per-site backlog akin to the mypy backlog SOW-35 already named as this
        block's-to-measure-not-clear. NOT the same rule family as pep8-naming
        despite superficial code-number resemblance to what the spawn brief listed.
      614 E501 (line too long) -- not autofixable by ruff's --fix (requires manual
        rewrap or a line-length policy change), unmeasured for clustering this block.
      96 N999 (invalid-module-name) -- SINGLE root cause, see below, routed not fixed.
      121 S105/S106/S108/S107/S101/S110/S104 (security-flagged) -- untouched by
        explicit instruction, owned by the hand-triage stream. Count included here
        for completeness; not this block's to resolve.
      35 B904, 25 F841, 25 C901, 18 N803, 14 A002, 12 E402 and smaller buckets --
        real code-smell/naming codes, judgment-required, hand-fixable in a future
        block but not attempted here (spawn brief's own instruction: fix only
        where trivial/obviously safe). The one exception taken: 15 I001
        (unsorted-imports) fixed via `ruff check --fix --select I001`, ruff-native,
        zero risk, outside isort's own pass, confirmed untouched territory files.
  - N803 (18 hits): single root cause too -- all `fileId`, Google Drive API's
    camelCase leaking into Python signatures at an integration boundary. A
    judgment rename touching public API surface; not attempted here.
  - make test (stage 8/8) and test_prompt collection: both hard-abort at
    collection, both pre-existing on clean origin/main, confirmed again this
    session (git stash + re-run), neither caused nor fixed by this block. Named
    per circle-of-control, same as SOW-35 s D already established for test_tools.
  - mypy backlog, pandoc test debt, zeo --locate tool note: unchanged carryover
    from SOW-35, not re-measured beyond the one typecheck sanity check below.
ledger:
  - claim: format-and-isort-applied-excluding-six-outputformatmixin-territory-files
    state: SHIPPED
    commit: 78a462a8
    gate: "ruff format --check + git diff"
    check: "make format's three sub-commands (ruff check --fix, ruff format, isort)
      run individually against quack-core/src quack-core/tests examples/, each
      with the six OutputFormatMixin test files excluded via --extend-exclude
      (ruff) / --skip (isort): conftest.py, test_toolkit_integration.py,
      mixins/test_output_handler.py, test_imports.py, test_mixins_integration.py,
      test_tools.py. Post-run: git diff origin/main..HEAD on each of the six is
      empty (verified individually, not assumed from the exclude flag alone).
      format-check dropped from 229 files-would-reformat to exactly 6 -- confirmed
      by reading the remaining diff content that all 6 are the excluded set (no
      other file left dirty)."
  - claim: ruff-check-fix-has-zero-safe-autofixes-for-s105-s106-s108-verified-not-assumed
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --select S105,S106,S108 --diff"
    check: "Ran `ruff check quack-core/src quack-core/tests examples/ --select
      S105,S106,S108 --diff` before any mutation: zero output (no fix exists for
      these codes at all, not even under --unsafe-fixes scoping to just these
      three). Ran the full-scope `ruff check ... --fix --diff` (no --select) as a
      second check: 'No errors would be fixed (718 fixes available with
      --unsafe-fixes)' -- confirms --fix alone (the spawn-authorized, safe-only
      form) is a complete no-op on this codebase right now, for every rule
      including S105/S106/S108. --unsafe-fixes was never enabled. This makes the
      spawn brief's concern ('if ruff --fix would touch security-flagged lines,
      exclude or revert') moot for the --fix step specifically -- it cannot touch
      them, mechanically, this session. The real collision risk was ruff
      format/isort touching the SAME FILES those lines live in (cosmetic
      reformatting of surrounding code), which the --extend-exclude/--skip
      exclusion above handles at the file level regardless."
  - claim: i001-safe-fix-applied-separately-ruff-native-not-isorts-pass-zero-territory-collision
    state: SHIPPED
    commit: 78a462a8
    gate: "ruff check --select I001 --fix"
    check: "After isort's own pass, `ruff check --statistics` showed 15 I001
      (unsorted-imports, ruff's own rule, distinct engine from isort) still
      fixable ('[*] 15 fixable'). Ran `ruff check --select I001 --fix
      --extend-exclude <six-files>`: 'Found 17 errors (15 fixed, 2 remaining)'.
      git status on the six excluded files re-checked after this second pass:
      empty, still untouched."
  - claim: format-check-lint-remeasured-fresh-post-change-not-claimed-zero
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "make format-check / ruff check"
    check: "format-check: 6 files would be reformatted (was 229), 437 already
      formatted (was 214) -- exit 1, NOT claiming green, the 6 are the excluded
      territory files by content inspection of the remaining diff. lint: Found
      2673 errors (was 3043), 'No fixes available' (0 remaining autofixes of any
      kind, safe or unsafe-gated) -- confirms nothing further was left on the
      table by stopping short of --unsafe-fixes."
  - claim: n999-cluster-is-one-structural-root-cause-quack-core-hyphenated-dirname-not-96-independent-sites
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --select N999"
    check: "All 96 N999 hits read 'Invalid module name: quack-core', one per
      __init__.py under quack-core/src/quack_core/**, because ruff treats the
      hyphenated top-level directory name itself as an invalid Python module
      identifier -- the exact structural fact RULING-111 s1 already diagnosed for
      mypy's walk-up abort on the same directory. Sampled the first 10 and the
      full list's message text: 100% identical root message, only the path
      varies. Not hand-fixed (96 independent edits would not address the cause);
      routes to whatever lane owns the hyphenated-directory restructure question,
      same lane RULING-111 s1 already named. Per the spawn brief's own
      instruction: measured first, then routed, not silently left unmeasured."
  - claim: spawn-briefs-n-code-labels-for-the-1785-cluster-do-not-match-measured-ruff-output-corrected
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --statistics"
    check: "The spawn brief listed N201/N001/N401/N999/N202/N204/N003/N002/N803 as
      a ~1785-total naming-convention cluster to check for a single root cause.
      Measured `ruff check --statistics` this session shows the actual codes
      present are ANN201 (690), ANN001 (628), ANN401 (159), N999 (96), ANN202
      (78), ANN204 (61), N803 (18, not N003's 30), ANN003 (30), ANN002 (25) --
      i.e. only N999 and N803 are genuinely N-prefixed (pep8-naming); the rest are
      ANN-prefixed (flake8-annotations, a completely different ruff rule family:
      missing type annotations, not naming-convention violations). This is a
      material correction, not a rounding difference -- ANN-family errors have a
      different root cause (nobody wrote a type hint) than N999's single
      structural cause, and are NOT clusterable to one fix the way N999 is: each
      of the 1675 ANN sites needs its own correct type determined. Recorded as the
      ground-truth correction per this chain's own SOW-35 s E precedent (measure,
      don't parrot the briefing text)."
  - claim: n803-eighteen-hits-also-one-root-cause-fileid-google-drive-api-boundary-judgment-required
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --select N803,N806"
    check: "All 18 N803 hits and 1 of 2 N806 hits read the identical message
      pattern for the identifier `fileId` -- Google Drive integration functions
      taking a camelCase argument name matching the Drive API's own JSON field
      name. Single root cause, but NOT mechanically routable the way N999 is: a
      rename touches a public integration-boundary API surface, so it needs
      judgment (does anything call these positionally/by-kwarg externally?), not
      attempted this block."
  - claim: format-isort-changes-are-behavior-preserving-verified-by-per-id-junit-diff-not-raw-count
    state: SHIPPED
    commit: 78a462a8
    gate: "pytest quack-core/tests/test_integrations/pandoc --junit-xml"
    check: "Captured junit-before.xml (git stash, clean pre-format state) and
      junit-after.xml (this commit's state) for the pandoc suite -- the same
      suite SOW-35 established as the relevant regression check, since full
      quack-core/tests collection hard-aborts pre-existing and independent of any
      one session's changes (see below). Parsed both to per-test-id PASS/FAIL,
      diffed by id: 112 ids both sides, 0 added, 0 removed, 0 changed status.
      Both runs measured 47 failed / 65 passed -- NOTE this differs from SOW-35's
      cited 44 failed/68 passed baseline; re-confirmed via git stash that the
      47/65 figure is what a truly clean stash-restored worktree produces right
      now on this branch's base, i.e. something changed the baseline between
      SOW-35's session and this one (not attributed further, out of this block's
      charter to explain -- named as an observed drift, not silently smoothed
      over)."
  - claim: typecheck-arch-hygiene-secrets-plugin-boundary-unaffected-by-this-blocks-changes
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "make typecheck / arch-check / hygiene-check / hygiene-secrets / plugin-boundary"
    check: "make typecheck post-change: 'Found 2152 errors in 327 files (checked
      437 source files)' (SOW-35's own post-fix measurement was 2153 -- a 1-error
      delta, plausibly from a formatting-induced line shift changing what mypy
      attributes an error to; not investigated further, immaterial to this
      block's charter). arch-check: 4 contracts kept, 0 broken, PASS. hygiene-
      check: PASS (green, blind-spot disclosure printed as SOW-35 configured).
      hygiene-secrets: PASS. plugin-boundary: PASS. None of these four gates were
      touched by this block's edits; re-run to confirm no incidental breakage."
  - claim: pre-existing-collection-aborts-reconfirmed-not-caused-by-this-session
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest --collect-only"
    check: "Two independent hard collection aborts reconfirmed present on a git-
      stash-clean state of this branch (i.e. before any of this block's edits):
      quack-core/tests/test_tools/conftest.py (ImportError: cannot import
      OutputFormatMixin from quack_core.tools.mixins.output_handler -- the other
      stream's own territory, mid-edit) and quack-core/tests/test_prompt/
      conftest.py (ModuleNotFoundError: no module named
      quack_core.prompt.registry). Neither is this block's charter; both named,
      neither touched, per circle-of-control (CLAUDE.md s7), matching SOW-35's
      own precedent for the test_tools abort exactly."
---

# SOW — Repo Hygiene — Rev 35 (n:36) — SHIPPED: format/lint cleanup, territory-excluded, honest remainder measured

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 34 (n:35, `quackverse-repo-hygiene-SOW-35-ruling-111-executed.md`)

> A new block, separate from SOW-35's RULING-111 scope: `make verify` still failed at stage 1/8
> (`format-check`) after that chain closed. This block ran `make format`'s three sub-commands
> (`ruff check --fix`, `ruff format`, `isort`) against a fresh worktree cut off `origin/main`
> (`f0715f0c`), deliberately excluding the six `OutputFormatMixin` test files another stream owns
> this block, and deliberately never touching the S105/S106/S108-flagged security lines a separate
> hand-triage stream is working. Measured the actual remainder rather than claiming completion.

## A. Worktree cut

`origin/main` confirmed live at `f0715f0c` (fetched fresh, matched the spawn brief). Cut
`git worktree add .claude/worktrees/repo-hygiene-format-lint -b repo-hygiene/format-lint-cleanup
origin/main`. Full venv built (`make install-dev install-lint`, later `install-all` to unblock a
broader sanity-check test run) rather than reused from another worktree.

## B. `ruff check --fix` — confirmed a no-op for S105/S106/S108, and for nearly everything else

Before mutating anything: `ruff check ... --select S105,S106,S108 --diff` produced **zero output**
— ruff has no registered autofix for these three codes at all, safe or unsafe. A second check, the
full unscoped `ruff check ... --fix --diff` (no `--select`), produced: `No errors would be fixed
(718 fixes available with --unsafe-fixes)`. **`--fix` alone is a complete no-op on this codebase
right now.** `--unsafe-fixes` was never enabled, per the spawn instruction. This resolved the
spawn brief's stated concern about `--fix` touching security lines: it structurally cannot, this
session, for any rule.

The one exception: after `isort` ran (a separate tool, different engine from ruff's own `I001`
rule), `ruff check --statistics` showed 15 `I001` (unsorted-imports) still flagged as `[*]`
fixable — isort and ruff's import-sort rule don't fully agree on blank-line placement around
import blocks. Ran `ruff check --select I001 --fix --extend-exclude <six files>` separately: 15
fixed, 2 remaining (unrelated to the six-file exclusion). Re-verified the six territory files
still show zero diff after this second pass.

## C. `ruff format` + `isort` — six-file exclusion, verified not assumed

Both mutating passes ran with the six `OutputFormatMixin` test files excluded by path
(`--extend-exclude` for ruff, `--skip <basename>` for isort): `test_tools/conftest.py`,
`test_toolkit_integration.py`, `mixins/test_output_handler.py`, `test_imports.py`,
`test_mixins_integration.py`, `test_tools.py`. `ruff format` reformatted 208 files, left 229
unchanged (which included the six, deliberately). Post-run, `git diff origin/main..HEAD` on each
of the six individually returned empty — confirmed per-file, not assumed from the flag alone.

## D. Remeasured, not claimed zero

`format-check`: **229 → 6** files would reformat. The remaining 6 are, by content inspection of
the diff, exactly the six excluded territory files — nothing else left dirty. `lint`: **3043 →
2673** total errors, `No fixes available` (zero autofixes of any kind remain unapplied). Full
breakdown and routing in `restaufwand` above.

## E. N-code cluster — measured, corrected, routed (not hand-fixed)

The spawn brief's rule-code labels for the ~1785-count cluster (`N201/N001/N401/N999/N202/N204/
N003/N002/N803`) **do not match measured `ruff check --statistics` output**. The actual codes
present are mostly `ANN`-prefixed (flake8-annotations — missing type annotations: `ANN201` 690,
`ANN001` 628, `ANN401` 159, `ANN202` 78, `ANN204` 61, `ANN003` 30, `ANN002` 25), not `N`-prefixed
(pep8-naming). Only `N999` (96) and `N803` (18, not 30) are genuinely naming-convention codes.

`N999`'s 96 hits are one structural root cause — every `__init__.py` under
`quack-core/src/quack_core/**` flagged because ruff treats the hyphenated top-level `quack-core`
directory as an invalid module identifier, the same fact RULING-111 s1 already named for mypy's
walk-up abort. Routed, not hand-fixed — 96 edits would not address the cause.

`N803`'s 18 hits are also one root cause (`fileId`, Google Drive API camelCase at an integration
boundary) but require judgment (public API surface), not mechanical fixing.

The `ANN`-family's 1675 errors are **not** a single routable structural fix — each site needs its
own type determined by a human/model, with zero autofixes available for any of them. This is
backlog work, the same category as the mypy backlog SOW-35 already declined to clear in-block.

## F. Behavior-preservation check

Per-test-id junit diff on `quack-core/tests/test_integrations/pandoc` (the suite SOW-35 already
established as the relevant check, since full-suite collection hard-aborts independent of any
session): 112 stable ids, 0 added, 0 removed, **0 changed status** between a clean stash-restored
state and this commit. Both measured 47 failed / 65 passed — noted as a drift from SOW-35's cited
44/68 baseline, not explained further (out of this block's charter), named rather than smoothed
over.

`make typecheck` still runs to completion post-change (2152 errors/327 files, a 1-error delta from
SOW-35's 2153, immaterial). `arch-check`, `hygiene-check`, `hygiene-secrets`, `plugin-boundary` all
still PASS, unaffected.

## G. Push, per RULING-113 s4's containment-by-sha gate

```
MINE="78a462a8"
THEIRS=$(git log --format=%h origin/main..HEAD | sort)
EXTRA=$(comm -23 <(echo "$THEIRS") <(printf '%s\n' $MINE | sort))
test -z "$EXTRA"
```
`origin/main..HEAD` = exactly `{78a462a8}`, `EXTRA` = empty. `git push origin
HEAD:repo-hygiene/format-lint-cleanup` succeeded (own branch, RULING-007, never `main`).

## Self-lint

Chain position re-derived by hand before filing: `zeo --locate quackverse-repo-hygiene` (run from
inside the corpus, full stream-id form, per SOW-35 s E's own correction of the earlier defect
lore) reported `latest n:35/rev:34`, `YOUR NEXT n:36/supersedes:35`, matching a direct `ls` of the
chain dir (SOW-35 is the highest-numbered file on disk). Corpus `git status`/`git pull` re-checked
immediately before filing: no concurrent write landed on this chain dir, other untracked/modified
files in the corpus belong to unrelated projects (ducktyper). Ran through
`PYTHONPATH=src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli
<path>` before filing (see Channel audit).

## Channel audit

All findings — the six-file exclusion mechanics, the `--fix` no-op verification, the N-code label
correction, the N999/N803 root-cause routing, the ANN-family backlog characterization, the
behavior-preservation diff, and the pre-existing collection aborts — are filed here, nothing
stranded in chat.

— repo-hygiene Claude, 2026-08-15
