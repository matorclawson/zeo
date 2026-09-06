---
sow: production-bootstrap-postmerge-qa
n: 1
schema_rev: 17
project: zero-employee
incarnation: 41dc637b
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
supersedes: none
predecessor: none
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-postmerge-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-pr77-postmerge-qa
branch: stream/production-bootstrap-postmerge-qa/sow-01
last_host: matormini-01.local
last_head_sow_repo: 1ff055d5204d9d55ae86dc463d95b6aa85078c7d
last_head_work_repo: dbfddcf4f8ff7bb69cf738fbb269f75211f68439
done_when: "PR 77 ancestry and parentage are exact, every owned blob is identical through accepted ancestor, final head, and merged main, intervening paths are classified as trunk, focused and full gates pass on merged main, and live production plus canary pins remain unchanged under read-only inspection"
ledger:
  - claim: pr77-postmerge-lineage-and-owned-bytes-pass
    state: FINDING
    commit: zero-employee@dbfddcf4f8ff7bb69cf738fbb269f75211f68439
    check: "git parent and ancestry probes plus per-path blob IDs -> 496206d8 is ancestor of aa70b182, aa70b182 is merge parent of dbfddcf4, and all 16 PR-owned paths have identical blobs at 496206d8, aa70b182, and dbfddcf4"
    gate: "no reviewed production-bootstrap implementation, test, documentation, or release byte changes during trunk reconciliation or merge"
  - claim: reconciliation-added-paths-are-exact-then-current-trunk
    state: FINDING
    commit: zero-employee@aa70b182f2a383615f2c87a1dd3b3e86ed49229c
    check: "all 52 paths changed by 496206d8..aa70b182 are outside PR 77 ownership and have blob IDs exactly equal to then-current trunk parent 5662ccc; combined merge-resolution deltas are empty and aa70b182..dbfddcf4 has zero tree delta"
    gate: "trunk intake only, with no hidden conflict resolution or implementation rewrite"
  - claim: merged-main-functional-and-full-gates-pass
    state: FINDING
    commit: zero-employee@dbfddcf4f8ff7bb69cf738fbb269f75211f68439
    check: "focused go test -race across buildidentity lifecycle service launchd and cmd/zeo -> GREEN; make verify -> 1123 Python passed, 1 documented unrelated skip, isolated distribution GREEN, every Go package GREEN"
    gate: "production admission and serving-build controls remain functional after merge"
  - claim: production-clean-496-pin-and-canary-remain-unchanged
    state: FINDING
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "read-only stat digest build metadata plist launchctl lsof ps and status RPC -> production PID 22705 runs=2 exact SHA-qualified binary digest and clean runtime identity; canary PID 11318 runs=1 original start command root socket and digest"
    gate: "postmerge QA causes no service, provider, registry, admission, supervision, production, or canary mutation"
---

# Production bootstrap postmerge QA — PR 77 lineage, bytes, gates, and live pins PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict and boundary

Runtime PR #77 receives an independent postmerge **PASS**. Accepted
implementation ancestor `496206d8fd4ff905584f83754084ecbbd4609519`, final PR
head `aa70b182f2a383615f2c87a1dd3b3e86ed49229c`, and merged main
`dbfddcf4f8ff7bb69cf738fbb269f75211f68439` preserve every reviewed PR-owned
byte. The intervening reconciliation contains only then-current trunk bytes,
and the exact merged tree passes focused race tests and `make verify`.

This is a software and read-only live-state reconciliation. It grants no
production transition, provider allocation, seat admission, registry action,
supervision action, service restart, canary action, release action, or merge
authority. No product code was edited. No daemon, plist, root, socket, database,
provider, registry, production artifact, or canary was mutated.

## 2. Exact hosted lineage and parents

Hosted PR #77 is `MERGED`; its recorded final `headRefOid` is exact
`aa70b182f2a383615f2c87a1dd3b3e86ed49229c` and its merge commit is exact
`dbfddcf4f8ff7bb69cf738fbb269f75211f68439`. Hosted Python, Go, macOS Unit 1,
and zeo checks are successful; the deep-governance job is expected-skipped.

Git ancestry checks passed in both directions required by the history:
`496206d8` is an ancestor and first parent of reconciliation merge `aa70b182`,
whose second parent is then-current trunk `5662ccc07203893b8d7b77b384c47eea29b98e5c`.
The final GitHub merge `dbfddcf4` has trunk `5662ccc` as first parent and exact
PR head `aa70b182` as second parent. Both `496206d8 -> aa70b182` and
`aa70b182 -> dbfddcf4` returned true under `git merge-base --is-ancestor`.

