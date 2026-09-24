# Issue 717/719 qualification checkpoint v39

Exact source f36337be83fded2fcf56e2c997ec1cdc49f3c481. Full goal remains incomplete.

## implementation-notes.md

~~~~~~~~~~~~~~~~text
Prepared headf36337be83fded2fcf56e2c997ec1cdc49f3c481 base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b. The exact head passed qualification; see validation.md and receipt.json.
Includes managed-provider disagreement and process SIGKILL/four-process recovery tests, historical binding identity inspector, durable observation journal and completion/projection integration.
Historical inspector verifies the exact private retained intent and original binding event after replacement/revocation/release; grants no effect authority. Observation history uses canonical private files, sequence/previous digest, exact target, fixed code and optional validated command/evidence digests. Dedicated shared/exclusive context-bounded flock avoids nesting effect locks. Consecutive identical observations retain original timestamp; recurrence after change appends. Full/corrupt/aliased/partial history refuses rather than truncates or repairs. Capacity256 is explicit operational bound, NOT a long-term archival policy. No raw errors/prompts/paths accepted in detail fields.
Completion first discovers historical identity from the configured destination journal, then uses unchanged current destination/lifecycle/answer/finalization guards. Records diagnostic only after effect locks return. Observation recording errors are joined with original operation errors. Diagnostic history never authorizes effects and is not consulted by finalization. Missing/changed destination, provider pending/unknown, source/answer/finalization unproven and completed states remain distinct fixed codes.
Shared architectFacts/runtime.observe projection retains original source project, exact request/question/command, proof digests, retained timestamp and next actor/action. Historical freshness is explicitly labelled retained-observation; missing history is labelled unobserved. Complete bounded ruling projection fails with a fixed evidence gap on corruption/overflow, not a silently truncated prefix. Existing enrolled project filter, authorization and response limits remain in force.
Managed actual-socket fixture asserts HELD/no-answer, UNKNOWN/lost-receipt and COMPLETED projection, retained identity across repeated configuration reopenings, and exact enrolled project visibility/unenrolled refusal. Storage tests cover recurrence/dedup, concurrent Store writers, lock deadline, malformed/missing/aliased history, orphan temp refusal, valid full-capacity replay/new-state refusal and invalid structured details. They passed the exact-head zeoci plan recorded in validation.md.

Follow-up review tightened PROVIDER_PENDING classification: command bytes must match, with no injection, receipt or follow-up. Contradictory retained evidence remains UNKNOWN even if its control state says pending. Added managed actual-provider answered-corrupt-observation fixture: corrupt prior diagnostic record before actual dispatch; independent valid completion must still produce exact epoch-2 release and no repeated command/answer, while the sweep returns the recording error, observation projection yields only an evidence gap, and corrupt bytes remain untouched across reopen/replay. This is an authority-separation test, not automatic corruption repair.

~~~~~~~~~~~~~~~~

## validation.md

~~~~~~~~~~~~~~~~text
Validation: exact head f36337be83fded2fcf56e2c997ec1cdc49f3c481, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue. The complete plan passed focused transaction/ruling tests, contracts, organization storage/history/process recovery tests, five provider-stall and polling-regression repetitions, managed actual-socket completion/negative/corrupt-diagnostic fixtures with enrolled-scope assertions, 13 targeted race packages, six Darwin arm64 Go compilation checks and full make verify. Run: 2026-09-22T00:45:49.947601Z–01:00:26.549577Z. Native rendering, full daemon restart, paid-model judgment and power-loss recovery are not established by these checks.

Signed request 86acbde3d39f24c7c93549fca77ee9124c37c928e00adb40493b2fc0cb74f156; plan ci-review-f36337be-v1, digest 70dbe884b3fa9c8dcd762384b55982052eb1b08afa92511c8f6e698f1b6efd8b. Qualified receipt verification and exact source/log digest and size checks passed. Source SHA-256 37b964b840067d47ea402866d5859a3057b28b63b36b7a8a4eb75e4bd3792327; log SHA-256 9a7c95848f342197c9ded6fdd21f4c134e5db1c8c88cb2691bcf2eb78ad203a8, 25,571 bytes.

Post-run NTP was synchronized, the guest agent lacked CAP_SYS_TIME and no containers remained. Terminal archive SHA-256 2f02331f4434acb0ab7e3e5cdf6dd5be0645e56d8edc296bad5f8c0d334f989f; archived source, outcome and worker-log suffix matched signed evidence. Qualified retirement completed 2026-09-22T01:01:22.804131Z, preserving host evidence. Qualified publication returned PUBLISHED with receipt digest sha256:55b5f232ac56e30544fbae5c15716796de15e309b449a4809a6df87843ff0588. Independent remote-ref readback matched the exact head.

~~~~~~~~~~~~~~~~

## remaining.md

~~~~~~~~~~~~~~~~text
Both #717/#719 remain incomplete. The current diagnostic storage, service and enrolled-gateway changes passed the exact-head plan; the remaining evidence requirements below are separate. Diagnostic process-death/cross-process writers, replacement during completion, corruption after proven finalization, full daemon restart, fresh and foreign-source endpoint changes, and native rendered projection still need dedicated evidence. Coordinator configuration reopen is not full daemon restart. The fixed256-observation cap is not obligation-aware archival or decades-scale retention. Interrupted temp publication currently refuses, retaining evidence; automated recovery/archival remains open.
Reusable indexes, further lane/blocked/project queries, mirrors, learnings and scheduled distillation remain, as do full A1–A12 review orchestration and #717 operational/native/cutover requirements. SOW sequencing/reserved acts remain unchanged. No production controller/worker activation, credentials/rulesets, live owner operation, controller retry, act9, DuckTyper or new venue act is included. Linux controlled children and Darwin compilation do not prove native behavior, paid-model judgment, hostile same-UID containment or power-loss recovery. Diagnostic/ledger records never authorize execution, retry, ownership release, approval or merge.

~~~~~~~~~~~~~~~~

## operational-readback.md

~~~~~~~~~~~~~~~~text
Publication readback: PR138 is OPEN, draft and mergeable at exact headf36337be83fded2fcf56e2c997ec1cdc49f3c481/base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b. Qualified publication returned PUBLISHED; independent remote ref and exact PR-body readbacks matched.
GitHub Woodpecker runtime-go-v1 pipeline77 is PENDING at this readback. It is separate from the completed full zeoci qualification. No GitHub App check runs were returned for this head.
The standing controller remains BLOCKED on ci.github_source_observation_changed. No hold clearing, controller retry, activation or current-head App attestation is claimed.
Latest observed issue717 comment5769228863 was the preceding published checkpoint; latest719 comment5745116008. No new elder instructions were observed during preparation. The operator's named delegation authorizes existing-zeoci qualification and receipt-bound publication; separately reserved live acts remain reserved.

~~~~~~~~~~~~~~~~

## prior-qualification-validation.md

~~~~~~~~~~~~~~~~text
Retained prior-head qualification — none of these receipts qualifies f36337be

1bb1a1868291df7aa0772c632eb8c648f1940ad4: full PASSED on the existing delegated zeoci venue, request75f6235161b1e1dfc8f311d4b538d6ac68e031463132fadfcad182b1d94be065, 2026-09-21T23:55:57.174744Z–2026-09-22T00:10:01.329362Z. Covered actual managed no-answer and lost-receipt outcomes retaining original ownership and no repeated effects. Source264728dd5368f671f81ab9a8627d531a5b2821620a506ad0107f379d4467f673; log79199d188b3e5af47afaf1c3d31af4b3585593b59dc04c7f800e76c35a430376/25418bytes. Archivec759c68453960f364d8137819b2643839d1a8c57c4b7ad7a03d2cf23f816e3ae; qualified retirement2026-09-22T00:12:01.672284Z.

c7443c4fa7bba9c1f14f371efee20afa2bae095c: full PASSED, request04142f5c6384578b1a1809724f743133193f1cf0706262d9875d22778da47c80, 2026-09-22T00:12:37.718786Z–00:27:33.9554Z. Added real SIGKILL boundaries and four-process exact finalization recovery. Source04511d650509d88277a7346e1853fe875bc94330313c00754c07ddf8df63ac5f; log6199fabccf62c9be769cdedef0b1b25a5ccf8a8cc3450797d4d97fa97e09346b/25577bytes. Archive1013293167999eaab0f1e9691968d1b22c9dd1f29aa9bb0f31a5cb408ce4e527; qualified retirement2026-09-22T00:29:12.379525Z.

b64cbfc79e7f8cc8fb9ad36150ffddfd52fea097: full PASSED, request0d48044b802306645427f3efac8d8f8a3363d2174a4f93829964c3191aef0b40, 2026-09-22T00:30:01.902787Z–00:43:10.964436Z. Added historical ruling identity, durable diagnostic storage, service projection and enrolled project-scope assertions. Source287ae5a3b5d1431fed4275097856ba71c1dadcc08866bebae3b85ffb526e55e3; log68f2f08e2aa4dc048481330f7bdd6b1820b13f77e46f88a8dfe56e859609ab2f/25569bytes. Archive19ab47d77bd63ddceeeba907abb44bf230b680c181a9b063de1b6f1f5c6dc4d4; qualified retirement2026-09-22T00:45:12.395855Z.

For each terminal run: the qualified CLI verified its signed receipt; exact source/log digest and log byte count matched; independent archived source/outcome/worker-log suffix checks matched; post-run NTP was synchronized, guest agent lacked CAP_SYS_TIME and no containers remained; only then was the qualified retirement helper invoked. Host evidence and terminal archives remain retained. Darwin checks were Go cross-compilation, not native execution. f36337be adds a stricter pending classification and actual-provider corruption test, so it requires its own complete passing receipt before publication.

~~~~~~~~~~~~~~~~

## review-queue-current-source-audit.md

~~~~~~~~~~~~~~~~text
Current-source A6/A9 follow-up audit at f36337be (read-only; no queue implementation claim)

Authoritative issue719 body refreshed through GitHub API into issue-719-current.json. A6 requires coalescing before dispatch, superseding only obsolete queued work, tracking already-running attempts to terminal/unknown, project-owned budgets and attempt-owned sandboxes. Acceptance requires a push burst not spending its budget on obsolete reviews, current-head/current-policy published gates, and reconciliation before capacity reclamation.

Source findings:
- organization/review_attempt.go BeginReviewAttempt uses immutable exact-input/generation identity, exclusive current work-session locks, source-before-claim retention and explicit supersession. Its new Attempt has Occupancy ACTIVE immediately. Supersedes records lineage, not a QUEUED-to-SUPERSEDED scheduling transition. There is no pre-dispatch coalescing state here.
- lifecycle/review_assignment.go ProvisionReviewAssignment derives input from the admitted work journal and prepares a grant; provisioning explicitly does not execute or reserve resources.
- lifecycle/review_admission.go AdmitReviewFindings verifies the grant/current request, retains organization execution binding, then commits the atomic job/resource transaction. This is the boundary a scheduler must precede; the queue must not infer admission from a request or claim record.
- lifecycle/review_generation.go uses the existing retained generation intent/result protocol and rejects malformed/truncated output without inventing retry permission. review_generation_admission.go fences the exact current work/runtime authority at call intent. These are execution safeguards, not a queue.
- service/review_publication.go requires current policy/material and observes repository/PR/head/target/open state through the runtime provider. Current publication fences must remain intact when old queued entries are superseded. Historical results are data, not current approval.
- delivery/queue.go's QUEUED/RUNNING/HELD/CERTIFIED queue is for merge delivery transactions. It cannot be reused as review authority merely because it has a queue state.
- delivery/fleet_discovery.go retains CI supersession evidence, but that is not proof of a review scheduler with project cost/slot budgets or retained ACTIVE/UNKNOWN execution obligations.

