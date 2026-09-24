PR133 is blocked by paid GitHub Actions execution and a native required check without a ready Woodpecker replacement. Retire every automatic Actions trigger while retaining workflow files and existing manual inputs. Preserve the required App-owned `ci/zeo/runtime` identity; the separate administrator ruleset change removes only `ci/zeo/runtime-native` and keeps strict checking.

The three native jobs on PR133, 105818633145, 105818633070 and 105818632805, each report: "The job was not started because recent account payments have failed or your spending limit needs to be increased. Please check the 'Billing & plans' section in your settings". Their failed-job logs were unavailable. This was a billing refusal before execution, not a test failure.

The existing host-side `zeo ci server tick/serve` lifecycle observes Woodpecker's exact-source result and logs, produces verified signed receipt evidence, and invokes the App check-run publisher. The check uses the receipt's head SHA and the admitted plan's check name, with independent readback. No publisher credentials enter the worker. See `docs/ci-gate.md` for the source call graph and trust boundaries.

Keep `make verify` unchanged as the Woodpecker gate. After it returns successfully, print the completion marker the existing observer requires; the Makefile's newer umbrella banner alone did not match the observer. Shell refusal testing establishes that a failing make preserves failure and cannot print this marker.

Native Woodpecker gate restoration: native Woodpecker pipeline on mac-mini (local backend) running `make go-unit1-gate-macos`; publisher emits `ci/zeo/runtime-native`; re-add to the ruleset when green.

This temporarily removes native verification from the required set only after administrator action. Linux verification does not establish macOS launchd, native kernel/courier, Swift/UI, installer or containment qualification. The retired inference and release workflows have no automatic replacement in this change. Their retained manual bodies still include historical event assumptions and are not newly qualified manual execution paths.

PR133 still needs its author's update to the merged source and an operator/author ready-for-review action. Drafts are refused by the App publisher. The live lifecycle policy, publisher credentials and newly pinned pipeline configuration must be admitted through existing controls; repository edits alone do not activate them. At inspection, PR133 had seven Actions check runs from App15368, no App4796237 check, and one pending Woodpecker status.

Validation revision: 47ea82f84ceaf921e9756b91f290c00b57cf02b0. The first full run at 53ddff2e failed because its existing producer test still required a push trigger. The follow-up commit requires manual dispatch instead and retains all permission and action-pin assertions.
- YAML parsing and semantic comparison passed for all nine manual-only Actions workflows; all job bodies and existing manual inputs are unchanged.
- Woodpecker YAML and folded-shell syntax passed.
- Simulated make exit 0 emits the completion marker; simulated exit 7 preserves exit 7 and emits no marker.
- Full isolated `make verify RELEASE_BASE=df65a6c714497e45f1b7b7ed8f25824173de0caa` passed on Linux arm64 at `47ea82f84ceaf921e9756b91f290c00b57cf02b0`: `=== make verify GREEN (registry + active projects) ===`, signed receipt state PASSED and exit_code 0. Completed 2026-09-19T02:51:45.365203Z; request `5a6985f8eecf0e68016f5c63cbb184cd71f675f196f21aa126d65d53272a5682`, log SHA256 `0770ab3233d2ceec1777197122a42897e0e797945d75d3198f6c2217a6e9045a`. This validates the checkout, not live server publication or native execution.

Publication prerequisite: the requested local branch is `ci/woodpecker-gate-v1`. Direct git push is refused by the tracked hook, and the trusted publisher's current allowed-ref pattern does not admit a remote `ci/` destination. Resolve the supported destination with the operator; do not disable the hook or change publisher policy as part of this PR.