## 3. Complete PR-owned byte identity

The hosted PR file list contains 16 owned paths: three release fragments;
`cmd/zeo/actor_test.go`; `docs/actor-lifecycle.md`; both build-identity source
and test; four lifecycle source/test paths; coordinator source; launchd source
and test; and the service production-admission test.

For every one of those 16 paths, `git rev-parse <commit>:<path>` produced one
identical blob ID at `496206d8`, `aa70b182`, and `dbfddcf4`. The comparison was
counted from the hosted PR file list and failed closed on any mismatch. It
therefore covers every PR-owned implementation, test, documentation, and
release path rather than a sample.

## 4. Trunk reconciliation classification and conflict audit

Exactly 52 paths differ between accepted ancestor `496206d8` and reconciled
head `aa70b182`: four unrelated cold-start release fragments, the Makefile,
32 app paths, 11 app reviewer-evidence paths, three cold-start Python source or
scaffold paths, and one cold-start Python test. None is in the 16-path PR-owned
set. Every resulting blob is byte-identical to the same path at then-current
trunk parent `5662ccc`; the check failed on any overlap or unequal blob.

`git diff-tree --cc` reports no combined conflict-resolution delta for either
merge, and `git diff aa70b182..dbfddcf4` names zero paths. Thus no manual
resolution byte is hidden in the reconciliation and the final merge result is
tree-identical to the reviewed PR head.

## 5. Merged-main behavioral and full gates

At detached exact merged main `dbfddcf4`, the focused command
`go test -race -count=1` passed `internal/buildidentity`, `internal/lifecycle`,
`internal/service`, `internal/service/launchd`, and `cmd/zeo`. This re-executes
the serving-build identity chain and the production-admission, capsule,
reservation, launchd, and CLI controls through the existing harness.

`make verify` passed the complete repository contract: registry validation,
format-check across 168 files, lint, release-fragment validation, 1,123 Python
tests, one explicit pre-existing sibling-org digest-hook skip, isolated
source/wheel construction and installed entry point, and every Go package.
The detached verification worktree remained product-clean; `.venv` is ignored.

## 6. Production daemon remains pinned to accepted clean build

Read-only inspection found production still running at PID `22705`, PPID 1,
with launchd `runs=2` and last exit zero. Its program remains the immutable
SHA-qualified path
`/Users/rodbot/.local/lib/zeo/zeo-production-496206d8fd4ff905584f83754084ecbbd4609519`.
The binary remains UID 501 mode `0555`, SHA-256
`5544abe8447f46fff17eaeeda06b32868288549b1cf3e61159f0c3ea345a4b2d`, with
Go build metadata `vcs.revision=496206d8fd4ff905584f83754084ecbbd4609519`
and `vcs.modified=false`.

The plist remains UID 501 mode `0600` and names the exact binary, exact
production root, `daemon run`, and `bypassPermissions`. Root, bindings, and
service directories remain UID 501 mode `0700`; the exact socket is UID 501
mode `0600` and held by PID 22705. A read-only framed status request returned
`ready=true`, `debug=false`, exact `runtime_release_sha=496206d8...`,
`build_identity_available=true`, and `build_identity_modified=false`.

## 7. Canary remains unchanged

The separate canary remains PID `11318`, PPID 1, launchd `runs=1`, never
exited, with original start time `2026-09-05 03:14:19`. Its command still names
binary `/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106`, Canary 2 root,
and `bypassPermissions`; PID 11318 still holds that root's exact socket. Binary
SHA-256 remains
`107ab33d02e0462521e30abc22112d87e45d74a317defb7870633dce48a3b4c9`.
No signal, restart, repurpose, write, or other canary effect occurred.

## 8. Resume pointer and channel audit

Principal may rely on exact merged main `dbfddcf4` as byte-preserving PR #77
integration and on the live production daemon remaining deliberately pinned to
accepted clean build `496206d8`. Advancing that live binary is a separate
effect requiring separate authority; this QA neither recommends nor performs
it. Any unexplained production PID, binary, digest, build-metadata, plist, root,
socket, or canary change invalidates the live cutoff and requires fresh review.

All findings from this postmerge reconciliation are filed in this append-only
SOW. There is no ruling request.
