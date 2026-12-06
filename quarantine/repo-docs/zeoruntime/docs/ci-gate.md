# Woodpecker CI and the App-owned merge gate

Operator disposition, 2026-09-19: automatic GitHub Actions execution is retired
for cost. All nine retained Actions workflows expose only workflow_dispatch;
manual dispatch is an explicit exception, not the CI route. No workflow is deleted.
Native and release jobs retain their historical bodies and PR-specific inputs;
manual-only preservation does not claim those jobs work without their old events.

See [the issue717 rollout procedure](ci-migration.md) for the corrected pre-merge
admin sequence, configuration-pinning evidence and repository-by-repository migration.

## Required check and execution

The intended required set is `ci/zeo/runtime`, integration 4796237, with strict
checking unchanged. The existing ruleset 21196807 also requires
`ci/zeo/runtime-native` until an administrator applies the separately prepared
change. Editing this repository does not change the ruleset.

`.woodpecker/runtime-go-v1.yml` runs `make verify` on the admitted Linux arm64
worker. It retains its exact-source and credential-absence checks. Its final
compatibility marker is printed only after the complete gate returns successfully;
`internal/localci/server_observer.go` (`validServerRangeEvidenceWithCompletion`)
requires that exact marker and the exact `ZEO_GOVERNANCE_RANGE <base> <head>` line,
where `<base>` is `main` as the controller sees it now. A pull request pipeline
prints the `main` it cloned; if `main` moved since, its log names an older base.
The observer then refuses with `ci.server_range_base_stale`, and the lifecycle
dispatches the candidate again with the current base (R-31c; ZEO-RT-SOW-58).
A dispatched run is a manual event, and the pinned git plugin fetches the target
branch only for pull_request events: a manual run sees only the head's history.
So before any dispatch for a pull request, the controller asks its mirror whether
the head contains `main`. If it does not, the candidate is BLOCKED with
`ci.server_head_behind_main`: bring the branch up to date with `main`, and the
new push qualifies. The Woodpecker status
`ci/woodpecker/pr/runtime-go-v1` is execution evidence, not the required App check.

## Out-of-band publisher on mac-mini

The supported wiring is the existing host controller, not a final worker step:

- `cmd/zeo/ci_server.go:59-60` invokes `TickServerLifecycle` from `tick` or `serve`.
- `internal/delivery/server_lifecycle.go:331-390` freezes the exact head/base and
  pipeline identity, observes terminal execution, and calls `PublishCIReceipt`.
- `internal/localci/server_observer.go:192-237` downloads step logs, checks range
  evidence, compares before/after provider snapshots, and records signed evidence.
- `internal/localci/store.go:215-245` verifies receipt/request identity, signature,
  plan and output-log digest/length. A plain success status is insufficient.
- `internal/delivery/local_ci.go:89-163` consumes that verified receipt and plan,
  checks supersession and current server evidence, and selects the App client.
- `internal/delivery/local_ci.go:172-229` emits a GitHub **check run**, named from
  the admitted plan's CheckName and bound to receipt.Request.HeadSHA. PASSED maps
  to success; the publisher verifies the write response and independent readback.
- `cmd/zeo/ci_local.go:75-83` also exposes explicit receipt publication.
- `internal/delivery/server_source.go:16-28` uses the existing host Keychain App
  private-key source to mint a scoped token: checks write, contents read and
  pull_requests read. App keys, Keychain access and signed-store authority must
  not be moved into the candidate worker. The worker configuration supplies none.

Operational prerequisites remain an admitted installed lifecycle plan and publisher
policy, existing host credentials, a current eligible PR, and verified exact-source
Woodpecker evidence. Their live readiness is not established by a YAML edit.
`server_source.go:73` refuses draft, superseded or wrong-base PRs. PR133 must first
be made ready by its author/operator; retrying its draft pipeline alone cannot
produce the admitted check. Install/activation or credential configuration is not
part of this change. A new pipeline configuration may require separate plan admission
because the observer checks its pinned contract; do not bypass those checks.

## Native follow-up and coverage gap

**Native Woodpecker gate restoration**: native Woodpecker pipeline on mac-mini
(local backend) running `make go-unit1-gate-macos`; publisher emits
`ci/zeo/runtime-native`; re-add to the ruleset when green.

Native is required=false only after the administrator applies the Operator's
ruleset disposition. Linux make verify does not establish macOS launchd, native
kernel/courier behavior, Swift/UI, installer or native containment qualification.
No native pipeline is implemented here. Retired inference and release Actions
also receive no automatic Woodpecker replacement in this PR.

## Failure evidence and publication

PR133 native check annotations for jobs 105818633145, 105818633070 and
105818632805 report: "The job was not started because recent account payments
have failed or your spending limit needs to be increased. Please check the
'Billing & plans' section in your settings". Failed-job logs were unavailable.
This establishes billing refusal, not failure of their candidate tests.

The pre-push hook still refuses direct git push. Publication requires the existing
trusted publisher and an exact-source isolated full-gate receipt. These controls
are unchanged; the branch name is not permission to bypass publisher admission.
Historical migration documents preserve dated evidence; their runtime Actions
selection instructions are superseded by this policy, not instructions to restart
paid CI. Other repositories' policies are outside this decision.