Required next implementation boundary:
A trusted coordinator records admitted exact source/policy observations before making a review runnable; candidate or seat-provided text cannot declare the newest head. Queued entries need immutable source tuple, organization/project/repository/PR/role scope, generation/lineage and an ordered controller observation fence. Under one scheduler serialization boundary, a new current observation may supersede only unconsumed queued entries in the same scope. Admission must independently recheck current source/policy and exact queue selection before calling the existing job/resource transaction. An execution binding, call intent, job or unknown result must prevent queued-only cancellation from erasing or reclaiming active work.

Budget/retention integration must use retained reservations and job ownership rather than age/name or ACTIVE label alone. Distinct QUEUED/DEFERRED/BLOCKED and executing/UNKNOWN projections need source SHA/base/policy, retained freshness and permitted next actor. An unchanged exact input deduplicates; changed base/policy must not reuse old eligibility. A stale observer arriving after a new one must not supersede the new queue head.

Evidence needed: concurrent push burst, stale observation reordering, restart at queue selection and admission boundaries, changed head/base/policy immediately before resource transaction/call intent, partial admission with organization owner but no job, active/UNKNOWN predecessor retained while successor queues, exact reservation reconciliation, publication of old results refused as current, and identity-bound retirement refusal for active/held/unknown/recovery work. No existing green ruling test is evidence for these queue requirements.

~~~~~~~~~~~~~~~~

## ruling-projection-consumer-audit.md

~~~~~~~~~~~~~~~~text
Ruling diagnostic consumer trace at f36337be (source inspection, not native execution)

service/ruling_observation.go emits generic lifecycle.OperatorFact values with original request project and retained timestamp/evidence labels. service/architect_visibility.go adds these through architectFacts.
The local architect observation route in service/architect.go calls architectFacts after lifecycle.ObserveOperator. cmd/zeo/architect.go consumes that response, and architect_text.go renders generic fact state, owner, source, evidence time, dependencies, evidence and next action/actor. No separate ruling truth is derived by this CLI path.
The enrolled service/operator_runtime_observation.go uses the same architectFacts result, filters exact project, refuses unauthorized scope, bounds facts/text/JSON and replaces organization-wide gaps with a scope-safe generic message. Current managed tests call this gateway function for own/foreign scope and unenrolled denial; these are not a new native transport/rendering proof.
app/Operator/OperatorRuntimeObservation.swift decodes the same generic fact fields, checks requested scope/identities/timestamps/counts, and distinguishes failed refresh from earlier retained readback. app/Operator/OperatorRuntimeStatusView.swift displays generic kind/state, reference/source/owner/time/dependencies/evidence and next action/actor. Its explanatory text already states that refresh reads retained evidence and does not verify current provider state. No hard-coded kind enum excludes RULING.
This trace supports shared source wiring only. The new ruling rows have not been rendered or exercised in a native window under this delegation. Darwin Go compilation does not compile or execute this SwiftUI view. Native interface/transport acceptance remains separate. No new MCP observation route was found in the inspected internal/mcp and cmd/zeo/mcp sources; the issue describes MCP as optional.

~~~~~~~~~~~~~~~~

## full-scope-audit-at-prior-checkpoint.md

~~~~~~~~~~~~~~~~text
Scope audit at the integrated ruling checkpoint — completion remains unproven

The current719 issue body was read from GitHub and retained as issue-719-current.json.
Its delivery order remains A3+A8, A1+A2, A4+A7, A6+A9, A5+A10, then A11; A12 belongs
with717 controller consolidation. The work-ledger implementation does not replace
these requirements. This table identifies follow-up evidence, not completed items.

A1 exact-input durable attempt/supersession: lifecycle/review_generation*,
review_execution_binding*, review_admission* are candidate implementation evidence.
Need a requirement-level audit of simultaneous triggers, changed base/policy and
restart behavior across real bounded review execution, not only stored artifacts.
A2 unknown publication reconciliation: delivery/review_publication* and service
review_publication* have retained lost-response/sweep/source fixtures. Need verify
all execution-to-publication transitions and actual provider boundary coverage.
A3 diagnostics: existing bounded publication classes and runtime observations cover
part of the surface. Audit all named stages,401/403/429/workflow authorization and
stale publisher, plus entitled actor/safe-next-action visibility end to end.
A4 typed findings: reviewartifact/findings*, source*, synthesis* are candidates.
Audit required-reviewer omission, inability/partial/malformed outcomes, dispositions
and exact source/policy/model/prompt evidence through the canonical review path.
A5 panels: separate policy/resource/role selection, partials/disagreements/synthesis
failure and independence remain unproven by this ledger checkpoint.
A6 coalescing: verify obsolete queued work is superseded without discarding active
or UNKNOWN attempts and that every posted gate is current-head/current-policy.
A7 credential-free workers: admitted config and source isolation are not themselves
proof of nested-tool/forge-environment containment. Audit adversarial worker tests.
A8 shared lifecycle projection: existing runtime observation and prepared UI pieces
need audit against the complete stated lifecycle and CLI/UI/MCP consistency, including
freshness, blocker and next permitted actor. Native UI evidence remains separate.
A9 retention: qualified local-ci retirement used during this work is evidence for
this delegated venue, not full attempt-owned retention/capacity scheduling. Audit
held/unknown/recovery obligations and interrupted archive/removal by identity.
A10 costs: audit estimated/reserved/observed/reconciled usage, duplicate session and
late settlement, missing-not-zero, panel/synthesis/retry inclusion and measured limits.
A11 author-fix loop: scope/resource admission, finite lineage, fresh gate and independent
review must be demonstrated; no automatic merge or self-approval is implied.
A12 inventory/controller: discovery must remain separate from explicit repo admission;
audit stale inventory, independent readiness and retained obligations in one controller.

717 remains broader than this source checkpoint: live C1 workflow/reconnect/recovery,
legacy custody migration, native/power-loss qualification, scheduling/held-owner
frontiers, venue lifecycle/capacity/ports, cross-root port admission, reboot/mount/GUI
recovery, clock/host-key/control-home operating windows, repeated cutover races,
current-head App attestation and act9 are not established by Linux fixture gates.
The existing named authority boundaries still apply to live activation, owner,
controller, credentials, venue provisioning and act9. Source preparation and isolated
qualification do not satisfy or silently waive those boundaries.

Ledger work still lacks automatic request delivery to the Architect, broader
concurrent-answer/adversarial journal qualification, other event kinds/projections,
mirrors, learnings/distillation and reusable indexes. Actual managed-helper answer
sockets do not establish paid provider behavior or live organization charters.

~~~~~~~~~~~~~~~~

## review-attempt-scope-audit.md

~~~~~~~~~~~~~~~~text
#719 A1/A6 source audit while the integrated ledger gate runs

The work-ledger checkpoint does not complete review attempt orchestration.
Concrete current evidence:
- internal/organization/review_attempt.go:42: BeginReviewAttempt derives an attempt
  ID from review input key and generation; it validates exact source request and
  retained admission under canonical binding/ownership. An existing claim returns
  EXISTING and the old attempt rather than requesting execution. Supersession
  validates same repository/PR/role and same-input next generation or changed input.
- At internal/organization/review_attempt.go:111 the new attempt is immediately recorded with Occupancy ACTIVE. This primitive
  contains no queued-trigger replacement policy. A6's obsolete queued-work
  coalescing cannot be claimed from this claim deduplication alone.
- internal/lifecycle/review_generation.go:27 uses retained intent/result generation,
  exact request digest/model/profile checks, one call and output validation after
  retaining transport-valid bytes and usage. Truncation cannot grant another call.
- internal/lifecycle/review_generation_admission.go:17 holds current organization/
  runtime locks only through durable intent, validates worker profile/engine,
  endpoint/binding and deadline after lock waits, and writes organization call
  intent before the local callback. This is stronger than a stored finding alone,
  but does not by itself prove trigger scheduling or an end-to-end provider run.
- internal/lifecycle/review_admission.go:18 retains the organization execution owner
  before the local job/resource transaction. Existing job admission preserves the
  original execution deadline; it refuses changed identity. The check at review_admission.go:82 treats any retained call
  intent means spent/UNKNOWN and prevents reconstructed execution permission.

Remaining proof/implementation scope: identify the canonical trigger queue and
its exact-source coalescing policy; demonstrate changed head/base/policy while
older jobs are QUEUED, ACTIVE or UNKNOWN; retain active/unknown obligations and
historical findings while rejecting stale gate eligibility. Test concurrent
triggers and restart across admission/execution/publication with current source
readback. Neither this source inspection nor the ledger tests close A1/A6.

~~~~~~~~~~~~~~~~

## gate-plan.json

~~~~~~~~~~~~~~~~text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-f36337be-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

~~~~~~~~~~~~~~~~

## request.json

~~~~~~~~~~~~~~~~text
{"schema":"zeo.ci-request/v1","id":"86acbde3d39f24c7c93549fca77ee9124c37c928e00adb40493b2fc0cb74f156","plan_id":"ci-review-f36337be-v1","plan_digest":"70dbe884b3fa9c8dcd762384b55982052eb1b08afa92511c8f6e698f1b6efd8b","repository":"rodriveracom/zero-employee","head_sha":"f36337be83fded2fcf56e2c997ec1cdc49f3c481","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"37b964b840067d47ea402866d5859a3057b28b63b36b7a8a4eb75e4bd3792327","generation":"rulingdiagnostics2","created_at":"2026-09-22T00:45:26.610588Z"}

~~~~~~~~~~~~~~~~

## receipt.json

~~~~~~~~~~~~~~~~text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"86acbde3d39f24c7c93549fca77ee9124c37c928e00adb40493b2fc0cb74f156","plan_id":"ci-review-f36337be-v1","plan_digest":"70dbe884b3fa9c8dcd762384b55982052eb1b08afa92511c8f6e698f1b6efd8b","repository":"rodriveracom/zero-employee","head_sha":"f36337be83fded2fcf56e2c997ec1cdc49f3c481","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"37b964b840067d47ea402866d5859a3057b28b63b36b7a8a4eb75e4bd3792327","generation":"rulingdiagnostics2","created_at":"2026-09-22T00:45:26.610588Z"},"plan_digest":"70dbe884b3fa9c8dcd762384b55982052eb1b08afa92511c8f6e698f1b6efd8b","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T00:45:49.947601Z","completed_at":"2026-09-22T01:00:26.549577Z","log_digest":"9a7c95848f342197c9ded6fdd21f4c134e5db1c8c88cb2691bcf2eb78ad203a8","log_bytes":25571,"signature":"kN0DXvm5DTMxbwz1tQq3POzKm5ixQhIzL4OcuI6OYnntOJdnTQSuZHN+aA6PEz88yTEb93rkuLXyIWqtDG3lAg=="}

~~~~~~~~~~~~~~~~

## preflight.txt

~~~~~~~~~~~~~~~~text
Tue Sep 22 00:45:12 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889588   1315276      94% /
/dev/vdb1         40971488 15177128  23680928      40% /var/lib/docker

~~~~~~~~~~~~~~~~

## host-capacity.txt

~~~~~~~~~~~~~~~~text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450415368   8762872    99%    /System/Volumes/Data

~~~~~~~~~~~~~~~~

## post-clock.txt

~~~~~~~~~~~~~~~~text
Tue Sep 22 01:00:56 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971248   1233616      94% /
/dev/vdb1         40971488 15177140  23680916      40% /var/lib/docker

~~~~~~~~~~~~~~~~

## archive.sha256

~~~~~~~~~~~~~~~~text
2f02331f4434acb0ab7e3e5cdf6dd5be0645e56d8edc296bad5f8c0d334f989f  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-86acbde3/guest.tar.gz

~~~~~~~~~~~~~~~~

## retirement.json

~~~~~~~~~~~~~~~~text
{"request_id":"86acbde3d39f24c7c93549fca77ee9124c37c928e00adb40493b2fc0cb74f156","receipt_digest":"55b5f232ac56e30544fbae5c15716796de15e309b449a4809a6df87843ff0588","retired_at":"2026-09-22T01:01:22.804131Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

~~~~~~~~~~~~~~~~

## publication.json

~~~~~~~~~~~~~~~~text
{"receipt_digest":"sha256:55b5f232ac56e30544fbae5c15716796de15e309b449a4809a6df87843ff0588","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"86acbde3d39f24c7c93549fca77ee9124c37c928e00adb40493b2fc0cb74f156","sha":"f36337be83fded2fcf56e2c997ec1cdc49f3c481","state":"PUBLISHED"}

~~~~~~~~~~~~~~~~

## published-ref.json

~~~~~~~~~~~~~~~~text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"f36337be83fded2fcf56e2c997ec1cdc49f3c481","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/f36337be83fded2fcf56e2c997ec1cdc49f3c481"}}
~~~~~~~~~~~~~~~~

## github-status.json

~~~~~~~~~~~~~~~~text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/f36337be83fded2fcf56e2c997ec1cdc49f3c481","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54630875869,"node_id":"SC_kwDOTyiKvc8AAAAMuEEC3Q","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/77/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T01:01:44Z","updated_at":"2026-09-22T01:01:44Z"}],"sha":"f36337be83fded2fcf56e2c997ec1cdc49f3c481","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/f36337be83fded2fcf56e2c997ec1cdc49f3c481","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/f36337be83fded2fcf56e2c997ec1cdc49f3c481/status"}
~~~~~~~~~~~~~~~~

