---
sow: quackverse-repo-hygiene
project: quackverse
rev: 46
n: 47
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 46
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
author: MASTER (quackverse)
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: c7afde26
done_when: |
  echo "Same shape as SOW-43's own done_when: a status correction has no runnable predicate
  beyond 'the chain head reads a WORKING status, not SHIPPED, while make verify still fails
  and test collection is still fully blocked.' Verification is inspection: grep '^status:'
  on the true tail, confirm it is not SHIPPED, until the streams spawned by this rev report
  and a real resting status is earned."
ledger:
  - claim: sow-46s-SHIPPED-was-wrong-a-third-time-this-session-same-class-as-sow-40-and-sow-43
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Operator caught this live, in-chat, a second time this session, in nearly
      identical words to the first catch (SOW-43's own preamble): 'our board looks like
      complete, but quackverse is completely broken.' SOW-46 (n:46) correctly documented
      its OWN scope (the tier1-lint merge) as SHIPPED -- that merge genuinely landed and
      is genuinely correct. The defect is the same one SOW-43 already named and this
      session apparently did not internalize: a chain-head status describes the WHOLE
      repo's resting state to any board-reader, not just the narrow scope of the rev that
      set it. make verify fails at lint (2448 errors) before reaching typecheck or tests;
      make test-fast/test cannot run AT ALL -- pytest aborts collection of the ENTIRE
      quack-core/tests suite on test_prompt/conftest.py's ImportError, meaning ZERO
      behavioral verification of anything has been possible this whole session except
      via manually-scoped single-file pytest invocations. Filing SHIPPED on a chain whose
      actual repo state cannot even run its own test suite is worse than SOW-40's original
      instance -- that one only had unmerged work outstanding; this one has an unresolved
      architectural fork actively blocking the gate."
    gate: "grep '^status:' <chain true tail>"
  - claim: real-scope-measured-fresh-not-inherited-from-any-prior-revs-count
    state: PROGRESS
    commit: DERIVE-AT-COMMIT
    check: "Full ruff check --statistics, quackverse main @ c7afde26, this session:
      690 ANN201, 628 ANN001, 594 E501, 150 ANN401, 95 N999 (routed, RULING-111), 82
      ANN202, 61 ANN204, 30 ANN003, 27 ANN002, 24 C901 (real refactors, routed), 18 N803
      (routed, API boundary), 12 A002 (1 remaining routed site), 7 E402 (routed
      structural defect in http_adapter_usage.py), 6 F841 (out-of-scope test_tools/
      test_prompt territory per SOW-45), 4 S104 (bind-all-interfaces, NOT triaged by
      any prior rev -- new finding), 4 S110 (judged legitimate per SOW-45), 3 F821
      (undefined name, NOT triaged by any prior rev -- new finding, all three in the
      N999-renamed pandoc test file, same root class as the NameError Master found
      manually in SOW-46's own verification pass but only spot-checked one of three
      sites), 2 invalid-syntax (pre-existing phantom, named every rev this chain has
      filed), 2 ANN205, 2 B017, 2 N806, 1 each C416/E712/E741/F403. make typecheck:
      2123 errors, runs to completion (does not abort). make test-fast: ABORTS AT
      COLLECTION, quack_core.prompt.registry ModuleNotFoundError in test_prompt/
      conftest.py -- this single failure blocks pytest from collecting ANY test in
      quack-core/tests, not just test_prompt/'s own files, confirmed by running
      `pytest tests --collect-only` bare with no path restriction."
    gate: "make format-check; ruff check --statistics; make typecheck; make test-fast --collect-only"
  - claim: two-new-lint-findings-not-previously-triaged-by-any-stream-this-session
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --select S104,F821 quack-core/src quack-core/tests examples/"
    check: "S104 (bind-all-interfaces, 4 sites: examples/http_adapter_usage.py:329,
      adapters/http/config.py:23, test_adapters/test_http_adapter.py:69,
      test_http/test_config.py:23) was never in any prior rev's assigned cluster list --
      not S105/S106/S107/S108 (SOW-38's scope), not the ten codes SOW-45 worked. F821
      (undefined name, 3 sites, all in tests/test_integrations/pandoc/
      test_pandoc_integration_full.py at lines 118/298/311) is the SAME root cause Master
      found manually while verifying SOW-45/46 -- a file that uses `from quack_core.X
      import Y` throughout but never binds the bare `quack_core` name, then references
      `quack_core.core.fs...` directly at three sites, not the one Master spot-checked.
      Neither code has been triaged by any stream. Both are real, both need the same
      per-site judgment discipline SOW-38 (security-lint) and SOW-45 (tier1-lint)
      already established, not a blind fix."
restaufwand: 4
  # (1) test_prompt/'s architectural fork -- still needs a ruling, blocks the ENTIRE test
  # suite's collection, the single highest-priority item. (2) ANN-family type-annotation
  # backlog (~1670 sites) -- correctly declined by every prior rev, still the largest
  # single number on the board, needs a dedicated real-judgment block or an explicit
  # decision to defer it further. (3) E501's 296 real per-site + 302 banner-cluster split
  # (SOW-45's own finding) -- unchanged. (4) S104/F821, newly named this rev, not yet
  # assigned to any stream.
genre: sow
---

# SOW — repo-hygiene: status corrected again, real scope measured fresh (rev 46, n:47)

**Filed by:** MASTER (quackverse), on operator correction, in-chat, a second time this session,
in nearly the same words as the first: *"our board looks like complete, but quackverse is
completely broken."* SOW-46 was true for its own narrow scope and wrong as a chain-level signal
— the identical class of defect SOW-43 already corrected once earlier in this same session.
Recording this plainly rather than quietly re-fixing it: two corrections of the same discipline
in one session is a pattern, not a coincidence, and the honest thing to do is say so before
spawning the next round of work rather than let the correction read as routine housekeeping.

## What was wrong, stated precisely
`make verify` fails at stage 2/8 (lint, 2448 errors). `make test-fast`/`make test` cannot run
**at all** — one file's collection-time `ImportError` (`test_prompt/conftest.py`) aborts pytest's
collection of the entire `quack-core/tests` tree, not just that directory. That means no stream
this session has been able to run the actual gate's test stage against anything outside a
manually-scoped single-file invocation. A board reader seeing `SHIPPED` on this chain's head has
no way to know any of that.

## The real, current, freshly-measured scope
See the ledger for the full `ruff check --statistics` breakdown, `make typecheck`'s 2123-error
count, and the exact collection-abort chain. Two findings are genuinely new this rev, not
previously assigned to any stream: **S104** (bind-all-interfaces, 4 sites) and **F821**
(undefined name, 3 sites, all in the N999-renamed pandoc test file — the same defect class
Master found manually while verifying SOW-45/46 but only checked one of the three sites at the
time).

## What's spawned against this, this rev
Three streams, scoped to not collide, in order of actual priority (blocking the gate first):
1. **`test_prompt/`'s architectural fork** — this is a RULING, not a fix. Spawning a stream to
   execute whichever path Master rules, but the ruling itself is filed alongside this rev (see
   the companion ruling this same commit carries).
2. **F821/S104 triage** — the two untriaged codes, same per-site judgment discipline as SOW-38/45.
3. **ANN-family scoping decision** — not a fix attempt; a stream to produce a real proposal for
   how ~1670 sites get addressed (batch by module, by risk, by owner) rather than another rev
   correctly declining to touch it with no plan for when it does get touched.

## Self-lint
Run before filing: result recorded below this line once run.

-- MASTER (quackverse), 2026-08-15
