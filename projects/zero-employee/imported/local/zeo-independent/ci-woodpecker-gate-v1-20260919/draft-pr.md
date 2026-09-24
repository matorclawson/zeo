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


Issue717 corrections in 5929a466139177408d1718cd0175ff8320290699:
- Ruleset reduction occurs on Operator localhost BEFORE merge, resolving the native-check deadlock.
- Minimal writable PUT payload preserves all other rules; guarded helper retains preflight, PUT and readback evidence, refuses drift, handles lost responses, and never retries automatically.
- Existing trusted configuration enforcement is internal/localci/server_policy.go:122-123; provider /config is read in server_observer.go:146-149. Installed plan/publisher digests are checked in internal/delivery/server_lifecycle.go:56-65. No candidate-derived pin or worker-held App key is introduced.
- The 47ea82f8 producer-test diff was read: only push/namespace expectations changed to manual dispatch; permission, pinned-action, runner/environment and secret checks remain.
- docs/ci-migration.md specifies per-repository inventory, obligation mapping, existing controller admission, manual-only Actions retirement, exact-head App verification and held-outcome handling. Broader request-driven runtime API remains a separate SOW.
- Supported remote principal/woodpecker-gate-v1 is a publication route, not an organizational seat.
- Live readiness is not established: only DuckTyper's controller was observed running. PR133 needs its author's update to merged main and ready-for-review action, not a retry of old pipeline28.

New exact-source validation is recorded separately in issue717-validation.txt.

Exact source: 5929a466139177408d1718cd0175ff8320290699
Base: df65a6c714497e45f1b7b7ed8f25824173de0caa
Command: make verify RELEASE_BASE=df65a6c714497e45f1b7b7ed8f25824173de0caa
Executor: woodpecker-local-colima-zeoci, Linux arm64
Request: 6fa4e88617e473b457bdd1031b5050ea7dc6e37ab3f4c270f35009de99dc5eca
Receipt independently re-read with existing trusted controller: PASSED, exit_code 0
Completed: 2026-09-19T13:34:51.878951Z
Log SHA256: 6f41928513da06545e1a154c5abc6afd4b58d62bf2f639a9751918e7d4a19555
Observed tail: === make verify GREEN (registry + active projects) ===
New mocked administrator tests included. No GitHub write performed by tests.
Shell syntax checked for migration helper and localhost handoff.
Working tree clean after gate. No native qualification or live App check claimed.
The Operator applied and read back the ruleset reduction on September 19. Source publication and live App-check readback remain pending at handoff; standing controller admission is still held on executor readiness.


Bootstrap disposition R-8: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5743571507 authorizes explicit runtime publication from isolated exact-source receipts for exactly the gate PR head, worker-v2 PR head, and rebased PR133 head. This gate head uses the already completed Linux arm64 receipt above, not a claim that the standing server ran it. The workspace-matching bootstrap policy is installed for 14 days, expires 2026-10-03T16:44:31Z, and must be revoked when the controller is live. Runtime checks-write publication uses the existing App custody; no worker credential provisioning, merge permission or production activation is introduced. Explicit PR publication retains draft refusal and current-head/base checks.

The admitted worker-v2 lineage remains a separate reviewed PR with two open review items: ownership certainty before fencing and the pinned guest environment/label transition. It is not implemented or activated by this gate PR.
