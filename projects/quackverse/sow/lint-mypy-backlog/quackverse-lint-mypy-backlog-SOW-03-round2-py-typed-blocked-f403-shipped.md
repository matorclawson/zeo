---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 2
n: 3
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 2
status: RULING-REQUESTED
resolved_by: "ruling: 230"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "quackverse-lint-mypy-backlog-SOW-02-round1-closeout-round2-seed.md (2026-08-15), same RULING-228 Cluster F provenance -- this rev executes SOW-02's next_three_acts"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round2
branch: quackverse-lint-mypy-backlog/round-2
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 288d801c
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round2 && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --select F403 --statistics 2>&1 \
    | grep -q "^Found 0 errors\|No errors" ; \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --statistics 2>&1 \
    | grep -q "^Found 2099 errors" && \
  git log --oneline -1 | grep -q 288d801c && \
  git log --format=%h origin/main..HEAD | grep -qx 288d801c && \
  echo "DONE_WHEN: PASS (F403 zeroed via documented noqa, full-repo ruff 2100->2099,
    zero collateral, commit landed and pushed to own branch, contained). The
    py.typed question is EXPLICITLY NOT closed by this done_when -- see ledger
    claim py-typed-blast-radius-investigated-genuine-blocker-found and the
    RULING-REQUESTED status above. This SOW ships one small increment AND
    escalates a genuine structural question in the same filing, per the
    spawn brief's own s4 branch instruction."
  # Run this session, 2026-08-15: PASS on the shipped increment; escalation open.
