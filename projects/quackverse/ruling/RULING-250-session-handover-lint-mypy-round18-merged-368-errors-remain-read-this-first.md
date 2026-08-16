---
ruling: "250"
title: "SESSION HANDOVER, third session of RULING-234's charter. quackverse-lint-mypy-backlog round 18 landed on main: two clusters (github/utils/api.py, google/auth.py), typecheck 391 to 368 errors (97 to 96 files), coverage held at 90.07 percent, zero regressions, both branch and main gates certified live and byte-identical. coverage-90 remains CLOSED per RULING-249, untouched this session. A second SOW-durability gap (same shape as RULING-248's SOW-11 incident) was caught and closed before relying on it. A successor Master's first act is to read this ruling in full, re-measure all four gates fresh on current origin/main (never trust the numbers below), then decide whether to spawn lint-mypy-backlog round 19 toward RULING-234's zero-errors target, and separately whether the newly-surfaced google-import-untyped 14-finding cluster gets chartered."
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: "operator-briefed session continuation -- the operator asked this seat to close out the session and hand over per RULING-249's own spawn, this ruling closes that work cleanly"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
resolved_by: "ruling: 251"
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the successor Master's first ruling or spawn cites RULING-250"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-250 — read this first, then act

## 0 — the one-paragraph summary, for a successor with zero context

This session opened on RULING-248's handover, re-measured all four gates live (confirmed
byte-identical to RULING-248's claim), ruled the stale `track-B` board rows closed (no action
owed — see RULING-249 s1), left `coverage-90` closed per its own met charter, and spawned
`quackverse-lint-mypy-backlog` round 18. That round landed: **typecheck 391 → 368 errors
(97 → 96 files)**, coverage held at **90.07%** (never dropped below the 90% floor), zero test
regressions, two clusters shipped (`github/utils/api.py` — the cluster round 17 deliberately
deferred — and `google/auth.py`). Both the branch and main gates were certified live by Master,
byte-identical across both runs. One filing-durability gap was caught and closed (the same
shape as RULING-248 s3's SOW-11 incident, this time on the stream's own `SOW-45`).

## 1 — GROUND TRUTH, verified live THIS SESSION, on `main` @ `e38bb5b1`

`[BYTES-READ: fresh `make lint`, `make typecheck`, `make test-fast`, `make test`, run live
TWICE — once on the stream's branch pre-merge, once on `main` post-merge — both certifications
byte-identical, zero variance.]`

| gate | status | number |
|---|---|---|
| `make lint` | **GREEN** | 0 errors |
| `make test-fast` | **GREEN** | 1978 passed / 4 skipped / 0 failed |
| `make test` (coverage) | **GREEN** | **90.07%** — floor MET, live trunk gate, held throughout |
| `make typecheck` | RED | 368 errors in 96 files |

**Do not trust this number by the time you read it** — re-measure fresh, every session, every
round, same discipline as every prior handover in this chain.

## 2 — what landed on `main` this session (for citation, not re-derivation)

One merge, gate-verified live by Master both on the branch before merging AND on `main` after
merging (byte-identical both times):

1. `293e9539` — `github/utils/api.py`: all 8 findings from the cluster SOW-42/43 deliberately
   deferred in round 17 (it needed a shared-guard design decision plus its own new coverage in
   the same pass). Cleared via a shared `_require_response` guard plus a `max_retries < 1`
   structural fix. 6 new tests added.
