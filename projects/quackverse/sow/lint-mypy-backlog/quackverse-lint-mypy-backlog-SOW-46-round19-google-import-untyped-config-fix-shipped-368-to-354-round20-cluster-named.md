---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 42
n: 46
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 45
status: HELD
resolved_by: "ruling: 251"
lifecycle: HANDOVER
issue_first: true
requested_by: "RULING-251 s3, spawning round19 fresh off origin/main toward
  the reconned google import-untyped cluster (14 findings, one root cause,
  scoped config fix) as target 1, fresh mypy recon as target 2, standing
  instructions to rebase every round and check make test's coverage number
  every round, not just at merge time"
standdown_cause: GATE-CLOSED
standdown_ground: "session pausing at a clean, gate-green commit (fc492f97)
  with no obstruction: no ruling-request is open, no chartered floor is
  unmet, coverage confirmed at the 90.07% floor per the every-round check,
  target 1 fully shipped, target 2 reconned and named -- explicit
  SPLIT RECOMMENDED per the SCOPE-REDUCTION PROHIBITION rather than a
  partial execution, since the named cluster is 59 findings across 21
  files, not small/low-risk."
next_three_acts: ["re-verify git merge-base origin/main HEAD fresh (every
  round, not just once)", "check all four gates fresh (lint, typecheck,
  test-fast, AND test/coverage) before any work", "execute the named
  IntegrationResult.error str-or-None narrowing cluster (s2 below, 59
  operator findings across 21 test files, one shared root cause) as
  round20's first target -- the mechanical Optional-narrowing idiom
  already established across rounds 17/18 applies directly"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round19-strict
branch: quackverse-lint-mypy-backlog/round19-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: fc492f97
done_when: |
  N/A -- this is a HELD/HANDOVER record. A continuing session's own SOW
  states its own done_when. The chain's own eventual target (0 mypy
  errors, coverage floor held) is unchanged.
restaufwand: |
  354 mypy strict errors remain (down from 368 at this round's start --
  14 cleared this round via one config commit, zero regressions, coverage
  held at 90.07% throughout). Trend: FALLING every round/session since
  round 10
  (842->619->532->507->496->445->444->414->401->391->368->354). Target 2's
  cluster (59 findings, 21 files) is reconned and named, not yet executed
  -- explicit scope decision, not a silent partial.
