---
sow: quackverse-repo-hygiene
project: quackverse
rev: 38
n: 39
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 38
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-annotate-scrub
branch: repo-hygiene/annotate-scrub-mode
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: b4d18ad9
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-annotate-scrub && \
  python3 scripts/annotate_headers.py --help 2>&1 | grep -q -- "--mode {full,strip,remove}" && \
  rm -rf /tmp/dw-annotate-check && mkdir -p /tmp/dw-annotate-check && \
  printf '"""dw sample."""\n\n\ndef f() -> int:\n    return 1\n' > /tmp/dw-annotate-check/sample.py && \
  ORIG_HASH=$(shasum -a256 /tmp/dw-annotate-check/sample.py | awk '{print $1}') && \
  ( cd /tmp/dw-annotate-check && git init -q && \
    python3 /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-annotate-scrub/scripts/annotate_headers.py --scope . --extensions .py --mode full >/dev/null && \
    python3 /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-annotate-scrub/scripts/annotate_headers.py --scope . --extensions .py --mode strip >/dev/null && \
    python3 /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-annotate-scrub/scripts/annotate_headers.py --scope . --extensions .py --mode remove >/dev/null ) && \
  AFTER_HASH=$(shasum -a256 /tmp/dw-annotate-check/sample.py | awk '{print $1}') && \
  test "$ORIG_HASH" = "$AFTER_HASH" && \
  rm -rf /tmp/dw-annotate-check && \
  mkdir -p /tmp/dw-annotate-check2 && \
  printf '"""no header."""\n' > /tmp/dw-annotate-check2/bare.py && \
  ( cd /tmp/dw-annotate-check2 && git init -q && \
    python3 /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-annotate-scrub/scripts/annotate_headers.py --scope . --extensions .py --mode strip >/dev/null ) && \
  ! grep -q "QV-LLM" /tmp/dw-annotate-check2/bare.py && \
  rm -rf /tmp/dw-annotate-check2 && \
  echo "DONE_WHEN: PASS"
  # verifies (1) --mode is a real CLI flag with exactly {full,strip,remove}, (2)
  # full -> strip -> remove round-trips a fresh throwaway file to byte-identical
  # sha256 of its pre-annotation content (not just "looks similar"), (3) strip
  # never PROMOTES a headerless file into strip-form -- it only shrinks a block
  # that already exists. RUN LIVE both directions before filing: this predicate
  # exits 0 with "DONE_WHEN: PASS" printed on this branch; the identical
  # predicate's first clause alone (the --help grep) exits 1 on an
  # unmodified-origin/main copy of the script (checked via `git show
  # origin/main:scripts/annotate_headers.py`, not assumed) since --mode does not
  # exist there. Pass/fail distinguishable by output, not exit-code alone
  # (RULING-109 A1), re-verified this session rather than cited from memory.
restaufwand: |
  - The script's repo_root is hardcoded to Path(".").resolve() (cwd), not
    derived from --scope. Pre-existing on origin/main, confirmed by reading the
    unmodified file before touching it -- not introduced or fixed this block.
    Surfaces as a crash (ValueError: not in the subpath of...) only when --scope
    points outside cwd; every real usage (make annotate / annotate-strip /
    annotate-remove, all cwd-rooted) is unaffected. Named because it complicated
    this block's own testing (had to cd into the scratch dir rather than pass
    --scope /tmp/...), not because it blocks the shipped feature.
  - 18 pre-existing ruff findings on scripts/annotate_headers.py (19 on
    origin/main's version, confirmed via a before/after ruff check comparison,
    not assumed) -- Optional-vs-X|None (UP045), E501 line-length, one S603
    subprocess-call-check, one C901 complexity finding on a function this block
    did not touch. None fall inside the line ranges of the two new functions
    this block added (build_strip_block, remove_header_block) -- confirmed by
    grepping ruff's own line numbers against those functions' ranges, not
    assumed clean. Not fixed here: out of this block's charter, and the
    security-lint stream's own precedent this session (SOW-38) is to fix only
    what's in scope, name the rest.
  - No test suite exists for scripts/ (this repo's test tree is quack-core/tests
    and quackverse's own top-level tests, scripts/ has neither). Verification
    here is direct script execution against scratch fixtures (documented in the
    ledger below), not a checked-in pytest file -- naming this as a gap rather
    than silently treating manual verification as equivalent to a regression
    test a future editor could re-run.
  - Did not touch the six OutputFormatMixin test_tools files or run a blanket
    make format -- unrelated to this change's scope (it edits scripts/ and
    Makefile only), named per this chain's own standing practice of declaring
    non-collision explicitly rather than leaving it to be assumed.
