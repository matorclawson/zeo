---
sow: quackverse-fs-internals-fix
project: quackverse
rev: a
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-fs-internals-fix-SOW-01-three-files-reworked-collection-clean.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: 4b8d71a
last_head_work_repo: 9ad24417
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'done_when' quackverse-fs-internals-fix-SOW-01-three-files-reworked-collection-clean.md → hit at line 12; grep -n 'RULING-REQUESTED' same file → hits at lines 130, 225; (quackverse repo) git merge-base --is-ancestor d7ea2511 origin/main → exit 1 (NOT an ancestor); git merge-base --is-ancestor af953c0a origin/main → exit 0 (IS an ancestor, identical patch content, rebased SHA)"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — quackverse-fs-internals-fix chain archaeology (RULING-241)

**Chain read: 1 file, 244 lines, read to EOF this session.** Schema-era (frontmatter present,
`schema_rev: 17`). This stream is board-visible, `status: SHIPPED`, RESTING — NOT dark, NOT
closed by this recon. `zeo --board | grep fs-internal` confirms `quackverse-fs-internal... 1
SHIPPED 2026-08-15`. This recon is read-only archaeology; it changes nothing and files no stub.

**Birth order.** Trivial — one file, one commit. `quackverse-fs-internals-fix-SOW-01-three-files-
reworked-collection-clean.md` is the entire chain to date.

**Inbox / diary.** `zeo --inbox quackverse-fs-internals-fix`: 0 documents, 0 open, 0
answered-by-ruling, 0 resolved, 0 by-supersession — no ruling was ever requested or landed for
this stream. `learnings/fs-internals-fix/` (fleet-wide root) does not exist on disk (checked,
absent).

## 3a. DoD as first stated, and what the last rev claims

- First stated, frontmatter `done_when` (SOW-01:12): `"pytest quack-core/tests/test_fs
  --collect-only -> 0 errors"`. Restated in prose (SOW-01:50-54): resolve
  `test_operations.py`/`test_path_utils.py`/`test_utils.py`'s three collection errors
  (`ModuleNotFoundError` x2, `ImportError` x1) by sorting each import DELETE-vs-REWORK per
  SOW-37/RULING-118's discipline, "without touching any other file in `test_fs/` or any other
  cluster's scope."
- Last rev's claim (same document — N=1, so "last rev" is this document's own closing sections):
  SOW-01:221-230 (`## I. Disposition summary for Master`) — "**Cluster B: SHIPPED,
  `restaufwand: 0`.**" 140 tests collected, 0 collection errors, 58/58 of this cluster's own tests
  pass. SOW-01:234 (`## J`): "This SOW's `done_when` is met and no further work is chartered to
  this stream under RULING-228's scope."
- **Cross-check against live `quackverse` today (not stale-trusted):** every ledger claim
  (SOW-01:27,32,37,42) cites `commit: quackverse@d7ea2511`. Live: `d7ea2511` is a real commit
  object (`git cat-file -t d7ea2511` → `commit`) but `git merge-base --is-ancestor d7ea2511
  origin/main` → **exit 1, NOT an ancestor** — it is not reachable from any branch on origin
  today. The identical patch landed anyway, under a different SHA: `af953c0a` ("fs-internals-fix:
  fix three test_fs collection errors, RULING-228 Cluster B", same message, dated 2026-08-15) IS
  an ancestor of `origin/main` (`--is-ancestor` → exit 0), and a byte-diff of `d7ea2511` vs
  `af953c0a`'s patch to `test_operations.py` differs ONLY in the commit-header line (content
  identical) — a rebase re-shaed the commit without changing its content. So the DoD's
  collection-clean claim is corroborated by content on `main` today, but not by the SHA literally
  written in the ledger. See 3c.

## 3b. Dropped ideas (raised then absent from a later rev)

N=1 file — no prior recon and no successor SOW existed before this one to test carry-forward
against, so the classic "raised in rev K, absent by rev K+1" check has no second rev to check.
Nothing to report under this heading for this chain as it stands.

## 3c. Claims asserted without a check

