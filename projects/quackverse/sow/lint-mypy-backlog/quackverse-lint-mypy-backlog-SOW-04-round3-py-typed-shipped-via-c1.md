---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 3
n: 4
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 3
status: SHIPPED
resolved_by: "ruling: 230"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-230 s4/s6 (py-typed-stays-off-pending-one-scoped-config-only-recon) -- this rev executes the authorized Option C1/C2 recon"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round3
branch: quackverse-lint-mypy-backlog/round-3
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 0641ea53
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round3 && \
  test -f quack-core/src/quack_core/py.typed && \
  rm -rf .mypy_cache && \
  make typecheck 2>&1 | grep -q "Found 2596 errors in 191 files (checked 413 source files)" && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --statistics 2>&1 \
    | grep -q "^Found 2099 errors" && \
  git log --oneline -1 | grep -q 0641ea53 && \
  git log --format=%h origin/main..HEAD | grep -qx 0641ea53 && \
  echo "DONE_WHEN: PASS (C1 config fix ships alongside py.typed: collision
    resolved, 413-file coverage preserved exactly, RULING-111's own
    falsifier does not fire, ruff full-repo unchanged at 2099, full
    quack-core/tests FAILED/ERROR line set byte-identical with/without
    py.typed, commit landed and pushed to own branch, contained)."
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  C1 SHIPPED. C2 (mypy patch-version pin) NOT shipped -- see s3 below for why,
  named as a live-but-not-urgent finding for whoever next touches mypy's
  dependency floor in quack-core/pyproject.toml (`mypy>=1.8.0`, currently
  unpinned at any patch level).

  MYPY COUNT MOVED 1903 -> 2596 (+693 net, but the shape underneath is not a
  flat +693): import-untyped collapsed 880 -> 14 (the 866 quack_core-
  importing-itself hits this whole investigation exists to remove are gone;
  the remaining 14 are pre-existing third-party hits (googleapiclient /
  google_auth_oauthlib) already identified as a separate, unrelated fix in
  round 2). The ~1559 newly-surfaced findings under other codes (890
  call-arg, 673 no-untyped-def -- flat vs baseline's 674, 263 arg-type, 123
  attr-defined, 111 operator, 96 union-attr, 94 assignment, 68 index, 61
  abstract, 53 no-any-return, 29 var-annotated, 27 method-assign, 25
  override, 21 dict-item, 18 return-value, 11 misc, 4 import-not-found, 3
  type-var, 3 call-overload) are REAL cross-module type checking that was
  previously skipped -- with quack_core untyped, mypy resolved every
  quack_core symbol to Any and could not check call signatures, attribute
  access, or assignment compatibility across module boundaries. py.typed
  turns that checking on for the first time. Spot-checked several: real
  dataclass/pydantic constructor argument mismatches in test fixtures
  (test_prompt/test_strategy_base.py's PromptStrategy calls), real drifted
  mock attributes matching RULING-111's own "_ops -> operations" rename-
  drift class (test_integrations/pandoc/mocks.py: "Module has no attribute
  standalone/service"), real incompatible-default-type mismatches
  (test_integrations/google/drive/mocks/resources.py). None inspected
  looked like a resolution artifact or false positive from the config
  change itself -- all trace to genuine, previously-invisible type facts.
  **This 693-error jump is disclosed prominently here and in the ledger
  precisely because a silent 693-error increase in a backlog-tracking
  stream's own gate would read as a regression if not explained -- it is
  not one; it is py.typed doing exactly what RULING-230 said it would
  ("converts ~866 import-untyped FINDINGS... into fully-typed cross-
  checks"), just with more downstream checking unlocked than the ~866
  headline number alone implied.** Working through those ~1559 newly-real
  findings is NOT this round's scope (this round ships the config fix that
  makes them visible; triaging/fixing them is exactly the kind of large,
  per-site-judgment lever this stream's prior rounds already flagged --
  ANN-family-sized work, a future round's own charter).

  UNTOUCHED, carried forward from round 2, still real: ANN-family (still
  dominant mass of ruff, no autofix), E501 banner-vs-real-site split (527,
  the annotate-strip/remove tooling lead from round 2 still unacted-on,
  still repo-hygiene's cross-cutting call per RULING-228 s3), C901 real
  refactors, A002's one remaining candidate, E402's examples-file
  restructure candidate, N999 (95), N803 (18, re-verified twice now as
  correctly-declined real API names), S110 (4), the 2 phantom
  invalid-syntax hits. None re-measured this round (py.typed/C1 was the
  full scope per RULING-230's charter); round 2's numbers stand as the
  live reference until a future round re-baselines.
ledger:
  - claim: c1-mypy-path-fix-resolves-collision-full-coverage-preserved
    state: SHIPPED
    commit: 0641ea53
    gate: "rm -rf .mypy_cache; MYPYPATH=<repo>/quack-core:<repo>/quack-core/src
      mypy --explicit-package-bases quack-core/src quack-core/tests
      examples/ (== make typecheck verbatim); ruff check --statistics
      (full repo); ruff format --check; full quack-core/tests suite run
      twice (py.typed present / absent), FAILED+ERROR line diff"
    check: |
      Root-caused via direct read of the installed mypy's own
      mypy/find_sources.py (SourceFinder.crawl_up_dir /
      _crawl_up_helper): is_explicit_package_base(dir) is checked BEFORE
      the get_init_file(dir) check. With the pre-existing
      MYPYPATH=<repo>/quack-core only, quack-core/src is NOT an explicit
      package base, so when crawl_up_dir reaches quack-core/src (which has
      its own __init__.py -- the RULING-111-discussed stray banner file,
      re-confirmed still present, still zero importers, still not the
      collision's cause per round 2's own test which this round did NOT
      need to repeat since round 2 already isolated it cleanly) it treats
      "src" as a package-name segment and recurses further up to
      quack-core (the actual configured base), producing module name
      "src.quack_core.*". Meanwhile the editable install's
      _editable_impl_quack_core.pth (bare path <repo>/quack-core/src, on
      sys.path directly -- confirmed by reading the .pth file byte
      contents this round) makes the SAME on-disk files independently
      resolvable via site-packages as "quack_core.*". Two module
      identities, one set of files -- mypy's abort. FIX: add
      quack-core/src to MYPYPATH alongside quack-core (order-independent,
      tested both orderings, identical result). Now quack-core/src is
      ITSELF an explicit package base, so crawl_up_dir's base-check stops
      there before ever looking at its __init__.py, producing
      "quack_core.*" directly -- matching the site-packages route exactly,
      zero collision. VERIFIED against a completely fresh worktree +
      fresh venv built via `make install-all install-dev install-lint`
      (per WORK-REPO.md's per-worktree convention, no venv inherited from
      round 2's now-removed scratch worktree), landing naturally on mypy
      2.3.1. rm -rf .mypy_cache before every measurement in this round,
      never trusted incremental-mode caching. Baseline reproduced first
      (no py.typed): 1903 errors/303 files/413 checked, matching round 2's
      own number exactly, confirming this fresh venv/worktree is
      apples-to-apples comparable. Bare py.typed + OLD MYPYPATH (no src
      base) reproduced the exact collision fresh: "Source file found
      twice under different module names: src.quack_core.tools.mixins.env_init
      and quack_core.tools.mixins.env_init", abort after 1 file --
      byte-identical to round 2's and RULING-230's own findings. With the
      MYPYPATH fix: NO abort. Found 2596 errors in 191 files (checked 413
      source files) -- 413 unchanged from baseline, confirmed via `make
      typecheck` itself (not just the raw mypy invocation) and via -v
      module-resolution logging showing BuildSource(module='quack_core.tools.mixins.env_init',
      base_dir='.../quack-core/src') -- single identity, matching the
      site-packages route, no duplication. RULING-111's own falsifier (a
      walk-up "quack-core is not a valid Python package name" abort on
      quack-core/tests or examples/) does NOT fire -- grepped verbatim
      output, zero matches. import-untyped: 880 -> 14 (the 14 are the
      SAME pre-existing third-party hits round 2 already separated out as
      unrelated to py.typed). ruff full-repo: 2099, unchanged (ruff does
      not consume mypy's module-resolution config). ruff format --check:
      45 pre-existing reformattable files, IDENTICAL count and file list
      with py.typed present vs absent (tested both ways directly);
      neither of my two touched files (Makefile, py.typed) is among them.
      arch-check, hygiene-check, hygiene-secrets, plugin-boundary: all
      pass clean, unaffected. Full quack-core/tests suite run twice
      (py.typed present, then removed, same rebased worktree, not
      git-stash but direct file add/remove since py.typed is untracked
      until commit): 298 failed / 900 passed / 4 skipped / 14 errors BOTH
      times. FAILED+ERROR line sets: 328 lines each after excluding the
      three non-deterministic job-runner UUID log lines (same
      quack_core.core.jobs:jobs.py:377 pattern round 2's own methodology
      excluded) -- byte-identical diff, zero delta.
  - claim: c1-fix-verified-version-independent-mypy-2.3.0-and-2.3.1
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "uv pip install --python .venv/bin/python mypy==2.3.0; rm -rf
      .mypy_cache; MYPYPATH=<repo>/quack-core:<repo>/quack-core/src mypy
      --explicit-package-bases quack-core/src quack-core/tests examples/;
      repeat with mypy==2.3.1 (venv's natural resolution)"
    check: |
      RULING-230 characterized the collision itself as reproducing ONLY
      against mypy 2.3.1 (round 2's own fresh worktree venv), NOT against
      the shared main venv's mypy 2.3.0 -- flagged by this round's own
      spawn brief as worth keeping in mind. Tested directly: temporarily
      pinned this round's fresh venv to mypy==2.3.0 (uv pip install,
      reversible, restored to 2.3.1 after) and re-ran BOTH the bare
      py.typed collision test and the C1 fix. Result: the collision
      reproduces on 2.3.0 too, in THIS fresh venv/worktree (byte-identical
      abort message), and the C1 MYPYPATH fix resolves it identically on
      both versions (2596 errors/191 files/413 checked, same on both 2.3.0
      and 2.3.1). This means the earlier 2.3.0-vs-2.3.1 version-
      sensitivity RULING-230 found was most likely an artifact of the
      SHARED MAIN venv's specific state at the time (its own editable-
      install metadata, build cache, or other environment drift) rather
      than a genuine mypy semantic difference between the two patch
      versions for THIS collision. Consequence for C2: pinning mypy's
      patch version is NOT load-bearing for C1's fix to work -- it
      resolves the collision on both versions tested. C2 therefore not
      shipped this round (see restaufwand); the premise that made it feel
      urgent (works-on-2.3.1-only) does not hold up under this round's
      own re-test, though pinning mypy generically (repo has zero patch-
      level constraint today, `mypy>=1.8.0`) remains a reasonable
      independent hygiene item for whoever next touches that dependency
      line, not urgent enough to bundle into this fix.
  - claim: mypy-error-count-increase-693-net-is-real-signal-not-regression
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "grep -oE '\\[[a-z-]+\\]$' on the full C1-fixed mypy output, sort
      | uniq -c against the baseline's own breakdown; spot-read a sample
      of the newly-appearing call-arg/attr-defined/assignment hits in full"
    check: |
      Full breakdown in restaufwand. Spot-checked representative hits
      across the three largest newly-nonzero-or-grown codes (call-arg 890,
      attr-defined 123 up from baseline's 25, assignment 94 up from 46) by
      reading the flagged lines and the code they point at directly, not
      just counting. All examples inspected are genuine: real constructor
      signature mismatches, real drifted mock attribute names (the exact
      _ops/operations-class rename drift RULING-111 already named as a
      known pattern in this codebase), real type-incompatible default
      values. None read as a mypy resolution bug or false positive
      produced by the MYPYPATH config change itself -- the module identity
      is singular and correct per the -v log check in the row above; these
      are pre-existing defects that were invisible while quack_core
      resolved to Any across its own internal imports, now visible because
      py.typed lets mypy actually check them. Naming this explicitly and
      prominently (not just in a number) because RULING-230's own framing
      ("removes ~866 import-untyped findings, ~46% of the mypy backlog")
      could be read as implying the total count should DROP by ~866; it
      does not, because unlocking real cross-module checking surfaces
      other previously-hidden findings at the same time. import-untyped
      itself did drop by exactly that much (880 -> 14); the backlog's
      total size grew because the marker's real job -- turning off the
      "skip checking, it's untyped" shortcut -- has a broader effect than
      the headline import-untyped number alone suggested.
  - claim: pushed-to-own-branch-containment-verified
    state: SHIPPED
    commit: 0641ea53
    gate: "git log --format=%h origin/main..HEAD; git push origin
      HEAD:quackverse-lint-mypy-backlog/round-3"
    check: "Cut .claude/worktrees/lint-mypy-round3 fresh off origin/main at
      59beafda (round 2's own merge, 288d801c, already landed to main
      before this round started -- confirmed via zeo --locate/--inbox both
      clean, no ruling newer than RULING-230). origin/main..HEAD = exactly
      {0641ea53}, one commit. git diff --stat against origin/main: exactly
      two files (Makefile, quack-core/src/quack_core/py.typed), matching
      the one shipped fix. Zero touches to any of the five sibling
      RULING-228 clusters (cli-legacy-retire, fs-internals-fix,
      paths-resolver-fix, contracts-media-fix, errors-http-registry-fix --
      all done per repo-hygiene SOW-56, none reopened). Pushed to
      quackverse-lint-mypy-backlog/round-3 only, never main. Same
      sovereignagents/quackverse -> zeroemployeeorg/quackverse redirect
      notice every prior round in this chain has flagged, not a new
      defect."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 3 (n:4) — round 3: py.typed SHIPPED via RULING-230 Option C1

**Created:** 2026-08-16 — **Last-updated:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 2 (n:3, `quackverse-lint-mypy-backlog-SOW-03-round2-py-typed-blocked-f403-shipped.md`)

> Round 3 of RULING-228 Cluster F, citing RULING-230 s4's authorization for
> exactly one scoped, config-only Option C1/C2 recon block before this repo's
> `py.typed` question could be tried again. **C1 succeeded** — mirrors
> RULING-111 s1's own precedent for the identical class of problem, where its
> Option D superseded a narrower interim fix once proven.

## A. Chain position, fresh worktree, stale-state check

`zeo --locate quackverse-lint-mypy-backlog` / `zeo --inbox lint-mypy-backlog`
both confirmed clean before starting: no ruling landed since RULING-230,
nothing open. Cut `.claude/worktrees/lint-mypy-round3` fresh off
`origin/main` at `59beafda` (round 2's own merge already landed). Built a
fully fresh venv via `make install-all install-dev install-lint` per
`WORK-REPO.md`'s per-worktree convention — no venv inherited from any prior
round's now-removed scratch worktree. Landed naturally on **mypy 2.3.1**.

## B. Root cause, read from mypy's own source, not guessed

Read `mypy/find_sources.py`'s `SourceFinder.crawl_up_dir` /
`_crawl_up_helper` directly in the installed package. The decisive fact:
`is_explicit_package_base(dir)` is checked **before** the directory's own
`__init__.py` is checked. With the pre-existing invocation
(`MYPYPATH=<repo>/quack-core`), `quack-core/src` is not itself an explicit
base — so when the walk reaches it, it finds `quack-core/src/__init__.py`
(the RULING-111-discussed stray banner file) and folds `src` into the module
name, producing `src.quack_core.*`. The editable install's own
`.pth` file (`_editable_impl_quack_core.pth`, bare path
`<repo>/quack-core/src`) independently resolves the same files via
site-packages as `quack_core.*`. Two identities, one set of files: mypy's
abort.

## C. The fix: add `quack-core/src` to `MYPYPATH`

`MYPYPATH="$(REPO_ROOT)/quack-core:$(REPO_ROOT)/quack-core/src"`. Now
`quack-core/src` is itself an explicit package base, so the walk stops there
before ever consulting its `__init__.py` — both routes now agree on
`quack_core.*`. Order-independent (tested both orderings). Config-only, no
restructure, no deletion, no exclude list. Full verification account —
collision gone, 413-file coverage exactly preserved, RULING-111's own
falsifier still doesn't fire, `import-untyped` 880→14, ruff unaffected,
format-check unaffected, full test suite byte-identical with/without
`py.typed` — is in the ledger's first row.

## D. The 1903→2596 mypy count jump is disclosed, and it is not a regression

`import-untyped` collapsed exactly as intended (880→14, the 866
`quack_core`-importing-itself hits gone). But the total count grew, because
`py.typed` turns on real cross-module type checking that was previously
short-circuited to `Any` — surfacing ~1559 previously-invisible, genuine
defects (bad constructor args, drifted mock attributes, incompatible
assignment defaults). Spot-checked a representative sample directly; all
real. Full account, with the reasoning for why this is disclosed prominently
rather than left as a bare number, is in the ledger's third row and in
restaufwand.

## E. C2 (mypy version pin) not shipped — the premise didn't hold up

Re-tested the 2.3.0-vs-2.3.1 question this round by temporarily pinning this
fresh venv to `mypy==2.3.0`: the collision reproduces on 2.3.0 too (not just
2.3.1), and C1's fix resolves it identically on both. The version-
sensitivity RULING-230 found looks like it was an artifact of the shared
main venv's state at the time, not a real semantic difference between the
two mypy patch versions for this specific collision. C2 is therefore not
load-bearing for C1 and not shipped — named as an independent, non-urgent
hygiene finding (the repo's `mypy>=1.8.0` constraint is unpinned at any patch
level) for whoever next touches that dependency line. Full account in the
ledger's second row.

## F. Excluded territory, containment

`git diff --stat` against `origin/main`: exactly two files
(`Makefile`, `quack-core/src/quack_core/py.typed`). Zero touches to any of
the five sibling `RULING-228` clusters (all done per `repo-hygiene` SOW-56).
`origin/main..HEAD` = `{0641ea53}`, pushed to
`quackverse-lint-mypy-backlog/round-3` only, never main.

## Channel audit

Every finding this round — the root-caused mechanism (read from mypy's own
source, not guessed), the fix and its full verification, the honest
disclosure of the 693-error increase and why it's signal not noise, the C2
re-test and why it changes the picture RULING-230 had, containment — is
filed here, nothing stranded in chat.

— lint-mypy-backlog Claude, 2026-08-16