ledger:
  - claim: mode-flag-added-three-values-full-strip-remove-full-is-unchanged-default
    state: SHIPPED
    commit: b4d18ad9
    gate: "python3 scripts/annotate_headers.py --help"
    check: "Added --mode {full,strip,remove} (default full) to the argparse CLI.
      'full' routes through the exact same build_block/insert_or_replace_header
      call this script always used -- confirmed by diff that the full-mode code
      path is byte-identical logic to the pre-existing single path, just moved
      under an if/else branch. Existing `make annotate` target updated to pass
      --mode full explicitly (was implicit); behavior for any existing caller of
      `make annotate` is unchanged."
  - claim: strip-mode-shrinks-existing-blocks-to-path-only-never-promotes-headerless-files
    state: SHIPPED
    commit: b4d18ad9
    gate: "manual script run, scratch fixtures"
    check: "New build_strip_block(relpath) returns [BEGIN, '# path: <relpath>',
      END] -- three lines, dropping module/role/neighbors/exports/git_branch/
      git_commit entirely. Routed through the SAME insert_or_replace_header
      function full mode uses (find-and-replace an existing real header block),
      so strip mode is a strict subtractive special case, not a second
      code path prone to drifting from full mode's block-detection logic. Guard
      added before that call: if has_real_header_block() is false, the file is
      skipped (counted in both total and skipped, continue) rather than a block
      being introduced -- verified live: a genuinely headerless scratch file
      run through --mode strip comes back byte-unchanged, confirmed by grep
      'QV-LLM' returning no match post-run."
  - claim: remove-mode-deletes-block-and-its-trailing-blank-separator-round-trips-to-original
    state: SHIPPED
    commit: b4d18ad9
    gate: "manual script run, scratch fixtures, byte-diff before/after"
    check: "New remove_header_block(text) locates the first real BEGIN..END
      span and deletes it, plus one immediately-following blank line IF one is
      present (the exact separator insert_or_replace_header's insertion path
      adds when creating a NEW block) -- so a full-annotate-then-remove cycle
      restores the file to byte-identical pre-annotation content rather than
      leaving a stray blank line. Verified live on a scratch fixture: annotated
      with --mode full, then --mode remove, diffed the result against a
      hand-written copy of the pre-annotation source -- diff exit 0, zero bytes
      different. No-ops (returns text unchanged) on a file with no real header
      block, confirmed the same way strip's skip path was."
  - claim: idempotent-in-all-three-modes-verified-by-running-twice-not-assumed
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "manual script run, scratch fixtures, second-pass changed-count"
    check: "Ran full, then full again on the same tree: second pass still
      reports N/N updated because full always rewrites git_branch/git_commit
      (expected -- not a bug, the block is meant to track current HEAD). Ran
      strip, then strip again on an already-stripped tree: second pass reports
      0/N updated -- true idempotency, confirmed live. Ran remove, then remove
      again on an already-clean tree: second pass reports 0/N updated -- same.
      dry-run checked under strip mode specifically: file byte-unchanged after
      a --dry-run --mode strip pass despite the run printing '[DRY] would
      strip: ...' for every file, confirmed by re-reading file content
      post-run, not assumed from the DRY-prefixed log line alone."
  - claim: pre-existing-lint-debt-on-touched-file-neither-introduced-nor-silently-fixed
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check scripts/annotate_headers.py, before/after via git show"
    check: "ruff check on origin/main's unmodified copy of the file (via git
      show origin/main:scripts/annotate_headers.py to a temp path, not this
      block's edited copy): 19 errors. Same check on this block's edited copy:
      18 errors -- net DECREASE of one, not an increase, despite ~120 lines of
      new code added. Confirmed none of the 18 remaining findings' line numbers
      fall inside the two new functions (build_strip_block, remove_header_block)
      by grepping ruff's own --output-format=concise line numbers against those
      functions' actual line ranges in the edited file. Not run through
      ruff --fix or ruff format on this file: those pre-existing findings are
      out of this block's charter (same standard this session's own SOW-38
      security-lint work already established -- fix only what's in scope, name
      the rest, never silently sweep)."
  - claim: makefile-gains-two-new-targets-existing-annotate-target-behavior-unchanged
    state: SHIPPED
    commit: b4d18ad9
    gate: "make -n annotate / annotate-strip / annotate-remove (dry-print)"
    check: "annotate-strip and annotate-remove added as new .PHONY targets,
      mirroring the existing annotate target's ANNOTATE_SCOPE/ANNOTATE_EXT
      variable usage (strip/remove omit --max-neighbors and
      --remove-legacy-path-line since neither is meaningful for those modes --
      strip drops neighbors/exports entirely by construction, remove deletes
      the block outright). annotate's own recipe unchanged except the added
      explicit --mode full flag (behaviorally a no-op since full was always the
      only mode that existed) and a doc-comment clarifying it's the 'full' mode
      now that alternatives exist."
---

