---
sow: autonomous-delivery-t1
n: 1
schema_rev: 17
project: zero-employee
status: SUPERSEDED-BY AUTONOMOUS-DELIVERY-T1-SOW-02-APP-V0-EXACT-HEAD-CHECKS.MD
lifecycle: DESIGN-MEMO
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
done_when: '`go test ./internal/delivery ./internal/governance ./cmd/zeo` → exit 0
  with the complete fake-provider and temporary-remote adversarial battery; `make
  verify-go` → exit 0; The App manifest requests only contents write, pull requests
  read, checks read, and implicit metadata; webhook is inactive and repository selection
  is documented as selected-only.; A timeout after the provider accepted a merge cannot
  cause a second merge request: restart reconciles provider state and converges to
  one immutable effect receipt.; No test log, JSON output, receipt, error, or process
  argument contains the private key, JWT, installation token, host credential path,
  or raw provider response.; After independent review and one Operator-owned App registration
  and selected-repository installation act, an authorized non-self-authored fixture
  merges and certifies without an Operator GitHub merge or close click.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: intake:2026-09-01-build-github-app-autonomous-delivery-t1
resolved_by: autonomous-delivery-t1-SOW-02-app-v0-exact-head-checks.md
---

# SOW-01: GitHub App exact-head autonomous delivery T1

_Promoted from intake `intake/2026-09-01-build-github-app-autonomous-delivery-t1.md` (grounded proposal)._

## Problem

Routine technical integration still terminates in an Operator GitHub click even though Unit 2C already proves exact-head authorization and post-merge certification. The runtime lacks a least-privilege App credential client, SHA-fenced merge executor, durable effect state, and ambiguity reconciliation path.

## Desired invariant

Given a persisted authorized Unit 2C record and unexpired PrepareMergeRecord, ZEO uses a repository-scoped GitHub App installation token to submit exactly one merge-commit request for the bound head, reconciles every response before retry, persists a secret-free immutable effect receipt, certifies the observed merge, and never asks the Operator to merge or close the PR.

## Approach

- Add a standard-library GitHub App authenticator: parse an RSA private key supplied by an injected secret source, sign a short-lived RS256 JWT, request a repository-scoped installation token, cache only until bounded expiry, and redact all HTTP/provider failures to controlled diagnostic codes.
- Add a direct net/http GitHub client for PR state, exact check state, installation repository identity, SHA-fenced merge-commit submission, and post-response reconciliation. Do not reuse user gh configuration or GH_TOKEN.
- Add a versioned MergeEffectRecord and append-only store keyed by the existing authorization and prepare receipt IDs. Persist intent before mutation; after timeout, connection loss, or 5xx, enter AMBIGUOUS and reconcile PR state before any retry.
- Add `zeo delivery integrate` to load existing authorization and preparation records, validate expiry and identity, persist intent, execute or reconcile, invoke existing post-merge verification, and emit deterministic secret-free JSON with refusal exit 2.
- Repair remote preservation so the inspected head must be advertised by an explicitly trusted remote ref; keep network reachability and object preservation as separate diagnostics.
- Add a private GitHub App manifest and installation runbook for T1 permissions only: contents write, pull requests read, checks read, implicit metadata read, inactive webhook, selected repositories. Registration and installation are the sole Operator credential checkpoint after fake-provider gates pass.
- Prove the vertical against an httptest fake provider and a temporary bare Git remote, including stale head, changed base, untrusted check publisher, expired prepare, replay, 409/422, timeout-after-effect, already-merged reconciliation, non-merge reconciliation, secret redaction, and controller restart at every effect boundary.
- Keep live mutation disabled until the integration-authority ruling and independent Sparring verdict are bound to the exact implementation head.

## Files expected to change

- `internal/delivery/app_auth.go`
- `internal/delivery/github.go`
- `internal/delivery/effect.go`
- `internal/delivery/store.go`
- `internal/delivery/*_test.go`
- `internal/governance/git.go`
- `internal/governance/git_test.go`
- `cmd/zeo/delivery.go`
- `cmd/zeo/delivery_test.go`
- `cmd/zeo/main.go`
- `packaging/github-app/manifest.json`
- `docs/decisions/autonomous-delivery-t1.md`
- `Makefile`