## github-check-runs.json

~~~~~~~~~~~~~~~~text
{"total_count":0,"check_runs":[]}
~~~~~~~~~~~~~~~~

## prior-negative-completion-receipt.json

~~~~~~~~~~~~~~~~text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"75f6235161b1e1dfc8f311d4b538d6ac68e031463132fadfcad182b1d94be065","plan_id":"ci-review-1bb1a186-v1","plan_digest":"adf89e4035c7b16697e00206a3638417595289aac71c6f6abd6a3a3f7e40c985","repository":"rodriveracom/zero-employee","head_sha":"1bb1a1868291df7aa0772c632eb8c648f1940ad4","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"264728dd5368f671f81ab9a8627d531a5b2821620a506ad0107f379d4467f673","generation":"rulingnegativecompletion1","created_at":"2026-09-21T23:55:45.711671Z"},"plan_digest":"adf89e4035c7b16697e00206a3638417595289aac71c6f6abd6a3a3f7e40c985","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T23:55:57.174744Z","completed_at":"2026-09-22T00:10:01.329362Z","log_digest":"79199d188b3e5af47afaf1c3d31af4b3585593b59dc04c7f800e76c35a430376","log_bytes":25418,"signature":"QF6RYrhsNODtP3HTDcsLLBAmRuNMbucdkbXsFwcmrDhIYCBHXLYjQyUf4RCoMxGaj837/xhiVriGpXprG5nGCA=="}

~~~~~~~~~~~~~~~~

## prior-process-recovery-receipt.json

~~~~~~~~~~~~~~~~text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"04142f5c6384578b1a1809724f743133193f1cf0706262d9875d22778da47c80","plan_id":"ci-review-c7443c4f-v1","plan_digest":"1b4d2a058df2e4013c0c5dc9d68e9e4e7021273647c4bc640408a1fb01a85acb","repository":"rodriveracom/zero-employee","head_sha":"c7443c4fa7bba9c1f14f371efee20afa2bae095c","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"04511d650509d88277a7346e1853fe875bc94330313c00754c07ddf8df63ac5f","generation":"rulingprocessrecovery1","created_at":"2026-09-22T00:12:28.786688Z"},"plan_digest":"1b4d2a058df2e4013c0c5dc9d68e9e4e7021273647c4bc640408a1fb01a85acb","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T00:12:37.718786Z","completed_at":"2026-09-22T00:27:33.9554Z","log_digest":"6199fabccf62c9be769cdedef0b1b25a5ccf8a8cc3450797d4d97fa97e09346b","log_bytes":25577,"signature":"IgrLp+EXphvA6/SJ8rIgUBsbK1R6ML0PXlLXLqIj05hLFG01GKSFgzdA9Zd6drar3AAc+fm3WegsoHF51oGXDQ=="}

~~~~~~~~~~~~~~~~

## prior-diagnostic-receipt.json

~~~~~~~~~~~~~~~~text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"0d48044b802306645427f3efac8d8f8a3363d2174a4f93829964c3191aef0b40","plan_id":"ci-review-b64cbfc7-v1","plan_digest":"dca412ed8d69057e309849e642b9a9c943289df6ad4445da5eebc50e1229d166","repository":"rodriveracom/zero-employee","head_sha":"b64cbfc79e7f8cc8fb9ad36150ffddfd52fea097","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"287ae5a3b5d1431fed4275097856ba71c1dadcc08866bebae3b85ffb526e55e3","generation":"rulingdiagnostics1","created_at":"2026-09-22T00:29:26.057694Z"},"plan_digest":"dca412ed8d69057e309849e642b9a9c943289df6ad4445da5eebc50e1229d166","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T00:30:01.902787Z","completed_at":"2026-09-22T00:43:10.964436Z","log_digest":"68f2f08e2aa4dc048481330f7bdd6b1820b13f77e46f88a8dfe56e859609ab2f","log_bytes":25569,"signature":"X0dhP5I43Y9OmNXskKGhiaX8YdyrAvwAEbAqPj8Fna0U0+jLWtcawx3HYpsYmpOCPSrPkl9jFRhC8XhqUOETBw=="}

~~~~~~~~~~~~~~~~

## source-delta.diff