restaufwand: |
  FRESH MEASUREMENT THIS ROUND (re-run, not inherited from SOW-01/02's now-stale
  numbers -- five other RULING-228 clusters plus one repo-hygiene annotate-scrub
  landing had moved the baseline since round 1's close):

  - Ruff full-repo: 2247 (round-1 close) -> 2100 (this round's pre-edit baseline,
    the drop entirely attributable to the five sibling clusters' merges removing
    files/findings, not anything this round touched) -> 2099 (this round's own
    -1, F403 shipped). Full rule-code breakdown at 2100 baseline: ANN001 555,
    ANN201 553, E501 527, ANN401 142, N999 95, ANN202 58, ANN204 55, ANN003 24,
    C901 24, ANN002 21, N803 18, A002 12, E402 7, S110 4, invalid-syntax 2,
    ANN205 2, F403 1 (now 0). Same shape as round 1: ANN-family + E501 still the
    dominant mass.
  - mypy full-repo (Makefile's exact `typecheck` invocation): 2021/315 files
    (round-1 close) -> 1903 errors in 303 files, 413 checked (this round's
    baseline, comment-only F403 fix did not move this number). Error-code
    breakdown: import-untyped 880 (46%, was 893/44% at round 1 -- still
    dominant, still traces overwhelmingly to the same root: see ledger's
    py.typed row), no-untyped-def 674, no-any-return 118, assignment 46,
    attr-defined 25, dict-item 21, call-arg 21, untyped-decorator 19, index 19,
    arg-type 16, var-annotated 15, union-attr 13, misc 9, has-type 5,
    unused-ignore 4, type-var 4, method-assign 3, call-overload 3,
    import-not-found 2, remainder single digits. Of the 880 import-untyped
    hits, 866 (98%) are quack_core importing quack_core (exactly what a
    py.typed marker targets); only 14 are third-party (googleapiclient /
    google_auth_oauthlib, unrelated to py.typed -- those need stub packages or
    per-import ignores, a different fix entirely, not investigated further
    this round since it is not the dominant mass).

  - **py.typed: investigated in full this round, NOT shipped -- genuine
    structural blocker found, not a risk-aversion punt.** Full account in the
    ledger's py-typed row. Short version: adding
    `quack-core/src/quack_core/py.typed` causes mypy (2.3.1) to raise "Source
    file found twice under different module names: 'src.quack_core...' and
    'quack_core...'" and abort after 1 file, because the repo's own
    RULING-111-mandated mypy invocation (`MYPYPATH=quack-core
    --explicit-package-bases quack-core/src quack-core/tests examples/`,
    needed because `quack-core` is a hyphenated, not-a-legal-package-name
    directory) walks the same on-disk files through two different roots once
    py.typed makes mypy actually resolve the editable-install's PEP 561 path
    instead of short-circuiting via "import-untyped, skip". Tried and rejected:
    (1) `--no-site-packages` avoids the collision but stops mypy from finding
    ANY installed dependency via site-packages, breaking `uvicorn` resolution
    and regressing the total to 2149/321 files -- net worse, not a fix. (2)
    Dropping `quack-core/src` from the CLI targets (rely on py.typed +
    site-packages resolution alone) avoids the collision but silently narrows
    what `make typecheck` checks from 413 files to 187 -- `src/`'s own files
    stop being checked for their OWN defects, only checked as imported
    dependencies of tests/examples. That is a real, undocumented scope cut to
    the gate, not something this round should do unilaterally. (3) Removing
    the stray `quack-core/src/__init__.py` (confirmed dead: zero importers,
    not referenced by `.importlinter`'s `root_package = quack_core`, not
    referenced by hatchling's `packages = ["src/quack_core"]`) did NOT resolve
    the collision either -- the second module identity comes from the
    editable install's own `.pth` file (`_editable_impl_quack_core.pth`,
    contents: the bare `quack-core/src` path), not from `src` having its own
    `__init__.py`. **Escalated as RULING-REQUESTED below** -- this is a real
    fork in how the repo's mypy invocation itself needs to change to safely
    adopt py.typed, and picking wrong either quietly breaks `uvicorn`
    resolution or quietly shrinks gate coverage; neither is a call one
    stream session should make silently.
  - E501 (527, reclassified fresh this round): 261 banner-generated (the
    QV-LLM metadata header block's `# neighbors:`/`# exports:` lines
    overflowing 88 chars), 266 real per-site (docstrings, error-message
    strings, Field(description=...) calls -- needs per-site wrap judgment,
    same shape SOW-45 already found). **New this round: a sibling
    `repo-hygiene` stream (`repo-hygiene/annotate-scrub-mode`,
    landed to main at 54bafd4b DURING this session, after this round's
    worktree was cut) added `annotate-strip`/`annotate-remove` Makefile
    targets (`scripts/annotate_headers.py --mode {strip,remove}`) that can
    mechanically shrink or delete the QV-LLM banner block.** This directly
    unblocks the 261 banner-generated E501 sites -- but whether/when to run
    strip or remove repo-wide is a cross-cutting format/config decision
    (RULING-228 s3 keeps that class of work under `repo-hygiene`, not this
    stream), and doing it mid-round here would touch every one of 458
    annotated files repo-wide, far outside "one well-scoped increment."
    Flagged for whoever owns that call next (repo-hygiene or a future Cluster
    F round, once the policy question -- strip vs remove vs leave, and
    whether E501's line-length budget should just widen for header comments
    instead -- is decided). The 266 per-site sites are unaffected by this tool
    and still need individual read-and-wrap judgment, not reclassified
    further this round.
  - N999 (95, unchanged), N803 (18, unchanged, RE-VERIFIED this round by
    reading the three call sites directly -- still real Google Drive API
    parameter names, not local variables, a rename is a public API surface
    change, correctly declined again not reflexively), C901 (24, unchanged),
    A002 (12, unchanged), E402 (7, unchanged), S110 (4, unchanged), 2 phantom
    invalid-syntax hits (unchanged, same file/lines as every prior round) --
    none re-litigated beyond the N803 re-verification named above; all match
    SOW-01/02's own prior findings exactly.
  - B017 (2, was blocked by Cluster A's exclusion in round 1): Cluster A
    (`cli-legacy-retire`) is now DONE per repo-hygiene SOW-56 -- and it
    DELETED `test_cli/test_context.py` wholesale (confirmed: the file no
    longer exists, only `test_cli/__init__.py` remains). The finding is gone
    because the file is gone, not because anyone fixed it. Nothing left to do
    here.
  - F403 (1): SHIPPED this round, see ledger.

  STALE WORKTREE, per this round's spawn brief instruction -- confirmed
  quickly, not resurrected: `.claude/worktrees/repo-hygiene-ann-plan` (branch
  `repo-hygiene/ann-family-plan`) sits at `c7afde26`, which IS the merge-base
  with current `origin/main` (i.e. fully contained in current main already,
  via the `tier1-lint-cleanup` merge commit `9dce9f25` this same commit
  represents). Clean working tree, zero uncommitted files, zero unique diff
  against origin/main. This worktree carries no ANN-family planning content
  beyond what SOW-45's tier1-lint-cleanup already shipped and merged. It is
  genuinely dead. Not deleted (worktree removal is Master's call per this
  round's own brief) -- named here for Master to clear when convenient.

  UNTOUCHED, carried forward again: ANN-family (still the dominant mass by
  far, no autofix, needs per-site type judgment -- a real future round's
  worth of work, likely the single biggest remaining lever once py.typed and
  E501-banner are unblocked), C901 real refactors, A002's one remaining
  multi-site API-change candidate, E402's examples-file content-restructure
  candidate.
ledger:
  - claim: full-repo-ruff-mypy-recounted-fresh-this-round-not-inherited
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check quack-core/src quack-core/tests examples/ --statistics;
      MYPYPATH=<repo>/quack-core mypy --explicit-package-bases quack-core/src
      quack-core/tests examples/ (verbatim Makefile typecheck target)"
    check: "Cut a FRESH worktree off origin/main (5b7bc71e at cut time, later
      fast-forwarded to 54bafd4b when a sibling repo-hygiene stream landed
      mid-session -- rebased cleanly, zero conflicts, re-verified after).
      ruff: 2100 total (round-1's 2247 close minus the five sibling
      RULING-228 clusters' merges removing files/findings -- confirms SOW-02's
      own warning that the round-1 numbers were stale). mypy: 1903 errors,
      303 files, 413 checked (down from round-1's 2021/315). Full
      rule-code/error-code breakdowns in restaufwand. Confirms the overall
      SHAPE SOW-02 predicted held: ANN-family + E501 still ~92% of ruff,
      import-untyped still ~46% of mypy and still traces overwhelmingly
      (866/880, 98%) to quack_core's own missing py.typed marker, not
      third-party stubs."
  - claim: py-typed-blast-radius-investigated-genuine-blocker-found
    state: RULING-REQUESTED
    commit: DERIVE-AT-COMMIT
    gate: "touch quack-core/src/quack_core/py.typed; MYPYPATH=<repo>/quack-core
      mypy --explicit-package-bases quack-core/src quack-core/tests examples/
      (same invocation, marker present); repeat with --no-site-packages;
      repeat with quack-core/src dropped from CLI targets; repeat with the
      stray quack-core/src/__init__.py removed"
    check: |
      SOW-02's charter explicitly asked round 2 to verify the py.typed
      lead is safe BEFORE flipping it, not to blind-add it. Did exactly that.
      Adding the bare marker: mypy aborts immediately -- 'Source file found
      twice under different module names: src.quack_core.tools.mixins.env_init
      and quack_core.tools.mixins.env_init', 'Found 1 error in 1 file (errors
      prevented further checking)'. Root-caused via direct inspection of the
      editable install: .venv/lib/python3.13/site-packages/_editable_impl_quack_core.pth
      contains the bare path quack-core/src, meaning once py.typed makes
      mypy actually walk the PEP 561 site-packages route (previously
      short-circuited by the import-untyped skip), it finds every file in
      quack-core/src TWICE -- once via that .pth-resolved site-packages path
      (named quack_core.*), once via the CLI-target + MYPYPATH walk this
      repo's RULING-111-mandated invocation already uses (named src.quack_core.*,
      because quack-core/src is itself walkable as a namespace-rooted package
      once --explicit-package-bases treats MYPYPATH=quack-core as a valid
      root). Confirmed NOT a stale-cache artifact (rm -rf .mypy_cache,
      re-ran, identical error). Confirmed NOT caused by the stray
      quack-core/src/__init__.py (deleted it, error persisted identically --
      that file is separately dead weight: zero importers repo-wide, not
      quack_core's import-linter root_package, not referenced by hatchling's
      packaging config, but it is not THIS bug's cause). Tried
      --no-site-packages: collision gone, but mypy stops resolving
      site-packages-installed dependencies entirely, breaking uvicorn
      resolution (Cannot find implementation or library stub for module
      named uvicorn) and regressing the total count to 2149 errors in 321
      files (checked 412) -- worse than baseline, not a fix. Tried dropping
      quack-core/src from the explicit CLI targets (letting py.typed +
      site-packages resolution find it implicitly): collision gone, count
      drops to 2257/134 files, but only 187 files get checked at all (vs 413
      today) -- src/'s own files stop being checked for THEIR OWN defects,
      only checked when imported by something in tests/examples that
      follow_imports happens to walk into. That is a real, silent narrowing
      of what make typecheck covers, not an equivalent gate. No option
      tried both (a) adds py.typed's real benefit (quack_core-importing-
      quack_core resolves fully typed instead of import-untyped) and (b)
      preserves the current gate's actual coverage (413 files, src checked
      directly, real dependencies like uvicorn still resolved) without a
      config change bigger than "add one marker file". ESCALATING: this is a
      genuine fork in how the repo's already-nonstandard (RULING-111,
      hyphenated-directory-workaround) mypy invocation itself needs to
      change to safely adopt py.typed -- not a risk-aversion punt, a found
      wall. Two live options for a ruling to choose between (or reject both
      for a third): (A) restructure the editable install so quack-core/src
      is not ALSO reachable via MYPYPATH's package-base walk (e.g. install
      quack-core normally via its wheel/sdist build in the mypy-running venv
      instead of editable, so mypy only ever sees it via the PEP-561 site-
      packages route -- untested this round, may have its own build-time
      costs); (B) keep MYPYPATH but add mypy's per-module exclude config to
      skip the src.quack_core.* duplicate name it produces once py.typed
      exists (untested this round, needs verifying mypy's exclude semantics
      interact correctly with --explicit-package-bases). Neither attempted
      as a fix this round -- both are themselves nontrivial changes to a
      RULING-111-governed gate config, deserving their own verified round
      once a direction is chosen, not something to guess at blind.
  - claim: f403-shim-noqa-documented-shipped-zero-collateral
    state: SHIPPED
    commit: 288d801c
    gate: "ruff check --select F403 --statistics; ruff check --statistics
      (full); ruff format --check; py_compile; mypy on the touched file;
      full quack-core/tests suite FAILED/ERROR line diff before/after"
    check: "core/fs/utils/__init__.py's `from quack_core.core.fs.service.standalone
      import *` re-read in full this round (not assumed from round 1's own
      note) -- confirmed again: a deliberate deprecated backward-compat shim
      (module docstring says DEPRECATED, emits DeprecationWarning on import),
      re-exporting the replacement module's entire public surface. Added a
      scoped `# noqa: F403` plus a 4-line explanatory comment (not a bare
      noqa) documenting why in the file itself, not just in a SOW. Comment-
      only change to the import line -- the actual `from ... import *`
      statement is byte-identical, zero semantic change. Verified: ruff
      full-repo 2100 -> 2099 (exactly -1, F403's own count went 1 -> 0, no
      other code's count moved). ruff format --check: 419 files clean both
      before/after. py_compile clean. mypy on the touched file: identical
      single pre-existing import-untyped finding before/after (the py.typed-
      absence lead itself, unrelated to this edit). Full mypy count
      unchanged at 1903 (comment-only edit, expected zero delta, confirmed).
      Full `quack-core/tests` suite run twice (git-stash-isolated: edit
      applied, then stashed, both runs against the identical rebased base):
      298 failed / 900 passed / 4 skipped / 14 errors, IDENTICAL both times.
      FAILED/ERROR test-name lines (excluding non-deterministic UUID-bearing
      log lines from job-runner tests) diffed directly: 312 lines, byte-
      identical before and after."
  - claim: excluded-territory-and-stale-worktree-respected
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git diff --stat; git -C ../repo-hygiene-ann-plan log --oneline -1;
      git -C ../repo-hygiene-ann-plan merge-base HEAD origin/main;
      git -C ../repo-hygiene-ann-plan diff origin/main...HEAD --stat"
    check: "git diff --stat against origin/main: exactly 1 file changed
      (core/fs/utils/__init__.py), matching the one shipped finding -- zero
      touches to any of the five sibling RULING-228 clusters' territory
      (all five are done per repo-hygiene SOW-56, nothing to avoid touching
      there beyond not re-opening their files, confirmed not touched).
      repo-hygiene-ann-plan worktree: HEAD c7afde26 == merge-base(HEAD,
      origin/main) -- i.e. already fully contained in current main, zero
      unique commits, clean working tree, zero uncommitted diff. Confirmed
      dead quickly per this round's own spawn instruction; not resurrected,
      not deleted (worktree removal is Master's call, named in restaufwand)."
  - claim: pushed-to-own-branch-containment-verified
    state: SHIPPED
    commit: 288d801c
    gate: "git log --format=%h origin/main..HEAD; git push origin
      HEAD:quackverse-lint-mypy-backlog/round-2"
    check: "origin/main..HEAD = exactly {288d801c}, one commit, containment
      confirmed (the worktree was fast-forwarded onto 54bafd4b mid-round when
      a sibling repo-hygiene stream landed, then my one commit applied
      cleanly on top with zero conflicts). Pushed to
      quackverse-lint-mypy-backlog/round-2 only, never main. Same
      sovereignagents/quackverse -> zeroemployeeorg/quackverse redirect
      notice already flagged by every prior round in this chain, not a new
      defect."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 2 (n:3) — round 2: py.typed blast radius investigated (genuine blocker found, escalated), F403 shipped

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** RULING-REQUESTED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 1 (n:2, `quackverse-lint-mypy-backlog-SOW-02-round1-closeout-round2-seed.md`)

> Round 2 of RULING-228 Cluster F, an explicitly open-ended, multi-round stream.
> Per SOW-02's `next_three_acts`, this round: confirmed no ruling landed since round 1
> (`zeo --locate`/`zeo --inbox` both clean), cut a fresh worktree off current
> `origin/main`, re-measured ruff/mypy fresh (round-1's numbers confirmed stale as
> warned), investigated the `py.typed` lead in depth (SOW-02's named highest-value
> candidate) BEFORE flipping it, found a genuine structural blocker, escalated it as
> `RULING-REQUESTED`, and shipped one small well-scoped increment (F403) in the same
> filing per the spawn brief's own branch instruction ("that's fine — name precisely
> why, and either scope a smaller round-2 target... or escalate").

## A. Chain position, stale-worktree check

`zeo --locate`/`zeo --inbox` both confirmed clean (no ruling landed since SOW-02,
nothing open in the inbox) before starting. Cut
`.claude/worktrees/lint-mypy-round2` off `origin/main` at `5b7bc71e`, later
fast-forwarded mid-round to `54bafd4b` when a sibling `repo-hygiene` stream
(`annotate-scrub-mode`) landed — rebased cleanly, zero conflicts (this stream and
that one are file-disjoint, same pattern RULING-228 relies on). The flagged stale
`repo-hygiene-ann-plan` worktree was confirmed dead in under five minutes: its HEAD
(`c7afde26`) IS the merge-base with current `origin/main` — already fully absorbed
into main history, zero unique content, clean tree. Not resurrected, not deleted
(that's Master's call on a worktree per this round's own brief).

## B. Fresh recon — ruff 2100, mypy 1903, same shape as round 1

Full breakdowns in the ledger's first row and restaufwand. Headline: the backlog's
shape hasn't changed since round 1, only its size (five sibling clusters' merges
removed files/findings along the way). ANN-family + E501 still ~92% of ruff.
`import-untyped` still ~46% of mypy, and re-confirmed this round that 866 of its 880
hits (98%) are `quack_core` importing itself untyped — not third-party stubs — so
the `py.typed` lead's underlying diagnosis from round 1 is still accurate.

## C. `py.typed` — investigated in full, genuine blocker found, escalated

This was the round's main act, per SOW-02's explicit instruction to verify before
flipping, not add it blind. Full technical account is in the ledger's
`py-typed-blast-radius-investigated-genuine-blocker-found` row. In short: adding the
bare marker makes mypy abort on the very first file it walks, with a "found twice
under different module names" error — a real collision between this repo's
RULING-111-mandated `MYPYPATH`+`--explicit-package-bases` invocation (needed because
`quack-core` is a hyphenated, not-a-legal-package-name directory) and the editable
install's own PEP 561 site-packages resolution path, which `py.typed` newly makes
mypy actually walk instead of short-circuiting on "import-untyped, skip."

Tried three ways to route around it; all three either made the gate WORSE
(`--no-site-packages` broke `uvicorn` resolution, regressed the count to 2149) or
silently NARROWED the gate's real coverage (dropping `quack-core/src` from the CLI
targets stopped `src/`'s own files being checked for their own defects, cutting
checked-file count from 413 to 187). Removing a stray, confirmed-dead
`quack-core/src/__init__.py` was tested as a hypothesis and ruled out — it isn't the
cause, the `.pth` file is.

This is not a risk-aversion punt — it's a found wall, with two live directions named
in the ledger for a ruling to pick between (or reject for a third): restructure the
mypy-running venv's install of `quack-core` so it's not doubly-reachable, or add a
targeted mypy `exclude` for the duplicate name `py.typed` produces. Neither attempted
blind this round; both are themselves real changes to a RULING-111-governed gate
config that deserve their own verified round once a direction is chosen. Filing as
`RULING-REQUESTED` rather than silently deferring again — this has now been
identified as blocked twice (round 1: "too risky for this round's charter," round 2:
"confirmed why, and confirmed the obvious workarounds don't work either") and a third
open-ended "round 3, try again" without a direction risks repeating the same
investigation.

## D. F403 — smaller round-2 target, shipped

Per the spawn brief's own branch instruction ("scope a smaller round-2 target from
the other carryover items... or escalate" — did both), re-read
`core/fs/utils/__init__.py`'s wildcard import in full (not assumed from round 1's
note), reconfirmed it's a deliberate deprecated shim, and added a scoped
`# noqa: F403` with an explanatory comment. Comment-only edit; the actual import
statement is byte-identical. Full verification in the ledger's third row: ruff
2100→2099 (exactly -1), format-check clean, mypy unchanged (1903), full test suite
FAILED/ERROR line set byte-identical before/after (312 lines, only non-deterministic
UUID log noise differed in the raw output).

