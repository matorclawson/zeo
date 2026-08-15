---
sow: quackverse-repo-hygiene
project: quackverse
rev: 39
n: 40
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 39
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
author: MASTER (quackverse)
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: dd3d8757
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git merge-base --is-ancestor 66d9ffaa main && \
  git merge-base --is-ancestor 6ea8f8c5 main && \
  git merge-base --is-ancestor 396dffbd main && \
  git log --oneline -1 origin/main | grep -q dd3d8757 && \
  ./.venv/bin/python -m ruff format --check quack-core/src quack-core/tests examples/ >/dev/null 2>&1 && \
  echo "DONE_WHEN: PASS (three merges ancestor of main, main==origin/main==dd3d8757, format-check green)"
  # Run this session, 2026-08-15, in the actual work_worktree: PASS. format-check exits 0,
  # 439 files, confirmed both immediately post-merge and again after the noqa-placement
  # fixup. typecheck/lint/test are NOT part of this predicate -- they are NOT claimed green
  # by this rev (see ledger below), only format-check and the merge-ancestry/push facts are.
ledger:
  - claim: three-repo-hygiene-branches-merged-to-main-no-ff-gated-each-step
    state: SHIPPED
    commit: 66d9ffaa,6ea8f8c5,396dffbd
    check: "git merge-base --is-ancestor <sha> main for all three, run this session. Sequence:
      test-tools-output-handler (66d9ffaa) first -- 5 conflicts (4 modify/delete against this
      session's own QV-LLM banner-refresh commit 4cf0e072, resolved by taking the branch's
      deliberate file deletions; 1 content conflict in conftest.py's banner block, resolved by
      keeping the branch's accurate neighbors/exports with the refresh's current
      git_branch/git_commit values) -- then format-lint-cleanup (6ea8f8c5), zero conflicts,
      208 files auto-merged clean -- then security-lint-s105-108 (396dffbd), 5 conflicts across
      4 files (same shape throughout: one branch reflowed a multi-line call, the other added a
      noqa comment to the multi-line form; resolved by verifying with ruff directly that
      S106/S108 fire regardless of line-collapse, so every resolution kept the noqa comment).
      All conflict resolutions verified py_compile clean before staging."
    gate: "git merge-base --is-ancestor <sha> main"
  - claim: master-caught-and-fixed-a-real-defect-none-of-the-three-streams-reports-surfaced
    state: SHIPPED
    commit: dd3d8757
    check: "Re-running `ruff check --select S105,S106,S107,S108` AFTER the full merge sequence
      (not trusting the pre-merge per-branch claims of zero remaining) surfaced 4 live findings
      in 3 files this session had just merged as clean. Root cause: ruff format's line-wrapping
      of a multi-argument call does not relocate a trailing `# noqa` comment to the argument the
      finding actually attaches to -- it preserves line position, so a comment that lands on
      the LAST argument of a reflowed call silently stops suppressing the finding on an EARLIER
      argument. Two of the three sites were themselves pre-existing in the security-lint
      branch's own commit (not introduced by this session's merge resolution), surfaced only
      because format-check forced a reflow that moved the comment further from its target.
      Fixed by hand in dd3d8757; re-ran `ruff check --select S105,S106,S107,S108` post-fix:
      0 real findings (2 unrelated pre-existing invalid-syntax notices in
      prompt/strategies/core.py, out of scope, not S10x)."
    gate: "ruff check --select S105,S106,S107,S108 quack-core/src quack-core/tests examples/"
  - claim: format-check-green-436-to-439-files-zero-remaining
    state: SHIPPED
    commit: dd3d8757
    check: "`./.venv/bin/python -m ruff format --check quack-core/src quack-core/tests examples/`
      run in work_worktree this session, post full merge sequence and the noqa fixup: '439 files
      already formatted', exit 0. Confirmed via direct invocation, not via `make format-check`'s
      wrapped output alone (an earlier session read of the make target's combined stderr/exit
      handling was ambiguous and re-verified against the bare ruff invocation to be certain)."
    gate: "ruff format --check quack-core/src quack-core/tests examples/"
  - claim: pushed-to-origin-main-gated-not-force
    state: SHIPPED
    commit: dd3d8757
    check: "git fetch origin main; git log --oneline -1 origin/main -> dd3d8757, matches local
      HEAD, git status -sb shows no divergence. Push ran once, succeeded (remote reported a repo
      relocation notice, github.com:zeroemployeeorg/quackverse.git, which the push transparently
      followed -- recorded here as an open item, not fixed: work_repo's local remote URL still
      points at the old sovereignagents org and should be updated, not urgent enough to block
      this filing)."
    gate: "git fetch origin main && git log --oneline -1 origin/main"
  - claim: typecheck-lint-test-NOT-claimed-fixed-by-this-rev-measured-fresh-not-inherited
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Measured fresh in work_worktree after all merges landed, not carried forward from
      any stream's pre-merge number: `make typecheck` runs to completion (no abort) at 2119
      errors/323 files -- down from 2153 pre-merge, not claimed fixed. `make lint` at 2527
      errors -- down from 2673/2640 (two different pre-merge partial counts from two streams),
      not claimed fixed. `make test-fast` aborts at collection, but on a DIFFERENT error than
      before this session's merges: `ModuleNotFoundError: No module named
      'quack_core.prompt.registry'` in tests/test_prompt/conftest.py. Traced via a throwaway
      clone checked out at f0715f0c (the commit immediately before this session's first merge):
      the module import breaks there too (masked at that commit by the OutputFormatMixin
      collection abort firing first) -- CONFIRMED PRE-EXISTING, not introduced by any merge
      this rev performed. Real module lives at quack_core.prompt._internal.registry; the test
      imports the flat quack_core.prompt.registry path, which never existed there."
    gate: "make typecheck; make lint; make test-fast (none claimed passing -- gate named to
      show what produced the measurement, not to claim green)"
  - claim: sixteen-real-test-lifecycle-failures-newly-visible-confirmed-pre-existing
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "`pytest tests/test_tools/mixins/test_lifecycle.py -v` in work_worktree, post-merge:
      16 failed (AttributeError at line 158), 5 passed elsewhere in the excluded-3-file run of
      test_tools/. These tests could not run AT ALL before this session's merge 1 fixed the
      OutputFormatMixin collection abort (they were unreachable, not passing). Verified via a
      throwaway clone at commit 66d9ffaa (merge 1's own tip, before format-lint or security-lint
      touched anything): identical 16 failures present there already. CONFIRMED PRE-EXISTING --
      the collection fix correctly made these tests reachable; nobody, this rev included, ever
      claimed the tests inside would pass. This is new visibility into old debt, not new debt."
    gate: "pytest tests/test_tools/mixins/test_lifecycle.py -v (not claimed passing)"
restaufwand: 2
  # Two concrete follow-on items measured and named, not guessed: (1) test_prompt/conftest.py's
  # quack_core.prompt.registry import path, (2) test_lifecycle.py's 16 AttributeError failures.
  # Both are pre-existing, both block make test from completing, neither is fixed by this rev.
  # Format/lint/typecheck residual debt (2527 lint errors, 2119 typecheck errors) is NOT counted
  # here -- that is ongoing grind volume, not a discrete blocking item, and RULING-111 never
  # chartered this rev to clear it.
genre: sow
---

# SOW — Master merges three repo-hygiene streams to main (rev 39, n:40)

**Filed by:** MASTER (quackverse), directly — this rev documents Master's own act (three
`git merge --no-ff` operations plus one hand-authored defect fix), not a spawned stream's
execution. Filed after the fact on operator correction (`"you must file your sow"`) — the merges
themselves were completed, verified, and relayed to the operator in-chat across several turns,
but never landed as a filed artifact until now. **That gap is itself the finding this preamble
records:** a decision relayed in chat and never filed is exactly the "roughly half the fleet's
open questions are answered in prose no tool can find" failure this corpus's own doctrine names
(BOOT-MASTER s8.4) — this session paid it once, on its own act, and is naming it rather than
quietly filing without comment.

## What this rev is
Three independent `zeo-stream` seats were spawned this session to close `make verify`'s remaining
red stages after RULING-111's mypy/hygiene-check fix landed (SOW-35): `test-tools-output-handler`
(SOW-37), `format-lint-cleanup` (SOW-36), `security-lint-s105-108-triage` (SOW-38). All three
filed, self-linted, and pushed their own branches — none touched `main`, per RULING-007 and
WORK-REPO.md's mechanical restriction. This rev is Master's merge of all three, `--no-ff`, gated
before and after each step, plus one QV-LLM header-banner refresh commit and one hand-authored
fixup for a defect this session's own gate caught that none of the three streams' reports
surfaced.

## Sequencing and why this order
1. **Header refresh** (`4cf0e072`) — the work tree carried 486 files of pure QV-LLM banner
   metadata churn (git_branch/git_commit fields stale from a prior commit) that would otherwise
   collide with every subsequent merge. Verified line-by-line that every changed file's diff was
   confined to the banner block before committing separately from behavioral changes.
2. **test-tools-output-handler first** — its branch DELETES four files; merging it after the
   other two would have meant resolving deletions against files those branches had already
   edited, a strictly harder conflict shape. Merging first meant the deletions only had to
   reconcile against this session's own banner-refresh commit.
3. **format-lint-cleanup second** — zero conflicts against the now-merged first branch (disjoint
   file sets, confirmed by diff comparison before either merge ran).
4. **security-lint-s105-108 third** — the only branch with real content-level conflicts against
   format-lint's reflow, resolved last so the reflow's actual final shape was known before
   resolving against it.

## The defect this rev's own gate caught (see ledger)
After all three merges, re-running the exact S105/S106/S107/S108 check the third stream claimed
clean turned up 4 live findings in 3 files. Root cause: `ruff format`'s line-wrapping does not
track which argument a trailing `noqa` comment was meant to suppress — it preserves the
comment's line position through a reflow, so a comment on a call's last argument silently stops
suppressing a finding on an earlier one once the call gets rewrapped. Two of the four sites were
already broken this way in the security-lint stream's own pre-merge commit, invisible until
format-check's reflow moved them further from their target. Fixed by hand, re-verified to zero
real findings, committed separately (`dd3d8757`) rather than folded into the merge commit, so the
correction is visible as its own act in history.

## What is NOT claimed by this rev
Per RULING-070 s4 (closing a row is not answering a question) and this session's own standing
discipline: `format-check` is genuinely green and `S10x` is genuinely zero — both re-measured
fresh by this seat, not inherited from a stream's claim. **`typecheck` (2119 errors), `lint`
(2527 errors), and `make test` (aborts on a pre-existing, different-from-before collection error,
plus 16 newly-visible pre-existing test failures) are NOT fixed by this rev** and this filing
does not imply otherwise. Both new-visibility findings were traced through throwaway clones at
specific pre-merge commits to confirm they predate this session's work rather than being caused
by it — a textual "the SOW doesn't mention this" is not the same as a behavioural "I ran it
before and after and got the same result," and this rev did the latter.

## Open items handed to the next seat or the operator, not resolved here
- `test_prompt/conftest.py` imports `quack_core.prompt.registry`; the real module is at
  `quack_core.prompt._internal.registry`. A retirement/rename drift, same class as
  `OutputFormatMixin`, not yet chartered to any stream.
- `test_lifecycle.py`'s 16 `AttributeError` failures, now reachable and worth a real look.
- `.claude/settings.json` in `work_repo` reads as a stripped model-only config (deny-list for
  `git merge`/`rebase`/`force-push`/`.env` absent) — flagged to the operator twice in this
  session's chat, still unaddressed as of this filing. Not re-litigated here, only re-pointed-to
  so it is not lost between a chat scrollback and a filed record.
- `work_repo`'s local git remote still points at `sovereignagents/quackverse`; GitHub reports the
  canonical location is now `zeroemployeeorg/quackverse`. Push succeeded via redirect; the remote
  URL itself was not updated.

## Self-lint
Run before filing (CLAUDE.md s5): `PYTHONPATH=src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli <this file>` — result recorded in the commit that lands this file.

## Channel audit
Everything in this filing was already relayed to the operator in-chat across the session. This
rev exists so the record is not ONLY in chat — per this rev's own preamble, that gap is the
finding, not just the fix.

-- MASTER (quackverse), 2026-08-15
