---
ruling: "243"
title: "SOW-31's 'seventh bug' claim is HALF a stale-branch false positive: the resolve_project_path finding in google/drive/service.py was already fixed by RULING-240 and merged to main (b6b6eda0) before this round ran -- the mypy-backlog branch has not rebased since round 13 (merge-base 848c3e32, one merge behind main) and is looking at pre-fix code. The OTHER half is genuinely new and confirmed live on current main: standalone.join_path(download_path).parent in download_file crashes because join_path returns DataResult[str], which has no .parent attribute. Fix authorized for the real half only. Executing stream instructed to rebase before its next round."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#31"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next SOW cites RULING-243, confirms it rebased onto current origin/main (containing b6b6eda0) before doing anything else, ships the join_path(...).parent fix with a real non-mocked download_file test, and make test-fast stays at 0 failures"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one line, no org field, no other project's counter. Also a process correction: names why a stale branch base produces false-positive bug reports, binding for how this stream verifies findings against main going forward."
---

# RULING-243 — half a ghost, half a real bug, and why the ghost happened

## 0 — the investigation, and the discovery that this claim is split

`[BYTES-READ this session: quackverse-lint-mypy-backlog-SOW-31 s3 in full (the escalation,
both claimed sub-findings); `git merge-base origin/main origin/quackverse-lint-mypy-backlog/
round13-strict` -> `848c3e32` (the rounds-10-12 merge commit, NOT the more recent
`b6b6eda0` coverage-90 merge that landed RULING-240's fix) -- confirmed this branch has not
rebased since round 13 began, spanning rounds 13/14/15/16; `git show main:quack-core/src/
quack_core/integrations/google/drive/service.py` lines 190-210, live, THIS SESSION, on
CURRENT main (not the branch) -- confirms `_resolve_file_details` already uses
`path_service = paths_service.PathService()` correctly, RULING-240's own fix, already
merged. quack-core/src/quack_core/integrations/google/drive/service.py line 393 on
CURRENT main, live: `parent_dir = standalone.join_path(download_path).parent`, STILL
PRESENT -- this line predates RULING-240's fix scope (which touched only the
`resolve_project_path` call sites, s0 of that ruling names exactly two lines, 197 and
256; this is a third, different line, 393, never touched). LIVE EXECUTION, this session:
`standalone.join_path('some', 'test.txt')` returns a `DataResult` object;
`result.parent` raises `AttributeError: 'DataResult' object has no attribute 'parent'` --
confirmed, independent of SOW-31's own claim.]`

**The first half of SOW-31 s3's claim — that `_resolve_file_details`/
`_resolve_download_path` call `paths_service.resolve_project_path(...)` as a bare module
function — is a FALSE POSITIVE caused by a stale branch base, not a new bug.** RULING-240
(filed and executed earlier this session) already fixed exactly this, and that fix
landed on `main` via the `quackverse-coverage-90` merge (`b6b6eda0`). The
`quackverse-lint-mypy-backlog` branch's own base (`848c3e32`) predates that merge — every
round since round 13 (13, 14, 15, 16) has been working off a `main` snapshot that is one
merge behind, so this round's own recon correctly found broken code IN ITS OWN
WORKTREE, but that worktree does not reflect current `main`. **This is not the stream's
error in judgment — its escalation discipline (pin, don't fix, request a ruling) worked
exactly as intended and caught what would otherwise have been a wasted or duplicate
fix.** It is a sequencing gap: a long-running branch that goes many rounds without
rebasing accrues drift against a `main` that is itself moving via other streams'
merges, and this session's own established pattern (Master merges when a branch
reaches a clean stopping point, not every round) means the branch can be several merges
behind at any given round.

**The second half — `standalone.join_path(download_path).parent` at
`drive/service.py:393`, inside `download_file` — is real, confirmed independently on
CURRENT `main`, not stale.** RULING-240 never touched this line; it is a genuinely
undiscovered eighth bug in the session's Result-wrapper-as-raw-value family, found while
investigating the (partially stale) seventh.

## 1 — the ruling (imperative)

1. **No fix needed for the `resolve_project_path` finding** — already correct on
   `main`. Do not re-apply RULING-240's fix; it is already there.
2. **Fix authorized for `drive/service.py:393`**: replace
   `standalone.join_path(download_path).parent` with a direct `Path`/`coerce_path`
   construction, matching the established precedent at
   `integrations/core/base.py:94-96` (`_ensure_credentials_directory`'s own
   `cred_path = coerce_path(self.credentials_file); parent_dir = cred_path.parent`) —
   `from quack_core.core.fs.normalize import coerce_path` (add the import), then
   `parent_dir = coerce_path(download_path).parent`. `join_path` is unnecessary here:
   it exists to JOIN multiple path segments, and this call site passes exactly one
   argument, which is itself already the full path — the original code's use of
   `join_path` for a single-argument "get the parent" operation was never the right
   tool.
3. **Proof required**: a real (non-mocked) `download_file` test that reaches this line
   with a real path and asserts the parent directory is correctly created/exists — the
   same standard every fix in this family has used.
4. **Full `make test-fast` run required after.**
5. **BINDING PROCESS CORRECTION**: before the executing stream's NEXT round begins,
   rebase `quackverse-lint-mypy-backlog`'s branch onto current `origin/main` (which
   contains `b6b6eda0` and everything merged since) and re-run a fresh `make typecheck`
   to get a true current count — the 458 figure SOW-31 reported is measured against a
   stale base and will shift once rebased (the RULING-240 fix already being present
   removes whatever mypy findings, if any, existed in that already-fixed code from the
   branch's own diff). This is not optional cleanup; continuing to build on a
   one-merge-behind base risks compounding this exact false-positive pattern.

## 2 — why this matters beyond the one bug

This is the FIRST time this session a "new" bug finding turned out to be partially a
stale-base artifact rather than a genuine new discovery. It does not retroactively cast
doubt on the other seven — each of those was verified by Master independently, live,
against the ACTUAL current `main` at ruling time, and this one was too (s0 above is
exactly that check, which is what caught the staleness). **The lesson is procedural, not
about trust**: a long-running branch needs to rebase whenever Master lands a sibling
merge, not just when its own work is ready to merge — otherwise its own bug-hunting
recon can rediscover ghosts.

## 3 — what this does not do

- Does not touch the `resolve_project_path` call sites — already correct.
- Does not charter a rebase-cadence policy beyond this one instruction — a future
  session may want a standing rule ("rebase after every Master merge notification"),
  but that is a bigger process question this ruling does not settle.
- Does not touch any other file.

## 4 — reception

`quackverse-lint-mypy-backlog`: your next SOW cites RULING-243, rebases onto current
`origin/main` FIRST (confirm it contains `b6b6eda0`), re-measures the mypy count fresh,
ships the `join_path(...).parent` fix with a real test, confirms `make test-fast`
byte-identical-or-better, and continues from the true current baseline.

- MASTER (quackverse), 2026-08-16
