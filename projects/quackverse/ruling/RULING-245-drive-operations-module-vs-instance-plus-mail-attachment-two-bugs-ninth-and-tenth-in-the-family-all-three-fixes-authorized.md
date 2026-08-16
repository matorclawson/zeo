---
ruling: "245"
title: "SOW-34's three ruling-requested fix sites are all confirmed live on current main, independent of the round's own claim, and all three are authorized: (1) drive/operations/download.py:53 and upload.py:73 call paths_service.resolve_project_path(...) as a bare module function -- ninth generation of the module-vs-instance disease, identical shape to the already-fixed drive/service.py, different files never touched by that fix; (2) mail/operations/email.py:396 handle_attachment's file_path = str(standalone.join_path(...)) never unwraps the DataResult, unconditional, breaks every real attachment save; (3) mail/operations/email.py:401 and mail/operations/attachments.py's equivalent site subscript standalone.split_path(...)'s DataResult directly inside the filename-collision retry loop, TypeError swallowed, attachment silently dropped."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#34"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next SOW cites RULING-245, ships all three fixes with the pinned tests rewritten from bug-reproducing to success-asserting, and make lint/test-fast/typecheck all reported fresh post-fix"
cosign: "project-scope, Master-final (RULING-021 s1). Touches production code on an external-API integration surface (Google Drive, Gmail) -- narrow, well-precedented, low-design-risk fixes, but a behavior change, correctly escalated rather than folded into mechanical mypy work."
---

# RULING-245 — three fix sites, all confirmed live, all authorized

## 0 — verification performed independently, not inherited from SOW-34's own claim

`[BYTES-READ this session, on current main @ 9ad24417 (post the round17 merge that landed
SOW-34's pinning tests): quack-core/src/quack_core/integrations/google/drive/operations/
download.py lines 40-60 and upload.py lines 60-80, live -- confirms both
resolve_download_path and resolve_file_details call `paths_service.resolve_project_path(...)`
directly on the imported module `quack_core.core.paths.service`, not an instantiated
PathService, matching drive/service.py's now-fixed shape exactly (RULING-238/240)
but in two different files that fix never touched. LIVE EXECUTION, this session:
`from quack_core.core.paths import service as paths_service; paths_service.resolve_project_path('x')`
raises `AttributeError: module 'quack_core.core.paths.service' has no attribute
'resolve_project_path'` -- confirmed independently of SOW-34's own claim, same command,
same result.

quack-core/src/quack_core/integrations/google/mail/operations/email.py, `grep -n
"join_path|split_path|file_path"` -- confirms line 396 `file_path =
str(standalone.join_path(storage_path, clean_name))` (no `.data` unwrap, `str()` on a
DataResult produces the pydantic model's repr, not the path) and line 401 `path_parts =
standalone.split_path(file_path)` (subscripted later without unwrap) both present exactly
as SOW-34 describes. Read handle_attachment's full body (lines 341-422) -- confirms the
unconditional nature of the join_path bug (fires on every call, not gated behind the
collision branch) and the collision-only nature of the split_path bug (inside the retry
loop only). Did not independently re-run SOW-34's own live Path.exists()/rglob
reproduction for Bug A or the TypeError reproduction for Bug B -- those are accepted on
the strength of the round's own committed, gate-green pinning tests (7 tests, all
currently PASS by asserting the CURRENT buggy behavior, which is itself a form of
verification: a wrong claim would either fail to pin anything or require assertions that
don't match real execution) plus the structural read above, which independently confirms
the missing unwrap is real code, not a misreading.]`

Both findings check out. Neither is a stale-branch artifact (unlike RULING-243's own
half-ghost) -- this round's `git merge-base origin/main HEAD` was verified twice, before
and after a fresh fetch, and matched `origin/main`'s own tip both times, per SOW-34 s0.

## 1 — the ruling (imperative)