~~~~~~~~~~~~~~~~text
diff --git a/internal/organization/analysis_work.go b/internal/organization/analysis_work.go
index fd91598f..40d0f231 100644
--- a/internal/organization/analysis_work.go
+++ b/internal/organization/analysis_work.go
@@ -79,7 +79,11 @@ func (s Store) readAnalysisWork(kind, id string, value any) error {
 	if validateRecordID(id) != nil {
 		return errors.New("organization.analysis_record_invalid")
 	}
-	f, err := os.OpenFile(filepath.Join(s.Root, "work", kind, id+".json"), os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	return readPrivateWorkRecord(filepath.Join(s.Root, "work", kind, id+".json"), value)
+}
+
+func readPrivateWorkRecord(path string, value any) error {
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
 	if err != nil {
 		return err
 	}
diff --git a/internal/organization/ruling_delivery_inventory.go b/internal/organization/ruling_delivery_inventory.go
index 9d681236..88306706 100644
--- a/internal/organization/ruling_delivery_inventory.go
+++ b/internal/organization/ruling_delivery_inventory.go
@@ -94,3 +94,34 @@ func (s Store) RetainedRulingDelivery(project Project, binding BindingEvent, id
 	}
 	return delivery, nil
 }
+
+// InspectRulingDelivery preserves the original obligation identity for diagnostic
+// readers after binding replacement, expiry or revocation. It verifies the
+// historical binding's exact retained bytes, not current effect permission.
+// It neither repairs records nor proves admission, ownership or completion.
+// Dispatch and finalization must continue to use their current-binding guards.
+func (s Store) InspectRulingDelivery(project Project, id string) (RulingDelivery, error) {
+	var delivery RulingDelivery
+	if err := s.readRulingWork("ruling-deliveries", id, &delivery); err != nil {
+		return RulingDelivery{}, err
+	}
+	if delivery.Binding.Validate(project) != nil || validateRecordID(delivery.Binding.EventID) != nil {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	expected, err := prepareRulingDelivery(project, delivery.Binding, delivery.Target, delivery.Session.OpenedAt)
+	if err != nil || expected.ID != id || !reflect.DeepEqual(expected, delivery) {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	dir := filepath.Join(s.Root, "binding-events")
+	if err := seatprofile.ValidatePrivateDirectory(dir); err != nil {
+		return RulingDelivery{}, err
+	}
+	var binding BindingEvent
+	if err := readPrivateWorkRecord(filepath.Join(dir, delivery.Binding.EventID+".json"), &binding); err != nil {
+		return RulingDelivery{}, err
+	}
+	if !reflect.DeepEqual(binding, delivery.Binding) {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	return delivery, nil
+}
diff --git a/internal/organization/ruling_delivery_inventory_test.go b/internal/organization/ruling_delivery_inventory_test.go
index 9574fc4b..97e38a26 100644
--- a/internal/organization/ruling_delivery_inventory_test.go
+++ b/internal/organization/ruling_delivery_inventory_test.go
@@ -8,6 +8,7 @@ import (
 	"path/filepath"
 	"reflect"
 	"testing"
+	"time"
 )
 
 func TestRulingDeliveryInventoryIncludesCompletedObligations(t *testing.T) {
@@ -33,6 +34,108 @@ func TestRulingDeliveryInventoryIncludesCompletedObligations(t *testing.T) {
 	}
 }
 
+func TestRulingDeliveryInspectionRetainsHistoricalIdentity(t *testing.T) {
+	for _, mode := range []string{"replacement", "revocation", "released"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, delivery, proof := rulingFinalizationFixture(t)
+			if mode == "released" {
+				if _, err := s.FinalizeRulingDelivery(p, b, delivery.ID, proof, func() error { return nil }); err != nil {
+					t.Fatal(err)
+				}
+			} else {
+				successor := b
+				successor.EventID = "replacement-binding"
+				successor.SupersedesEventID = b.EventID
+				successor.LeaseEpoch++
+				successor.ProviderSessionID = "replacement-provider-session"
+				at, err := time.Parse(time.RFC3339, b.RecordedAt)
+				if err != nil {
+					t.Fatal(err)
+				}
+				successor.RecordedAt = at.Add(time.Second).Format(time.RFC3339)
+				successor.Revoked = mode == "revocation"
+				if receipt, err := s.Bind(p, successor); err != nil || receipt.Decision != "AUTHORIZED" {
+					t.Fatal(receipt, err)
+				}
+				if _, err := s.RetainedRulingDelivery(p, successor, delivery.ID); err == nil {
+					t.Fatal("historical intent matched successor binding")
+				}
+			}
+			before, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+			if err != nil || !present {
+				t.Fatal(err)
+			}
+			for i := 0; i < 2; i++ {
+				got, err := (Store{Root: s.Root}).InspectRulingDelivery(p, delivery.ID)
+				if err != nil || !reflect.DeepEqual(got, delivery) {
+					t.Fatal("historical obligation lost or changed", err)
+				}
+			}
+			after, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+			if err != nil || !present || !reflect.DeepEqual(before, after) {
+				t.Fatal("inspection changed ownership", err)
+			}
+			if _, err := s.ReadRulingDelivery(p, b, delivery.ID); err == nil {
+				t.Fatal("historical inspection restored dispatch permission")
+			}
+		})
+	}
+}
+
+func TestRulingDeliveryInspectionRefusesUnprovenHistory(t *testing.T) {
+	for _, mode := range []string{"missing-binding", "changed-binding", "binding-symlink", "binding-hardlink", "binding-directory-alias", "foreign-project", "changed-intent", "intent-directory-alias"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, delivery, _ := rulingFinalizationFixture(t)
+			dir := filepath.Join(s.Root, "binding-events")
+			path := filepath.Join(dir, b.EventID+".json")
+			switch mode {
+			case "missing-binding":
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+			case "changed-binding":
+				b.ProviderSessionID = "forged"
+				raw, err := canonical(b)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(path, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "binding-symlink":
+				if os.Rename(path, path+"-saved") != nil || os.Symlink(path+"-saved", path) != nil {
+					t.Fatal("alias fixture")
+				}
+			case "binding-hardlink":
+				if err := os.Link(path, path+"-link"); err != nil {
+					t.Fatal(err)
+				}
+			case "binding-directory-alias", "intent-directory-alias":
+				if mode == "intent-directory-alias" {
+					dir = filepath.Join(s.Root, "work", "ruling-deliveries")
+				}
+				if os.Rename(dir, dir+"-saved") != nil || os.Symlink(dir+"-saved", dir) != nil {
+					t.Fatal("directory alias fixture")
+				}
+			case "foreign-project":
+				p.OrganizationID = "foreign"
+			case "changed-intent":
+				delivery.Target.QuestionID = "forged"
+				raw, err := canonical(delivery)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(filepath.Join(s.Root, "work", "ruling-deliveries", delivery.ID+".json"), raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if got, err := s.InspectRulingDelivery(p, delivery.ID); err == nil || !reflect.DeepEqual(got, RulingDelivery{}) {
+				t.Fatal("unproven historical identity returned", err)
+			}
+		})
+	}
+}
+
 func TestRulingDeliveryInventoryRefusesUnsafeOrOverCapacity(t *testing.T) {
 	for _, mode := range []string{"directory-alias", "file-alias", "foreign-name", "capacity", "cancelled"} {
 		t.Run(mode, func(t *testing.T) {
diff --git a/internal/organization/ruling_finalization_process_test.go b/internal/organization/ruling_finalization_process_test.go
new file mode 100644
index 00000000..8d0aa78c
--- /dev/null
+++ b/internal/organization/ruling_finalization_process_test.go
@@ -0,0 +1,148 @@
+package organization
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"syscall"
+	"testing"
+	"time"
+)
+
+type rulingFinalizationProcessInput struct {
+	Store    Store
+	Project  Project
+	Binding  BindingEvent
+	Delivery RulingDelivery
+	Proof    RulingCompletion
+}
+
+// These are storage/locking tests with a stub verifier. They do not establish
+// provider provenance, full daemon recovery, or power-loss durability.
+func TestRulingFinalizationRecoveryAcrossProcesses(t *testing.T) {
+	for _, stage := range []string{"intent", "release", "receipt"} {
+		t.Run(stage, func(t *testing.T) {
+			s, p, b, delivery, proof := rulingFinalizationFixture(t)
+			input := rulingFinalizationProcessInput{s, p, b, delivery, proof}
+			raw, err := json.Marshal(input)
+			if err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(t.TempDir(), "input.json")
+			if err := os.WriteFile(path, raw, 0600); err != nil {
+				t.Fatal(err)
+			}
+			ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
+			defer cancel()
+			command := func(crash string) *exec.Cmd {
+				cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestRulingFinalizationProcessHelper$")
+				cmd.Env = append(os.Environ(), "ZEO_RULING_FINALIZATION_INPUT="+path, "ZEO_RULING_FINALIZATION_CRASH="+crash)
+				return cmd
+			}
+			out, err := command(stage).CombinedOutput()
+			var exited *exec.ExitError
+			if !errors.As(err, &exited) || ctx.Err() != nil {
+				t.Fatalf("child did not reach termination boundary: %v %s", err, out)
+			}
+			status, ok := exited.Sys().(syscall.WaitStatus)
+			if !ok || !status.Signaled() || status.Signal() != syscall.SIGKILL {
+				t.Fatalf("unexpected child exit: %v %s", err, out)
+			}
+			var intent RulingFinalization
+			if err := s.readRulingWork("ruling-finalization-intents", delivery.ID, &intent); err != nil {
+				t.Fatal(err)
+			}
+			head, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+			if err != nil || !present {
+				t.Fatal(head, present, err)
+			}
+			expected := intent.Release
+			if stage == "intent" {
+				expected = rulingDeliveryClaim(delivery)
+			}
+			if !reflect.DeepEqual(head, expected) {
+				t.Fatal("termination crossed wrong release boundary", head)
+			}
+			var boundaryReceipt RulingFinalization
+			receiptErr := s.readRulingWork("ruling-finalizations", delivery.ID, &boundaryReceipt)
+			if stage == "receipt" {
+				if receiptErr != nil || !reflect.DeepEqual(boundaryReceipt, intent) {
+					t.Fatal("termination did not retain exact final receipt", receiptErr)
+				}
+			} else if !errors.Is(receiptErr, os.ErrNotExist) {
+				t.Fatal("final receipt appeared before its boundary", receiptErr)
+			}
+			type outcome struct {
+				raw []byte
+				err error
+			}
+			results := make(chan outcome, 4)
+			for i := 0; i < cap(results); i++ {
+				go func() { raw, err := command("").CombinedOutput(); results <- outcome{raw, err} }()
+			}
+			for i := 0; i < cap(results); i++ {
+				result := <-results
+				if result.err != nil {
+					t.Fatalf("competing recovery: %v %s", result.err, result.raw)
+				}
+			}
+			var completed RulingFinalization
+			if err := s.readRulingWork("ruling-finalizations", delivery.ID, &completed); err != nil || !reflect.DeepEqual(completed, intent) {
+				t.Fatal("recovery changed retained finalization", err)
+			}
+			head, present, err = s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+			if err != nil || !present || !reflect.DeepEqual(head, intent.Release) {
+				t.Fatal("recovery changed release", head, err)
+			}
+			dir, err := s.ownershipClaimsDir(delivery.Packet.OwnershipKey)
+			if err != nil {
+				t.Fatal(err)
+			}
+			entries, err := os.ReadDir(dir)
+			if err != nil || len(entries) != 2 {
+				t.Fatal("recovery added ownership epochs", err)
+			}
+			if _, err := s.ReadRulingDelivery(p, b, delivery.ID); err == nil {
+				t.Fatal("released delivery regained dispatch permission")
+			}
+		})
+	}
+}
+
+func TestRulingFinalizationProcessHelper(t *testing.T) {
+	path := os.Getenv("ZEO_RULING_FINALIZATION_INPUT")
+	if path == "" {
+		t.Skip("owned child only")
+	}
+	raw, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var input rulingFinalizationProcessInput
+	if err := json.Unmarshal(raw, &input); err != nil {
+		t.Fatal(err)
+	}
+	crash := os.Getenv("ZEO_RULING_FINALIZATION_CRASH")
+	got, err := input.Store.finalizeRulingDelivery(input.Project, input.Binding, input.Delivery.ID, input.Proof, func() error { return nil }, func(stage string) {
+		if crash == stage {
+			if err := syscall.Kill(os.Getpid(), syscall.SIGKILL); err != nil {
+				t.Fatal(err)
+			}
+			t.Fatal("SIGKILL returned without terminating child")
+		}
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	if crash != "" {
+		t.Fatal("termination boundary not reached")
+	}
+	var intent RulingFinalization
+	if err := input.Store.readRulingWork("ruling-finalization-intents", input.Delivery.ID, &intent); err != nil || !reflect.DeepEqual(got, intent) {
+		t.Fatal("recovered result differs from retained intent", err)
+	}
+}
diff --git a/internal/organization/ruling_observation.go b/internal/organization/ruling_observation.go
new file mode 100644
index 00000000..18a1486a
--- /dev/null
+++ b/internal/organization/ruling_observation.go
@@ -0,0 +1,279 @@
+package organization
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/domain"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+	"golang.org/x/sys/unix"
+)
+
+var (
+	ErrRulingObservation         = errors.New("organization.ruling_observation_invalid")
+	ErrRulingObservationCapacity = errors.New("organization.ruling_observation_capacity")
+)
+
+// Exhaustion refuses additional history without deleting retained obligations.
+// This bound is not an archival or long-term retention policy.
+const maxRulingObservations = 256
+
+type RulingObservationDetail struct {
+	Code                  string `json:"code"`
+	CommandID             string `json:"command_id,omitempty"`
+	EndpointDigest        string `json:"endpoint_digest,omitempty"`
+	ProviderReceiptDigest string `json:"provider_receipt_digest,omitempty"`
+	AnswerDigest          string `json:"answer_digest,omitempty"`
+}
+
+// RulingObservation is diagnostic data only. No dispatch, completion or owner
+// transition may use it as proof or as permission to retry an unknown effect.
+type RulingObservation struct {
+	SchemaVersion  int                      `json:"schema_version"`
+	DeliveryID     string                   `json:"delivery_id"`
+	Target         workledger.PendingRuling `json:"target"`
+	Sequence       int                      `json:"sequence"`
+	PreviousDigest string                   `json:"previous_digest,omitempty"`
+	Detail         RulingObservationDetail  `json:"detail"`
+	RecordedAt     string                   `json:"recorded_at"`
+}
+
+func (d RulingObservationDetail) validate() error {
+	switch d.Code {
+	case "SOURCE_UNPROVEN", "DESTINATION_UNPROVEN", "PROVIDER_PENDING", "PROVIDER_UNKNOWN", "ANSWER_UNPROVEN", "FINALIZATION_UNPROVEN", "COMPLETED":
+	default:
+		return ErrRulingObservation
+	}
+	if d.CommandID != "" && domain.ValidateID(d.CommandID, "lifecycle") != nil {
+		return ErrRulingObservation
+	}
+	for _, digest := range []string{d.EndpointDigest, d.ProviderReceiptDigest, d.AnswerDigest} {
+		if digest != "" && !reviewRequestDigestPattern.MatchString(digest) {
+			return ErrRulingObservation
+		}
+	}
+	if d.Code == "COMPLETED" && (d.CommandID == "" || d.EndpointDigest == "" || d.ProviderReceiptDigest == "" || d.AnswerDigest == "") {
+		return ErrRulingObservation
+	}
+	return nil
+}
+
+func rulingObservationDigest(record RulingObservation) (string, error) {
+	raw, err := canonical(record)
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(raw)
+	return "sha256:" + hex.EncodeToString(sum[:]), nil
+}
+
+// The dedicated lock never nests organization binding/ownership locks. It is
+// context bounded and also shared by read-only projections to avoid observing
+// temporary files during publication. Only the writer creates the lock.
+func withRulingObservationLock(ctx context.Context, path string, write bool, fn func() error) error {
+	if err := ctx.Err(); err != nil {
+		return err
+	}
+	flags, operation := os.O_RDONLY, unix.LOCK_SH
+	if write {
+		flags, operation = os.O_RDWR|os.O_CREATE, unix.LOCK_EX
+	}
+	f, err := os.OpenFile(path, flags|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0600)
+	if err != nil {
+		return err
+	}
+	defer f.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(f.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 {
+		return ErrRulingObservation
+	}
+	for {
+		err = unix.Flock(int(f.Fd()), operation|unix.LOCK_NB)
+		if err == nil {
+			break
+		}
+		if !errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN) {
+			return err
+		}
+		timer := time.NewTimer(10 * time.Millisecond)
+		select {
+		case <-ctx.Done():
+			timer.Stop()
+			return ctx.Err()
+		case <-timer.C:
+		}
+	}
+	defer unix.Flock(int(f.Fd()), unix.LOCK_UN)
+	if err := ctx.Err(); err != nil {
+		return err
+	}
+	return fn()
+}
+
+func readRulingObservations(ctx context.Context, dir string, delivery RulingDelivery) ([]RulingObservation, error) {
+	if err := seatprofile.ValidatePrivateDirectory(dir); err != nil {
+		return nil, err
+	}
+	f, err := os.OpenFile(dir, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_DIRECTORY, 0)
+	if err != nil {
+		return nil, err
+	}
+	defer f.Close()
+	entries, err := f.ReadDir(maxRulingObservations + 1)
+	if err != nil && !errors.Is(err, io.EOF) {
+		return nil, err
+	}
+	if len(entries) > maxRulingObservations {
+		return nil, ErrRulingObservationCapacity
+	}
+	for _, entry := range entries {
+		if !entry.Type().IsRegular() {
+			return nil, ErrRulingObservation
+		}
+	}
+	records := make([]RulingObservation, 0, len(entries))
+	previous := ""
+	last, err := parseRecordedTime(delivery.Session.OpenedAt)
+	if err != nil {
+		return nil, ErrRulingObservation
+	}
+	for i := 1; i <= len(entries); i++ {
+		if err := ctx.Err(); err != nil {
+			return nil, err
+		}
+		var record RulingObservation
+		if err := readPrivateWorkRecord(filepath.Join(dir, strconv.Itoa(i)+".json"), &record); err != nil {
+			return nil, err
+		}
+		stamp, err := parseRecordedTime(record.RecordedAt)
+		if err != nil || stamp.Before(last) || record.SchemaVersion != 1 || record.DeliveryID != delivery.ID || !reflect.DeepEqual(record.Target, delivery.Target) || record.Sequence != i || record.PreviousDigest != previous || record.Detail.validate() != nil {
+			return nil, ErrRulingObservation
+		}
+		if len(records) > 0 && reflect.DeepEqual(records[len(records)-1].Detail, record.Detail) {
+			return nil, ErrRulingObservation
+		}
+		previous, err = rulingObservationDigest(record)
+		if err != nil {
+			return nil, err
+		}
+		last = stamp
+		records = append(records, record)
+	}
+	return records, nil
+}
+
+// RecordRulingObservation retains changes and recurrences in order. Consecutive
+// identical details reuse their retained timestamp: that timestamp describes a
+// state observation, not current provider freshness. Call only outside effect
+// guards; recording failure must not turn a refused effect into success.
+func (s Store) RecordRulingObservation(ctx context.Context, project Project, id string, detail RulingObservationDetail) (RulingObservation, error) {
+	if err := ctx.Err(); err != nil {
+		return RulingObservation{}, err
+	}
+	if err := detail.validate(); err != nil {
+		return RulingObservation{}, err
+	}
+	delivery, err := s.InspectRulingDelivery(project, id)
+	if err != nil {
+		return RulingObservation{}, err
+	}
+	base := filepath.Join(s.Root, "work", "ruling-observations")
+	if err := ensureRulingDirectory(base); err != nil {
+		return RulingObservation{}, err
+	}
+	dir := filepath.Join(base, id)
+	var result RulingObservation
+	err = withRulingObservationLock(ctx, filepath.Join(base, id+".lock"), true, func() error {
+		if err := ensureRulingDirectory(dir); err != nil {
+			return err
+		}
+		current, err := s.InspectRulingDelivery(project, id)
+		if err != nil || !reflect.DeepEqual(current, delivery) {
+			return ErrRulingObservation
+		}
+		records, err := readRulingObservations(ctx, dir, delivery)
+		if err != nil {
+			return err
+		}
+		if len(records) > 0 && reflect.DeepEqual(records[len(records)-1].Detail, detail) {
+			result = records[len(records)-1]
+			return nil
+		}
+		if len(records) >= maxRulingObservations {
+			return ErrRulingObservationCapacity
+		}
+		result = RulingObservation{SchemaVersion: 1, DeliveryID: id, Target: delivery.Target, Sequence: len(records) + 1, Detail: detail, RecordedAt: time.Now().UTC().Format(time.RFC3339Nano)}
+		opened, openErr := parseRecordedTime(delivery.Session.OpenedAt)
+		observed, _ := parseRecordedTime(result.RecordedAt)
+		if openErr != nil || observed.Before(opened) {
+			return ErrRulingObservation
+		}
+		if len(records) > 0 {
+			last := records[len(records)-1]
+			at, _ := parseRecordedTime(last.RecordedAt)
+			now, _ := parseRecordedTime(result.RecordedAt)
+			if now.Before(at) {
+				return ErrRulingObservation
+			}
+			result.PreviousDigest, err = rulingObservationDigest(last)
+			if err != nil {
+				return err
+			}
+		}
+		if err := ctx.Err(); err != nil {
+			return err
+		}
+		return persistRulingRecord(filepath.Join(dir, strconv.Itoa(result.Sequence)+".json"), result)
+	})
+	if err != nil {
+		return RulingObservation{}, err
+	}
+	return result, nil
+}
+
+// InspectRulingObservations verifies the complete bounded history. Missing
+// history returns no observation; malformed or over-capacity history returns no
+// partial projection. It never creates a lock, record or directory.
+func (s Store) InspectRulingObservations(ctx context.Context, project Project, id string) ([]RulingObservation, error) {
+	if err := ctx.Err(); err != nil {
+		return nil, err
+	}
+	delivery, err := s.InspectRulingDelivery(project, id)
+	if err != nil {
+		return nil, err
+	}
+	base := filepath.Join(s.Root, "work", "ruling-observations")
+	if _, err := os.Lstat(base); errors.Is(err, os.ErrNotExist) {
+		return []RulingObservation{}, nil
+	} else if err != nil {
+		return nil, err
+	}
+	if err := seatprofile.ValidatePrivateDirectory(base); err != nil {
+		return nil, err
+	}
+	dir := filepath.Join(base, id)
+	if _, err := os.Lstat(dir); errors.Is(err, os.ErrNotExist) {
+		return []RulingObservation{}, nil
+	} else if err != nil {
+		return nil, err
+	}
+	var result []RulingObservation
+	err = withRulingObservationLock(ctx, filepath.Join(base, id+".lock"), false, func() error {
+		var err error
+		result, err = readRulingObservations(ctx, dir, delivery)
+		return err
+	})
+	if err != nil {
+		return nil, err
+	}
+	return result, nil
+}
diff --git a/internal/organization/ruling_observation_test.go b/internal/organization/ruling_observation_test.go
new file mode 100644
index 00000000..1d7881ea
--- /dev/null
+++ b/internal/organization/ruling_observation_test.go
@@ -0,0 +1,225 @@
+package organization
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"testing"
+	"time"
+)
+
+func TestRulingObservationRetainsChangesAndRecurrences(t *testing.T) {
+	s, p, _, delivery, _ := rulingFinalizationFixture(t)
+	ctx := context.Background()
+	unknown := RulingObservationDetail{Code: "PROVIDER_UNKNOWN"}
+	before, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+	if err != nil || !present {
+		t.Fatal(err)
+	}
+	if got, err := s.InspectRulingObservations(ctx, p, delivery.ID); err != nil || len(got) != 0 {
+		t.Fatal(got, err)
+	}
+	if _, err := os.Lstat(filepath.Join(s.Root, "work", "ruling-observations")); !errors.Is(err, os.ErrNotExist) {
+		t.Fatal("inspection created journal", err)
+	}
+	first, err := s.RecordRulingObservation(ctx, p, delivery.ID, unknown)
+	if err != nil || first.Sequence != 1 {
+		t.Fatal(first, err)
+	}
+	replay, err := (Store{Root: s.Root}).RecordRulingObservation(ctx, p, delivery.ID, unknown)
+	if err != nil || !reflect.DeepEqual(first, replay) {
+		t.Fatal("retry changed observation", err)
+	}
+	held, err := s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: "ANSWER_UNPROVEN"})
+	if err != nil || held.Sequence != 2 {
+		t.Fatal(held, err)
+	}
+	recurrence, err := s.RecordRulingObservation(ctx, p, delivery.ID, unknown)
+	if err != nil || recurrence.Sequence != 3 || recurrence.PreviousDigest == first.PreviousDigest {
+		t.Fatal("recurrence lost", recurrence, err)
+	}
+	got, err := (Store{Root: s.Root}).InspectRulingObservations(ctx, p, delivery.ID)
+	if err != nil || !reflect.DeepEqual(got, []RulingObservation{first, held, recurrence}) {
+		t.Fatal("history changed", got, err)
+	}
+	after, present, err := s.OwnershipStatusFor(delivery.Packet.OwnershipKey)
+	if err != nil || !present || !reflect.DeepEqual(before, after) {
+		t.Fatal("observation changed ownership", err)
+	}
+}
+
+func TestRulingObservationSerializesConcurrentWriters(t *testing.T) {
+	s, p, _, delivery, _ := rulingFinalizationFixture(t)
+	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
+	defer cancel()
+	detail := RulingObservationDetail{Code: "PROVIDER_PENDING"}
+	type outcome struct {
+		record RulingObservation
+		err    error
+	}
+	results := make(chan outcome, 8)
+	for i := 0; i < cap(results); i++ {
+		go func() {
+			record, err := (Store{Root: s.Root}).RecordRulingObservation(ctx, p, delivery.ID, detail)
+			results <- outcome{record, err}
+		}()
+	}
+	var first RulingObservation
+	for i := 0; i < cap(results); i++ {
+		result := <-results
+		if result.err != nil {
+			t.Fatal(result.err)
+		}
+		if i == 0 {
+			first = result.record
+		} else if !reflect.DeepEqual(first, result.record) {
+			t.Fatal("concurrent duplicate observation")
+		}
+	}
+	history, err := s.InspectRulingObservations(ctx, p, delivery.ID)
+	if err != nil || len(history) != 1 {
+		t.Fatal(history, err)
+	}
+	lock := filepath.Join(s.Root, "work", "ruling-observations", delivery.ID+".lock")
+	if err := withRulingObservationLock(ctx, lock, true, func() error {
+		short, cancel := context.WithTimeout(ctx, 30*time.Millisecond)
+		defer cancel()
+		_, err := s.RecordRulingObservation(short, p, delivery.ID, RulingObservationDetail{Code: "ANSWER_UNPROVEN"})
+		if !errors.Is(err, context.DeadlineExceeded) {
+			t.Fatal("lock wait ignored deadline", err)
+		}
+		return nil
+	}); err != nil {
+		t.Fatal(err)
+	}
+}
+
+func TestRulingObservationRefusesUnsafeHistoryAndCapacity(t *testing.T) {
+	for _, mode := range []string{"changed-code", "changed-target", "changed-chain", "missing-record", "record-symlink", "record-hardlink", "directory-alias", "lock-alias", "orphan-temp", "capacity", "cancelled"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, _, delivery, _ := rulingFinalizationFixture(t)
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			first, err := s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: "PROVIDER_UNKNOWN"})
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, err := s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: "ANSWER_UNPROVEN"}); err != nil {
+				t.Fatal(err)
+			}
+			base := filepath.Join(s.Root, "work", "ruling-observations")
+			dir := filepath.Join(base, delivery.ID)
+			path := filepath.Join(dir, "1.json")
+			switch mode {
+			case "changed-code", "changed-target", "changed-chain":
+				if mode == "changed-code" {
+					first.Detail.Code = "raw provider secret"
+				}
+				if mode == "changed-target" {
+					first.Target.QuestionID = "foreign"
+				}
+				if mode == "changed-chain" {
+					first.RecordedAt = time.Now().UTC().Format(time.RFC3339Nano)
+				}
+				raw, err := canonical(first)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(path, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "missing-record":
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+			case "record-symlink":
+				if os.Rename(path, path+"-saved") != nil || os.Symlink(path+"-saved", path) != nil {
+					t.Fatal("alias fixture")
+				}
+			case "record-hardlink":
+				if err := os.Link(path, filepath.Join(s.Root, "record-link")); err != nil {
+					t.Fatal(err)
+				}
+			case "directory-alias":
+				if os.Rename(dir, dir+"-saved") != nil || os.Symlink(dir+"-saved", dir) != nil {
+					t.Fatal("directory alias fixture")
+				}
+			case "lock-alias":
+				lock := filepath.Join(base, delivery.ID+".lock")
+				if os.Rename(lock, lock+"-saved") != nil || os.Symlink(lock+"-saved", lock) != nil {
+					t.Fatal("lock alias fixture")
+				}
+			case "orphan-temp":
+				if err := os.WriteFile(filepath.Join(dir, ".ruling-interrupted"), []byte("partial"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "capacity":
+				for i := 3; i <= maxRulingObservations+1; i++ {
+					if err := os.WriteFile(filepath.Join(dir, strconv.Itoa(i)+".json"), []byte("{}"), 0600); err != nil {
+						t.Fatal(err)
+					}
+				}
+			case "cancelled":
+				cancel()
+			}
+			got, err := s.InspectRulingObservations(ctx, p, delivery.ID)
+			if err == nil || got != nil {
+				t.Fatal("unsafe partial history returned", err)
+			}
+			if mode == "capacity" && !errors.Is(err, ErrRulingObservationCapacity) {
+				t.Fatal("capacity not explicit", err)
+			}
+			if _, err := s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: "FINALIZATION_UNPROVEN"}); err == nil {
+				t.Fatal("unsafe history appended")
+			}
+		})
+	}
+}
+
+func TestRulingObservationFullHistoryAllowsExactReplayOnly(t *testing.T) {
+	s, p, _, delivery, _ := rulingFinalizationFixture(t)
+	ctx := context.Background()
+	var last RulingObservation
+	for i := 0; i < maxRulingObservations; i++ {
+		code := "PROVIDER_UNKNOWN"
+		if i%2 == 1 {
+			code = "ANSWER_UNPROVEN"
+		}
+		var err error
+		last, err = s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: code})
+		if err != nil {
+			t.Fatal(i, err)
+		}
+	}
+	if got, err := s.RecordRulingObservation(ctx, p, delivery.ID, last.Detail); err != nil || !reflect.DeepEqual(got, last) {
+		t.Fatal("full-history retry changed", err)
+	}
+	if _, err := s.RecordRulingObservation(ctx, p, delivery.ID, RulingObservationDetail{Code: "FINALIZATION_UNPROVEN"}); !errors.Is(err, ErrRulingObservationCapacity) {
+		t.Fatal("full history did not refuse new observation", err)
+	}
+	if got, err := s.InspectRulingObservations(ctx, p, delivery.ID); err != nil || len(got) != maxRulingObservations {
+		t.Fatal("capacity refusal lost history", err)
+	}
+}
+
+func TestRulingObservationRejectsUnstructuredOrIncompleteDetails(t *testing.T) {
+	for _, detail := range []RulingObservationDetail{
+		{Code: "provider returned a private prompt"},
+		{Code: "PROVIDER_UNKNOWN", CommandID: "foreign"},
+		{Code: "ANSWER_UNPROVEN", ProviderReceiptDigest: "/private/path"},
+		{Code: "FINALIZATION_UNPROVEN", AnswerDigest: "not-a-digest"},
+		{Code: "DESTINATION_UNPROVEN", EndpointDigest: "not-a-digest"},
+		{Code: "COMPLETED"},
+	} {
+		s, p, _, delivery, _ := rulingFinalizationFixture(t)
+		if _, err := s.RecordRulingObservation(context.Background(), p, delivery.ID, detail); !errors.Is(err, ErrRulingObservation) {
+			t.Fatal("invalid detail accepted", err)
+		}
+		if _, err := os.Lstat(filepath.Join(s.Root, "work", "ruling-observations")); !errors.Is(err, os.ErrNotExist) {
+			t.Fatal("invalid detail created history", err)
+		}
+	}
+}
diff --git a/internal/service/architect_visibility.go b/internal/service/architect_visibility.go
index b2bec16b..19d39b13 100644
--- a/internal/service/architect_visibility.go
+++ b/internal/service/architect_visibility.go
@@ -15,6 +15,7 @@ import (
 )
 
 func (c *Coordinator) architectFacts(r *lifecycle.OperatorObservation) {
+	c.rulingObservationFacts(r)
 	c.ciObservationFacts(r)
 	c.architectRecoveryFacts(r)
 	c.standingRecoveryFacts(r)
diff --git a/internal/service/ruling_completion.go b/internal/service/ruling_completion.go
index 48f2ee78..a359bd10 100644
--- a/internal/service/ruling_completion.go
+++ b/internal/service/ruling_completion.go
@@ -5,6 +5,7 @@ import (
 	"crypto/sha256"
 	"encoding/hex"
 	"encoding/json"
+	"errors"
 	"reflect"
 	"sort"
 
@@ -12,6 +13,8 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
 )
 
+var errRulingAnswerUnproven = errors.New("ledger.ruling_answer_unproven")
+
 func (c *Coordinator) rulingCompletionProof(ctx context.Context, delivery organization.RulingDelivery, status lifecycle.CommandStatus) (organization.RulingCompletion, error) {
 	index := -1
 	for i, source := range c.rulingSources {
@@ -35,7 +38,7 @@ func (c *Coordinator) rulingCompletionProof(ctx context.Context, delivery organi
 	}
 	answer, err := writer.ReadRulingAnswerOrigin(ctx, delivery.Target, delivery.Session.SessionID)
 	if err != nil {
-		return organization.RulingCompletion{}, err
+		return organization.RulingCompletion{}, errors.Join(errRulingAnswerUnproven, err)
 	}
 	if !source.current() || status.Receipt == nil {
 		return organization.RulingCompletion{}, errWorkLedgerRefused
@@ -67,7 +70,7 @@ func (c *Coordinator) finalizeRulingDelivery(ctx context.Context) error {
 	sort.Strings(orgs)
 	org := orgs[c.rulingCompletionOrg%uint64(len(orgs))]
 	c.rulingCompletionOrg++
-	destination, err := c.rulingDestination(org)
+	destination, err := c.rulingObservationDestination(org)
 	if err != nil {
 		return err
 	}
@@ -80,22 +83,62 @@ func (c *Coordinator) finalizeRulingDelivery(ctx context.Context) error {
 	}
 	id := ids[c.rulingCompletionIDs[org]%uint64(len(ids))]
 	c.rulingCompletionIDs[org]++
-	delivery, err := destination.journal.RetainedRulingDelivery(destination.project, destination.binding, id)
+	delivery, err := destination.journal.InspectRulingDelivery(destination.project, id)
+	if err != nil {
+		return err
+	}
+	detail := organization.RulingObservationDetail{Code: "DESTINATION_UNPROVEN"}
+	completionErr := c.completeObservedRuling(ctx, org, delivery, &detail)
+	_, observationErr := destination.journal.RecordRulingObservation(ctx, destination.project, id, detail)
+	return errors.Join(completionErr, observationErr)
+}
+
+// Observation is recorded only after lifecycle and organization effect locks
+// have been released. Neither a prior diagnostic nor its recording success is
+// consulted to authorize completion.
+func (c *Coordinator) completeObservedRuling(ctx context.Context, org string, delivery organization.RulingDelivery, detail *organization.RulingObservationDetail) error {
+	destination, err := c.rulingDestination(org)
 	if err != nil {
 		return err
 	}
+	if !reflect.DeepEqual(destination.binding, delivery.Binding) {
+		return errWorkLedgerRefused
+	}
 	command, err := rulingCommand(destination, delivery)
 	if err != nil {
 		return err
 	}
+	detail.CommandID = command.CommandID
+	detail.EndpointDigest, err = rulingEvidenceDigest(destination.endpoint)
+	if err != nil {
+		return err
+	}
+	detail.Code = "PROVIDER_UNKNOWN"
+	if status, err := c.lifecycle.Store.Status(command.CommandID); err == nil && reflect.DeepEqual(status.Command, command) && status.Receipt == nil && len(status.Injections) == 0 && status.FollowUpCount == 0 && (status.State == lifecycle.StateRequestRecorded || status.State == lifecycle.StateControlPending) {
+		detail.Code = "PROVIDER_PENDING"
+	}
 	return c.lifecycle.Store.WithCompletedRulingDelivery(ctx, command.CommandID, func(ep lifecycle.ActorEndpoint, status lifecycle.CommandStatus, endpointCurrent func() error) error {
 		if !reflect.DeepEqual(status.Command, command) || !reflect.DeepEqual(ep, destination.endpoint) {
 			return errWorkLedgerRefused
 		}
+		detail.Code = "SOURCE_UNPROVEN"
+		detail.ProviderReceiptDigest, err = rulingEvidenceDigest(status.Receipt)
+		if err != nil {
+			return err
+		}
 		proof, err := c.rulingCompletionProof(ctx, delivery, status)
+		if err != nil {
+			if errors.Is(err, errRulingAnswerUnproven) {
+				detail.Code = "ANSWER_UNPROVEN"
+			}
+			return err
+		}
+		detail.ProviderReceiptDigest = proof.ProviderReceiptDigest
+		detail.AnswerDigest, err = rulingEvidenceDigest(proof.Answer)
 		if err != nil {
 			return err
 		}
+		detail.Code = "FINALIZATION_UNPROVEN"
 		guard := func() error {
 			if err := endpointCurrent(); err != nil {
 				return err
@@ -109,7 +152,19 @@ func (c *Coordinator) finalizeRulingDelivery(ctx context.Context) error {
 			}
 			return endpointCurrent()
 		}
-		_, err = destination.journal.FinalizeRulingDelivery(destination.project, destination.binding, id, proof, guard)
+		_, err = destination.journal.FinalizeRulingDelivery(destination.project, destination.binding, delivery.ID, proof, guard)
+		if err == nil {
+			detail.Code = "COMPLETED"
+		}
 		return err
 	})
 }
+
+func rulingEvidenceDigest(value any) (string, error) {
+	raw, err := json.Marshal(value)
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(raw)
+	return "sha256:" + hex.EncodeToString(sum[:]), nil
+}
diff --git a/internal/service/ruling_delivery_test.go b/internal/service/ruling_delivery_test.go
index 9ecf5bd0..baa97e90 100644
--- a/internal/service/ruling_delivery_test.go
+++ b/internal/service/ruling_delivery_test.go
@@ -13,6 +13,7 @@ import (
 
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
 	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
 )
@@ -24,8 +25,12 @@ func (d *rulingLostReplyDriver) Inject(context.Context, lifecycle.ActorEndpoint,
 	return lifecycle.Injection{}, errors.New("fixture provider accepted request but reply was lost")
 }
 
-func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *Coordinator, driver *lifecycle.ClaudeDriver, socket, root string, manifest workLedgerStoreConfig, target workledger.PendingRuling) {
+func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *Coordinator, driver *lifecycle.ClaudeDriver, socket, root string, manifest workLedgerStoreConfig, target workledger.PendingRuling, mode string) {
 	t.Helper()
+	corruptObservation := mode == "answered-corrupt-observation"
+	if corruptObservation {
+		mode = "answered"
+	}
 	now := time.Now().UTC()
 	project := organization.Project{SchemaVersion: 2, OrganizationID: target.Request.Scope.Organization, ProjectID: organization.OrganizationScope, Seats: []string{"operator", "architect"}}
 	journal := organization.Store{Root: filepath.Join(root, "automatic-architect-journal")}
@@ -79,7 +84,17 @@ func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *C
 	if _, err := journal.ReadRulingDelivery(project, binding, command.CausationRef); err != nil {
 		t.Fatal("pending completion sweep changed admission", err)
 	}
-	fixture := ledgerSocketFixture{Socket: socket, Result: filepath.Join(root, "automatic-result.json"), AutomaticRule: true}
+	observationPath := filepath.Join(journal.Root, "work", "ruling-observations", command.CausationRef, "1.json")
+	corruptBytes := []byte("{\"interrupted\":true}\n")
+	if corruptObservation {
+		if _, err := os.Stat(observationPath); err != nil {
+			t.Fatal("missing observation corruption fixture", err)
+		}
+		if err := os.WriteFile(observationPath, corruptBytes, 0600); err != nil {
+			t.Fatal(err)
+		}
+	}
+	fixture := ledgerSocketFixture{Socket: socket, Result: filepath.Join(root, "automatic-result.json"), AutomaticRule: true, AutomaticOutcome: mode}
 	raw, _ := json.Marshal(fixture)
 	fixturePath := filepath.Join(root, "automatic-fixture.json")
 	if err := os.WriteFile(fixturePath, raw, 0600); err != nil {
@@ -103,17 +118,33 @@ func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *C
 		if status.State.Terminal() {
 			break
 		}
+		if mode == "lost-receipt" {
+			if raw, err := os.ReadFile(fixture.Result); err == nil {
+				var completed ledgerSocketOutcome
+				if json.Unmarshal(raw, &completed) == nil && len(completed.Replies) == 8 {
+					break
+				}
+			}
+		}
 		if time.Now().After(deadline) {
 			t.Fatal("automatic provider round trip did not finish", status.State)
 		}
 		time.Sleep(10 * time.Millisecond)
 	}
-	if status.State != lifecycle.StateCompleted || status.Receipt == nil || len(status.Injections) != 1 {
+	if mode == "lost-receipt" {
+		if status.Receipt != nil || status.State != lifecycle.StateControlInjected || len(status.Injections) != 1 {
+			t.Fatal("withheld receipt became completion", status.State)
+		}
+	} else if status.State != lifecycle.StateCompleted || status.Receipt == nil || len(status.Injections) != 1 {
 		t.Fatal("automatic provider receipt not proven", status.State)
 	}
 	var outcome ledgerSocketOutcome
 	raw, err = os.ReadFile(fixture.Result)
-	if err != nil || json.Unmarshal(raw, &outcome) != nil || outcome.Error != "" || len(outcome.Replies) != 8 || len(outcome.Reads) != 2 {
+	wantReplies := 8
+	if mode == "no-answer" {
+		wantReplies = 0
+	}
+	if err != nil || json.Unmarshal(raw, &outcome) != nil || outcome.Error != "" || len(outcome.Replies) != wantReplies || len(outcome.Reads) != 2 {
 		t.Fatal("automatic socket evidence incomplete", outcome.Error, err)
 	}
 	for i, reply := range outcome.Replies {
@@ -121,7 +152,7 @@ func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *C
 			t.Fatal("automatic answer authority mismatch", i, reply.Error)
 		}
 	}
-	if !reflect.DeepEqual(outcome.Replies[0].Result, outcome.Replies[1].Result) {
+	if wantReplies != 0 && !reflect.DeepEqual(outcome.Replies[0].Result, outcome.Replies[1].Result) {
 		t.Fatal("automatic answer replay changed")
 	}
 	var document workledger.DocumentChunk
@@ -134,6 +165,115 @@ func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *C
 	if json.Unmarshal([]byte(strings.TrimPrefix(command.Instruction, rulingInstruction)), &dispatched) != nil {
 		t.Fatal("invalid dispatched payload")
 	}
+	checkObservation := func(code string) organization.RulingObservation {
+		t.Helper()
+		history, err := journal.InspectRulingObservations(ctx, project, command.CausationRef)
+		if err != nil || len(history) == 0 {
+			t.Fatal("missing durable completion observation", err)
+		}
+		last := history[len(history)-1]
+		if last.Detail.Code != code || last.Detail.CommandID != command.CommandID || !reflect.DeepEqual(last.Target, target) {
+			t.Fatal("wrong completion diagnostic", last)
+		}
+		view := lifecycle.OperatorObservation{Organization: project.OrganizationID}
+		restarted.rulingObservationFacts(&view)
+		if len(view.EvidenceGaps) != 0 || len(view.Facts) != 1 {
+			t.Fatal("missing diagnostic projection", view)
+		}
+		fact := view.Facts[0]
+		state, action, owner := rulingObservationAction(code)
+		if fact.Project != target.Request.Scope.Project || fact.Reference != command.CausationRef || fact.State != state || fact.Action != action || fact.ActionOwner != owner || fact.AsOf != last.RecordedAt || !reflect.DeepEqual(fact.Dependencies, []string{command.CommandID}) {
+			t.Fatal("diagnostic projection changed scope or outcome", fact)
+		}
+		for _, scopedProject := range []string{target.Request.Scope.Project, "foreign-project"} {
+			scope := operator.Scope{Organization: project.OrganizationID, Project: scopedProject}
+			params, err := json.Marshal(struct {
+				Scope operator.Scope `json:"scope"`
+			}{scope})
+			if err != nil {
+				t.Fatal(err)
+			}
+			request := operator.Request{Method: "runtime.observe", Params: params}
+			result, err := restarted.operatorRuntimeObservation(operator.Device{Scopes: []operator.Scope{scope}}, request)
+			if err != nil {
+				t.Fatal("scoped observation failed", err)
+			}
+			observation := result.(operatorRuntimeObservation)
+			found := false
+			for _, row := range observation.Facts {
+				if row.Kind == "RULING" {
+					if !reflect.DeepEqual(row, fact) {
+						t.Fatal("gateway changed ruling observation", row)
+					}
+					found = true
+				}
+			}
+			if found != (scopedProject == target.Request.Scope.Project) {
+				t.Fatal("ruling observation crossed project boundary")
+			}
+			if _, err := restarted.operatorRuntimeObservation(operator.Device{}, request); !errors.Is(err, operator.ErrDenied) {
+				t.Fatal("unenrolled observation accepted", err)
+			}
+		}
+		return last
+	}
+	if mode != "answered" {
+		var retainedObservation organization.RulingObservation
+		for i := 0; i < 3; i++ {
+			restarted = reopen()
+			bounded, cancel := context.WithTimeout(ctx, 5*time.Second)
+			err := restarted.finalizeRulingDelivery(bounded)
+			cancel()
+			if err == nil {
+				t.Fatal("incomplete proof finalized ownership", mode)
+			}
+			code := "PROVIDER_UNKNOWN"
+			if mode == "no-answer" {
+				code = "ANSWER_UNPROVEN"
+			}
+			observed := checkObservation(code)
+			if i == 0 {
+				retainedObservation = observed
+			} else if !reflect.DeepEqual(retainedObservation, observed) {
+				t.Fatal("unchanged failure lost retained observation identity")
+			}
+			claim, present, err := journal.OwnershipStatusFor(command.CausationRef)
+			if err != nil || !present || claim.Epoch != 1 || claim.State != organization.OwnershipHeld {
+				t.Fatal("incomplete completion changed owner", claim, err)
+			}
+			queueErr := restarted.queueRulingDelivery(ctx)
+			if mode == "no-answer" && queueErr == nil {
+				t.Fatal("completed provider without answer lost reconciliation obligation")
+			}
+			if mode == "lost-receipt" && queueErr != nil {
+				t.Fatal(queueErr)
+			}
+			if err := restarted.lifecycle.Tick(ctx); err != nil {
+				t.Fatal(err)
+			}
+		}
+		pending, err := writer.QueryPendingRulings(ctx, target.Request.Scope)
+		wantPending, wantRecords := 0, 5
+		if mode == "no-answer" {
+			wantPending, wantRecords = 1, 3
+		}
+		if err != nil || len(pending.Requests) != wantPending {
+			t.Fatal("wrong incomplete ledger outcome", mode, err)
+		}
+		page, err := writer.QueryChain(ctx, target.Request.Scope, workledger.ChainQuery{Limit: 64})
+		if err != nil || len(page.Records) != wantRecords || page.Records[1].Digest != target.Request.Digest {
+			t.Fatal("incomplete completion repeated or lost ledger effects", mode, err)
+		}
+		_, originErr := writer.ReadRulingAnswerOrigin(ctx, target, dispatched.SessionID)
+		if (originErr == nil) != (mode == "lost-receipt") {
+			t.Fatal("wrong private answer provenance", mode, originErr)
+		}
+		after, err := restarted.lifecycle.List()
+		if err != nil || len(after) != 1 || len(after[0].Injections) != 1 || (after[0].Receipt == nil) != (mode == "lost-receipt") {
+			t.Fatal("incomplete completion repeated dispatch", err)
+		}
+		return
+	}
 	origin, err := writer.ReadRulingAnswerOrigin(ctx, target, dispatched.SessionID)
 	if err != nil || origin.SessionID != dispatched.SessionID || len(origin.Receipt.Records) != 2 {
 		t.Fatal("automatic answer lacks completed local provenance", err)
@@ -153,9 +293,22 @@ func exerciseAutomaticRulingAnswer(t *testing.T, ctx context.Context, serving *C
 		bounded, cancel := context.WithTimeout(ctx, 5*time.Second)
 		err := restarted.finalizeRulingDelivery(bounded)
 		cancel()
-		if err != nil {
+		if (err != nil) != corruptObservation {
 			t.Fatal("automatic completion sweep failed", err)
 		}
+		if corruptObservation {
+			view := lifecycle.OperatorObservation{Organization: project.OrganizationID}
+			restarted.rulingObservationFacts(&view)
+			if len(view.EvidenceGaps) != 1 || len(view.Facts) != 0 {
+				t.Fatal("corrupt history produced a success projection", view)
+			}
+			retained, err := os.ReadFile(observationPath)
+			if err != nil || string(retained) != string(corruptBytes) {
+				t.Fatal("corrupt observation was erased or repaired", err)
+			}
+		} else {
+			checkObservation("COMPLETED")
+		}
 	}
 	claim, present, err := journal.OwnershipStatusFor(command.CausationRef)
 	if err != nil || !present || claim.Epoch != 2 || claim.State != organization.OwnershipReleased || claim.AuthorizationID != command.CausationRef {
diff --git a/internal/service/ruling_observation.go b/internal/service/ruling_observation.go
new file mode 100644
index 00000000..39e34cca
--- /dev/null
+++ b/internal/service/ruling_observation.go
@@ -0,0 +1,102 @@
+package service
+
+import (
+	"context"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// Select the configured journal for diagnostics without requiring an active
+// destination binding. Retired/replaced endpoints must not erase obligations
+// from observation. The returned destination carries no binding authority.
+func (c *Coordinator) rulingObservationDestination(org string) (rulingDestination, error) {
+	if c.lifecycle == nil || c.lifecycle.Store == nil || c.rulingTargets[org] == "" {
+		return rulingDestination{}, errWorkLedgerRefused
+	}
+	ep, err := c.lifecycle.Store.Endpoint(c.rulingTargets[org])
+	if err != nil {
+		return rulingDestination{}, err
+	}
+	if ep.OrganizationID != org || ep.ProjectID != organization.OrganizationScope || ep.Seat != "architect" || ep.BindingSchemaVersion != 2 || seatprofile.ValidatePrivateDirectory(ep.BindingRoot) != nil {
+		return rulingDestination{}, errWorkLedgerRefused
+	}
+	project := organization.Project{SchemaVersion: 2, OrganizationID: org, ProjectID: organization.OrganizationScope, Seats: ep.DeclaredSeats}
+	if organization.ValidateProject(project) != nil {
+		return rulingDestination{}, errWorkLedgerRefused
+	}
+	return rulingDestination{endpoint: ep, project: project, journal: organization.Store{Root: ep.BindingRoot}}, nil
+}
+
+func (c *Coordinator) rulingObservationFacts(r *lifecycle.OperatorObservation) {
+	if c.rulingTargets[r.Organization] == "" {
+		return
+	}
+	gap := func() {
+		r.EvidenceGaps = append(r.EvidenceGaps, "ruling observation history unavailable or incomplete")
+	}
+	destination, err := c.rulingObservationDestination(r.Organization)
+	if err != nil {
+		gap()
+		return
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
+	defer cancel()
+	ids, err := destination.journal.RulingDeliveryIDs(ctx)
+	if err != nil || len(ids)+len(r.Facts) > 512 {
+		gap()
+		return
+	}
+	facts := make([]lifecycle.OperatorFact, 0, len(ids))
+	for _, id := range ids {
+		delivery, err := destination.journal.InspectRulingDelivery(destination.project, id)
+		if err != nil {
+			gap()
+			return
+		}
+		history, err := destination.journal.InspectRulingObservations(ctx, destination.project, id)
+		if err != nil {
+			gap()
+			return
+		}
+		fact := lifecycle.OperatorFact{Kind: "RULING", Source: "ruling-observation-journal", Project: delivery.Target.Request.Scope.Project, Reference: id, Owner: "architect", State: "UNKNOWN", Action: "Observe retained ruling obligation", ActionOwner: "runtime", AsOf: delivery.Session.OpenedAt, Evidence: []string{"request=" + delivery.Target.Request.Digest, "question=" + delivery.Target.QuestionID, "freshness=unobserved"}}
+		if len(history) > 0 {
+			last := history[len(history)-1]
+			fact.AsOf = last.RecordedAt
+			fact.Evidence[2] = "freshness=retained-observation"
+			fact.Evidence = append(fact.Evidence, "code="+last.Detail.Code)
+			fact.State, fact.Action, fact.ActionOwner = rulingObservationAction(last.Detail.Code)
+			if last.Detail.CommandID != "" {
+				fact.Dependencies = []string{last.Detail.CommandID}
+			}
+			for _, entry := range []struct{ label, value string }{{"endpoint", last.Detail.EndpointDigest}, {"provider_receipt", last.Detail.ProviderReceiptDigest}, {"answer", last.Detail.AnswerDigest}} {
+				if entry.value != "" {
+					fact.Evidence = append(fact.Evidence, entry.label+"="+entry.value)
+				}
+			}
+		}
+		facts = append(facts, fact)
+	}
+	r.Facts = append(r.Facts, facts...)
+}
+
+func rulingObservationAction(code string) (state, action, owner string) {
+	switch code {
+	case "COMPLETED":
+		return "COMPLETED", "", ""
+	case "PROVIDER_PENDING":
+		return "PENDING", "Observe provider completion", "runtime"
+	case "PROVIDER_UNKNOWN":
+		return "UNKNOWN", "Reconcile retained provider outcome", "architect"
+	case "SOURCE_UNPROVEN":
+		return "HELD", "Inspect original request provenance", "architect"
+	case "DESTINATION_UNPROVEN":
+		return "HELD", "Inspect destination binding and ownership", "architect"
+	case "ANSWER_UNPROVEN":
+		return "HELD", "Inspect exact answer provenance", "architect"
+	default:
+		return "HELD", "Inspect finalization evidence", "architect"
+	}
+}
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 2d4c92e5..a81e8186 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -24,13 +24,14 @@ import (
 )
 
 type ledgerSocketFixture struct {
-	Socket, Result string
-	AuditDirectory string
-	Input          workLedgerRequest
-	LargeScope     workledger.Scope
-	Ask            bool
-	Rule           *workLedgerRuleRequest
-	AutomaticRule  bool
+	Socket, Result   string
+	AuditDirectory   string
+	Input            workLedgerRequest
+	LargeScope       workledger.Scope
+	Ask              bool
+	Rule             *workLedgerRuleRequest
+	AutomaticRule    bool
+	AutomaticOutcome string
 }
 type ledgerSocketOutcome struct {
 	Replies       []ResponseEnvelope
@@ -135,7 +136,7 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		if err := os.WriteFile(fixture.Result, encoded, 0600); err != nil {
 			t.Fatal(err)
 		}
-		if automaticReceipt != nil {
+		if automaticReceipt != nil && fixture.AutomaticOutcome != "lost-receipt" {
 			automaticReceipt.ConsumedAt = time.Now().UTC()
 			raw, _ := json.Marshal(automaticReceipt)
 			output, _ := json.Marshal(map[string]any{"type": "result", "result": string(raw)})
@@ -144,6 +145,10 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		// Keep this managed provider alive through response/readback.
 		scanner.Scan()
 	}
+	if fixture.AutomaticRule && fixture.AutomaticOutcome == "no-answer" {
+		finish()
+		return
+	}
 	if fixture.Rule != nil {
 		for i, mode := range []string{"answer", "replay", "question", "digest", "scope", "changed-answer", "second-answer"} {
 			input := *fixture.Rule
@@ -330,7 +335,17 @@ func TestManagedSeatRequestsRulingOverActualSocket(t *testing.T) {
 }
 
 func TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer(t *testing.T) {
-	testManagedLedgerSocketMode(t, true, false, true)
+	testManagedLedgerSocketMode(t, true, false, "answered")
+}
+
+func TestManagedSeatRequestsRulingOverActualSocketWithCorruptObservation(t *testing.T) {
+	testManagedLedgerSocketMode(t, true, false, "answered-corrupt-observation")
+}
+
+func TestManagedSeatRequestsRulingOverActualSocketWithIncompleteCompletion(t *testing.T) {
+	for _, mode := range []string{"no-answer", "lost-receipt"} {
+		t.Run(mode, func(t *testing.T) { testManagedLedgerSocketMode(t, true, false, mode) })
+	}
 }
 
 func testManagedLedgerSocket(t *testing.T, ask bool) {
@@ -341,7 +356,7 @@ func TestManagedArchitectAnswersRulingOverActualSocket(t *testing.T) {
 	testManagedLedgerSocketMode(t, false, true)
 }
 
-func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...bool) {
+func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...string) {
 	t.Helper()
 	root, err := os.MkdirTemp("/tmp", "zeo-ledger-")
 	if err != nil {
@@ -611,7 +626,7 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...bool
 		if _, err := c.pendingRulingSource(ctx, 1, scope); err == nil {
 			t.Fatal("unconfigured source admitted")
 		}
-		if len(automatic) == 0 || !automatic[0] {
+		if len(automatic) == 0 {
 			exerciseRulingDispatchLostReply(t, root, manifest, pending.Requests[0])
 		}
 		if outcome.Error != "" || len(outcome.Replies) != 8 {
@@ -654,8 +669,8 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...bool
 		if !ok || len(questions) != 1 || questions[0].(map[string]any)["status"] != "OPEN" || questions[0].(map[string]any)["requested_from"] != "architect" {
 			t.Fatal("handover resolved or misrouted the request")
 		}
-		if len(automatic) > 0 && automatic[0] {
-			exerciseAutomaticRulingAnswer(t, ctx, c, driver, api.SocketPath(), root, manifest, pending.Requests[0])
+		if len(automatic) > 0 {
+			exerciseAutomaticRulingAnswer(t, ctx, c, driver, api.SocketPath(), root, manifest, pending.Requests[0], automatic[0])
 		}
 		return
 	}

~~~~~~~~~~~~~~~~

## verified-full-gate.log

~~~~~~~~~~~~~~~~text
Note: switching to 'f36337be83fded2fcf56e2c997ec1cdc49f3c481'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

# workflow
[verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
[verification:L1:0s] + test ! -e /var/run/docker.sock
[verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "f36337be83fded2fcf56e2c997ec1cdc49f3c481"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:2s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:10s] go: downloading modernc.org/libc v1.74.4
[verification:L14:13s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:13s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:14s] go: downloading modernc.org/memory v1.11.0
[verification:L17:14s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:78s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.383s
[verification:L19:78s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:81s] go: downloading golang.org/x/text v0.14.0
[verification:L21:120s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.330s
[verification:L22:133s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	12.442s
[verification:L23:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.798s
[verification:L24:180s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.250s
[verification:L25:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.363s
[verification:L26:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	57.407s
[verification:L27:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.028s
[verification:L28:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.345s
[verification:L29:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.340s
[verification:L30:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.144s
[verification:L31:320s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.376s
[verification:L32:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.029s
[verification:L33:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.216s
[verification:L34:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.761s
[verification:L35:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.039s
[verification:L36:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	35.697s
[verification:L37:380s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.306s
[verification:L38:380s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.081s
[verification:L39:423s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	100.539s
[verification:L40:433s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L41:448s] project registry valid
[verification:L42:448s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L43:448s]   zeo-app: PLANNED (verify-app)
[verification:L44:448s] [34mRunning Go Unit 1 gate...(B[m
[verification:L45:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.226s
[verification:L46:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
[verification:L47:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.027s
[verification:L48:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.013s
[verification:L49:494s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L50:494s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L51:494s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L52:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.058s
[verification:L53:494s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L54:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.020s
[verification:L55:494s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L56:494s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L57:494s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L58:494s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.328s
[verification:L59:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.322s
[verification:L60:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.154s
[verification:L61:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.546s
[verification:L62:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.035s
[verification:L63:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.119s
[verification:L64:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.037s
[verification:L65:496s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.358s
[verification:L66:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.793s
[verification:L67:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L68:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.017s
[verification:L69:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.606s
[verification:L70:500s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L71:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.534s
[verification:L72:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.953s
[verification:L73:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.031s
[verification:L74:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.022s
[verification:L75:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.034s
[verification:L76:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.103s
[verification:L77:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.568s
[verification:L78:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.251s
[verification:L79:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.815s
[verification:L80:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.790s
[verification:L81:540s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
[verification:L82:540s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.016s
[verification:L83:541s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L84:544s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.934s
[verification:L85:544s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L86:544s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.096s
[verification:L87:545s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.014s
[verification:L88:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.605s
[verification:L89:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.590s
[verification:L90:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L91:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.291s
[verification:L92:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L93:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.131s
[verification:L94:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.598s
[verification:L95:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.951s
[verification:L96:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.656s
[verification:L97:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.237s
[verification:L98:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.917s
[verification:L99:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.100s
[verification:L100:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	34.900s
[verification:L101:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L102:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.382s
[verification:L103:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L104:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.033s
[verification:L105:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.101s
[verification:L106:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.061s
[verification:L107:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L108:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L109:730s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L110:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L111:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.467s
[verification:L112:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L113:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.681s
[verification:L114:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.070s
[verification:L115:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.180s
[verification:L116:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L117:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.376s
[verification:L118:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.333s
[verification:L119:730s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.130s
[verification:L120:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	78.228s
[verification:L121:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L122:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.876s
[verification:L123:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.025s
[verification:L124:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.694s
[verification:L125:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.076s
[verification:L126:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.087s
[verification:L127:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.173s
[verification:L128:782s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.495s
[verification:L129:790s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.251s
[verification:L130:874s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	91.856s
[verification:L131:874s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.190s
[verification:L132:874s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.859s
[verification:L133:874s] [32m=== make verify-go GREEN ===(B[m
[verification:L134:874s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L135:874s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L136:874s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L137:874s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L138:874s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L139:874s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L140:874s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L141:874s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L142:874s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L143:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L144:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L145:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L146:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L147:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L148:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L149:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L150:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L151:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L152:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L153:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L154:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L155:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L156:874s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L157:874s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L158:874s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L159:874s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L160:874s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L161:874s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L162:874s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L163:874s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L164:874s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L165:874s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L166:874s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L167:874s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L168:874s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L169:874s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L170:874s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L171:874s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L172:874s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L173:874s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L174:874s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L175:874s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L176:874s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L177:874s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L178:874s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L179:874s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L180:874s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L181:874s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L182:874s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L183:874s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L184:874s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L185:874s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L186:874s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L187:874s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L188:874s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L189:874s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L190:874s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L191:874s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L192:874s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L193:874s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L194:874s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L195:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L196:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L197:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L198:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L199:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L200:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L201:874s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L202:874s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L203:874s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L204:875s] 
[verification:L205:875s] [32m=== make verify GREEN (registry + active projects) ===(B[m


~~~~~~~~~~~~~~~~

