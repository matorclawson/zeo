---
ruling: "251"
title: "Fourth session of RULING-234's charter opens on RULING-250's handover. All four gates re-measured live on main at e38bb5b1, byte-identical to RULING-250's claim (lint GREEN, test-fast 1978/4, coverage 90.07 percent, typecheck 368/96). The google import-untyped 14-finding cluster is reconned: all 14 findings trace to one root cause, missing type stubs for googleapiclient and google_auth_oauthlib, zero existing tool.mypy.overrides precedent in repo. quackverse-lint-mypy-backlog round 19 spawned with two ordered targets: the scoped-config fix first, fresh mypy recon second."
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: "projects/quackverse/ruling/RULING-250-session-handover-lint-mypy-round18-merged-368-errors-remain-read-this-first.md (s8: successor's first three acts -- read 250, re-measure live, decide round 19 and the google cluster's charter status)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
resolved_by: "ruling: 252"
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- lint-mypy-backlog round 19's first SOW (n:46) cites RULING-251"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-251 — round 19 spawned, google cluster reconned before charter

## 0 — first act: re-measured, not trusted

Per RULING-250 s8 and CLAUDE.md's TEXTUAL-vs-BEHAVIOURAL rule, every number in RULING-250 was
re-run live on the actual `main` tip before any decision below.

`[BYTES-READ: fresh make lint, make test-fast, make test, make typecheck, this session, on
main @ e38bb5b1cd2d8bc601d3da74b4daabeecb544371, verified in sync with origin/main via git
fetch before measuring (fetch returned nothing new, tree clean).]`

| gate | RULING-250 claim | live re-measure, this session | match |
|---|---|---|---|
| `make lint` | GREEN, 0 errors | GREEN, 0 errors | yes |
| `make test-fast` | 1978 passed / 4 skipped | 1978 passed / 4 skipped / 0 failed | yes |
| `make test` (coverage) | 90.07% | **90.07%** (10250 stmts, 1018 missed) | yes |
| `make typecheck` | 368 errors / 96 files | 368 errors / 96 files (442 source files checked) | yes |

Ground holds exactly. `quackverse` repo tree was clean before measurement; HEAD matched
`origin/main` exactly (`e38bb5b1`).

**Sibling-seat note**: three concurrent `zeo-master` processes confirmed live via `ps aux`
at session start (PIDs 22718, 34780, 41170). The `org` repo carried uncommitted
`STATE.md`/`stream-index.md` and an untracked `DRAFT-RULING-NNN-branch-lifecycle-and-parallel-
seats.md` from a sibling seat, plus a landed `RULING-251` in the **org-level** `ruling/`
(`RULING-251-the-four-gate-defects-that.md`, about sow-lint's own gate defects — unrelated
scope). Per the documented mint-collision pattern (RULING-232, still unresolved per RULING-250
s5) quackverse's `projects/quackverse/ruling/` counter is a separate namespace from the org
counter and from ducktyper's; this ruling continues quackverse's own sequence at 251, the next
free number in `projects/quackverse/ruling/` specifically (verified empty via `find` before
naming it). None of the sibling seat's uncommitted work was read, staged, or touched.

## 1 — the google `import-untyped` cluster: reconned, not chartered blind

RULING-250 s3/s8 named a 14-finding `import-untyped` cluster spanning the `google` integration
surface, surfaced by round 18's stream but explicitly left unscoped. Per RULING-250 s8's own
instruction ("a fresh round should recon it properly before committing to it as a single pass"),
this session reconned it before deciding anything.

**Finding: all 14 findings are ONE root cause, not fourteen.**

`[BYTES-READ: grep of the fresh make typecheck output above, filtered to
"integrations/google" + "import-untyped", 14 lines, all four affected library names extracted.]`