1. **`drive/operations/download.py:53`** (`resolve_download_path`) and
   **`drive/operations/upload.py:73`** (`resolve_file_details`): replace the bare
   `paths_service.resolve_project_path(...)` call with an instantiated
   `path_service = paths_service.PathService()` followed by
   `path_service.resolve_project_path(...)`, matching the exact fix shape already live at
   `drive/service.py:229` and `:293` (RULING-238/240's own fix). Two independent
   call sites, same one-line-pattern fix at each.
2. **`mail/operations/email.py:396`** (`handle_attachment`'s Bug A): unwrap
   `standalone.join_path(storage_path, clean_name)`'s `DataResult` via `.data`
   (checking `.success` first, consistent with this codebase's established defensive
   pattern), matching `attachments.py`'s own already-correct unwrap of its own
   `join_path` call a few lines above the equivalent site in that file. Do not simply
   wrap the existing line in `str(...)` differently -- the fix must check `.success` and
   use `.data`, not just find a code path that happens to stringify differently.
3. **`mail/operations/email.py`'s and `mail/operations/attachments.py`'s `split_path`
   sites** (Bug B, both inside the filename-collision retry loop): unwrap
   `standalone.split_path(file_path)`'s `DataResult` via `.data` (checking `.success`
   first), matching the existing correct precedent at `pandoc/converter.py:265` and
   `google/auth.py:246` (`split_result.data[-1]` after checking `.success`).
4. **Proof required, per this session's standing discipline**: the pinning tests
   already committed this round (`test_operations_resolve_project_path_real_bug.py`,
   `test_handle_attachment_split_path_real_bug.py`) must be REWRITTEN from asserting
   the current buggy behavior to asserting the correct fixed behavior -- each test's own
   docstring already states this is required once the fix lands (SOW-34 s2). A green run
   of the OLD assertions after the fix would indicate the fix did not actually land;
   the rewritten assertions are the actual proof.
5. **Full `make lint` + `make test-fast` + `make typecheck` required after**, all three
   numbers reported fresh in the landing SOW, not inherited from this ruling's own
   figures (which will already be one merge stale by the time this lands, per this
   session's own standing discipline).
6. **Rebase check still binding**: before this fix work begins, re-verify
   `git merge-base origin/main HEAD` against the CURRENT `origin/main` tip
   (`9ad24417` as of this ruling's filing, itself already possibly stale by the time you
   read this -- re-fetch and check live) -- RULING-243/244's standing instruction,
   every round, not just once.

## 2 — why this is a ruling and not a mechanical mypy fix

Same reasoning as RULING-236 through RULING-243: these are production code paths on
real external-API integration surfaces (Google Drive upload/download, Gmail attachment
handling), the fixes change return-value contracts that callers depend on, and two of
the three sites (Bug A and Bug B in email.py) are easy to conflate if fixed inside a
larger mechanical pass -- SOW-34 correctly kept them as two distinct, separately-described
findings, and this ruling preserves that separation in its own imperative section.

## 3 — pattern confirmation, for the record

This makes the count nine and ten in the Result-wrapped-value-treated-as-raw family
(RULING-236 through RULING-243 were one through eight; RULING-243 s0 itself was a split
finding, one real one stale, so the family count is by real-bug not by ruling-number).
The masking shape is now well-established: every existing test for each of these call
sites mocks the `standalone`/`paths_service` module wholesale, so the mock's own
hand-written return value (a raw string, a raw list, a `MagicMock` with the right
attribute) papers over what the real `core/fs`/`core/paths` module actually returns
(a `DataResult`/`PathResult`). No new doctrine follows from this beyond what RULING-236
already established -- noted for the pattern log, not because it changes the ruling.

## 4 — what this does not do

- Does not touch the fourth finding named in SOW-35 (the duplicate `LLMIntegration`
  class in `quack_core.integrations.llms.service`) -- that was explicitly NOT escalated
  as a ruling-request this round, correctly left as a named finding for a future round
  or a dedicated Master look.
- Does not authorize any mypy-cluster work beyond these three sites -- the stream's
  charter to continue mechanical clustering on the remaining 507 errors was already
  authorized by RULING-234 and needs no further ruling per round.
- Does not touch `quack-core`'s directory name, package declarations, or import paths
  (RULING-111/232's boundary, unaffected by any of this).

## 5 — reception

`quackverse-lint-mypy-backlog`: your next SOW cites RULING-245, rebases onto current
`origin/main` FIRST (confirm it contains `9ad24417`), ships all three fixes above with
the pinning tests rewritten to assert success, confirms `make lint`/`make test-fast`/
`make typecheck` fresh (expect a small typecheck reduction as a side effect, consistent
with every prior generation of this pattern), and continues mechanical clustering on
whatever the true post-fix count is.

- MASTER (quackverse), 2026-08-16
