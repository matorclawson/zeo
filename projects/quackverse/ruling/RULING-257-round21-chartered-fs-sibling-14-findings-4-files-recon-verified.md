---
ruling: "257"
title: "quackverse-lint-mypy-backlog round 21 chartered on the fs-module sibling PathResult/DataResult/OperationResult Optional-narrowing cluster: SOW-48's recon corrected the named candidate from 4 findings/2 files to 14 findings/4 files (union-attr 4/1 + arg-type 10/4, two sibling classes in two modules, one uniform idiom), two production sites (download.py:48, drive/service.py:281) explicitly excluded on the same risk-class grounds as RULING-255's own exclusion. All four gates re-verified live before chartering, byte-identical to RULING-256: lint GREEN, typecheck 281/80, test-fast 1978/4, coverage 90.07 percent."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-48-recon-fs-sibling-cluster-14-findings-4-files-charter-recommended.md (section 7 recommendation: charter round21)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the round21 stream's SOW cites RULING-257"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-257 — round 21 chartered: fs-sibling cluster, 14 findings / 4 files

## 0 — gates re-verified live before chartering, not trusted from RULING-256's text

Per CLAUDE.md's re-measure-fresh discipline (the same instruction this session opened
with, and RULING-256 §8.3 itself demanded of its own numbers), Master re-ran all four
gates live on quackverse main before deciding anything:

`[BYTES-READ: fresh make lint, make test-fast, make test, make typecheck run live on
quackverse main, HEAD e8823b88, git fetch confirmed zero divergence from origin/main
before measuring.]`