- **Every ledger claim's `commit:` field does not resolve on the branch it implies.** All four
  claims (SOW-01:27, 32, 37, 42) hardcode `quackverse@d7ea2511`. As shown in 3a, that SHA is not
  an ancestor of `origin/main` today — it is an orphaned local object, not a landed commit on any
  live branch. This is the exact CLAUDE.md §15 §SHARED-MAIN failure mode named doctrine
  ("multiply-paid... a hardcoded last_head SHA... trust the read, distrust the memory"): the
  branch `quackverse-fs-internals-fix/fix` this SOW pushed to (SOW-01:206-209) no longer exists on
  origin (`git branch -r | grep fs-internal` → no hits), and the merge that landed the content did
  so under a rebased SHA (`af953c0a`) never recorded back into this SOW. The claims are not false
  — content-verified equivalent landed — but as literally written, none of the four `commit:`
  citations independently resolve without the extra archaeology done in 3a.
- **`last_head_sow_repo: DERIVE-AT-COMMIT` (SOW-01:20)** — the durability-tripwire field (CLAUDE.md
  §15) was left as an unfilled placeholder literal, never replaced with a real sha. A resuming
  Claude reading this chain cannot use it to check sow-repo push-durability as the field is
  designed to allow.

## 3d. Open questions answered in prose

- Question (implicit): do the two small behavior losses found in section D (`_safe_path_str`'s
  dropped `logger.warning`; `_get_file_type`'s dropped content-sniffing) warrant a
  `RULING-REQUESTED`? Answered in the same breath, not escalated: "Neither loss was judged severe
  enough to warrant `RULING-REQUESTED` — both are narrow, non-load-bearing... so this stream made
  the disposition call itself and documented it inline" (SOW-01:130-135).
- Question (implicit): should the pre-existing `os.chdir` leak bug in `test_is_subdirectory`
  (SOW-01's own untouched original content, outside the per-symbol scope) be fixed by this stream
  or left/escalated? Answered in prose, not escalated: "Fixed with `monkeypatch.chdir`... rather
  than leaving new content fragile against a sibling test's pre-existing defect" (SOW-01:158-167).

## 3e. Blocked / deferred items, and whether a ruling landed

- **`test_architecture.py`'s `PACKAGE_ROOT` checker defect** (computed one directory too shallow;
  structurally fails `test_ops_import_boundary` for any file importing `_internal`/`_ops` by
  name) — explicitly named in `restaufwand`, NOT fixed: "belongs to whichever cluster or
  lint-mypy-backlog stream next touches `test_architecture.py`" (SOW-01:39); reiterated
  SOW-01:227-230. `zeo --inbox quackverse-fs-internals-fix` today: 0 open, 0 answered-by-ruling —
  **no ruling was ever requested or landed for this item.** Live check: the defect **was fixed**
  anyway, not via a ruling but by a sibling stream — `git log -S "one directory too shallow"
  --oneline --all -- quack-core/tests/test_fs/test_architecture.py` → commit `4abf2f32`
  ("fs-test-suite-fix: sub-problem 1 (test_api_surface.py + test_architecture.py, 6 failures)"),
  whose in-file replacement comment explicitly names this stream: "confirmed doctrine per
  `quackverse-fs-internals-fix-SOW-01`: test_operations.py's entire purpose is testing
  `_ops.base.FileSystemOperations` directly." `zeo --board` shows the successor stream
  (`quackverse-fs-test-sui[te-fix]`, n:3, SHIPPED, 2026-08-16) — organic pickup, not a ruling.
- **53 other pre-existing `test_fs` failures outside this cluster's three files**
  (`test_service.py`, `test_results.py`, `test_atomic_wrapping.py`, `test_api_surface.py`,
  `test_architecture.py::test_internal_import_boundary`) — named, not fixed, "outside Cluster B's
  three-file charter" (SOW-01:39, restated SOW-01:174-178). No ruling requested (inbox empty). The
  successor stream's commit message ("sub-problem 1 ... 6 failures") implies a companion
  sub-problem-2 pass may exist for the remainder, but that is outside this stream's own chain and
  not independently confirmed here.
- **Git remote redirect hazard** — `origin` on `quackverse` resolves to
  `git@github.com:sovereignagents/quackverse.git`; GitHub reported on push "This repository moved.
  Please use the new location: git@github.com:zeroemployeeorg/quackverse.git." Flagged, not acted
  on: "did not re-point the remote unilaterally (fleet-coordinated act, not a single stream's
  call). Flagged for the operator/Master" (SOW-01:211-217). No ruling landed for this stream
  specifically (inbox empty). Live check today: `git remote -v` in `work_worktree` still resolves
  `origin` to `sovereignagents/quackverse` — unchanged since SOW-01 — while the local filesystem
  path itself already lives under `/Users/rodbot/code/zeroemployeeorg/quackverse` (the new org
  name): the directory migrated, the remote config did not.

— fs-internals-fix-archaeology Claude, 2026-08-16