## Non-goals

- No new organizational seat or authority inferred from the GitHub App identity.
- No provider auto-merge, merge queue, webhook daemon, check publication, ruleset mutation, branch deletion, or worktree deletion in T1.
- No Rod personal access token, gh user configuration, private key, installation token, or secret-bearing provider response in model context or durable evidence.
- No squash or rebase merge support.
- No reopening or renaming of closed Unit 2C semantics.
- No live repository merge before exact-head Sparring acceptance and disposition of integration authority.

## Grounded observations

- The measured integration burden is 69 same-day merges across three repositories, including 32 org merges performed by the Operator provider identity. (`projects/zero-employee/briefs/25-autonomous-delivery-controller-principal-validation-2026-09-01.md:43-78`)
- Unit 2C is closed and the current runtime already supplies exact-head authorization, preparation, and post-merge certification but no provider merge effect executor. (`projects/zero-employee/briefs/25-autonomous-delivery-controller-principal-validation-2026-09-01.md:96-110`)
- The accepted controller boundary requires one SHA-fenced merge request, ambiguity reconciliation, durable effect receipt, existing post-merge certification, and no branch or worktree deletion in the merge effect. (`projects/zero-employee/briefs/25-autonomous-delivery-controller-principal-validation-2026-09-01.md:218-262`)
- The target credential boundary is a repository-installed least-privilege GitHub App whose private key and installation token never enter model context or receipts. (`projects/zero-employee/briefs/25-autonomous-delivery-controller-principal-validation-2026-09-01.md:264-280`)
- The existing GitHub provider adapter shells through gh and optionally forwards GH_TOKEN, which is unsuitable as unattended App custody. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/governance/github.go:223-252`)
- The current remote-reachability predicate only contacts origin HEAD and does not prove preservation of the inspected commit on a trusted remote ref. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/governance/git.go:59-85`)
- PrepareMerge already validates authorization, re-fetches merge settings, refuses drift, and issues a bounded record suitable for immediate effect execution. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/governance/prepare_merge.go:11-70`)
- The public CLI currently stops at evaluate, persist-authorization, prepare-merge, and certify-post-merge, leaving a precise delivery command seam. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/cmd/zeo/governance.go:50-70`)
- The current policy permits only MERGE_COMMIT and cannot be configured to waive exact-head or independent-review protections. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/internal/governance/policy.go:13-48`)
- The Go module has no JWT dependency; GitHub App RS256 signing can be implemented with the standard crypto packages and no new supply-chain checkpoint. (`/Users/rodbot/code/zeroemployeeorg/zero-employee/go.mod:1-25`)

## Interpretations

- T1 should consume Unit 2C records and add only App authentication, the merge effect receipt/state, reconciliation, and CLI orchestration.
- A direct net/http provider client is required so unattended service custody does not depend on a user gh configuration or personal token.
- The first App permission set can be limited to contents write, pull requests read, checks read, and implicit metadata read; T1 does not publish checks or edit rulesets.
- Live App installation is a credential checkpoint, but registration artifacts and the complete fake-provider mutation battery can land before that one Operator act.

## Done when

- command: `go test ./internal/delivery ./internal/governance ./cmd/zeo` expect exit 0 with the complete fake-provider and temporary-remote adversarial battery
- command: `make verify-go` expect exit 0
- inspection: The App manifest requests only contents write, pull requests read, checks read, and implicit metadata; webhook is inactive and repository selection is documented as selected-only.
- inspection: A timeout after the provider accepted a merge cannot cause a second merge request: restart reconciles provider state and converges to one immutable effect receipt.
- inspection: No test log, JSON output, receipt, error, or process argument contains the private key, JWT, installation token, host credential path, or raw provider response.
- inspection: After independent review and one Operator-owned App registration and selected-repository installation act, an authorized non-self-authored fixture merges and certifies without an Operator GitHub merge or close click.