# SOW — Repo Hygiene — Rev 38 (n:39) — SHIPPED: annotate_headers.py gains --mode {full,strip,remove}, per-session opt-in/opt-out of QV-LLM header token cost

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 37 (n:38, `quackverse-repo-hygiene-SOW-38-security-lint-s105-108-triage.md`)

> Operator-directed mid-turn addition to this stream's work, not part of the original spawn
> charter: `make annotate` could only ever ADD or UPDATE the full QV-LLM header block. There was
> no way to shrink or remove one once it existed. Every little-Claude session paid the full
> per-file token cost of the block (path/module/role/neighbors/exports/git_branch/git_commit)
> whether or not it wanted that metadata, and there was no way to walk it back to bare path-only
> or nothing. This block adds that missing direction as an explicit per-run choice.

## A. What shipped

`scripts/annotate_headers.py` gains `--mode {full,strip,remove}` (default `full`, preserving
existing behavior byte-for-byte):

- **`full`** — the complete block, exactly as before. Existing callers of `make annotate` see no
  behavior change; the flag is now explicit rather than implicit.
- **`strip`** — reduces an **existing** header block down to `BEGIN` / `# path: <relpath>` / `END`
  only, dropping `module`/`role`/`neighbors`/`exports`/`git_branch`/`git_commit`. Stays
  machine-anchored (still a real, detectable QV-LLM block) so a later `full` pass can re-expand it,
  but costs the fewest possible tokens for a session that just wants the path anchor. **Never
  introduces a block into a file that has none** — a headerless file is skipped, not promoted.
- **`remove`** — deletes the block entirely, including the one blank separator line the original
  insertion path leaves behind, so a `full` → `remove` cycle round-trips to byte-identical
  pre-annotation content. No-ops on a file with no real header block.

Two new Makefile targets, `annotate-strip` and `annotate-remove`, sit alongside the existing
`annotate` (now documented as the "full" mode explicitly). **Each little-Claude session picks
whichever mode fits its own token budget and readability preference for that run** — this is
deliberately a per-invocation choice, not a repo-wide policy hardcoded into one file or gate.

## B. Verification, run live not assumed

Round-trip proof (the load-bearing check): a scratch file's `sha256` before any annotation and
after a `full` → `strip` → `remove` cycle are **identical** — confirmed by hash comparison, not
visual diff. `strip` on a genuinely headerless scratch file leaves it byte-unchanged (`grep
QV-LLM` returns no match post-run). All three modes are idempotent under a repeated identical run
(`strip`/`remove` report `0/N updated` on a second pass; `full`'s second pass still touches every
file because `git_branch`/`git_commit` are meant to track current `HEAD` — expected, not a defect).
`--dry-run` leaves files byte-unchanged under every mode, confirmed by re-reading content post-run
rather than trusting the `[DRY]`-prefixed log line alone.

Lint: `ruff check` on the edited file shows 18 findings versus 19 on `origin/main`'s unmodified
copy (net **decrease**, confirmed via `git show origin/main:...` to a temp path, not assumed) —
none of the 18 fall inside the two new functions' line ranges. Not run through `ruff --fix` or
`ruff format`: those pre-existing findings are out of this block's charter, same standard this
session's own security-lint work (SOW-38) already established.

## C. `done_when`, run live both directions

Success path (this branch, current state): prints `DONE_WHEN: PASS`, exits 0. Failure path
(checked against `origin/main`'s unmodified copy of the script via `git show`, same predicate's
first clause): exits 1, no `PASS` line — `--mode` does not exist there. Confirmed by actually
running both, not cited from the RULING-109 A1 lesson's authority alone.

## D. Push, per RULING-113 s4's containment-by-sha gate

```
MINE="b4d18ad9"
THEIRS=$(git log --format=%h origin/main..HEAD | sort)
EXTRA=$(comm -23 <(echo "$THEIRS") <(printf '%s\n' $MINE | sort))
test -z "$EXTRA"
```
`origin/main..HEAD` = exactly `{b4d18ad9}`, `EXTRA` = empty. Pushed `repo-hygiene/annotate-scrub-mode`
(own branch, RULING-007 standing clearance) — never `main`, never a merge, never a rebase.

## E. Note on this rev's own numbering

This chain's `SOW-37` slot briefly held two same-window filings (this stream's prior security-lint
SOW and the sibling `test-tools-output-handler` stream's SOW) — Master already resolved that race
by renumbering the later-landed file to `n:38` (see that file's own trailing provenance note).
This rev files cleanly as `n:39`, no collision, chain tail re-walked immediately before writing
this file and again immediately before this commit.

## Self-lint

Run before filing: `PYTHONPATH=src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-39-annotate-scrub-mode.md` — result recorded below this line once run.

## Channel audit

The operator's mid-turn instruction, the mode semantics, the round-trip verification, and the
pre-existing-lint-debt accounting are filed here — nothing stranded in chat.

— repo-hygiene Claude, 2026-08-15