ledger:
  - claim: fresh-worktree-off-origin-main-round19
    state: SHIPPED
    commit: e38bb5b1
    gate: "git merge-base --is-ancestor e38bb5b1 HEAD; git fetch origin;
      make setup (fresh venv, since a new worktree carries no .venv);
      make lint; make typecheck; make test-fast; make test, all run fresh
      before any work"
    check: "Created .claude/worktrees/lint-mypy-round19-strict via git
      worktree add off origin/main (branch
      quackverse-lint-mypy-backlog/round19-strict), confirmed containing
      e38bb5b1 (origin/main's live tip at spawn, matching RULING-251 s1's
      own re-measure exactly). make setup completed clean (uv venv +
      install-all + install-dev). Fresh gates matched RULING-251's own
      live-measured numbers exactly before any local change: make lint 0
      errors, make typecheck 368 errors/96 files, make test-fast 1978
      passed/4 skipped/0 failed, make test (coverage) 90.07% PASS."
  - claim: google-import-untyped-config-fix-shipped
    state: SHIPPED
    commit: fc492f97
    gate: "make lint + make typecheck + make test-fast + make test
      (coverage), full depth, all four checked before considering this
      landing-ready; direct mypy invocation (the make typecheck recipe's
      own MYPYPATH/--explicit-package-bases command) run and diffed
      line-by-line before and after to positively confirm zero new errors,
      not just a matching total count"
    check: "Added the repo's first [[tool.mypy.overrides]] block
      (pyproject.toml, after the existing [tool.mypy] section) scoped to
      module = [\"googleapiclient.*\", \"google_auth_oauthlib.*\"] with
      ignore_missing_imports = true, per RULING-251 s1's recon and
      authorization -- no new dependency installed, no source file
      touched. Re-ran make typecheck: 368 -> 354 errors (96 -> 91 files,
      the 5 files whose only findings were import-untyped dropped out of
      the file count entirely). grep confirmed zero import-untyped
      findings remaining anywhere in the tree (was exactly 14, all under
      integrations/google, all googleapiclient.errors/discovery/http or
      google_auth_oauthlib.flow). Positive diff (comm -13 on sorted
      file:error-message lines, before vs after) confirmed EMPTY -- no
      new error line appeared anywhere, not just a matching count; exactly
      14 lines removed. warn_unused_ignores verified NOT to fire against
      the override block: the only 2 unused-ignore findings in the tree
      (test_discovery.py:285, test_auth.py:108, both pre-existing inline
      # type: ignore comments unrelated to this change) are byte-identical
      in the before and after runs -- RULING-251's own claim that
      warn_unused_ignores applies only to inline comments, not to
      [[tool.mypy.overrides]] blocks, behaviorally verified live, not
      trusted textually. make lint 0 errors (unchanged), make test-fast
      1978 passed/4 skipped/0 failed (unchanged), make test (coverage)
      90.07% (unchanged, expected for a config-only pyproject.toml edit
      touching zero covered lines)."
  - claim: round19-target2-recon-google-cluster-highest-value-named
    state: FINDING
    commit: fc492f97
    gate: "none -- recon finding, no code change; the commit cited is the
      state target 1 left the tree in, which target 2's recon was
      performed against"
    check: "Fresh make typecheck output (post target-1 fix, 354 errors/91
      files) clustered two ways: by file (highest single file is
      test_mail_service.py at 13, but fragmented across ~90 distinct
      files with no dominant single-file cluster) and by mypy error code
      (grep -oE the trailing [code] tag, sorted by count: operator 73,
      arg-type 42, attr-defined 36, index 30, assignment 29,
      no-any-return 28, dict-item 21, union-attr 20, ...). The operator
      bucket was then sub-clustered by message shape (sed normalizing the
      quoted type name): 59 of 73 are the IDENTICAL shape 'Unsupported
      right operand type for in (\"str | None\")', spanning 21 distinct
      test files under tests/test_integrations/{llms,google}/. Traced to
      root cause: grep of quack_core/integrations/core/results.py:32/78
      confirms error: str | None on the shared IntegrationResult-family
      base class; every one of the 59 sites is a test doing
      assert \"<substring>\" in result.error without narrowing error first
      (spot-checked test_base.py:109 directly -- same shape as the prior
      two rounds' own Optional-narrowing idiom, e.g. SOW-42's
      PathResult/StringResult fix and SOW-45's google/auth.py DataResult
      fix). This is the single highest-value cluster in the remaining
      surface: one shared root cause, one known-working fix idiom already
      proven twice in this chain, 59 findings cleared in one pass. A
      smaller adjacent 7-finding sub-shape (int compared against None,
      same llms/clients test files, e.g. test_mock.py:127/143/146) was
      also found and flagged as likely-adjacent but NOT conflated into
      the 59 count -- it may or may not fold into the same design
      decision, left for round20's own judgment. attr-defined (36) and
      arg-type (42) were also surveyed and found FRAGMENTED across many
      distinct message shapes with no comparable single dominant cause,
      confirming the operator/str-or-None cluster is the correct next
      target by the same recon methodology every prior round in this
      chain has used (cluster by shared root cause, not raw file count)."
  - claim: branch-pushed-clean
    state: SHIPPED
    commit: fc492f97
    gate: "git push -u origin quackverse-lint-mypy-backlog/round19-strict;
      git status --short; git branch -r --contains fc492f97; git
      merge-base --is-ancestor origin/main HEAD"
    check: "Pushed cleanly (new branch, plain push, not a force-push --
      nothing to override). Working tree clean at handover. origin/main
      re-fetched immediately before pushing: still at e38bb5b1, confirmed
      an ancestor of this branch's HEAD (no new merges landed on main
      mid-round; nothing to rebase onto). git branch -r --contains
      fc492f97 confirms origin/quackverse-lint-mypy-backlog/round19-strict
      carries the commit -- durability verified by the tool, not assumed
      from a local commit existing."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 42 (n:46) — round19: google import-untyped config fix shipped, 368 to 354, round20 cluster named

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 41 (n:45, round18 handover)

