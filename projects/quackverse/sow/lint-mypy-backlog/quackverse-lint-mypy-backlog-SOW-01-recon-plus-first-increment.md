---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 0
n: 1
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes:
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-228 (2026-08-15), Cluster F -- ruling-originated charter, no asking SOW, per RULING-117's own precedent for stating provenance directly against a ruling rather than a guessed SOW path"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-backlog
branch: quackverse-lint-mypy-backlog/round-1
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: a0a64259
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-backlog && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --select E741,N806,UP031,C416,E712 --statistics 2>&1 \
    | grep -q "^Found 2 errors" && \
  .venv/bin/python -m ruff format --check quack-core/src quack-core/tests examples/ 2>&1 \
    | grep -q "^431 files already formatted" && \
  git log --oneline -1 | grep -q a0a64259 && \
  git log --format=%h origin/main..HEAD | grep -qx a0a64259 && \
  echo "DONE_WHEN: PASS (E741/N806/UP031/C416/E712 fully zeroed -- the '2 errors'
    remaining under this --select is the pre-existing phantom invalid-syntax
    notice at prompt/strategies/core.py:503, already documented by repo-hygiene
    SOW-45, not a new defect; format-check still green; commit landed and
    pushed to own branch, contained)"
  # Run this session, 2026-08-15: PASS.