| gate | live, this session |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make test-fast` | 1978 passed / 4 skipped |
| `make test` (coverage) | 90.07%, floor reached |
| `make typecheck` | 281 errors / 80 files |

Byte-identical to RULING-256's cited numbers. No drift found.

## 1 — the recon, and what it corrected

RULING-256 §2 named the `fs`-module sibling `PathResult`/`DataResult` Optional-narrowing
pattern as round 21's candidate but explicitly declined to charter it ("named in
passing, never reconned to charter depth"), citing 4 sites in 2 files
(`test_utility_operations.py:113-114,248`, `test_standalone.py:283`).

Before spawning recon, Master did a first-pass live check of the two named files and
found two things needing verification rather than trust: (1) the `:283` citation was
already one line stale against a fresh `make typecheck` run (the flagged line is 284;
283 is the unflagged `.success` guard immediately above), and (2) a second, larger
`arg-type` sibling pattern (`Path(str | None)`) sat in the same two files alongside the
named `union-attr` pattern, undercounted from a partial read.

Master spawned a `zeo-stream` recon (stream `quackverse-lint-mypy-backlog`, filed as
SOW-48) with instructions to census the **entire** 281-error surface for both shapes,
not just the two named files — the same discipline RULING-251 gave the `google` cluster
and RULING-255 gave the `IntegrationResult` cluster before their rounds executed.

**SOW-48's findings** (self-linted clean, committed `1edbd6a`, pushed to
`origin/main` at `ce3a00c` — see §5):

- **Confirmed the citation drift**: `test_standalone.py`'s flagged line is 284, not 283.
- **Full-tree census corrected the count**: 14 findings across 4 files, not 4/2.
  - `union-attr` sub-pattern: 4 findings, 1 file (`test_utility_operations.py:113,114,248`,
    `test_standalone.py:284`) — the named citation was already complete for this shape.
  - `arg-type` sub-pattern: 10 findings, 4 files — the first-pass citation (6 sites/2
    files) missed `test_full_pipeline.py:193,195` and `test_paths/test_service.py:290,294`
    entirely, found only by a full-tree regex sweep of all 42 `arg-type` errors.
- **Root cause is two sibling classes, one idiom, not one class**: `core/fs/results.py`'s
  `DataResult.data`/`OperationResult.meta` (read in full) AND a separate class in a
  separate module, `core/paths/api/public/results.py`'s `PathResult.path` (also read in
  full — confirmed genuinely distinct from `core/fs/results.py`'s own differently-scoped
  `PathResult` at line 206, not assumed from the name alone). Same design pattern
  (Optional field + `.success` guard), different modules.
- **Idiom confirmed uniform across all 14 sites, sampled 100%**: `assert X is not None`
  immediately after the existing `.success` guard, identical to round 20's precedent.
  4 of the 14 lines are second reads of an already-in-scope variable, so ~10 unique
  assert insertions clear all 14 findings.
- **Two production sites found and excluded**: `google/drive/operations/download.py:48`
  and `google/drive/service.py:281` carry the same `join_path`/`str | None` shape but via
  a runtime `hasattr` duck-typing branch, not a `.success`-guarded field read — a
  different fix shape (needs `isinstance` narrowing, not a mechanical assert) and a
  different risk class (production runtime behavior, not test-only). Same exclusion
  logic RULING-255 applied to `drive/service.py:903-904`. **Not in this charter's scope.**
- **A separate 30-finding `index`-error cluster** (raw Google API response dict/list
  narrowing, no `Result` class involved) was surfaced as a cross-check but is a different
  root-cause class — named for a future recon, **not chartered here**.

## 2 — the ruling: round 21 is chartered

**`quackverse-lint-mypy-backlog` round 21 is chartered** on the 14-finding, 4-file scope
SOW-48 §3–§4 established:

- `test_fs/test_utility_operations.py:54,63,83,91,113,114,248`
- `test_fs/test_standalone.py:273,278,284`
- `test_integration/test_full_pipeline.py:193,195`
- `test_paths/test_service.py:290,294`

Fix idiom: `assert X is not None` immediately after the existing `.success` guard,
test-file-only, coverage-neutral by construction, same precedent as SOW-42/45/47 and
round 20. **Explicitly excluded from scope**: `google/drive/operations/download.py:48`
and `google/drive/service.py:281` (§1, different fix shape and risk class — a future
round may charter these separately with an `isinstance`-narrowing or signature-fix
design, not folded into this mechanical-assert round).

Expected delta: 281 → ~267 (SOW-48 §7; no incidental free clearances anticipated, unlike
round 20's `test_mock.py:146`, since no site here is upstream of a second distinct
finding).

This is a single-pass round (14 findings, smaller than round 20's 72) — no split
offered or needed, per SOW-48 §6/§7's own reasoning.

## 3 — `coverage-90` — unchanged, still closed

Not touched by this ruling. Chain remains at `SOW-11` CLOSEOUT. No new charter.

## 4 — the two binding process lessons — carried forward again

1. Rebase-at-round-start: the round 21 stream verifies `HEAD == origin/main` exactly
   before starting, not just ancestor-of.
2. Coverage checked every round, not just at merge: the round 21 stream's gate table
   must show coverage at both start-of-round and post-fix.
3. SOW-durability check: Master, not the stream's own word, confirms push state before
   any claim built on it (held again this session — see §5).

## 5 — SOW-48's own durability, verified by Master directly

`git branch -r --contains 1edbd6a` confirms SOW-48's commit is on `origin/main`. Push
landed as `5a9d414..ce3a00c` — Master verified this discrepancy (a two-commit push, not
one) rather than assuming a mismatch meant a lost commit: `ce3a00c` is a **sibling
Master seat's** concurrent commit (`Claude Fable 5` co-author, a `palette-census`
charter, unrelated to this work), already sequential on local `main` HEAD by the time
Master ran `git push` — confirmed via `git merge-base --is-ancestor 1edbd6a ce3a00c`
(true) and `git show --stat ce3a00c` (a different file, different author-tag). Master
did not author, stage, or review that commit's content; it was already committed by the
sibling seat before Master's push ran. The sibling seat's other uncommitted work
(`STATE.md`, `stream-index.md`, both still showing modified-not-staged) was confirmed
untouched throughout — `git status --short` checked before and after every git operation
this session.

## 6 — sibling-seat isolation, held throughout

Four concurrent `zeo-master` processes confirmed live via `ps aux` at session start
(unchanged in kind from RULING-256 §6, one more than that session's three). The `org`
repo's working tree carried uncommitted work from at least one sibling seat throughout
this session (`STATE.md`, `stream-index.md` edits) — none of it read for content, staged,
or touched at any point, confirmed by an explicit `git status --short` check before every
stage and every push.

## 7 — what this ruling does not do

- Does not execute round 21 — chartering is the grant of scope; a `zeo-stream` spawn is
  the next act, immediately following this ruling's filing.
- Does not charter the two excluded production sites (§1, §2) — a future round may, with
  its own recon of the `isinstance`-narrowing fix shape.
- Does not charter the 30-finding `index`-error Google-API cluster (§1) — unreconned,
  different root-cause class.
- Does not set a new numeric target beyond RULING-234's own "typecheck runs clean" (0
  errors) — already established.
- Does not charter `coverage-90` past 90%.
- Does not authorize anything RULING-234 through RULING-256 did not already authorize
  for the broader typecheck-clean charter — this narrows scope within it.

## 8 — reception, and the next act

1. Spawn `quackverse-lint-mypy-backlog` round 21 as a `zeo-stream`, scoped to this
   ruling's §2 site list, excluding §1's two production sites.
2. Round 21 gates on its own branch, merges `--no-ff` from the main-holding tree, gates
   again on main, pushes — per the standing merge ritual. A red at either gate reverts.
3. A follow-up ruling records the merge and re-measures all four gates fresh, same
   discipline every ruling in this chain has held itself to.

- MASTER (quackverse), 2026-08-16
