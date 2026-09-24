This prepares runtime implementation for [org issue #717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). It remains a draft checkpoint; both issues retain implementation and operational acceptance work.

The review path binds source, policy, model and prompt identities to execution ownership, retained findings and organization-journal delivery. Informational GitHub writes use immutable intent, bounded attempts and independent reconciliation of unknown outcomes without repeating a POST or model invocation. Worker changes retain generation-bound custody and supervised scheduling holds, with atomic v2 retirement and explicit recovery. Context-ledger records, exact-source summaries and cursors are validated and bounded. These prepared runtime behaviors do not activate a controller, worker or live owner.

The work ledger stores immutable SOW and message records in a configured organization Git checkout. Canonical managed-peer, endpoint, binding/session, packet and held-ownership checks supply attribution and scope. Private pinned startup configuration validates the checkout and executable; no mapping is installed by default. Durable intents, private Git indexes and compare-and-swap refs preserve exact retry and unrelated work. Message history has both global event continuity and separate SOW ancestry, and complete referenced-lane validation precedes disclosure. Runtime-generated SOW events replace only their exact prior marked suffix, preserving original prose and immutable history.

Reads expose bounded metadata pages and document chunks at a verified Git snapshot. Cross-lane reads remain inside the admitted organization record repository and require a durable disclosure audit. Managed socket fixtures exercise large Unicode records, replay and authority refusals; process fixtures exercise message death/recovery and offline replay. Scoped runtime observations and a prepared native status sheet cover part of the visibility work.

`ledger.ask` appends an attributed ruling request and unresolved question. SHIPPED/CLOSEOUT refuse open questions; HANDOVER preserves them. `ledger.rule` is a separate route for the organization-scoped Architect, admitted through an exact request-record/question grant. Caller locators cannot supply authority. The route holds canonical peer, endpoint, binding/session and ownership checks through the guarded writer. Ordinary project write grants and operator seats cannot answer.

A ruling answer and its SOW closure share one durable v2 intent, deterministic Git commit and ref update. The runtime checks the unchanged granted question against the latest SOW, preserves unrelated obligations/status/prose, and allocates a ruling number from committed owners and renumbering tombstones. No working-file or remote-fetch allocation occurs; the supported organization number band is 200–999. Both records have explicit ordered transaction membership and distinct derived operation IDs. Single-record v1 serialization remains unchanged and cannot acknowledge a batch member.

Exact recovery completes partially materialized records, retains a two-record receipt and clears only matching active-intent bytes. Fresh clones reconstruct complete-operation receipts from verified committed history. History validation requires both adjacent members, matching identities and request hash, the exact expected SOW closure, and one introducing Git commit before any page is returned. Missing members, separately committed pairs and unrelated closure changes refuse the entire read.

The new fixtures require stable recovery across real child-process exits at intent, Git ref, each materialized file, receipt and active clearing, plus offline replay and changed-command/session refusal. The managed Architect socket fixture requires answer/replay, changed-target and project-seat refusal, unrelated-parent refusal, and exact offline ruling/closure readback. Its target request is seeded through a trusted storage fixture; it does not establish automatic project-to-Architect provider delivery.

`ledger.rulings` exposes a bounded pending-request projection for an admitted lane. Complete committed-history validation precedes disclosure. Each locator identifies the original request that introduced the unchanged OPEN question; later SOW copies do not reissue it. Results are ordered by original request sequence, independent of current row order. Resolved questions and terminal lanes are excluded. Changed source questions or corrupt history refuse the entire result. The route uses canonical reader/session admission and a durable disclosure audit, with a closed empty query object and a 512 KiB response bound. A locator does not grant answer authority.

New storage fixtures cover multiple requests and handover, one answer removing only its obligation, exact offline clone reconstruction, corrupt historical charter, changed question, foreign scope, empty and terminal lanes, and reordered question rows. The managed request socket fixture queries open rulings, refuses foreign-organization reads and unknown fields, inspects audit identity/snapshot, and compares the result with a fresh offline clone. Separate real-process contention fixtures require identical receipts for duplicate answers and exactly one committed answer when distinct operations compete.

Validation: exact head `890a4a24c692c185829abf2493bcc669b040e9f4`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`, PASSED on the explicitly delegated existing zeoci venue. Focused transaction/ruling/process/projection tests, all contracts, ruling admission tests, five provider-stall repetitions, both managed request and Architect answer socket tests, 13 targeted race packages, six Darwin arm64 compilation checks and full `make verify` passed. Run: 2026-09-21 20:56:35–21:08:54 UTC. Signed request `cfe83a23dcaa6b83a09596f2f38efb8f474c590e7beed5ff725b0f13fc467525`; plan digest `04e46dab3114794dc21392806bd50172dfbffd0cac16a8f9029f5cd00ab7008e`. Source/log hash and size checks passed; post-run NTP synchronized, guest agent lacked CAP_SYS_TIME and no containers remained. Qualified publisher returned PUBLISHED with receipt digest `sha256:122be9881dc0fecd4a5ce0ae8b19d57d4b173e420b9b70e2cbf77d6a365ac259`.

The preceding integrated gate exposed a fixture error: HANDOVER used `transition`, whereas the existing contract requires `close` with evidence. The fixture was corrected without changing production admission rules. The signed failure/log are retained; older passing receipts do not qualify this head.

Remaining: automatic request delivery to the Architect, including durable packet/session admission, provider dispatch/reconciliation and restart sweep; broader adversarial journal qualification; organization-wide request inventory and further lane/blocked/project projections; outbound/inbound mirrors; learnings and distillation; reusable indexes; and the broader #717/#719 review orchestration and operational acceptance requirements. Cross-binding administrative recovery policy remains unfinished. A ruling, finding or ledger status grants no execution, approval or merge authority. No live store/charter, controller/worker activation, credential/live owner operation or act9 is included. Linux tests and Darwin compilation do not establish native macOS/window behavior, hostile same-UID containment or power-loss recovery. Both issues remain incomplete.

## implementation-notes.md

````text
Prepared pending-ruling projection and managed read route

The authoritative work-ledger design comment5745116008 was re-read. Its rulings
query requires open requests oldest first. QueryPendingRulings now reconstructs
exact original request references rather than treating a later SOW copy as a new
request. Ordering uses original sequence, independent of current row order.

The lane-specific projection validates complete committed history before returning
at most128 locators, with a512KiB response bound. Resolved questions and terminal
lanes return no pending obligation. Changed source questions and corrupt history
refuse the whole result. Runtime answer authority is still independently admitted.

ledger.rulings accepts endpoint/session/scope and an empty closed query object.
It uses the canonical managed peer/session read path and durable AuditRead before
response. Its managed helper fixture verifies the original request after handover,
refuses foreign organization and unknown fields, and reads the retained audit's
method, session, seat and commit. Existing request/answer socket tests remain.

New storage fixtures cover original-vs-copied request, handover, one answer removing
only its obligation, offline clone reconstruction, corrupt historical charter,
changed question, foreign scope, empty/terminal lanes and reordered question rows.
New contention fixtures from9d use two real processes for duplicate and competing
answers, requiring one commit and complete receipt/history agreement.

This is not automatic Architect delivery: packet/session admission, durable
provider dispatch/reconciliation and restart sweep remain. No live store, owner,
controller, provider, credentials, activation or act9 operations are included.
New projection/socket changes require their own exact-head gate; older9d receipts
do not qualify them. Full717719scope remains outstanding.

````

## qualification-notes.md

````text
The first integrated pending-query gate (b74a24c0) failed in its new handover
fixture: it used transition to enter HANDOVER, which the established command
contract refuses. The correction uses close with evidence of the second request.
No production check was removed or relaxed. The signed failure/log are retained.
The prior9d contention-only full PASS is historical evidence, not qualification
of the projection and socket changes. The fresh exact-head gate retains all
focused tests, both managed socket fixtures, targeted races, Darwin compilation
and full make verify.

````

## full-scope-audit-at-prior-checkpoint.md

````text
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

````

## delivery-admission-review.md

````text
Durable automatic ruling admission: source findings

Current canonical answer admission is implemented, but no automatic dispatcher
creates its packet/session. Do not replace that boundary with IssueArchitectMessage
alone: that method deduplicates a lifecycle command but admits no work session.

Source findings at890a4a24:
- organization/work.go:166 OpenSession validates a retained packet, then claims
  ownership before writing the session. Recovery must preserve the original
  OpenedAt and session identity, not generate different bytes on every scan.
- organization/ownership.go:333 claimOwnership returns an existing HELD claim for
  the same session. If a head exists but is RELEASED, it deliberately mints the
  next HELD epoch. A ruling dispatcher must not use that generic behavior to
  reopen a completed/released request merely because its pending scan is stale.
  Check/claim/session publication must serialize against release under the
  ownership lock, with binding lock acquired first, and refuse non-HELD history.
- organization/binding_guard.go:11 WithCurrentBinding holds the binding fence;
  WithOwnershipClaims holds exact retained ownership. Never nest methods that
  reacquire these locks from their callbacks.
- organization/work.go:276 writeWork and organization/organization.go:529
  writeExclusive provide immutable identity checking but do not themselves fsync
  the file/directories. Existing review execution/call intent code explicitly
  establishes durability. An automatic dispatch intent must not be acknowledged
  or used to authorize a provider call before durable readback and directory sync.
  This is an identified dependency, not a claim that power-loss is qualified.
- organization/analysis_work.go:85 readAnalysisWork uses no-follow/nonblocking IO,
  regular-file/owner/mode/link checks, bounded canonical decoding. Use this kind
  of retained reader for authority; LoadSession's ordinary projection reader is
  insufficient for a delivery intent's admission proof.

Implementation boundary for the next step:
One stable dispatch identity per exact organization/repository/request/question;
immutable intent pins the selected canonical Architect binding, packet, session,
original timestamp and bounded request references. The initiating managed seat's
admitted request is data for routing; no caller-supplied grant or operator identity
is accepted. Revalidate current request eligibility and binding around contention.
Complete intent/packet/claim/session recovery with exact bytes before dispatch;
refuse changed binding, released ownership, corrupt retained records or another
holder. Lifecycle command submission retains its existing UNKNOWN/no-repeat
semantics. A restart sweep needs a bounded admitted-lane inventory; the current
lane-specific rulings query is not such an inventory.

Required proof: interrupted admission at each durable boundary, exact concurrent
retry, different-target collision refusal, release-vs-retry contention, binding
replacement, changed/resolved question, and actual managed ask -> dispatch ->
Architect answer with one provider submission after a lost acknowledgment.
No implementation or completion claim for this delivery path is made here.

````

## review-attempt-scope-audit.md

````text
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

````

## receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"cfe83a23dcaa6b83a09596f2f38efb8f474c590e7beed5ff725b0f13fc467525","plan_id":"ci-review-890a4a24-v1","plan_digest":"04e46dab3114794dc21392806bd50172dfbffd0cac16a8f9029f5cd00ab7008e","repository":"rodriveracom/zero-employee","head_sha":"890a4a24c692c185829abf2493bcc669b040e9f4","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"c94d95a99c6122d2d6a5515493cb8542df51c3642f103764ad1c49e70edae82a","generation":"pendingrulings2","created_at":"2026-09-21T20:56:27.119837Z"},"plan_digest":"04e46dab3114794dc21392806bd50172dfbffd0cac16a8f9029f5cd00ab7008e","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T20:56:35.842991Z","completed_at":"2026-09-21T21:08:54.352908Z","log_digest":"c677e2e0ecdeaa4084126f8c076fe4942497f736fa5f9ae253fb8fff91f86fb4","log_bytes":25215,"signature":"spf++JCSJ1Kvn7Rp40huRz+Th/FuKOaQ2E9gpaPjasRZKpiDfs7H0trf2MsMSb8JnLMYZcEUOgIi7s8Z+cfrCg=="}

````

## publication.json

````text
{"receipt_digest":"sha256:122be9881dc0fecd4a5ce0ae8b19d57d4b173e420b9b70e2cbf77d6a365ac259","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"cfe83a23dcaa6b83a09596f2f38efb8f474c590e7beed5ff725b0f13fc467525","sha":"890a4a24c692c185829abf2493bcc669b040e9f4","state":"PUBLISHED"}

````

## gate-plan.json

````text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-890a4a24-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

````

## request.json

````text
{"schema":"zeo.ci-request/v1","id":"cfe83a23dcaa6b83a09596f2f38efb8f474c590e7beed5ff725b0f13fc467525","plan_id":"ci-review-890a4a24-v1","plan_digest":"04e46dab3114794dc21392806bd50172dfbffd0cac16a8f9029f5cd00ab7008e","repository":"rodriveracom/zero-employee","head_sha":"890a4a24c692c185829abf2493bcc669b040e9f4","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"c94d95a99c6122d2d6a5515493cb8542df51c3642f103764ad1c49e70edae82a","generation":"pendingrulings2","created_at":"2026-09-21T20:56:27.119837Z"}

````

## preflight.txt

````text
Mon Sep 21 20:56:15 UTC 2026
yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889520   1315344  94% /
/dev/vdb1       40971488 15176944  23681112  40% /var/lib/docker

````

## host-capacity.txt

````text
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 451836492   7337220    99% 4231080 73372200    5%   /System/Volumes/Data

````

## post-clock.txt

````text
Mon Sep 21 21:09:30 UTC 2026
yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff

````

## failed-fixture-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8391644a8b91b807b5453dd973713264c3c29132d7c68c388e6f98bfd736a8d1","plan_id":"ci-review-b74a24c0-v1","plan_digest":"3150a46ad86dc33ac1bab112496e3e7ae3ba68ff67ca2d3efdf8a555dce9e387","repository":"rodriveracom/zero-employee","head_sha":"b74a24c0d587974e85e1fc1beb588020ccc77632","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"6f29bdf18c4cccc7baa609b606e20266293d1024b6fc2858541b744fd9c9192d","generation":"pendingrulings1","created_at":"2026-09-21T20:52:25.4395Z"},"plan_digest":"3150a46ad86dc33ac1bab112496e3e7ae3ba68ff67ca2d3efdf8a555dce9e387","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T20:52:33.023416Z","completed_at":"2026-09-21T20:54:11.236433Z","log_digest":"338ef9fc61cd4bf7ed520d9151918b8edb1775915f1facea81021a75ff7d1931","log_bytes":4195,"signature":"Xdfnd1nnV1w+aNEPygTwkyc88xOy/N1TjLWXRLfqZZ1eq8o3pvgX2zxsTzq0k++EWCTTVhAmjUR8/eOx52U4Bw=="}

````

## failed-fixture.log

````text
Note: switching to 'b74a24c0d587974e85e1fc1beb588020ccc77632'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "b74a24c0d587974e85e1fc1beb588020ccc77632"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:3s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:3s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:5s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:26s] go: downloading modernc.org/libc v1.74.4
[verification:L14:39s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:39s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:39s] go: downloading modernc.org/memory v1.11.0
[verification:L17:39s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:97s] --- FAIL: TestRulingPendingProjectionKeepsOriginalRequestsAndDropsResolved (0.65s)
[verification:L19:97s]     ruling_pending_test.go:31: workledger.command_refused
[verification:L20:97s] FAIL
[verification:L21:97s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/workledger	33.963s
[verification:L22:97s] FAIL
uuid=01M32VVV61ZEN2RE0BGD3GPZG0: exit code 1

{"level":"fatal","error":"uuid=01M32VVV61ZEN2RE0BGD3GPZG0: exit code 1","time":"2026-09-21T21:54:11+01:00","message":"error running cli"}

````

## prior-contention-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"ccc0d86fdf78bf75b9a0f04decd515b1cc83a213308d4c9f82181146fa00d91a","plan_id":"ci-review-9d9b6e81-v1","plan_digest":"1f8eccf75cb96883448d30302d871517c6992677ce6743cd371ca3d1cc4f78a7","repository":"rodriveracom/zero-employee","head_sha":"9d9b6e810e5b14cd79372eaf98feda8920d0e1be","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8ddad7204dabe36330a619ded251467968ad7f0e519e7bddb2eeb11a59c2413c","generation":"concurrentanswer1","created_at":"2026-09-21T20:39:29.930585Z"},"plan_digest":"1f8eccf75cb96883448d30302d871517c6992677ce6743cd371ca3d1cc4f78a7","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T20:39:38.917979Z","completed_at":"2026-09-21T20:50:32.446436Z","log_digest":"d24e763c8f6af20f06d32e1b8bd1f02c8aa123a52390b513c56573525fb83938","log_bytes":25210,"signature":"di1Pghe4yuuvVswDkH303kUyzt2QFXyF7iPvLH31VfAipak68mJVgdTGFLDAcqwIJRFpJKjD/I8H6flqrXNoDg=="}

````

## verified-full-gate.log

````text
Note: switching to '890a4a24c692c185829abf2493bcc669b040e9f4'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "890a4a24c692c185829abf2493bcc669b040e9f4"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:4s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:5s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:6s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:45s] go: downloading modernc.org/libc v1.74.4
[verification:L14:52s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:52s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:52s] go: downloading modernc.org/memory v1.11.0
[verification:L17:52s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.466s
[verification:L19:122s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:123s] go: downloading golang.org/x/text v0.14.0
[verification:L21:149s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.503s
[verification:L22:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.106s
[verification:L23:189s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	37.303s
[verification:L24:192s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.270s
[verification:L25:201s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	6.066s
[verification:L26:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.027s
[verification:L27:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.400s
[verification:L28:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	71.095s
[verification:L29:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.119s
[verification:L30:275s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.384s
[verification:L31:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.035s
[verification:L32:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	11.069s
[verification:L33:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.645s
[verification:L34:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L35:275s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.329s
[verification:L36:330s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.274s
[verification:L37:330s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.141s
[verification:L38:330s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	47.633s
[verification:L39:340s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L40:355s] project registry valid
[verification:L41:355s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L42:355s]   zeo-app: PLANNED (verify-app)
[verification:L43:355s] [34mRunning Go Unit 1 gate...(B[m
[verification:L44:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.213s
[verification:L45:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.021s
[verification:L46:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.023s
[verification:L47:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.010s
[verification:L48:401s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L49:401s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L50:401s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L51:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.051s
[verification:L52:401s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L53:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.024s
[verification:L54:401s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L55:401s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
[verification:L56:401s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L57:401s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.343s
[verification:L58:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.339s
[verification:L59:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.165s
[verification:L60:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.560s
[verification:L61:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.036s
[verification:L62:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.128s
[verification:L63:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.035s
[verification:L64:403s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.303s
[verification:L65:407s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.774s
[verification:L66:407s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L67:407s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.013s
[verification:L68:407s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.642s
[verification:L69:407s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L70:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	40.016s
[verification:L71:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.978s
[verification:L72:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.021s
[verification:L73:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.013s
[verification:L74:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.032s
[verification:L75:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.109s
[verification:L76:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.488s
[verification:L77:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.241s
[verification:L78:447s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.809s
[verification:L79:448s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.226s
[verification:L80:449s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.038s
[verification:L81:449s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.009s
[verification:L82:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L83:452s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.178s
[verification:L84:452s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L85:452s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.135s
[verification:L86:453s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.017s
[verification:L87:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.991s
[verification:L88:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.212s
[verification:L89:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.028s
[verification:L90:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.322s
[verification:L91:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L92:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	48.551s
[verification:L93:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	130.726s
[verification:L94:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.052s
[verification:L95:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.657s
[verification:L96:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.265s
[verification:L97:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.998s
[verification:L98:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.114s
[verification:L99:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.288s
[verification:L100:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
[verification:L101:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.462s
[verification:L102:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.022s
[verification:L103:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.053s
[verification:L104:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.101s
[verification:L105:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.079s
[verification:L106:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L107:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L108:649s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L109:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L110:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.608s
[verification:L111:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L112:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.823s
[verification:L113:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.080s
[verification:L114:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.255s
[verification:L115:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L116:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.925s
[verification:L117:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.469s
[verification:L118:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.756s
[verification:L119:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	23.902s
[verification:L120:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L121:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.864s
[verification:L122:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L123:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	5.104s
[verification:L124:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.079s
[verification:L125:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.091s
[verification:L126:663s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.297s
[verification:L127:663s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.517s
[verification:L128:677s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.315s
[verification:L129:736s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.265s
[verification:L130:736s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.160s
[verification:L131:736s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.847s
[verification:L132:736s] [32m=== make verify-go GREEN ===(B[m
[verification:L133:736s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L134:736s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L135:736s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L136:736s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L137:736s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L138:736s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L139:736s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L140:736s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L141:736s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L142:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L143:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L144:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L145:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L146:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L147:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L148:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L149:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L150:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L151:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L152:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L153:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L154:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L155:736s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L156:736s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L157:736s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L158:736s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L159:736s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L160:736s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L161:736s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L162:736s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L163:736s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L164:736s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L165:736s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L166:736s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L167:736s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L168:736s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L169:736s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L170:736s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L171:736s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L172:736s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L173:736s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L174:736s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L175:736s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L176:736s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L177:736s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L178:736s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L179:736s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L180:736s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L181:736s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L182:736s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L183:736s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L184:736s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L185:736s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L186:736s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L187:736s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L188:736s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L189:736s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L190:736s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L191:736s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L192:736s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L193:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L194:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L195:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L196:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L197:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L198:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L199:736s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L200:736s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L201:736s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L202:736s] 
[verification:L203:736s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## source-delta.diff

````text
diff --git a/docs/work-ledger-runtime.md b/docs/work-ledger-runtime.md
index c13ce5d1..963cc525 100644
--- a/docs/work-ledger-runtime.md
+++ b/docs/work-ledger-runtime.md
@@ -130,6 +130,18 @@ replay reconstructs the complete receipt; it cannot acknowledge only one member.
 Ruling records use the existing `RULING-NNN-...` corpus path and relationships.
 Their decision status is not approval, execution evidence or merge authority.
 
+The storage API `QueryPendingRulings` prepares request discovery for delivery. It
+returns at most 128 locators at one verified commit, each bound to the earliest
+request that introduced the unchanged OPEN question. Later requests copying a
+question do not create a new delivery identity. Resolved questions and terminal
+SOWs are excluded; changed original questions or corrupt history refuse the whole
+projection. Results are ordered by original request sequence, capped at 512 KiB,
+and contain no answer grant. `ledger.rulings` exposes this lane-scoped projection
+with the same endpoint/session/scope envelope as other reads and a closed empty
+`query` object. It uses canonical reader admission and durable disclosure audit
+before returning data. It does not admit an answer packet/session, dispatch a
+provider command, or establish automatic Architect delivery.
+
 ## Read routing and audit
 
 `ledger.chain` and `ledger.since` return metadata pages using the existing
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index 2009eb6f..59c3535e 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -35,7 +35,7 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 	switch verb {
 	case "rule":
 		return c.handleWorkLedgerRule(ctx, request)
-	case "chain", "since", "document":
+	case "chain", "since", "document", "rulings":
 		return c.handleWorkLedgerRead(ctx, request)
 	case "open", "transition", "claim", "bind", "find", "close", "say", "ask":
 	default:
diff --git a/internal/service/work_ledger_read.go b/internal/service/work_ledger_read.go
index 679f2bbf..7a34095e 100644
--- a/internal/service/work_ledger_read.go
+++ b/internal/service/work_ledger_read.go
@@ -37,6 +37,11 @@ func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestE
 		if authorityjson.Decode(input.Query, &chain) != nil || (method == "since" && chain.Since == "" && chain.Cursor == nil) {
 			return responseError("ledger.request_invalid", errWorkLedgerRefused)
 		}
+	case "rulings":
+		var empty struct{}
+		if authorityjson.Decode(input.Query, &empty) != nil {
+			return responseError("ledger.request_invalid", errWorkLedgerRefused)
+		}
 	case "document":
 		if authorityjson.Decode(input.Query, &document) != nil {
 			return responseError("ledger.request_invalid", errWorkLedgerRefused)
@@ -95,7 +100,13 @@ func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestE
 				}
 				var value any
 				var commit string
-				if method == "document" {
+				if method == "rulings" {
+					page, err := store.QueryPendingRulings(ctx, input.Scope)
+					if err != nil {
+						return err
+					}
+					value, commit = page, page.Commit
+				} else if method == "document" {
 					page, err := store.QueryDocument(ctx, input.Scope, document)
 					if err != nil {
 						return err
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index a625e0b5..8e6c3472 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -132,6 +132,22 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		call("transition", "ship", workledger.StateCommand{Status: "SHIPPED", Reason: "Must refuse while the question is open."}, false)
 		call("close", "close", workledger.StateCommand{Status: "CLOSEOUT", Reason: "Must refuse unresolved closeout.", Evidence: []string{"fixture"}}, false)
 		call("close", "handover", workledger.StateCommand{Status: "HANDOVER", Reason: "Preserve the question for a successor.", Evidence: []string{"fixture"}}, false)
+		for _, mode := range []string{"pending", "unknown-query", "foreign-org"} {
+			input := workLedgerReadRequest{EndpointID: fixture.Input.EndpointID, SessionID: fixture.Input.SessionID, Scope: fixture.Input.Scope, Query: json.RawMessage(`{}`)}
+			if mode == "unknown-query" {
+				input.Query = json.RawMessage(`{"authority":"architect"}`)
+			}
+			if mode == "foreign-org" {
+				input.Scope.Organization = "other"
+			}
+			params, _ := json.Marshal(input)
+			reply, err := Call(context.Background(), fixture.Socket, RequestEnvelope{APIVersion: 1, RequestID: mode, Method: "ledger.rulings", Params: params})
+			if err != nil {
+				t.Fatal(err)
+			}
+			result.Reads = append(result.Reads, reply)
+		}
+
 		finish()
 		return
 	}
@@ -465,6 +481,28 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool) {
 		return
 	}
 	if ask {
+		if len(outcome.Reads) != 3 || outcome.Reads[0].Error != nil || outcome.Reads[1].Error == nil || outcome.Reads[2].Error == nil {
+			t.Fatalf("ruling read authority failure: %+v", outcome.Reads)
+		}
+		var pending workledger.PendingRulings
+		raw, _ := json.Marshal(outcome.Reads[0].Result)
+		if json.Unmarshal(raw, &pending) != nil || len(pending.Requests) != 1 || pending.Requests[0].QuestionID != "capacity" {
+			t.Fatal("missing pending ruling over socket")
+		}
+		var requestReceipt workledger.AppendReceipt
+		requestRaw, _ := json.Marshal(outcome.Replies[1].Result)
+		if json.Unmarshal(requestRaw, &requestReceipt) != nil || pending.Requests[0].Request.Digest != requestReceipt.RecordDigest {
+			t.Fatal("socket projection changed original request")
+		}
+		audits, err := filepath.Glob(filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads", "*", "*.json"))
+		if err != nil || len(audits) != 1 {
+			t.Fatal("pending ruling disclosure not audited", audits, err)
+		}
+		auditRaw, err := os.ReadFile(audits[0])
+		var audit workledger.ReadAudit
+		if err != nil || json.Unmarshal(auditRaw, &audit) != nil || audit.Method != "rulings" || audit.Commit != pending.Commit || audit.Reader.SessionID != fixture.Input.SessionID || audit.Reader.Seat != "master" {
+			t.Fatal("pending ruling audit lost identity or snapshot", err)
+		}
 		if outcome.Error != "" || len(outcome.Replies) != 8 {
 			t.Fatalf("ruling socket outcome %+v", outcome)
 		}
@@ -484,6 +522,10 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool) {
 		if err != nil {
 			t.Fatal(err)
 		}
+		projected, err := offline.QueryPendingRulings(ctx, scope)
+		if err != nil || !reflect.DeepEqual(projected, pending) {
+			t.Fatal("socket ruling projection differs from offline clone", err)
+		}
 		page, err := offline.QueryChain(ctx, scope, workledger.ChainQuery{Limit: 64})
 		if err != nil || len(page.Records) != 3 || page.Records[1].Envelope.Kind != "ruling-request" {
 			t.Fatal("offline ruling request chain", err)
diff --git a/internal/workledger/read_audit.go b/internal/workledger/read_audit.go
index 6b85068b..c5244b09 100644
--- a/internal/workledger/read_audit.go
+++ b/internal/workledger/read_audit.go
@@ -47,7 +47,7 @@ func (s *GitStore) AuditRead(ctx context.Context, reader ReadIdentity, target Sc
 			return ReadAudit{}, ErrScope
 		}
 	}
-	if method != "chain" && method != "since" && method != "document" {
+	if method != "chain" && method != "since" && method != "document" && method != "rulings" {
 		return ReadAudit{}, ErrScope
 	}
 	if reader.RulingAdmission != nil {
diff --git a/internal/workledger/ruling_pending.go b/internal/workledger/ruling_pending.go
new file mode 100644
index 00000000..cda1dd1d
--- /dev/null
+++ b/internal/workledger/ruling_pending.go
@@ -0,0 +1,168 @@
+package workledger
+
+import (
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+	"reflect"
+	"sort"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+// PendingRuling is a routing locator, never an admission grant. Runtime delivery
+// must independently admit the Architect packet/session before answering.
+type PendingRuling struct {
+	Request    RecordReference `json:"request"`
+	QuestionID string          `json:"question_id"`
+}
+
+type PendingRulings struct {
+	Schema   string          `json:"schema"`
+	Commit   string          `json:"commit"`
+	Current  string          `json:"current"`
+	Requests []PendingRuling `json:"requests"`
+}
+
+// QueryPendingRulings reconstructs a lane's deliverable obligations from a
+// complete verified snapshot. Callers must authorize and audit disclosure.
+// At most 128 locators are retained; documents are loaded one at a time. It
+// neither grants authority nor records delivery or calls a provider.
+func (s *GitStore) QueryPendingRulings(ctx context.Context, scope Scope) (PendingRulings, error) {
+	if scope.Validate() != nil || scope.Organization != s.organization || scope.RecordRepository != s.repository {
+		return PendingRulings{}, ErrScope
+	}
+	scope.Issues = append([]int(nil), scope.Issues...)
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return PendingRulings{}, err
+	}
+	defer unlock()
+	head, err := s.head(ctx)
+	if err != nil {
+		return PendingRulings{}, err
+	}
+	if err = privateDirectory(s.control); err != nil {
+		return PendingRulings{}, err
+	}
+	result := PendingRulings{Schema: "zeo.work-ledger-pending-rulings/v1", Commit: head, Requests: []PendingRuling{}}
+	_, _, err = s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+		var path string
+		err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq DESC LIMIT 1`).Scan(&path)
+		if errors.Is(err, sql.ErrNoRows) {
+			return nil, nil, nil
+		}
+		if err != nil {
+			return nil, nil, ErrStore
+		}
+		read := func(path string) (Record, map[string]any, error) {
+			raw, err := s.object(ctx, head, path)
+			if err != nil {
+				return Record{}, nil, err
+			}
+			record, err := ReadSOWRecord(s.root, scope, path, raw)
+			if err != nil {
+				return Record{}, nil, err
+			}
+			fields, _, err := corpus.ParseFrontmatter(record.Document)
+			return record, fields, err
+		}
+		current, fields, err := read(path)
+		if err != nil {
+			return nil, nil, err
+		}
+		result.Current = current.Digest
+		switch corpus.String(fields["status"]) {
+		case "SHIPPED", "CLOSEOUT", "SUPERSEDED", "VOIDED", "STALE":
+			return nil, nil, nil
+		}
+		rows, ok := fields["open_questions"].([]any)
+		if fields["open_questions"] != nil && !ok || len(rows) > 128 {
+			return nil, nil, ErrRecord
+		}
+		targets := map[string]map[string]any{}
+		order := []string{}
+		seen := map[string]bool{}
+		for _, value := range rows {
+			row, ok := value.(map[string]any)
+			if !ok {
+				return nil, nil, ErrRecord
+			}
+			id := corpus.String(row["id"])
+			if !questionID.MatchString(id) || seen[id] {
+				return nil, nil, ErrRecord
+			}
+			seen[id] = true
+			if corpus.String(row["status"]) == "OPEN" && corpus.String(row["requested_from"]) == "architect" {
+				targets[id] = row
+				order = append(order, id)
+			}
+		}
+		if len(targets) == 0 {
+			return nil, nil, nil
+		}
+		history, err := db.QueryContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq`)
+		if err != nil {
+			return nil, nil, ErrStore
+		}
+		defer history.Close()
+		origins := map[string]string{}
+		originSequence := map[string]uint64{}
+		for history.Next() {
+			var path string
+			if history.Scan(&path) != nil {
+				return nil, nil, ErrStore
+			}
+			record, fields, err := read(path)
+			if err != nil {
+				return nil, nil, err
+			}
+			questions, _ := fields["open_questions"].([]any)
+			for _, value := range questions {
+				row, ok := value.(map[string]any)
+				if !ok {
+					return nil, nil, ErrRecord
+				}
+				id := corpus.String(row["id"])
+				target, wanted := targets[id]
+				if !wanted || origins[id] != "" {
+					continue
+				}
+				// The earliest occurrence must itself introduce the exact question in a
+				// ruling request. Later requests copying that row are not new deliveries.
+				if record.Envelope.Kind != "ruling-request" || !reflect.DeepEqual(row, target) {
+					return nil, nil, ErrOperationConflict
+				}
+				origins[id] = record.Digest
+				originSequence[id] = record.Envelope.Sequence
+			}
+		}
+		if err := history.Err(); err != nil {
+			return nil, nil, err
+		}
+		sort.Slice(order, func(i, j int) bool {
+			if originSequence[order[i]] == originSequence[order[j]] {
+				return order[i] < order[j]
+			}
+			return originSequence[order[i]] < originSequence[order[j]]
+		})
+		for _, id := range order {
+			if origins[id] == "" {
+				return nil, nil, ErrRecord
+			}
+			copied := scope
+			copied.Issues = append([]int(nil), scope.Issues...)
+			result.Requests = append(result.Requests, PendingRuling{Request: RecordReference{Scope: copied, Digest: origins[id]}, QuestionID: id})
+		}
+		return nil, nil, nil
+	})
+	if err != nil {
+		return PendingRulings{}, err
+	}
+	raw, err := json.Marshal(result)
+	if err != nil || len(raw) > 512<<10 {
+		return PendingRulings{}, ErrRecord
+	}
+	return result, nil
+}
diff --git a/internal/workledger/ruling_pending_test.go b/internal/workledger/ruling_pending_test.go
new file mode 100644
index 00000000..d3721af4
--- /dev/null
+++ b/internal/workledger/ruling_pending_test.go
@@ -0,0 +1,168 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func TestRulingPendingProjectionKeepsOriginalRequestsAndDropsResolved(t *testing.T) {
+	s, intent := rulingIntentFixture(t)
+	ctx := context.Background()
+	var payload rulingPayload
+	if err := json.Unmarshal(intent.Operation.Payload, &payload); err != nil {
+		t.Fatal(err)
+	}
+	initial, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil || len(initial.Requests) != 1 || initial.Requests[0].Request.Digest != payload.Admission.Request.Digest {
+		t.Fatal("missing original request", initial, err)
+	}
+	second, err := s.AppendCommand(ctx, intent.Scope, "master", "session", "second-question", "ask", commandJSON(t, AskCommand{ID: "timing", Question: "When is the handover?", Reason: "Need coordination."}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	handover, err := s.AppendCommand(ctx, intent.Scope, "master", "session", "handover", "close", commandJSON(t, StateCommand{Status: "HANDOVER", Reason: "Questions remain open.", Evidence: []string{second.RecordDigest}}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	before := storeGit(t, s.root, "rev-parse", "HEAD")
+	pending, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil || len(pending.Requests) != 2 || pending.Commit != before || pending.Current != handover.RecordDigest || !reflect.DeepEqual(pending.Requests[0], initial.Requests[0]) || pending.Requests[1].Request.Digest != second.RecordDigest {
+		t.Fatal("copied question was reissued", pending, err)
+	}
+	again, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil || !reflect.DeepEqual(pending, again) || storeGit(t, s.root, "status", "--porcelain") != "" || storeGit(t, s.root, "rev-parse", "HEAD") != before {
+		t.Fatal("projection changed snapshot", err)
+	}
+	if _, err := s.AppendGuardedRuling(ctx, payload.Admission, payload.Session, intent.Operation.ID, payload.Command, func() error { return nil }); err != nil {
+		t.Fatal(err)
+	}
+	remaining, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil || len(remaining.Requests) != 1 || !reflect.DeepEqual(remaining.Requests[0], pending.Requests[1]) {
+		t.Fatal("resolved question still pending", remaining, err)
+	}
+	clone := filepath.Join(t.TempDir(), "clone")
+	storeGit(t, s.root, "clone", "--no-local", s.root, clone)
+	clone, err = filepath.EvalSymlinks(clone)
+	if err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	offline, err := NewGitStore(ctx, GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: s.organization, RecordRepository: s.repository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	replay, err := offline.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil || !reflect.DeepEqual(remaining, replay) {
+		t.Fatal("offline request projection changed", err)
+	}
+	// Corruption anywhere in committed history refuses all candidates, including
+	// the still-open question whose own source has not changed.
+	page, err := offline.QueryChain(ctx, intent.Scope, ChainQuery{Limit: 1})
+	if err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(clone, page.Records[0].RelativePath)
+	if err := os.WriteFile(path, []byte("corrupt charter\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, clone, "add", ".")
+	storeGit(t, clone, "commit", "-m", "import corrupt history")
+	refused, err := offline.QueryPendingRulings(ctx, intent.Scope)
+	if err == nil || !reflect.DeepEqual(refused, PendingRulings{}) {
+		t.Fatal("partial pending disclosure from corrupt history", refused, err)
+	}
+}
+
+func TestRulingPendingProjectionRefusesChangedQuestion(t *testing.T) {
+	s, intent := rulingIntentFixture(t)
+	ctx := context.Background()
+	_, err := s.AppendSOW(ctx, intent.Scope, "master", transition("changed-question"), func(current *Record) ([]byte, error) {
+		fields, body, err := corpus.ParseFrontmatter(current.Document)
+		if err != nil {
+			return nil, err
+		}
+		delete(fields, envelopeField)
+		questions := fields["open_questions"].([]any)
+		questions[0].(map[string]any)["reason"] = "Changed reason after the original request."
+		return corpus.RenderFrontmatter(fields, body)
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	result, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if !errors.Is(err, ErrOperationConflict) || !reflect.DeepEqual(result, PendingRulings{}) {
+		t.Fatal("changed question routed under original request", result, err)
+	}
+	foreign := intent.Scope
+	foreign.Organization = "other"
+	if _, err := s.QueryPendingRulings(ctx, foreign); !errors.Is(err, ErrScope) {
+		t.Fatal("foreign scope admitted", err)
+	}
+}
+
+func TestRulingPendingProjectionEmptyAndTerminal(t *testing.T) {
+	ctx := context.Background()
+	s, scope, source := storeFixture(t)
+	empty, err := s.QueryPendingRulings(ctx, scope)
+	if err != nil || len(empty.Requests) != 0 || empty.Current != "" {
+		t.Fatal("empty lane has obligations", empty, err)
+	}
+	openFixture(t, s, scope, source)
+	empty, err = s.QueryPendingRulings(ctx, scope)
+	if err != nil || len(empty.Requests) != 0 || empty.Current == "" {
+		t.Fatal("charter has routing obligations", empty, err)
+	}
+	_, err = s.AppendCommand(ctx, scope, "master", "session", "ask-terminal", "ask", commandJSON(t, AskCommand{ID: "terminal", Question: "Who proceeds?", Reason: "Awaiting decision."}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	_, err = s.AppendSOW(ctx, scope, "master", transition("void-lane"), func(current *Record) ([]byte, error) {
+		fields, body, err := corpus.ParseFrontmatter(current.Document)
+		if err != nil {
+			return nil, err
+		}
+		delete(fields, envelopeField)
+		fields["status"] = "VOIDED"
+		return corpus.RenderFrontmatter(fields, body)
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	result, err := s.QueryPendingRulings(ctx, scope)
+	if err != nil || len(result.Requests) != 0 || result.Current == "" {
+		t.Fatal("terminal lane routed retained questions", result, err)
+	}
+}
+
+func TestRulingPendingProjectionOrdersByRequestHistory(t *testing.T) {
+	s, intent := rulingIntentFixture(t)
+	ctx := context.Background()
+	_, err := s.AppendCommand(ctx, intent.Scope, "master", "session", "later-request", "ask", commandJSON(t, AskCommand{ID: "earlier-alphabetically", Question: "What follows?", Reason: "Second request."}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	_, err = s.AppendSOW(ctx, intent.Scope, "master", transition("reorder-rows"), func(current *Record) ([]byte, error) {
+		fields, body, err := corpus.ParseFrontmatter(current.Document)
+		if err != nil {
+			return nil, err
+		}
+		delete(fields, envelopeField)
+		rows := fields["open_questions"].([]any)
+		rows[0], rows[1] = rows[1], rows[0]
+		return corpus.RenderFrontmatter(fields, body)
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	pending, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil || len(pending.Requests) != 2 || pending.Requests[0].QuestionID != "capacity" || pending.Requests[1].QuestionID != "earlier-alphabetically" {
+		t.Fatal("question row order replaced request chronology", pending, err)
+	}
+}
diff --git a/internal/workledger/ruling_process_test.go b/internal/workledger/ruling_process_test.go
index 862779a7..c5782324 100644
--- a/internal/workledger/ruling_process_test.go
+++ b/internal/workledger/ruling_process_test.go
@@ -8,6 +8,7 @@ import (
 	"os/exec"
 	"path/filepath"
 	"reflect"
+	"strings"
 	"testing"
 	"time"
 )
@@ -56,3 +57,80 @@ func TestRulingProcessDeathRetainsOneAtomicAnswer(t *testing.T) {
 		})
 	}
 }
+
+// Distinct processes share only the checkout: no in-memory mutex can serialize
+// these answers or manufacture stable replay receipts.
+func TestRulingConcurrentProcessesCommitOneAnswer(t *testing.T) {
+	for _, duplicate := range []bool{true, false} {
+		name := "competing-operations"
+		if duplicate {
+			name = "duplicate-operation"
+		}
+		t.Run(name, func(t *testing.T) {
+			s, intent := rulingIntentFixture(t)
+			var payload rulingPayload
+			if err := json.Unmarshal(intent.Operation.Payload, &payload); err != nil {
+				t.Fatal(err)
+			}
+			ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+			defer cancel()
+			type outcome struct {
+				id  string
+				raw []byte
+				err error
+			}
+			done := make(chan outcome, 2)
+			for i := 0; i < 2; i++ {
+				id := intent.Operation.ID
+				if !duplicate && i == 1 {
+					id += "-competitor"
+				}
+				child := storeChild(ctx, s, id, "architect", "")
+				child.Env = append(child.Env, "ZEO_WORK_LEDGER_TEST_RULING="+string(intent.Operation.Payload))
+				go func(id string, child *exec.Cmd) {
+					raw, err := child.CombinedOutput()
+					done <- outcome{id, raw, err}
+				}(id, child)
+			}
+			var winner *BatchAppendReceipt
+			failures := 0
+			for i := 0; i < 2; i++ {
+				out := <-done
+				if out.err != nil {
+					var exited *exec.ExitError
+					if duplicate || !errors.As(out.err, &exited) || exited.ExitCode() != 1 || !strings.Contains(string(out.raw), ErrOperationConflict.Error()) {
+						t.Fatalf("unexpected child failure: %v %s", out.err, out.raw)
+					}
+					// Recheck the refused operation in the parent, so a child
+					// refusal remains stable after the winning commit.
+					if _, err := s.AppendGuardedRuling(ctx, payload.Admission, payload.Session, out.id, payload.Command, func() error { return nil }); !errors.Is(err, ErrOperationConflict) {
+						t.Fatal("losing answer did not retain exact refusal", err)
+					}
+					failures++
+					continue
+				}
+				var receipt BatchAppendReceipt
+				if err := json.Unmarshal(out.raw, &receipt); err != nil || len(receipt.Records) != 2 || receipt.OperationID != out.id {
+					t.Fatalf("invalid child receipt: %v %s", err, out.raw)
+				}
+				if winner != nil && !reflect.DeepEqual(*winner, receipt) {
+					t.Fatal("duplicate answer returned different receipts")
+				}
+				winner = &receipt
+			}
+			if winner == nil || (duplicate && failures != 0) || (!duplicate && failures != 1) {
+				t.Fatal("wrong number of admitted answers", failures)
+			}
+			if storeGit(t, s.root, "rev-list", "--count", intent.OldHead+"..HEAD") != "1" || storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("concurrent answers did not produce one clean commit")
+			}
+			page, err := s.QueryChain(ctx, intent.Scope, ChainQuery{Limit: 4})
+			if err != nil || len(page.Records) != 4 || page.Records[2].Digest != winner.Records[0].Digest || page.Records[3].Digest != winner.Records[1].Digest {
+				t.Fatal("concurrent receipt does not match complete history", err)
+			}
+			if _, err := os.Stat(filepath.Join(s.control, "active.json")); !os.IsNotExist(err) {
+				t.Fatal("concurrent completion left active intent", err)
+			}
+		})
+	}
+}

````