## 0 — session arc

RULING-251 spawned this round fresh off `origin/main` (`e38bb5b1`), directing the reconned
`google` `import-untyped` cluster (14 findings, one root cause, scoped `[[tool.mypy.overrides]]`
config fix) as target 1, and fresh mypy recon on the remaining surface as target 2.

1. **Booted per doctrine**: read CLAUDE.md, BOOT-SUBAGENT.md, RULING-251 and RULING-250 in full
   before any work. `zeo --locate` confirmed `n:46, supersedes:45` live, matching the spawn
   message exactly (no drift to report).
2. **Verified fresh ground truth** before any work: `git fetch origin` confirmed `origin/main`
   at `e38bb5b1`, matching both RULING-251's own re-measure and the spawn message. Created a
   fresh worktree/branch off it (round19 needs its own, distinct from round18's leftover
   worktree, per this chain's own naming convention). `make setup` (fresh venv). All four gates
   re-run fresh, matched RULING-251's own live-measured numbers exactly: lint 0, typecheck
   368/96, test-fast 1978/4/0, coverage 90.07%.
3. **Shipped target 1** (s1 below) — the scoped `[[tool.mypy.overrides]]` config fix, exactly as
   authorized, zero new dependencies, zero source-file edits.
4. **Fresh recon on target 2** (s2 below) — clustered the remaining 354-error surface by file and
   by error code, found the `operator`/`str | None` shape as the clear highest-value next
   cluster (59 findings, 21 files, one shared root cause), and made an **explicit scope
   decision**: name it for round20 rather than execute a partial version in this round, per the
   SCOPE-REDUCTION PROHIBITION — 59 findings across 21 files is not "small," and RULING-251's own
   instruction was to execute target 2 only if small/low-risk, else scope it clearly.
5. **Pushed the branch**, confirmed clean and durable, filed this handover.

## 1 — target 1: the google `import-untyped` cluster (368 → 354)

Per RULING-251 s1's own recon (already reconned before this round was spawned — this round's
job was to execute it, not re-discover it), all 14 `import-untyped` findings across the `google`
integration's src and test trees trace to one root cause: `googleapiclient` and
`google_auth_oauthlib` ship no `py.typed` marker and no bundled stubs.

**Verified live before trusting the ruling's recon**: re-ran the exact `make typecheck` recipe
(`MYPYPATH=... mypy --explicit-package-bases quack-core/src quack-core/tests examples/`) fresh on
this round's own worktree, grepped for `import-untyped`, confirmed exactly 14 findings, all under
`integrations/google`, all one of `googleapiclient.errors` / `googleapiclient.discovery` /
`googleapiclient.http` / `google_auth_oauthlib.flow` — byte-identical to RULING-251's own recon.

**The fix**: added the repo's first `[[tool.mypy.overrides]]` block, immediately after the
existing `[tool.mypy]` section in root `pyproject.toml`:

```toml
[[tool.mypy.overrides]]
module = ["googleapiclient.*", "google_auth_oauthlib.*"]
ignore_missing_imports = true
```

No new dependency (the `google-api-python-client-stubs` PyPI package was explicitly considered
and rejected by RULING-251 as unnecessary — not installed here either). No source file touched.
Same precedent shape as RULING-233's per-file `N803` ruff excludes for the same
`googleapiclient` boundary, cited in the comment above the block.

**Verification, all three of RULING-251's own named checks, done live not trusted textually**:
- (a) All 14 `import-untyped` findings under `integrations/google` gone: confirmed via
  `grep -c import-untyped` on the post-fix `make typecheck` output → `0`, tree-wide, not just
  scoped to the google path.
