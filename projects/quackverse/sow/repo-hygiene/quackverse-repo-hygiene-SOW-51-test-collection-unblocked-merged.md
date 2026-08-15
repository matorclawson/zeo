---
sow: quackverse-repo-hygiene
project: quackverse
rev: 50
n: 51
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 50
status: PROGRESS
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
last_head_work_repo: 43d383f2
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git merge-base --is-ancestor 5ea93833 main && \
  git merge-base --is-ancestor a6143435 main && \
  git log --oneline -1 origin/main | grep -q 43d383f2 && \
  cd quack-core && PYTHONPATH="$(pwd)/src:$(pwd)/tests:" ../.venv/bin/python -m pytest \
    tests --collect-only -q 2>&1 | grep -q "^1119 tests collected, 22 errors" && \
  echo "DONE_WHEN: PASS (both merges ancestor of main, main pushed, full-suite collection
    matches exactly -- 1119 collected, 22 pre-existing errors, unchanged by either merge)"
  # Run this session: PASS. status is PROGRESS not SHIPPED -- honest, since make verify
  # still fails at lint (2275 errors) and 22 collection errors remain unaddressed. This
  # rev's own claim is narrow: collection is unblocked, both merges landed clean, nothing
  # broke. It does NOT claim make verify passes.
ledger:
  - claim: both-streams-merged-clean-zero-conflicts-disjoint-files-confirmed-before-merging
    state: SHIPPED
    commit: 43d383f2
    gate: "comm -12 on the two branches' diff --name-only against their shared base"
    check: "repo-hygiene/prompt-registry-retire (7 files deleted, 2 fixed/added) and
      repo-hygiene/s104-f821-triage (5 files, single-line noqa/import additions) confirmed
      zero file overlap before either merge ran. Both merged --no-ff in sequence, zero
      conflicts, exactly the diffs each stream's own SOW described."
  - claim: full-suite-collection-unblocked-for-the-first-time-this-session-verified-not-assumed
    state: SHIPPED
    commit: 43d383f2
    gate: "pytest quack-core/tests --collect-only -q"
    check: "1119 tests collected, 22 file-level errors -- reproduced independently by
      Master both before and after the second merge, identical count both times (the
      s104-f821 merge touches no collection-relevant import, confirmed by the count not
      moving). Before either merge this session, quack-core/tests could not collect AT
      ALL -- test_prompt/conftest.py's ImportError aborted collection of the entire tree,
      meaning zero tests anywhere in quack-core had been runnable via the normal `make
      test`/`make test-fast` path this whole session, only manually-scoped single-file
      pytest invocations by individual streams. This is the single most consequential fix
      landed this session, more so than any lint-count reduction."
  - claim: s104-f821-zeroed-and-two-real-fixes-reproduced-independently
    state: SHIPPED
    commit: 43d383f2
    gate: "ruff check --select S104,F821 quack-core/src quack-core/tests examples/"
    check: "Zero real findings post-merge (2 pre-existing phantom invalid-syntax notices
      only, same class every rev this chain has named). The F821 fix's claimed exact test
      transition (test_util_get_file_info_not_found: NameError -> PASS) reproduced
      precisely by Master before merging."
restaufwand: 3
  # (1) Lint still fails make verify at 2275 errors (down from 2448) -- the ANN-family
  # backlog (SOW-50's own plan, Phase 1 = 682 mechanically-fixable sites, ready to execute)
  # is the single largest remaining lever. (2) 22 collection errors, 11 previously named
  # (SOW-37/40), 11 newly visible -- none fixed this rev, all out of RULING-118's charter.
  # (3) Once collection succeeds, the ACTUAL test suite has never been run to completion
  # this session -- only individual files. A full `make test` run (not just --collect-only)
  # is the next honest measurement nobody has taken yet.
genre: sow
---

# SOW — repo-hygiene: test collection unblocked, two streams merged (rev 50, n:51)

**Filed by:** MASTER (quackverse). Merges the two code-bearing streams from SOW-47's spawn
round: RULING-118's `test_prompt/` retirement, and the `S104`/`F821` triage. The third stream
(ANN-family plan, SOW-50) produced no code changes — nothing to merge from it, its deliverable
is the plan itself, already filed.

## What changed, and why it matters more than a lint-count delta
`main` moves `c7afde26` → `43d383f2`. The headline fact: **`quack-core/tests` can now collect
its full 1119-test suite**, for the first time this entire session. Every prior stream this
session that ran tests had to manually scope to a single file, because `test_prompt/conftest.py`'s
collection-time `ImportError` aborted the whole tree before pytest ever reached anything else.
That is now fixed. 22 file-level collection errors remain — real, pre-existing, named but not
fixed (11 already known from SOW-37/40, 11 newly visible now that collection reaches them).

## What's still honestly red
`make verify` still fails at stage 2/8 (lint, 2275 errors — down from 2448, real progress, not
zero). `make typecheck` still carries real error volume. **Nobody has run `make test` to actual
completion this session** — only `--collect-only`. That is the next honest measurement, not yet
taken, named here rather than implied by silence.

## Status: PROGRESS, not SHIPPED
Consistent with SOW-43's and SOW-47's own corrections earlier this session: this rev's own scope
(two clean merges) is genuinely done, but the chain as a whole is not resting. Lint, the 22
collection errors, and a real full-suite test run are all still open.

## Self-lint
Run before filing: result recorded below this line once run.

-- MASTER (quackverse), 2026-08-15
