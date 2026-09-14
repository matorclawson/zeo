**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

# Initial CI retirement inventory and insertion map

Issue703 is the active commission. This is Increment0 evidence, not a replacement CI or a completed cutover. Inference remains parked. The original 28-section commission is retained verbatim alongside 80 CI and 20 deliberate-defect cases, all NOT_RUN.

| Repository | Immutable ID | Effective required checks | Immediate observed blocker |
| --- | ---: | --- | --- |
| rodriveracom/zero-employee |1328057021|ci/zeo/runtime from App4796237; macos-unit1 from App15368|PR122 approved but external check absent. PR123 draft and billing-refused native jobs. PR113 draft and separate native failure.|
| rodriveracom/org-zeroemployeeorg |1271719396|zeo from App15368|PR709 approved; required check never started due payment/spending-limit refusal.|

Raw provider responses preserve strict base requirements, separate review, last-push approval where configured, non-fast-forward/deletion rules and publisher binding. Principal has push/pull/triage but no admin or maintain permission. Actions-settings reads return404; enabled state is UNKNOWN. Do not infer absent rules from the classic-protection404: effective rulesets are present.

Wave2 identities were separately read: rodriveracom/profrod-site1312757695, rodriveracom/org-profrodai1310247074, rodriveracom/ducktyper1159694060; all private main with Principal push but no admin. Full billing remainder is not resolved. Historical and later billing snapshots describe different observations and must not be merged into a fabricated reconciliation.

## Exact source reuse

Runtime baseline c77a44a220deb242d8146c6ac3c7f8360a712d24; org565b491ac1155f1c7842a943de8503670edc8e8e. The workflow manifest also retains exact PR113,122,123 and709 source snapshots. Its37 workflow versions and58 job definitions are not58 distinct current production jobs. Each row retains actual triggers, conditions, commands, platform, matrix and source hashes. Every responsibility remains BLOCKED pending qualified replacement; no silent retirement is assigned.

| Existing source | Actual current role | Reuse and missing connection |
| --- | --- | --- |
| internal/localci/runner.go |Frozen bundle/plan, attempt lock, intent, pinned Woodpecker CLI inside Colima, separate guest outcome, signed receipt|Retain qualification and custody. CLI exec is not Woodpecker server orchestration.|
| internal/service/local_ci.go and fleet_ci.go |Minute-loop discovery, run/recovery and publication|Woodpecker must become the scheduling owner. Do not add a parallel new scheduler around these loops.|
| internal/delivery/fleet_publish.go |CI-only App credential, enrolled binding, receipt digest, supersession/conflict checks and independent GitHub readback|Retain restricted publisher. Extend current-source/policy/generation and complete aggregate verification where missing; do not trust informational Woodpecker status.|
| internal/nativeci |Tart template/content sealing, protected controller, native receipt and recovery|Retain native custody. runNativeCI currently executes explicit requests only; publication/discovery wiring is incomplete.|
| internal/nativeci/delivery_adapter.go |Atomic native receipt-to-metadata view preserving original digest|Existing interface adapter is real; stale comments claiming no adapter cannot justify another implementation. Fleet publishing remains concrete localci.Store and needs an intentional reviewed boundary.|
| internal/runtimepublication/github.go |Release source validation against Actions run and artifact IDs|A live Actions dependency in Go. Replace provenance/receiving contract through the existing release lane, not by skipping verification.|
| internal/cipolicygate/workflow.go |Generates Actions workflow_run, timer and manual dispatch couriers|Retire the actual dispatch/receiving dependency through Woodpecker and trusted policy integration. Deleting visible workflows alone is insufficient.|
| .github/workflows/runtime-native.yml and operator-native.yml |Actual native kernel/operator command contracts and artifact transport|Preserve assertions and inherited acceptance owners; Linux cross-build is insufficient.|
| .github/workflows/publish.yml, ci-policy-release-v1.yml, runtime-release-publish-v1.yml |Build, receive, artifact lineage and release effects|Map separate trusted execution/receiving/effect authority; do not expose release credentials to ordinary jobs.|
| Org .github/workflows/zeo.yml |Historical wheel/uv/Python governance job|Retain governance assertions through the already migrated pinned Go CLI. Do not silently restore an old Python Runtime to solve billing.|

## Deployment and capacity ground

Installed Woodpecker3.18.1 CLI archives/binaries and historical local receipts are found. Host process inspection finds no Woodpecker server/agent; all Colima profiles are stopped. A remote deployment is not disproven by host inspection. Its actual URL/service location is requested before provisioning any duplicate. Existing Tart proof VM PID61188 is live and is preserved; its command names zeo-native-proof-20260910-v1. A live old VM is not automatically a qualified current attempt.

The localci execution trace invokes woodpecker-cli exec directly. Historical publication request70f7e49554032ded47b18ef5560f3ca0ff65b448a4b7563366d0caa2db2ceb37 records App4796237 success at35b7d99; its original immutable receipt/publication must be externally reverified before reuse claims. Neither the executor name nor an old green status establishes server enrollment or current-head mergeability.

Internal data volume observation:482797652KiB total, about48784108KiB free, below the commission's20-percent admission floor. No new workload was admitted. External /Volumes/AIPEMedia1:976760032KiB total,526079356KiB free; VolumeUUID8A5FA18C-96EE-3D0E-85CB-26CEF0389E85. This is an available candidate storage venue, not an existing shared resource grant or completed volume-fencing implementation. No files were moved or deleted. Existing native-worker storage occupies138045152KiB; it includes live/retained custody and is not disposable by size alone.

The [current upstream platform documentation](https://woodpecker-ci.org/docs/administration/installation/supported-platforms) distinguishes server scheduling, agent execution and CLI. Its macOS Local backend provides no isolation. Qualification must establish the actual installed version and execution boundary rather than infer them from documentation.

## Next bounded implementation

1. Resolve and inspect the actual server/DB/agents and supported GitHub event integration; retain history and one scheduling owner. If no server exists, document that finding before first provisioning.
2. Complete the original-job replacement map and hidden Actions caller trace, including release/receiving contracts and remote feature inventory.
3. Establish an isolated canary with qualified Linux execution, exact-source receipt and CI-only publisher; prove failure, stale result and unavailable worker block. Prepare native parity using existing custody components.
4. Prepare durable before/desired provider snapshots and enforced freeze only after replacement evidence. Repository administrator performs authorized mutation through the established route. Preserve old gates until the qualified transition and independent acceptance.

No protected setting, production service, release destination or review requirement changed. No candidate code was executed on the production host. No Actions workflow was rerun or new package installed. Full commission and both priority repositories remain incomplete.