- (b) No NEW errors appeared: a **positive line-diff** (`comm -13` on sorted `file:error-message`
  lines, before vs. after, not just a matching total count) came back empty — zero new error
  lines anywhere; exactly 14 lines removed, matching 368 − 14 = 354 exactly. File count dropped
  96 → 91 (the 5 files whose only findings were `import-untyped` dropped out entirely).
- (c) `warn_unused_ignores = true` (existing in `[tool.mypy]`, line 111) does NOT fire against the
  new override: the tree carries exactly 2 `unused-ignore` findings both before and after this
  change (`test_discovery.py:285`, `test_auth.py:108`), both pre-existing inline
  `# type: ignore` comments unrelated to this fix, byte-identical in both runs. This behaviorally
  verifies RULING-251's own textual claim ("the two are different mechanisms and do not
  conflict") rather than trusting it as written — the ruling itself flagged this as needing live
  verification, not just citation.

Remaining three gates re-run and confirmed clean: `make lint` 0 errors, `make test-fast` 1978
passed/4 skipped/0 failed (byte-identical), `make test` (coverage) 90.07% (byte-identical —
expected, since a `pyproject.toml`-only config change touches zero covered lines). Commit
`fc492f97`.

## 2 — target 2: fresh recon on the remaining 354-error surface

Same methodology as every prior round in this chain (round 17/18: cluster by shared root cause
within a file or tight file group, not raw per-file count alone).

**By file**: the single highest-count file is `test_mail_service.py` (13 findings), but the
file-level distribution is otherwise flat and fragmented — no file beyond the top few carries
enough weight to be its own round's target the way `github/utils/api.py` (8 findings, one file)
or `google/auth.py` (16 findings, one file) were in rounds 17/18.

**By error code**, the remaining 354 errors cluster as: `operator` 73, `arg-type` 42,
`attr-defined` 36, `index` 30, `assignment` 29, `no-any-return` 28, `dict-item` 21, `union-attr`
20, `var-annotated` 11, `misc` 11, `call-arg` 11, `method-assign` 9, `return-value` 6,
`abstract` 6, `override` 4, `unused-ignore` 2 (pre-existing, s1 above), `nonetype-type` 2,
`redundant-cast` 1, `no-redef` 1, `list-item` 1, `call-overload` 1.

**`operator` (73) sub-clustered by message shape**: 59 of 73 are the *identical* shape,
`Unsupported right operand type for in ("str | None")`, spanning 21 distinct test files under
`tests/test_integrations/{llms,google}/`. Spot-checked `test_base.py:109`
(`assert "Unsupported message type" in result.error`) directly against
`quack_core/integrations/core/results.py:32,78`, which types `error: str | None` on the shared
`IntegrationResult`-family base class — every one of the 59 sites is a test asserting a substring
is `in` a `str | None` field without narrowing it first. This is the exact same
`Optional`-narrowing idiom already proven twice in this chain (SOW-42's `PathResult`/
`StringResult` fix, SOW-45's `google/auth.py` `DataResult` fix) — a known-working fix shape, not
a design fork.

A smaller, likely-adjacent 7-finding sub-shape was also found in the `operator` bucket (`int`
compared against `None`, e.g. `test_mock.py:127/143/146`, same `llms/clients` test files) — named
but **not folded into the 59 count**, since it may be a distinct field (e.g. a token-count or
retry-count `Optional[int]`) needing its own confirmation, left for round20's own judgment rather
than assumed identical.

`attr-defined` (36) and `arg-type` (42) were also surveyed (message shapes normalized and
counted) and found genuinely fragmented — no comparable single dominant root cause across either
bucket, confirming by elimination that the `operator`/`str | None` cluster is the correct
next-highest-value target.

**Decision, explicit per the SCOPE-REDUCTION PROHIBITION**: this is a **substantial** cluster —
59 findings across 21 files, all in test code, all needing the same narrow-or-guard treatment but
each call site read individually to confirm the narrowing is correct in context (the same care
rounds 17/18 both took, not a mechanical sed). RULING-251's own instruction was: execute target 2
only if small/low-risk, otherwise **name it clearly for round20** rather than do a silent partial
version. This round names it, scoped, with its root cause, file list, and fix idiom already
identified — **not executed this round.** This is a deliberate cut-line, stated as a decision,
not a silent omission.

## 3 — carry-forward, named debt

- **354 mypy errors remain.** Trend across the whole chain: FALLING every round
  (842→619→532→507→496→445→444→414→401→391→368→354).
- **NEW, named this round**: the `IntegrationResult.error: str | None` narrowing cluster (s2
  above) — 59 `operator` findings across 21 test files under `tests/test_integrations/{llms,
  google}/`, one shared root cause, fix idiom already proven twice in this chain. The clear
  round20 first target.
- **Adjacent, smaller, not yet confirmed same-shape**: a 7-finding `int`-vs-`None` `operator`
  sub-cluster in the same `llms/clients` test files (s2 above) — may or may not fold into the
  same round20 pass.
- Named debt carried forward, unchanged from prior rounds: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/toolkit_usage.py`'s
  confirmed-needs-full-rewrite status (SOW-30), `test_plugins/test_protocols.py`'s
  uncollected-pytest-class gap (likely `quackverse-coverage-90`'s lane), the shared
  `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch (seen in both
  `github/auth.py` and `github/service.py`, left alone both times).
- **RULING-232 mint collision** — still flagged, still not resolved, unchanged from every prior
  round's carry-forward (not this stream's to fix; recorded per circle-of-control).

