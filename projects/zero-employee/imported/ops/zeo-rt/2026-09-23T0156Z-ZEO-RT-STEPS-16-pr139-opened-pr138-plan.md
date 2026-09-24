---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0156Z-ZEO-RT-STEPS-16-pr139-opened-pr138-plan.md"
source_sha256: d4fd1968fc816a9b7d10c3e1361f636b5cb9aa67e32a2d1a29e52d670930e4f1
source_bytes: 3915
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-16 — R-21 published as PR 139 and approved; PR 138 merge plan

**Block:** `ZEO-RT-STEPS-16` · **Written:** 2026-09-23T01:56Z · **Status:** PR 139 approved, `ci/zeo/runtime` in progress; PR 138 untouched, plan ready · **Rules:** R-21, R-22, R-23, R-25 §4

## Publish

Operator's choice (STEPS-15): the same verified head through the gate under `principal/`.
`zeo publish` returned:

```
{"receipt_digest":"sha256:f0eb5eda7d2b66dfdd8d069d6938b3d2d90e3c298877dd9296e255d675de99aa",
 "ref":"refs/heads/principal/r21-discovery-predicate-20260922",
 "request_id":"f7de7113e9900c3f2e2f2b04a82be20778f49117a95bdad3b41acc7a4fe15626",
 "sha":"d2a990944e118fc499533520fb4de8ce4558b558","state":"PUBLISHED"}
```

Retained as `qualification-bdb7d21b/publication.json`. `git ls-remote` read the ref back at
`d2a99094`. Publisher checkout: `/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee`. The
local branch keeps its old name `codex/r21-discovery-predicate-20260922`; no `codex/` ref was
pushed.

## PR 139

<https://github.com/rodriveracom/zero-employee/pull/139>, opened ready (not draft, so the
controller discovers it), base `main`, head `d2a99094`, `MERGEABLE`, author `matorclawson`.

- Controller discovered it at 2026-09-23T01:51:46Z: pipeline 96, `WAITING`
  `ci.server_execution_pending`, no hold; main `4249f165` still PASSED beside it.
- **Approved by `rodriveracom` on `d2a99094`** (read via `gh pr view`, review commit id checked).
- At 01:56Z: `ci/zeo/runtime` check run `in_progress` from App 4796237;
  `ci/woodpecker/manual/runtime-go-v1` pending; merge state `BLOCKED` on checks.

Next act under R-25 §4: when `ci/zeo/runtime` is `success` on `d2a99094`, merge with a merge
commit, then read the controller's next tick for a clean pass on the new main.

## PR 138 — plan, nothing changed on the branch

The operator reports GitHub listing five conflicts against current main, matching the STEPS-15
preview. Step 5 merges main **after** R-21 merges, so the merge happens once. Once PR 139
merges, main's tree equals `d2a99094`'s, and `git merge-tree --write-tree e6781b6e d2a99094`
gives **15 hunks in 9 files** (merged tree `839ff74a…`). Every hunk was read, and each has a
determined resolution:

| file | hunks | resolution |
|---|---|---|
| `internal/delivery/authority_store.go` | 1 | keep 138's `ReviewPublication` field beside main's fields |
| `internal/delivery/server_lifecycle.go` | 4 | keep both imports (`authorityjson`, `cibounds`); keep 138's two `PolicyDigest` fields and the hold carrying `PolicyDigest` |
| `internal/delivery/server_discovery_test.go` | 1 | 138's `"github_app.provider_http_401"`: 138 changed `github_client.go:84` to return `provider_http_<status>` and that line merges in unconflicted, so R-21's `diagProviderRefused` would be wrong in the merged tree |
| `internal/localci/model.go` | 1 | main's line: it is 138's plus `r.LogBytes > p.logLimit()` |
| `internal/localci/runner.go` | 1 | main's `p.logLimit()` |
| `internal/localci/server_policy.go` | 2 | main's field block (adds `CompletionMarker`) and main's `MaxEvidenceBytes` / completion-marker checks |
| `internal/localci/worker_admission.go` | 1 | 138's block: it is main's plus `ReconciliationTarget` |
| `internal/localci/worker_admission_host.go` | 2 | keep both checks (138's drain-policy and main's service-name); start command uses main's `serviceName()` with 138's `errors.Join` |
| `docs/ci-review-reliability-20260921.md` | 2 (add/add) | 138's file: every line of R-21's 61-line version is already in 138's 1,723-line version |

Then: `gofmt`, `go build ./...`, `go vet` of the touched packages, and a race run of
`internal/delivery` and `internal/localci` on the host before pushing. The merge is a merge
commit, no rebase, and the PR stays draft. The push has to go through `zeo publish` bound to a
zeoci receipt for the merge head, since PR 138's branch is `principal/`.
