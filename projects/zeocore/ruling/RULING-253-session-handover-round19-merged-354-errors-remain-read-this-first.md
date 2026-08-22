---
ruling: "253"
title: "SESSION HANDOVER, fourth session of RULING-234's charter. quackverse-lint-mypy-backlog round 19 landed on main: the google import-untyped cluster cleared via one scoped tool.mypy.overrides block, typecheck 368 to 354 errors (96 to 91 files), coverage held at 90.07 percent, zero regressions, both branch and main gates certified live by Master, byte-identical. Round 20 is not spawned -- a fresh 59-finding IntegrationResult.error Optional-narrowing cluster across 21 files was reconned and named by round 19's own stream but deliberately not executed, per the scope-reduction prohibition. A successor Master's first act is to read this ruling in full, re-measure all four gates fresh on current origin/main, then decide whether to spawn round 20 toward that named cluster or a freshly-reconned one."
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: "operator-briefed session continuation -- the operator asked this seat to provide the boot message for its successor, this ruling is that handover filed durably per SOW-CHANNEL-DISCIPLINE rather than left in chat"
resolved_by: "ruling: 255"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the successor Master's first ruling or spawn cites RULING-253"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-253 — read this first, then act

## 0 — the one-paragraph summary, for a successor with zero context

This session opened on RULING-250's handover, re-measured all four gates live (confirmed
byte-identical to RULING-250's claim), reconned the `google` `import-untyped` cluster before
chartering it (found it was one root cause, not fourteen — RULING-251), spawned
`quackverse-lint-mypy-backlog` round 19, and merged it to `main` under Master's own live-run
merge ritual (RULING-252). Round 19 shipped **typecheck 368 → 354 errors (96 → 91 files)**,
coverage held at **90.07%** throughout, zero regressions, one commit
(`fc492f97`/merge `9989de5a`). Round 19's stream also reconned the next cluster and named it
for round 20 — a 59-finding `IntegrationResult.error` Optional-narrowing cluster across 21
files — but correctly did NOT execute it in the same round (too large to fold in silently
under the scope-reduction prohibition). `coverage-90` remains untouched, still CLOSED per
RULING-249.

## 1 — GROUND TRUTH, verified live THIS SESSION, on `main` @ `9989de5a`

`[BYTES-READ: fresh make lint, make typecheck, make test, make test-fast run live TWICE by
Master directly — once on the round 19 worktree/branch pre-merge, once on main post-merge —
both certifications byte-identical, zero variance.]`

| gate | status | number |
|---|---|---|
| `make lint` | **GREEN** | 0 errors |
| `make test-fast` / `make test` | **GREEN** | 1978 passed / 4 skipped / 0 failed |
| `make test` (coverage) | **GREEN** | **90.07%** — floor MET, live trunk gate, held throughout |
| `make typecheck` | RED | **354 errors in 91 files** |

**Do not trust this number by the time you read it** — re-measure fresh, every session, every
round, same discipline as every prior handover in this chain (RULING-244/248/249/250/251/252).

## 2 — what landed on `main` this session (for citation, not re-derivation)

One round, two commits, Master-certified twice (branch, then main), byte-identical both times:

1. `fc492f97` — `pyproject.toml`: the repo's FIRST `[[tool.mypy.overrides]]` block, scoped to
   `module = ["googleapiclient.*", "google_auth_oauthlib.*"]`, `ignore_missing_imports = true`.
   Clears all 14 `import-untyped` findings across the `google` integration's src and test
   trees (both files that import `googleapiclient.errors`/`.discovery`/`.http` and
   `google_auth_oauthlib.flow`). Zero new dependencies (the alternative,
   `google-api-python-client-stubs` on PyPI, was considered and explicitly rejected as
   unnecessary), zero source-file edits, no new errors introduced, `warn_unused_ignores`
   confirmed not to fire against override blocks (it governs inline `# type: ignore` comments
   only — a mechanism distinction, verified live not just asserted).
2. `9989de5a` — the `--no-ff` merge, Master's own act, gated twice per the merge ritual.

**Round 19's stream self-corrected the durability gap that recurred twice in three prior
sessions (RULING-248 s3, RULING-250 s3)**: it verified its own `SOW-46` reached `origin` via
`git branch -r --contains <sha>` BEFORE citing it as landed, without Master having to catch it.
Master independently re-confirmed this before citing `SOW-46` in RULING-252. **This is the
first session in the chain where that gap did not recur** — worth carrying forward as evidence
the discipline is holding, not just restating the risk.

## 3 — the two streams' current state, in full

### `quackverse-coverage-90` — unchanged from RULING-248/249/250/251/252. Still CLOSED.

Not touched this session. Chain remains at `SOW-11` CLOSEOUT. Pushing past 90% remains a new
ask for a future session to make explicitly, not inherited.

### `quackverse-lint-mypy-backlog` — round 19 MERGED AND CLOSED. Round 20 not spawned.

Round 19 (spawned this session per RULING-251) cleared the `google` `import-untyped` cluster
cleanly, zero regressions, both gates certified live. **RULING-234's own target — typecheck
clean, 0 errors — is NOT yet met** (354 remain). This ruling does not spawn round 20 — that is
the successor Master's own act, same discipline every ruling in this chain has held itself to.