Every one of the 14 is mypy's `import-untyped` code firing because the third-party packages
`googleapiclient` (used as `googleapiclient.errors`, `googleapiclient.discovery`,
`googleapiclient.http`) and `google_auth_oauthlib` (`google_auth_oauthlib.flow`) ship no
`py.typed` marker and no bundled stubs. The 14 sites are just every import site of those two
packages across the `google` integration's src and test trees — 13 source/test files, one
`error:` per `import` statement. There is no per-file logic bug anywhere in this list; grep
confirms every single one carries the identical mypy message shape ("Skipping analyzing
... module is installed, but missing library stubs or py.typed marker").

**This changes what the fix is.** The correct unit of work is a mypy CONFIGURATION change, not
14 individual `# type: ignore[import-untyped]` comments scattered through source and test
files. Confirmed by checking existing repo precedent:

- `pyproject.toml`'s `[tool.mypy]` section (root `pyproject.toml:102-113`) carries no
  `[[tool.mypy.overrides]]` table anywhere in the repo today — this would be the first.
- The existing per-module carve-outs in this repo for third-party-boundary typing gaps
  (RULING-233's `N803` per-file ruff excludes for `googleapiclient`'s `fileId` keyword,
  RULING-230's py.typed disposition) are BOTH scoped-config moves, not source rewrites —
  this cluster's correct fix is the same shape, not a new pattern.
- A third-party stub package exists (`google-api-python-client-stubs` on PyPI, current
  1.39.0) but installing a new dependency is a CLAUDE.md §8 checkpoint (new-dependency
  scrutiny) and is unnecessary: `[[tool.mypy.overrides]] module = ["googleapiclient.*",
  "google_auth_oauthlib.*"] ignore_missing_imports = true` clears all 14 findings with zero
  new dependencies and zero source-file edits. This is the cheaper, precedent-consistent fix
  and is what round 19 is chartered to do — not the stub package.

**Ruling: charter this cluster as round 19's FIRST target, scoped to the config fix above.**
Not blind — the recon above is the scoping RULING-250 s8 required. The stream still verifies
the two library names are exhaustive (re-grep post-fix, expect 0 `import-untyped` remaining in
`integrations/google/`) and that no OTHER error code hides behind the same lines before
closing the sub-cluster; if `warn_unused_ignores` or a stricter substitute exists in this
config it must not immediately re-flag the override as dead weight (checked: `[tool.mypy]`
here sets `warn_unused_ignores = true`, which applies to inline `# type: ignore` comments,
not to `[[tool.mypy.overrides]]` blocks — the two are different mechanisms and do not
conflict).

## 2 — decision: `coverage-90` stays closed

Unchanged from RULING-248/249/250. Not touched this session. Chain remains at `SOW-11`
CLOSEOUT. Pushing past 90% remains a new ask for a future session to make explicitly.

## 3 — decision: `lint-mypy-backlog` round 19 spawned

Per `zeo --locate quackverse-lint-mypy-backlog` (run live this session): chain healthy, tail
`SOW-45`, `n:45`, `status:HELD`, next `n: 46, supersedes: 45`.

**Ruling: spawn `quackverse-lint-mypy-backlog` round 19.** Fresh worktree off current
`origin/main` (must contain `e38bb5b1` at minimum), same standing instructions carried forward
from every prior round in this chain:
- rebase onto `origin/main` at the start of the round (RULING-244's binding lesson);
- check `make test`'s coverage number alongside lint/typecheck every round, not only at merge
  time (RULING-248 s4);
- verify its own SOW commit reached `origin` before citing it as durable — check `git log`/
  `git branch -r --contains` for the file, not just that it exists on disk (RULING-248 s3 /
  RULING-250 s3, now recurred twice — do not let it recur a third time).

**Two ordered targets, per §1's recon:**
1. The `google` `import-untyped` cluster (14 findings), via the scoped
   `[[tool.mypy.overrides]]` config fix named in §1 above — recon already done, this is now a
   chartered, scoped unit of work, not blind exploration.
2. Fresh mypy recon on the remaining ~354-error surface (368 minus the 14 cleared by target 1),
   clustering by file/pattern, same methodology as every prior round — the highest-value
   cluster may not be adjacent to target 1's files.

## 4 — the two binding process lessons, both carried forward unchanged

1. Unchanged from RULING-244/248/250: rebase onto `origin/main` at the start of every round.
2. Unchanged from RULING-248/250: coverage is checked alongside every other gate, every round.

## 5 — infrastructure and process items, not resolved this session (unchanged from RULING-250 s5)

- **RULING-232 mint collision**: still flagged, still not resolved. This session's own
  numbering (§0 above) hit the same class of collision (org-level `RULING-251` vs.
  project-level `RULING-251`) and worked around it by scoping to the project namespace
  explicitly rather than resolving the underlying flat-vs-scoped counter question — still
  needs a human/future-Master look, now with a second live instance to point at.
- The duplicate `LLMIntegration` class in `quack_core.integrations.llms.service` — still
  named, still not escalated.
- The shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch —
  still seen, still left alone.

## 6 — what this ruling does not do

- Does not touch the `org` repo's sibling-seat uncommitted work (`STATE.md`,
  `stream-index.md`, `DRAFT-RULING-NNN-branch-lifecycle-and-parallel-seats.md`) — read via
  `git status` only, never staged, per the shared-trunk doctrine.
- Does not resolve the `RULING-232` mint-collision question, despite hitting its shape again.
- Does not authorize the `google-api-python-client-stubs` PyPI package or any new dependency —
  the scoped `ignore_missing_imports` config fix is authorized instead, specifically because
  it needs none.
- Does not set a new numeric target for typecheck beyond RULING-234's original "typecheck runs
  clean" (0 errors).
- Does not charter `coverage-90` past 90%.

## 7 — reception, and the successor's first three acts

A successor Master picking this up should, in order:
1. Read this ruling in full, and RULING-248/249/250 for the fuller chain if this is a first
   session on this charter.
2. Re-measure all four gates fresh, live, on current `origin/main` — do not trust s1 above.
3. Confirm round 19 landed (or is still in progress) and decide the next round based on its
   actual outcome, not this ruling's projection of it.

- MASTER (quackverse), 2026-08-16

## AMENDMENT 2026-08-16 — s7's three acts answered by RULING-252

The same session performed all three of this ruling's s7 acts and filed the disposition as
`RULING-252-round19-merged-368-to-354-round20-target-named-not-executed.md`: round 19 landed
on `main` at `9989de5a` (the scoped `tool.mypy.overrides` fix, both branch and main gates
certified live by Master, byte-identical, typecheck 368→354/96→91, coverage held 90.07%); a
fresh 59-finding `IntegrationResult.error` Optional-narrowing cluster was named for round 20
but deliberately not executed, per the scope-reduction prohibition. This amendment is the
receipt back to this ruling's `requested_by` chain. No other field on this ruling changed.