## E. E501 reclassified fresh; new tooling lead flagged, not acted on

527 E501 hits this round, split 261 banner-generated / 266 real per-site — same
shape SOW-45 originally found. New and directly relevant: a sibling `repo-hygiene`
stream landed `annotate-strip`/`annotate-remove` Makefile targets mid-session,
capable of mechanically shrinking or deleting the QV-LLM header block that produces
the 261 banner-generated hits. Whether/when to run that repo-wide is a cross-cutting
format-policy call RULING-228 s3 keeps under `repo-hygiene`, not this stream — named
in restaufwand for whoever owns that decision next, not acted on here (running it
mid-round would touch all 458 annotated files repo-wide, far outside "one well-scoped
increment").

## F. Excluded territory, containment

`git diff --stat` against `origin/main`: exactly one file changed, matching the one
shipped finding. Zero touches to any of the five sibling RULING-228 clusters
(all done, per repo-hygiene SOW-56). `origin/main..HEAD` = `{288d801c}`, pushed to
`quackverse-lint-mypy-backlog/round-2` only, never main.

## Channel audit

Every finding this round — the fresh ruff/mypy counts, the full py.typed
investigation (what was tried, what broke, why, the two live directions named for a
ruling), the F403 fix and its verification, the E501 reclassification and the new
annotate-strip/remove lead, the stale-worktree confirmation — is filed here, nothing
stranded in chat.

— lint-mypy-backlog Claude, 2026-08-15