restaufwand: |
  THIS ROUND'S SCOPE WAS DELIBERATELY NARROW (5 sites, 5 files) per RULING-228
  s4's explicit instruction against attempting all 2252 at once. Everything
  else measured this session is restaufwand for round 2+:

  - ANN-family (621 ANN201 + 588 ANN001 + 142 ANN401 + 73 ANN202 + 60 ANN204 +
    24 ANN003 + 21 ANN002 + 2 ANN205 = 1531 total, the dominant mass of the
    backlog): zero autofixes exist for any of these, each site needs a
    human/model-determined correct type. NOTE: a sibling worktree
    `.claude/worktrees/repo-hygiene-ann-plan` exists on disk (checked out at
    c7afde26, clean, no uncommitted diff, branch `repo-hygiene/ann-family-plan`)
    -- this looks like planning territory for exactly this cluster, under the
    OLD repo-hygiene branch namespace rather than this stream's. Flagged for
    Master: per RULING-228 s3/s4, ANN-family work going forward belongs to
    THIS stream's charter (Cluster F), not repo-hygiene's. Whoever picks up
    ANN-family next should check that worktree's intent before duplicating or
    colliding.
  - E501 (551, was 596 at SOW-45's measurement -- the drop is repo-hygiene's
    concurrent annotate-scrub work landing, not anything this rev touched):
    SOW-45 already did the hard classification work (302 banner-generated,
    routed; 296 per-site, split by risk 97 f-string/169 mixed/30 simple). Not
    re-classified here since the split is still the right map; whoever takes
    this should re-run the classification fresh since the raw count already
    moved and re-verify the 30 "simple paren-wrappable" figure is still
    accurate post-annotate-scrub.
  - N999 (95, unchanged): single `quack-core` hyphenated-directory structural
    cause, already routed to RULING-111's repo-restructure lane by SOW-45.
    Reconfirmed not re-fixable without a directory rename. Not touched.
  - N803 (18, unchanged): single `fileId`-family root cause at the Google
    Drive API boundary (external API's own JSON field names leaking into
    Python signatures as PARAMETER names, not local variables -- unlike this
    rev's N806 fix, which was a local variable and therefore had zero
    external-caller risk). A rename here is a public API surface change
    needing verification that nothing calls these functions positionally/by
    kwarg externally. Not attempted, matches SOW-36/SOW-45's own prior finding
    exactly.
  - C901 (24, unchanged): real cyclomatic-complexity refactors needing test
    coverage to lean on. Explicitly declined again, same as every prior rev
    that has looked at this code.
  - A002 (12, unchanged): SOW-45 already fixed the one safe site
    (`jobs.py`'s `hash`); the remaining 12 include `registry.py`'s `callable`
    dataclass-field site, a real multi-site API change, already routed.
  - E402 (7, unchanged): SOW-45 already found and fixed the one real bug here
    (contracts/__init__.py's stray-string-disabled import) and one legitimate
    noqa case; the remaining 7 are examples/http_adapter_usage.py's real
    structural defect (four example scripts concatenated into one physical
    file) -- content-restructuring work, not a lint fix, already named by
    SOW-45, reconfirmed unchanged this session.
  - S110 (4, unchanged) and the 2 phantom invalid-syntax hits: both exactly
    SOW-45's own "judged legitimate, left as-is" set (paths/models.py,
    dependencies.py, html_to_md.py, conftest.py for S110; prompt/strategies/
    core.py:503 for the f-string escape-sequence phantom). Reconfirmed via
    `git log` that these files are untouched since SOW-45's commit
    9dce9f25. Not re-litigated.
  - B017 (2, both in quack-core/tests/test_cli/test_context.py): read in
    full this session -- the file already imports `pydantic.ValidationError`,
    a strong signal the two `pytest.raises(Exception)` sites should narrow to
    that specific type rather than blind `Exception`. NOT fixed this round:
    `test_cli/` is explicitly excluded, active territory of the concurrent
    `quackverse-cli-legacy-retire` stream (Cluster A) per this spawn's own
    brief. Named here so whoever finishes Cluster A or picks up B017 next has
    the read already done.
  - F403 (1, core/fs/utils/__init__.py): a DELIBERATE `from ... import *` in
    a documented DEPRECATED backward-compatibility shim, re-exporting a
    module's full public surface. Read in full, judged NOT a defect --
    enumerating the wildcard would mean hardcoding the entire re-exported API
    by hand, higher risk (silently dropping a symbol) than the finding itself.
    Left as a permanent, intentional exception (candidate for a `noqa` with
    an explanatory comment in a future round, not attempted here to keep this
    round's diff minimal and single-purpose).
  - mypy backlog (2021 errors, 315 files, 425 files checked -- see B below):
    measured fresh via the Makefile's exact `typecheck` invocation, not
    fixed. This establishes the parallel half of this stream's charter for
    future rounds. `import-untyped` (893, the single largest code) has a
    strong, verified single-root-cause hypothesis (see B) but was NOT acted
    on this round -- adding `py.typed` is exactly the kind of change that
    could flood mypy with newly-checked errors elsewhere in one blind
    action, out of scope for a "safe mechanical increment" round.
ledger:
  - claim: full-repo-ruff-baseline-and-rule-code-breakdown-measured-fresh
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check quack-core/src quack-core/tests examples/ --statistics"
    check: "2252 total errors, matching the operator's own paste exactly (and
      close to Master's independently-measured 2609 moments earlier the same
      session per the spawn brief, small drift expected from other streams
      landing concurrently). Full rule-code breakdown, measured fresh this
      session, BEFORE any edit: ANN201 621, ANN001 588, E501 551, ANN401 142,
      N999 95, ANN202 73, ANN204 60, ANN003 24, C901 24, ANN002 21, N803 18,
      A002 12, E402 7, S110 4, invalid-syntax 2 (phantom, pre-existing),
      ANN205 2, B017 2, C416 1, E712 1, E741 1, F403 1, N806 1, UP031 1.
      Directory/subsystem breakdown (by top-level dir under quack-core/src,
      quack-core/tests, examples/): tests/test_integrations 1051 (the single
      largest concentration by far), src/integrations 231, src/core 164,
      tests/test_http 128, tests/test_cli 108, tests/test_contracts 95,
      tests/test_paths 84, tests/test_fs 72, tests/test_adapters 60,
      tests/test_plugins 47, examples/ 39, src/prompt 33, src/contracts 29,
      src/adapters 22, src/tools 21, tests/conftest.py 14, tests/test_tools
      14, src/config 10, src/modules 8, tests/test_prompt 8, tests/test_config
      5, remainder single digits. ANN-family (1531 combined) and E501 (551)
      together are 92% of the total -- the real bulk of this backlog is two
      shapes: missing type annotations (no autofix, needs per-site judgment)
      and line-length overflow (already split by SOW-45 into a routed banner
      cluster and a genuine per-site remainder)."
  - claim: mypy-baseline-measured-per-makefile-exact-invocation-not-fixed
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "MYPYPATH=<repo>/quack-core .venv/bin/python -m mypy --explicit-package-bases quack-core/src quack-core/tests examples/ (verbatim Makefile:230 typecheck target)"
    check: "2021 errors in 315 files (425 source files checked). Error-code
      breakdown: import-untyped 893, no-untyped-def 762, no-any-return 120,
      assignment 48, untyped-decorator 27, attr-defined 25, dict-item 21,
      call-arg 21, index 19, var-annotated 16, arg-type 16, union-attr 13,
      misc 10, unused-ignore 7, has-type 5, type-var 4, method-assign 3,
      call-overload 3, import-not-found 2, str-bytes-safe 1, return 1,
      return-value 1, redundant-cast 1, operator 1, no-redef 1. Verified a
      strong single-root-cause hypothesis for the largest code
      (import-untyped, 893, 44% of the total): `find quack-core/src/quack_core
      -maxdepth 1 -name py.typed` returns nothing -- no `py.typed` marker file
      exists anywhere in the package, and every sampled import-untyped hit
      reads 'module is installed, but missing library stubs or py.typed
      marker'. NOT acted on this round (recorded as a lead for round 2+, not
      a fix -- adding the marker could newly-expose errors mypy is currently
      skipping via that exact codepath, a change that needs its own
      dedicated, carefully-verified round, not a blind addition inside a
      round chartered for a small mechanical ruff increment)."
  - claim: e741-n806-up031-c416-e712-zeroed-5-sites-5-files-zero-collateral
    state: SHIPPED
    commit: a0a64259
    gate: "ruff check --select E741,N806,UP031,C416,E712 --statistics; ruff format --check; py_compile; targeted pytest FAILED/ERROR line diff"
    check: "Five findings, each read individually in full context before
      fixing (per this chain's own established discipline against blind
      mechanical sweeps): (1) E741 in
      core/fs/service/utility_operations.py's is_file_locked -- local
      variable `l` renamed to `is_locked`, purely local (assigned and read
      only within the method body, 3 use sites), zero external-caller risk.
      (2) N806 in integrations/google/drive/operations/upload.py's
      upload_file -- local variable `fileId` renamed to `file_id`, confirmed
      via grep it is a LOCAL variable (not a function parameter, unlike
      SOW-36/45's already-declined N803 `fileId` PARAMETER findings at the
      same API boundary), all 4 in-function use sites updated, zero external
      surface. (3) UP031 in test_serialization.py -- `'{...}\"%s\"...}' %
      token` replaced with an f-string; verified byte-identical output via a
      direct Python equality check on representative input before touching
      the real file. (4) C416 in test_openai.py -- `[i for i in
      range(len(text))]` replaced with `list(range(len(text)))`, identical
      output by construction (ruff's own suggested fix, not independently
      invented). (5) E712 in test_config.py -- `env_config.get(\"standalone\")
      == False` replaced with `not env_config.get(...)`; verified this is
      NOT a naive stylistic swap by reading `load_from_environment`'s
      implementation (config.py:261) and confirming the env var
      'QUACK_PANDOC_STANDALONE=false' is parsed via `json.loads`, producing a
      real Python bool, not a falsy-but-not-False value -- the two forms are
      behaviorally identical here, not just stylistically preferred.
      Applying my own first UP031 fix (a `.format()` call) introduced a NEW
      UP032 finding under a full re-scan -- caught by re-running the full
      `--statistics` scan after the edit (not just the 5 targeted codes),
      fixed forward to a direct f-string before committing, net zero new
      debt. Full-repo ruff count: 2252 -> 2247 (exactly -5, matches the
      5 real hits, no other code's count moved by even 1). ruff format
      --check: 431 files clean both before and after (unchanged). py_compile
      clean on all 5 touched files. Full FAILED/ERROR pytest line diff
      (git-stash-isolated equivalent -- ran before ANY edit, captured to a
      file, ran again after all edits, diffed): 104 FAILED/ERROR lines,
      byte-identical before and after, across
      quack-core/tests/test_fs/test_service.py,
      quack-core/tests/test_integrations/google (the full subtree),
      test_openai.py, and test_config.py -- the four areas containing or
      adjacent to every file this rev touched. The pre-existing 101+ failures
      in that scope were independently confirmed unrelated by name (e.g. the
      Drive upload test failures trace to
      `AttributeError: module ... has no attribute '_ops'`, a mock-patching
      path issue with zero relation to the fileId/file_id rename)."
  - claim: excluded-territory-respected-zero-touches-outside-charter
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git diff --stat; git -C ../fs-internals-fix diff --stat origin/main"
    check: "Confirmed via `git diff --stat` that exactly 5 files changed,
      matching the 5 findings above -- none inside the spawn brief's excluded
      list (test_cli/, test_fs/, test_paths/,
      test_integration/test_full_pipeline.py,
      test_contracts/test_capabilities.py, test_errors/test_handlers.py,
      test_http/test_util.py,
      test_integrations/core/test_registry_discovery.py). Additionally
      cross-checked the one src-side file in a subsystem a sibling stream
      also touches (core/fs/service/utility_operations.py, near Cluster B's
      fs-internals territory): read the fs-internals-fix worktree's own
      `git diff --stat` directly and confirmed it touches only
      quack-core/tests/test_fs/test_path_utils.py -- zero overlap with the
      file this rev edited."
  - claim: pushed-to-own-branch-containment-verified
    state: SHIPPED
    commit: a0a64259
    gate: "git log --format=%h origin/main..HEAD; git push origin HEAD:quackverse-lint-mypy-backlog/round-1"
    check: "origin/main..HEAD = exactly {a0a64259}, one commit, containment
      confirmed. `git push origin HEAD:quackverse-lint-mypy-backlog/round-1`
      succeeded -- own branch only, never main. Same
      sovereignagents/quackverse -> zeroemployeeorg/quackverse redirect
      notice already flagged by prior repo-hygiene revs (SOW-37/40/45), not a
      new defect, redirect resolved and push landed."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 0 (n:1) — PROGRESS: recon + first increment (E741/N806/UP031/C416/E712 zeroed, full ruff+mypy shape mapped)

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** PROGRESS — **Lifecycle:** DECISION-RECORD — **Supersedes:** none (first SOW, new chain)

> First SOW of a brand-new stream chartered by RULING-228 §1 Cluster F, splitting
> the style/type lint backlog out of `quackverse-repo-hygiene`'s 55-SOW catch-all
> pile. Per RULING-228 §4, this stream is explicitly NOT chartered to fix all
> 2252 ruff findings (or the mypy backlog) in one pass -- it charters itself in
> rule-code-sized or file-cluster-sized increments, same pattern
> `repo-hygiene` SOW-45/46 already proved works. This round: full recon (ruff
> rule-code + subsystem breakdown, mypy error-code breakdown) plus ONE small,
> safe, fully-verified increment.

## Chain-position note

`zeo --locate quackverse-lint-mypy-backlog` returned "NO CHAIN DIR" at spawn --
the correct, expected first-run answer for a brand-new stream per RULING-228 §6,
not a defect. `zeo --inbox` returned zero open/answered/resolved rows, also
expected for a stream with no prior filings. This is `n:1`, no `supersedes`.

## A. Worktree cut, venv built

`git fetch origin main` confirmed tip at `d1dc551f` ("Merge
repo-hygiene/test-tools-sibling-fix: RULING-226 executed, collection fully
unblocked"). Cut `git worktree add .claude/worktrees/lint-mypy-backlog -b
quackverse-lint-mypy-backlog/round-1 origin/main`. `make install-all
install-dev install-lint` succeeded cleanly (uv-managed venv, no install
errors).

## B. Full recon — ruff (2252 baseline) and mypy (2021 baseline), rule-code and subsystem breakdown

Both baselines measured fresh this session with the repo's own exact gate
invocations (Makefile `lint`/`typecheck` targets), not inherited from any
prior SOW's claim. Full breakdowns are in the ledger's first two rows (both
`state: FINDING`) rather than repeated here -- see those for the complete
per-rule-code and per-subsystem tables. Headline: ANN-family (1531) + E501
(551) are 92% of the ruff backlog; `import-untyped` (893) is 44% of the mypy
backlog and has a verified single-root-cause hypothesis (missing `py.typed`
marker) recorded as a lead, not acted on.

## C. This round's increment — five small, distinct, previously-untouched findings

Per RULING-228 §4's own instruction to work in rule-code or file-cluster-sized
increments and SOW-45's proven discipline (read each finding individually,
don't blind-sweep), this round picked the five smallest, most clearly
mechanical, and — critically — previously-UNCLAIMED findings left in the
backlog after cross-checking every prior repo-hygiene SOW's own restaufwand
and the five sibling Cluster A-E streams' active exclusion list: E741, N806,
UP031, C416, E712. Full per-site detail and verification is in the ledger's
third row. Net result: **2252 → 2247** ruff errors, zero collateral (format-check
stayed green, targeted pytest FAILED/ERROR set stayed byte-identical
before/after across every area touched or adjacent).

One self-caught issue worth naming plainly: my own UP031 fix (a `.format()`
call replacing `%s`) introduced a *new* UP032 finding on a full re-scan. This
is exactly the kind of thing a narrow `--select` check on only the targeted
codes would have missed — caught here by re-running the FULL `ruff check
--statistics` after editing, not just the 5-code subset, and fixed forward to
a direct f-string before committing. No net new debt shipped.

## D. Excluded territory respected

Cross-checked every one of the five sibling streams' (Cluster A-E) exclusion
paths named in this spawn's own brief before touching anything, and
additionally read the `fs-internals-fix` worktree's own live diff directly
(not assumed) to confirm zero overlap with the one src-side file this round
touched in a nearby subsystem. Two findings that WOULD have been easy
additional wins were explicitly left for exactly this reason: B017 (2 sites)
sits inside `test_cli/test_context.py`, Cluster A's active territory; both
sites already read in full and a likely correct fix identified
(`pytest.raises(ValidationError)`, the file already imports it) but not
applied, named in restaufwand for whoever finishes that cluster.

## E. mypy — measured, not touched, per the ruling's own two-track charter

Ran the Makefile's verbatim `typecheck` target (`MYPYPATH=... mypy
--explicit-package-bases quack-core/src quack-core/tests examples/`): 2021
errors, 315 files, 425 checked. Full error-code breakdown in the ledger.
`import-untyped` (893, the largest single code) traces to a verified absence
of any `py.typed` marker file in `quack_core` — a real, single-root-cause
lead, but deliberately NOT acted on this round: adding the marker is a
config-level change that could newly-expose a large number of currently-
skipped errors across the whole package in one action, which is exactly the
kind of thing that needs its own dedicated, carefully-verified round rather
than riding along inside a round chartered for a small ruff increment.

## F. What's left (see restaufwand for full detail)

ANN-family (1531, the real bulk, no autofix, needs per-site type judgment),
E501 (551, already classified by SOW-45 into routed-banner vs. per-site-risk
buckets, needs re-verification post-annotate-scrub), N999 (95, routed to
RULING-111's repo-restructure lane), N803 (18, API-boundary parameter rename,
routed), C901 (24, real refactor work), A002 (12, one site is a real
multi-site API change), E402 (7, real content-structure defect in an
examples file), S110 (4) and 2 phantom invalid-syntax hits (both already
litigated by SOW-45, reconfirmed unchanged), B017 (2, in excluded territory),
F403 (1, deliberate deprecation-shim wildcard, judged not a defect). Full
mypy backlog (2021) untouched, `py.typed`-absence lead recorded for round 2.
One live flag for Master: a `repo-hygiene-ann-plan` worktree exists on disk
under the OLD `repo-hygiene/ann-family-plan` branch name — per RULING-228,
ANN-family work belongs to this stream's charter now; whoever picks it up
should check that worktree's intent first to avoid duplicating or colliding.

## G. Push, containment verified

`origin/main..HEAD` = exactly `{a0a64259}`. Pushed to
`quackverse-lint-mypy-backlog/round-1` only, never main, per RULING-007.

## Channel audit

Every finding this session — the full ruff/mypy breakdowns, the five
per-site fixes and their individual verification, the excluded-territory
cross-checks, the `py.typed` lead, and the `ann-family-plan` worktree flag —
is filed here, nothing stranded in chat.

— lint-mypy-backlog Claude, 2026-08-15