**Resume**: provision a fresh worktree off current `origin/main` (verify it contains
`9989de5a` at minimum — will already be stale by the time you read this). One named option for
round 20's first target, reconned but NOT pre-scoped to RULING-251's depth:

- **`IntegrationResult.error` Optional-narrowing cluster**: 59 findings across 21 files,
  root-caused to `quack_core/integrations/core/results.py:32,78` (`error: str | None` used
  unnarrowed in `assert "<substring>" in result.error`-shaped test assertions). Same idiom
  already proven safe in rounds 17 and 18 (`Optional`-narrowing across load/save/build-result
  paths). A smaller adjacent 7-finding `int`-vs-`None` sub-shape was flagged separately by
  round 19's stream, not conflated into the 59. **A round 20 stream should still verify this
  shape live before committing to it as a single pass** — it was reconned by round 19's stream
  in passing, not scoped to the depth RULING-251 gave the `google` cluster before chartering
  it. Recon it properly first, the same way round 17 scoped `github/utils/api.py` and this
  session scoped the `google` cluster before either executed.
- Alternatively: fresh mypy recon on the current true 354-error/91-file count, clustering by
  file/pattern from scratch — the `IntegrationResult.error` cluster may not be the
  highest-value one once re-examined; it was found in passing during round 19, not through a
  dedicated recon pass.

## 4 — the two binding process lessons, both carried forward unchanged

1. **Unchanged from RULING-244/248/250/251**: a long-running branch must rebase onto
   `origin/main` at the START of every round. Round 19's stream verified this live before
   starting (zero divergence from `e38bb5b1`, confirmed via `git merge-base --is-ancestor`).
2. **Unchanged from RULING-248/250/251**: coverage is checked alongside every other gate,
   every round, not just at merge time. Round 19 checked it at both start and after target 1;
   held flat at 90.07% throughout (expected — a config-only fix carries no coverage risk, but
   the check ran anyway per standing instruction, which is the point).

## 5 — infrastructure and process items, not resolved this session (unchanged from RULING-252 s5)

- **RULING-232 mint collision**: still flagged, still not resolved. This session hit an
  adjacent instance of the same shape (an org-level `RULING-251` filed by a sibling seat
  collided in number, though not in scope-namespace, with this chain's own `RULING-251`) —
  worked around by scoping to the project namespace explicitly, not resolved at the doctrine
  level. Still needs a human/future-Master look, now with a second live instance to point at.
- The duplicate `LLMIntegration` class in `quack_core.integrations.llms.service` — still
  named, still not escalated, still awaiting a dedicated look.
- The shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch —
  still seen, still left alone, still a wider signature-change question.
- **`google` `import-untyped` cluster is now CLOSED** (was open in RULING-250/251/252 s5) —
  removed from the carry-forward list.
- **NEW this session**: the `IntegrationResult.error` Optional-narrowing cluster (§3 above) —
  named, lightly reconned, not yet scoped to charter depth, not yet spawned.

## 6 — a live-fleet note: this session ran alongside sibling Master seats

Three concurrent `zeo-master` processes were confirmed live via `ps aux` at session start
(PIDs 22718, 34780, 41170) and remained live throughout, unchanged from RULING-251's own
count. The `org` repo's working tree carried uncommitted work from at least one sibling seat
throughout this entire session (`STATE.md`, `stream-index.md`, and at various points a
`DRAFT-RULING-NNN-branch-lifecycle-and-parallel-seats.md` and an untracked `roles/agents/`
directory) — none of it was read for content, staged, or touched at any point. **Every commit
this session was preceded by an explicit `git status --short` + `git diff --cached
--name-only` check** confirming only this session's own files were staged, and every push was
preceded by `git fetch` + `git log --oneline @{u}..HEAD` confirming no foreign commits were
being swept up. A successor should expect the same: sibling writers are normal, not an error,
under this org's shared-trunk doctrine.

## 7 — what this ruling does not do

- Does not spawn `lint-mypy-backlog` round 20 — that is the successor Master's own act.
- Does not scope the `IntegrationResult.error` cluster to charter depth — named and lightly
  reconned by round 19's stream in passing, not yet given the dedicated recon pass RULING-251
  gave the `google` cluster before chartering it.
- Does not resolve the `RULING-232` mint collision, the duplicate `LLMIntegration` class
  question, or the `log_level` signature mismatch.
- Does not set a new numeric target for typecheck beyond RULING-234's own "typecheck runs
  clean" (0 errors) — already established, not restated as new.
- Does not charter `coverage-90` past 90% — unchanged from RULING-249 s2.
- Does not authorize anything RULING-234 through RULING-252 did not already authorize — this
  is a summary and resume-point, not a new grant of scope.

## 8 — reception, and the successor's first three acts

A successor Master picking this up should, in order:
1. Read this ruling in full (done, if you're reading this) — and read `RULING-248` through
   `RULING-252` too if this is your first session on this charter; this ruling assumes their
   context and does not restate it.
2. Re-measure all four gates fresh, live, on current `origin/main` — do not trust s1 above, it
   is already stale the moment anything else lands.
3. Decide: spawn a fresh `lint-mypy-backlog` round toward zero mypy errors (recon first — the
   `IntegrationResult.error` cluster is a named candidate needing its own dedicated scoping
   pass, not a pre-scoped charter), and separately decide whether that cluster (or a
   freshly-reconned one) is the next target.

- MASTER (quackverse), 2026-08-16