2. `eb60ab52` — `google/auth.py`: 15 of 16 findings cleared via `Optional`-narrowing across
   load/save/build-result paths. The 16th (`import-untyped`) was deliberately left, and the
   stream named a new, separate 14-finding config-level cluster spanning the whole `google`
   integration surface — **surfaced, not chartered.** A mid-round coverage dip (a pre-existing
   test's mock silently intercepted by a new guard branch) was caught and repaired by the
   stream before the commit was considered landing-ready — the same class of near-miss RULING-
   248 s4 named, this time caught by the stream itself without Master intervention.
3. `e38bb5b1` — the `--no-ff` merge, Master's own act, gated twice per the merge ritual.

No production bugs found this session (unlike the prior two sessions' long `integrations/`
Result-unwrap disease chain, RULING-236/240-247) — this round's work was pure type-narrowing
and structural mypy-cluster clearance, not defect-hunting.

## 3 — the two streams' current state, in full

### `quackverse-coverage-90` — unchanged from RULING-248/249. Still CLOSED.

Not touched this session. Chain remains at `SOW-11` CLOSEOUT. RULING-249 s2's decision stands:
pushing past 90% is a new ask for a future session to make explicitly, not inherited. The named
low-coverage surface (`pandoc/operations/md_to_docx.py` 80%, `modules/protocols.py` 68%,
`registry.py` 87%, `tools/base.py` 42%, `tools/context.py` 70%, `tools/mixins/env_init.py` 72%)
is unchanged — confirmed present in this session's own live `make test` runs, same file:line
shape RULING-249 s2 named from `SOW-10`.

### `quackverse-lint-mypy-backlog` — round 18 MERGED AND CLOSED. Round 19 not spawned.

Round 18 (spawned this session per RULING-249's instruction) cleared two clusters cleanly,
zero regressions, both gates certified live. **RULING-234's own target — typecheck clean, 0
errors — is NOT yet met** (368 remain). This ruling does not spawn round 19 — that is the
successor Master's own act, same discipline every ruling in this chain has held itself to.

**Resume**: provision a fresh worktree off current `origin/main` (verify it contains `e38bb5b1`
at minimum — will already be stale). Two named options for the next round's first target:
1. The newly-surfaced `google` integration `import-untyped` cluster (14 findings, config-level,
   spans the whole `google` integration surface) — named by round 18's own stream, not yet
   scoped in detail. A fresh round should recon it properly before committing to it as a single
   pass, the same way round 17 scoped `github/utils/api.py` before round 18 executed it.
2. Fresh mypy recon on the current true 368-error/96-file count, clustering by file/pattern,
   same methodology as every prior round — the highest-value cluster may not be the one named
   above.

**One filing-durability gap, caught and closed this session**: the round's own landing record
(`quackverse-lint-mypy-backlog-SOW-45-round18-github-utils-api-and-google-auth-clusters-shipped-391-to-368.md`)
was committed locally by the stream (`716dd9a`) but not pushed to `origin` — the exact same
shape as RULING-248 s3's SOW-11 incident, one session later. Caught this time via
`git branch -r --contains <sha>` returning empty BEFORE relying on it as a durability-confirmed
citation target, not after. Pushed by Master as part of the merge record's own act
(`org` `ccb1aa8..716dd9a`). **Lesson restated because it recurred**: a stream's own SOW commit
is not durable until Master (or the stream itself, per §SOW-COMMIT) has verified it reached
`origin`, every single time — this is now twice in three sessions on this exact charter.

## 4 — the two binding process lessons, both carried forward unchanged

1. **Unchanged from RULING-244/248**: a long-running branch must rebase onto `origin/main` at
   the START of every round. Round 18's stream verified this live before starting (branch
   contained `1010e9ee`, `origin/main`'s tip at spawn time, with zero divergence).
2. **Unchanged from RULING-248**: coverage is checked alongside every other gate, every round,
   not just at merge time. Round 18's stream caught and repaired its own mid-round coverage dip
   without Master intervention — the lesson is holding across sessions, not just within one.

## 5 — infrastructure and process items, not resolved this session (unchanged from RULING-248 s5)

- **RULING-232 mint collision**: still flagged, still not resolved — unchanged, needs a
  human/future-Master look.
- **The duplicate `LLMIntegration` class** in `quack_core.integrations.llms.service` — still
  named, still not escalated, still awaiting a dedicated look.
- **`github/utils/api.py`'s cluster is now CLOSED** (was open in RULING-248 s5; resolved this
  session) — removed from the carry-forward list.
- **The shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch** —
  still seen, still left alone, still a wider signature-change question.
- **NEW this session**: the `google` integration's 14-finding `import-untyped` config-level
  cluster (§3 above) — surfaced, not yet scoped in detail, not yet chartered.

## 6 — a live-fleet note: this session ran alongside sibling Master seats

Three concurrent `zeo-master` processes were confirmed live via `ps aux` at session start and
remained live throughout. The `org` repo's working tree carried uncommitted work from at least
one sibling seat (`branch-lifecycle-and-parallel-seats` charters, a `DRAFT-RULING-NNN`, and
separately `archaeology` recon commits landing between this session's own pushes). **Every
commit and push this session was preceded by an explicit check that only this session's own
files were staged** (`git diff --cached --name-only` before `git add`, foreign files
unstaged if present) — caught once mid-session when files were already staged before this
session's first `git add` call. **A successor should expect the same**: `git fetch` before
and after every push, foreign commits landing between fetch and push are normal with multiple
writers, not an error — the CLAUDE.md doctrine on this held throughout.

## 7 — what this ruling does not do

- Does not spawn `lint-mypy-backlog` round 19 — that is the successor Master's own act.
- Does not charter the `google` `import-untyped` cluster — named, not scoped, not authorized.
- Does not resolve the `RULING-232` mint collision, the duplicate `LLMIntegration` class
  question, or the `log_level` signature mismatch.
- Does not set a new numeric target for typecheck beyond RULING-234's own "typecheck runs
  clean" (0 errors) — already established, not restated as new.
- Does not charter `coverage-90` past 90% — unchanged from RULING-249 s2.
- Does not authorize anything RULING-234 through RULING-249 did not already authorize — this
  is a summary and resume-point, not a new grant of scope.

## 8 — reception, and the successor's first three acts

A successor Master picking this up should, in order:
1. Read this ruling in full (done, if you're reading this) — and read `RULING-248`/`RULING-249`
   too if this is your first session on this charter; this ruling assumes their context.
2. Re-measure all four gates fresh, live, on current `origin/main` — do not trust s1 above, it
   is already stale the moment anything else lands.
3. Decide: spawn a fresh `lint-mypy-backlog` round toward zero mypy errors (recon first — the
   `google` `import-untyped` cluster is a named candidate, not a pre-scoped charter), and
   separately decide whether that cluster (or a freshly-reconned one) is the next target.

- MASTER (quackverse), 2026-08-16

## AMENDMENT 2026-08-16 — s8's three acts answered by RULING-251

A successor session performed all three of this ruling's s8 acts and filed the disposition as
`RULING-251-round19-spawned-google-import-untyped-cluster-is-one-config-fix-not-fourteen.md`:
all four gates re-measured live and confirmed byte-identical to s1 above; the `google`
`import-untyped` cluster reconned and found to be one root cause (missing type stubs for
`googleapiclient`/`google_auth_oauthlib`), not fourteen independent findings; `lint-mypy-
backlog` round 19 spawned with that cluster as its scoped first target. This amendment is the
receipt back to this ruling's `requested_by` chain (RULING-004/§ruling-authoring-SKILL: an
amendment sharpens, it does not change the decision — the decision here was already "the
successor decides," and RULING-251 records that the decision was made). No other field on
this ruling changed.