## 4 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted — used `git worktree add` for
  this round's own before/after comparison, per this chain's own standing instruction).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` added anywhere — the whole point of target 1 was avoiding exactly
  that shape (14 individual inline ignores) in favor of the scoped config fix.
- No new dependency installed — `google-api-python-client-stubs` was explicitly available and
  explicitly not used, per RULING-251's own authorization.
- All four gates (lint/typecheck/test-fast/coverage) checked fresh at round start and again after
  target 1's commit — not deferred to the end.
- Positive diff verification used for target 1 (line-by-line `comm` diff of before/after error
  sets), not just a total-count comparison — the count-is-not-a-set discipline from
  TOOL-RUNBOOK's own "two things that bite."
- `warn_unused_ignores` behavior verified LIVE against the actual gate output, not trusted from
  RULING-251's textual claim alone, per CLAUDE.md's textual-vs-behavioral rule.
- Sibling-seat safety: `org` repo carried uncommitted `STATE.md`/`stream-index.md` from a sibling
  seat at filing time (confirmed via `git status --short` before staging) — read only, never
  staged, never touched. This SOW's own commit targets only its own explicit path.
- Channel audit: all decisions (target 1's execution, target 2's recon and explicit
  scope-reduction decision) are filed in this SOW chain, not chat prose. No exceptions.

## 5 — resume pointer

Branch `quackverse-lint-mypy-backlog/round19-strict` @ `fc492f97`, pushed to origin (plain push,
new branch, not a force-push; confirmed durable via `git branch -r --contains fc492f97` returning
the origin ref, not just a local-commit-exists assumption). Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round19-strict` clean.
`origin/main` re-confirmed unchanged at `e38bb5b1` immediately before pushing — nothing to rebase
onto yet; Master's merge of this branch is what will move it next. A continuing session should
re-verify `git merge-base origin/main HEAD` fresh (main may have moved by the time this is read),
run all four gates fresh, then execute the named `IntegrationResult.error` narrowing cluster
(s2/s3 above) as round20's first target — root cause, file list (21 files), and fix idiom are
already identified, so round20 should be able to move straight to execution after its own
mandatory fresh-ground-truth re-verify.

**Recommendation to Master**: ready for merge-ritual review. One clean commit (`fc492f97`), zero
regressions, typecheck strictly decreased (368→354), coverage held exactly at the 90.07% floor,
both of RULING-251's ordered targets addressed — target 1 shipped in full, target 2 reconned with
an explicit, stated scope decision (name-not-execute) rather than a silent partial.

— quackverse-lint-mypy-backlog, round 19, 2026-08-16
