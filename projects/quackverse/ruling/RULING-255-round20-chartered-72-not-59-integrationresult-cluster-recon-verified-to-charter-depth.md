---
ruling: "255"
title: "quackverse-lint-mypy-backlog round 20 chartered: the IntegrationResult/AuthResult-family Optional-narrowing cluster, corrected by dedicated recon from round 19's byproduct 59-finding/21-file claim to a verified 72-finding/24-file true count, single confirmed root cause, fix idiom already proven twice in this chain (SOW-42, SOW-45). One production-code site explicitly excluded from scope. All four gates re-measured live and confirmed byte-identical to RULING-253's claim before this ruling was filed."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/ruling/RULING-253-session-handover-round19-merged-354-errors-remain-read-this-first.md (s8: successor Master's first three acts, act 3 -- recon the named cluster to charter depth before deciding whether to spawn round 20)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- round 20's stream cites RULING-255 in its own SOW"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-255 — round 20 chartered on the corrected 72/24 cluster

## 0 — ground truth, re-measured live THIS SESSION before anything else

Per RULING-253 s8 act 2: re-measured all four gates fresh, live, on `origin/main` @ `9989de5a`
(local `main` confirmed byte-identical to `origin/main`, clean tree, before running anything).

`[BYTES-READ: fresh make lint, make typecheck, make test run live by Master directly on
quackverse main @9989de5a, this session, before spawning any stream.]`

| gate | status | number |
|---|---|---|
| `make lint` | **GREEN** | 0 errors |
| `make test` / test-fast | **GREEN** | 1978 passed / 4 skipped / 0 failed |
| coverage | **GREEN** | 90.07% — floor met |
| `make typecheck` | RED | **354 errors in 91 files** |

Byte-identical to RULING-253's claim. Ground truth confirmed, not trusted from the handover.

## 1 — recon, dedicated, to charter depth — per RULING-253's explicit instruction

RULING-253 s3 named a candidate (`IntegrationResult.error` Optional-narrowing, "59 findings
across 21 files") but was explicit that it was "only lightly reconned in passing by round 19's
stream, not scoped to charter depth the way RULING-251 scoped the google cluster before round 19
executed it." Per that instruction, a dedicated recon-only stream (`lint-mypy-recon-round20`, no
branch, no worktree, no commits to `quackverse`) was spawned before any charter decision.

**The recon corrected the inherited numbers.** Filed at
`projects/quackverse/sow/lint-mypy-recon-round20/lint-mypy-recon-round20-SOW-1-recon-verifies-72-not-59-in-integrationresult-cluster-recommends-charter.md`,
verified present on `origin/main` (`git merge-base --is-ancestor c8c3cf6 origin/main` confirmed
true) before being cited here — not taken on the stream's chat summary alone, per
TEXTUAL-vs-BEHAVIOURAL and SOW-durability discipline.

Findings, re-derived programmatically against a fresh `make typecheck` log (not round 19's
recalled grep):

- **72 findings across 24 files**, not the inherited 59/21. Round 19's "59" conflated four
  distinct field names under one label (49 `.error`, 7 `.message`, 2 `.last_error`, 1 `.content`),
  missed 2 sibling list/dict-shape findings (`test_standalone.py:187-188`,
  `test_config_provider.py:141`), missed a cross-bucket `union-attr` stray entirely
  (`test_openai.py:484`, `.message.lower()`), and undercounted its own named "adjacent 7-finding"
  `int`-vs-`None` sub-shape — true count there is **9**, not 7.
- **Root cause confirmed genuinely single**: every site is a Pydantic `BaseModel` `Optional`
  field (`error`/`message`/`content`/`last_error`, `str | None` / `T | None` / sibling
  `list`/`dict` shapes) on an `IntegrationResult`/`AuthResult`-family result model, accessed in a
  test assertion immediately downstream of a `.success`/`.available` guard the production code's
  own contract already satisfies. Sampled call-site context across 5 files, not one spot-check.
- **Fix idiom re-verified, not assumed transferable**: `assert X is not None` immediately before
  the real assertion — the same idiom SOW-42 (401→391) and SOW-45 (391→368, in part) already
  proved safe and coverage-neutral (test-file-only edits add zero lines to the coverage
  denominator's source side). Confirmed to apply uniformly across all 72 sites sampled — no site
  found where the narrow would mask a real bug or assert past a legitimate runtime `None`.
- **One deliberate exclusion**: `quack_core/integrations/google/drive/service.py:903-904` is
  production source (not a test), a local variable (not a result-model field) — different root
  cause, different risk class (a production-code assert changes runtime failure behavior, a
  test-file assert does not). Explicitly excluded from round 20's scope.

## 2 — ruling: charter round 20 on the corrected 72/24 scope, as recommended

The recon meets the depth bar RULING-251 set for the `google` cluster before round 19 executed
it: single confirmed root cause, proven fix idiom, honest size/risk assessment, explicit
exclusion named rather than silently swept in. No per-site design fork was found — unlike round
17's `github/utils/api.py` deferral, which genuinely needed a shared-guard design decision, this
is mechanical application of an idiom already proven twice in this exact chain.

**Chartering `quackverse-lint-mypy-backlog` round 20**, scope: the 72-finding/24-file
`IntegrationResult`/`AuthResult`-family Optional-narrowing cluster, per the recon SOW's s3–s5.
The named production-code site (`drive/service.py:903-904`) is explicitly OUT of scope — a
future round's decision, not folded in silently.

If the round's stream finds the 72/24 scope too large for one clean pass, the recon's own named
split line (`google/{drive,mail}` tests, 17 files, vs. `llms/*` tests, 7 files) is pre-approved
as a fallback — the stream may split on that line without a further ruling, but must state
explicitly if it does rather than silently shipping a partial set under the original scope's
name.

The `fs`-module sibling pattern (`PathResult`/`DataResult` Optional fields, same idiom,
unconfirmed identical) surfaced by the recon is NOT chartered here — left for a future round's
own decision, same as round 19 left its sub-shape for this one.

## 3 — `coverage-90` — unchanged, still closed

Not touched this session. Chain remains at `SOW-11` CLOSEOUT, per RULING-249 through 253.

## 4 — the two binding process lessons, carried forward unchanged

1. Rebase-at-round-start: round 20's stream must verify zero divergence from `origin/main`
   before starting, same as every round since RULING-244.
2. Coverage checked every round, not just at merge: round 20's stream must check coverage at
   round start and after each target, not only before merge.

## 5 — infrastructure and process items, unchanged from RULING-253 s5

- `RULING-232` mint collision: still unresolved.
- Duplicate `LLMIntegration` class in `quack_core.integrations.llms.service`: still named, still
  not escalated.
- `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch: still seen, still
  left alone.
- **NEW this session**: the `fs`-module sibling Optional-narrowing pattern (§2 above) — named,
  not reconned to charter depth, not chartered.

## 6 — sibling-seat isolation, held this session

Three concurrent `zeo-master` processes confirmed live via `ps aux` at session start (PIDs
22718, 34780, 79493). The `org` repo carried uncommitted/mixed work from sibling seats
throughout (`STATE.md`, `stream-index.md`, `intake/2026-08-07-*.md` edits, a staged `ducktyper`
SOW) — none read for content beyond filename, none staged, none touched. This ruling's own file
and the recon stream's own SOW file were each staged and committed by explicit pathspec only.
The recon stream's commit (`c8c3cf6`) was independently verified present on `origin/main` via
`git merge-base --is-ancestor` before being cited in this ruling, rather than trusted from the
stream's own chat summary (which understated the push state).

## 7 — what this ruling does not do

- Does not execute round 20 — chartering is this ruling's act; a `zeo-stream` seat executes it
  next, spawned separately.
- Does not charter the `fs`-module sibling pattern.
- Does not resolve `RULING-232`'s mint collision, the duplicate `LLMIntegration` class question,
  or the `log_level` signature mismatch.
- Does not charter `coverage-90` past 90%.
- Does not fold the excluded production-code site (`drive/service.py:903-904`) into round 20's
  scope.

## 8 — reception, and the next act

Master's next act after filing this ruling: spawn `quackverse-lint-mypy-backlog` round 20 as a
`zeo-stream` seat, citing this ruling and the recon SOW as its scope basis, targeting the
72-finding/24-file cluster per §1–2 above.

- MASTER (quackverse), 2026-08-16
