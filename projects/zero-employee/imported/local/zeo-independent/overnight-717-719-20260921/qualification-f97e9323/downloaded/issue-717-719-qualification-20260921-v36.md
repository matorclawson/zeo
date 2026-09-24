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

The request route now durably retains its canonical source packet, session and exact command identity before appending an ask. An append failure leaves evidence, not permission to deliver; exact replay preserves the admission timestamp. Completed local request provenance checks the original committed record against its private intent, receipt and introducing commit. A verified historical authorization survives closure of its source session. A fresh Git clone can reconstruct pending requests but cannot manufacture this private authorization witness.

The prepared Architect admission primitive retains an immutable delivery intent before its packet, epoch-1 ownership claim and session. Exact replay preserves their identity and timestamp. A released or handed-over owner, changed binding, malformed/unsafe record or changed source guard refuses admission. This primitive does not invoke a provider; automatic request inventory, dispatch and restart integration remain unfinished.
Validation: exact head f97e9323a68579c8c4ede58669d82591f48aeeea, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue. Focused transaction/ruling tests, all contracts, organization ruling admission and source-authorization tests, five provider-stall repetitions, both managed request and Architect answer socket tests, 13 targeted race packages, six Darwin arm64 compilation checks and full make verify passed. Run: 2026-09-21 21:40:27–21:54:26 UTC. Signed request ce6360f06638b4fc2ba378af58e5da8621c372d2dd1094b6727fed908dbf004e; plan digest 12f6a5a2cc73f47a70a521b220ffee8acaacb09b5ac6c0a5b67802c4be543014.

Qualified receipt verification and source/log hash and byte-count checks passed. Source SHA-256 e7b209638eee029635f18902d49bd48456c75cb1388a50ce2dfbd460294c2e73; log SHA-256 1823c47320eb5f832f31d86c99e15531020a80021d34cbbb48020570a4fc43c8, 25,217 bytes. Post-run NTP synchronized, guest agent lacked CAP_SYS_TIME and no containers remained. Qualified publisher returned PUBLISHED with receipt digest sha256:2aa30f9721f742b64575a8e146c87b67a20bb9d21363deea2b8fc82fe6c26e21. Independent remote ref matched the exact head.
Remaining: automatic Architect delivery, including bounded admitted source-journal/request inventory, destination admission integration, dispatch-time authorization, provider outcome reconciliation and restart sweep; broader adversarial journal qualification; organization-wide request inventory and further lane/blocked/project projections; outbound/inbound mirrors; learnings and distillation; reusable indexes; and the broader #717/#719 review orchestration and operational acceptance requirements. Cross-binding administrative recovery and transfer of private authorization after clone/restore remain unfinished. A ruling, finding or ledger status grants no execution, approval or merge authority. No live store/charter, controller/worker activation, credential/live owner operation or act9 is included. Linux tests and Darwin compilation do not establish native macOS/window behavior, hostile same-UID containment or power-loss recovery. Both issues remain incomplete.


## implementation-notes.md

````text
Prepared request provenance and durable ruling admission, through f97e9323.

Source authorization:
internal/organization/ruling_request_authorization.go:24 retains exact canonical source packet/session/operation before the ask append callback; source binding and ownership are rechecked around the durable write.
internal/service/work_ledger.go:120 routes ask through this guard. Other commands retain their existing route.
internal/workledger/ruling_request_identity.go:37 shares the append serializer, preserving command identity.
internal/workledger/ruling_origin.go:31 verifies complete pending history, stable head, no active intent, exact private completed intent/receipt and introducing commit. It returns evidence, not authority.
internal/organization/ruling_request_authorization.go:70 matches an independently verified origin to historical source authorization without requiring the source session to remain active.

Destination admission:
internal/organization/ruling_delivery.go:69 requires a trusted source-verification callback under canonical destination binding and ownership locks. Stable request identity determines the exact intent, packet, claim and session.
internal/organization/ruling_delivery.go:196 uses a synced temporary file, non-overwriting hard link, strict private readback and directory sync. Exact replay restores the durability boundary. Released ownership is not reacquired.
Tests cover interrupted stable boundaries, exact replay, changed authority, private-record refusals, concurrent retry and release. Admission interruption tests use injected panics and goroutines, not real power loss or new process-death qualification.

Source socket fixture:
internal/service/work_ledger_socket_test.go:264 exercises a managed ask and reads its real local provenance plus matching retained source packet/session. It then closes source ownership and requires the historical authorization to remain unchanged. Existing replay, scope, audit and clone checks remain.
The separate managed Architect answer fixture still uses a trusted seeded target. No full automatic source-request-to-provider-to-answer claim is made.

````


## qualification-notes.md

````text
The initial 189e7d74 gate failed because its new organization admission fixture used a non-private/non-canonical temporary root. Only that fixture was corrected; production private-storage checks were retained. Its signed failure and log are retained in this packet.

The corrected admission/provenance-only f9dac155 gate passed. Its receipt is historical evidence for that exact head, not qualification of the newer source authorization in f97e9323.

The f97e9323 gate retains focused transaction/ruling tests, all contracts, organization ruling tests, provider-stall repetitions, both managed request and Architect answer socket tests, 13 targeted race packages, six Darwin arm64 compilation checks, full make verify and a clean checkout assertion. Receipt state, source hash, log hash/size and post-run clock/capacity must be independently read before publication.

````


## dispatch-boundary-audit.md

````text
Dispatch integration audit at f97e9323, 2026-09-21. Findings below are source observations, not provider execution evidence.

1. internal/lifecycle/operator_observation.go:229 IssueArchitectMessage derives a stable command ID and reads an existing exact message without ticking or reinjecting. New admission resolves the organization Architect and refuses unresolved previous commands. It does not admit or verify a ruling packet/session. Supplying a ruling ID as AuthorityRef alone cannot establish request authority.

2. internal/lifecycle/controller.go:265 issueLocked verifies endpoint, production admission, capsule, mode, command and existing evidence-delivery authorization before recording a command. internal/lifecycle/controller.go:369 tickCommand revalidates evidence authorization and binding before dispatch. A ruling-specific authority verifier must cover both boundaries and retained replay, not merely the initial source handler.

3. internal/lifecycle/evidence_delivery.go:99 QueueEvidenceDeliveries is an existing durable coordinator hook for a distinct evidence outbox. It is not a ruling inventory. New ruling work must preserve obligations independently of source-provider lifetime and avoid blocking unrelated seats.

4. internal/service/work_ledger_config.go:33 installs up to 32 private pinned organization Git stores; it does not configure historical source binding roots, lane inventory or the destination journal. internal/lifecycle/store.go:105 Endpoints loads the current endpoint inventory without a hard row limit. A bounded ruling sweep cannot claim bounded work merely by calling this method and truncating its result afterward.

5. internal/workledger/ruling_origin.go:31 plus internal/organization/ruling_request_authorization.go:70 can establish exact completed locally authorized requests when the runtime independently selects the correct configured source journal. A caller-supplied root or origin struct is not that selection. Source-session closure must not erase a previously admitted pending obligation. Clone/restore lacking private evidence must remain explicitly held until a separate recovery policy exists.

6. internal/organization/ruling_delivery.go:69 is destination admission only. It takes binding then ownership locks and calls the source guard while held. The eventual integration must preserve lock ordering and avoid invoking a provider while those locks or the checkout lock are held. Releasing them before provider invocation requires a separately retained dispatch admission and effect-boundary revalidation; a one-time callback is insufficient.

Next end-to-end acceptance remains: real managed source ask; exact retained source admission and committed origin; deterministic destination packet/session; one durable lifecycle command; independent provider readback; actual Architect rule; unchanged original request/answer linkage. Lost reply, restart, endpoint replacement, released destination ownership and unresolved prior dispatch must produce retained evidence without a second injection or silently reacquired ownership.

No source mutation or runtime activation was performed for this audit.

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


## operational-readback.md

````text
Read-only observation, 2026-09-21 21:45 UTC:
PR 138: open, draft, mergeable; published head 890a4a24c692c185829abf2493bcc669b040e9f4; base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.
PR 132: open, not draft, mergeable; head 6a67eaf626d49fbf7da49e7049f402a7a0143931; same base.
Production controller retained hold:
{"reason":"ci.github_source_observation_changed","state":"BLOCKED"}
Path: /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/held/org-runtime-production-20260920-v1.json
No controller retry, hold clearing, activation or owner action occurred.

Source f97e9323 retains the already committed retirement of automatic GitHub Actions: .github/workflows/ci.yml:4, operator-native.yml:4 and runtime-native.yml:4 use workflow_dispatch only. Prior commit 53ddff2e made that change. No Actions run was requested for this qualification.

Isolated zeoci qualification, receipt-bound source publication, Woodpecker PR status and production App attestation are distinct results. Only actual independently read current-head evidence supports each claim.

````


## host-capacity.txt

````text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 448621528  10552184    98%    /System/Volumes/Data

````


## preflight.txt

````text
Mon Sep 21 21:40:14 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889532   1315332      94% /
/dev/vdb1         40971488 15176980  23681076      40% /var/lib/docker

````


## post-clock.txt

````text
Mon Sep 21 21:55:03 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17970712   1234152      94% /
/dev/vdb1         40971488 15176992  23681064      40% /var/lib/docker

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
  "id": "ci-review-f97e9323-v1",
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
{"schema":"zeo.ci-request/v1","id":"ce6360f06638b4fc2ba378af58e5da8621c372d2dd1094b6727fed908dbf004e","plan_id":"ci-review-f97e9323-v1","plan_digest":"12f6a5a2cc73f47a70a521b220ffee8acaacb09b5ac6c0a5b67802c4be543014","repository":"rodriveracom/zero-employee","head_sha":"f97e9323a68579c8c4ede58669d82591f48aeeea","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"e7b209638eee029635f18902d49bd48456c75cb1388a50ce2dfbd460294c2e73","generation":"rulingrequestauth1","created_at":"2026-09-21T21:40:15.186336Z"}

````


## receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"ce6360f06638b4fc2ba378af58e5da8621c372d2dd1094b6727fed908dbf004e","plan_id":"ci-review-f97e9323-v1","plan_digest":"12f6a5a2cc73f47a70a521b220ffee8acaacb09b5ac6c0a5b67802c4be543014","repository":"rodriveracom/zero-employee","head_sha":"f97e9323a68579c8c4ede58669d82591f48aeeea","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"e7b209638eee029635f18902d49bd48456c75cb1388a50ce2dfbd460294c2e73","generation":"rulingrequestauth1","created_at":"2026-09-21T21:40:15.186336Z"},"plan_digest":"12f6a5a2cc73f47a70a521b220ffee8acaacb09b5ac6c0a5b67802c4be543014","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T21:40:27.680675Z","completed_at":"2026-09-21T21:54:26.838886Z","log_digest":"1823c47320eb5f832f31d86c99e15531020a80021d34cbbb48020570a4fc43c8","log_bytes":25217,"signature":"hw01Sdt6mRWdko3h4pcrCqSARkL17Qd6/tzodfMbnWJsYGeOL6fKWHK1vChW6t7I0XqCqxQuMWYV1T1l5fVCDQ=="}

````


## publication.json

````text
{"receipt_digest":"sha256:2aa30f9721f742b64575a8e146c87b67a20bb9d21363deea2b8fc82fe6c26e21","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"ce6360f06638b4fc2ba378af58e5da8621c372d2dd1094b6727fed908dbf004e","sha":"f97e9323a68579c8c4ede58669d82591f48aeeea","state":"PUBLISHED"}

````


## published-ref.json

````text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"f97e9323a68579c8c4ede58669d82591f48aeeea","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/f97e9323a68579c8c4ede58669d82591f48aeeea"}}
````


## github-status.json

````text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/f97e9323a68579c8c4ede58669d82591f48aeeea","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54621675365,"node_id":"SC_kwDOTyiKvc8AAAAMt7SfZQ","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/74/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-21T21:55:38Z","updated_at":"2026-09-21T21:55:38Z"}],"sha":"f97e9323a68579c8c4ede58669d82591f48aeeea","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/f97e9323a68579c8c4ede58669d82591f48aeeea","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/f97e9323a68579c8c4ede58669d82591f48aeeea/status"}
````


## github-check-runs.json

````text
{"total_count":0,"check_runs":[]}
````


## failed-admission-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"20b05fcc50777d77455eb206a6cfd9840a79262ba64d57ecdff5307798519d39","plan_id":"ci-review-189e7d74-v1","plan_digest":"3f6a863e01b6a8dd934e9cfd3195e926a979d2f20c3f6c4ef34de6b72f79e0e4","repository":"rodriveracom/zero-employee","head_sha":"189e7d743eb37308efea65871a18ee8a25c4b10a","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"1cf453299c18cc51b4eca122a3284d7d40d423f60d30b83fe5c0bc8c09732d6a","generation":"rulingadmission1","created_at":"2026-09-21T21:18:21.501122Z"},"plan_digest":"3f6a863e01b6a8dd934e9cfd3195e926a979d2f20c3f6c4ef34de6b72f79e0e4","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T21:18:29.276613Z","completed_at":"2026-09-21T21:20:24.445376Z","log_digest":"526e0b85f049fef5769d9afec0ab54d262bbaea51f53ba9ef1f0c111fe4d362f","log_bytes":7406,"signature":"1XSTDJ7vTRVqLXnRFyQ7u6oZJdHkoN3Sd7ouI8cx67LAUFRFFXLvhVU/0KqnKFaivS+7B7bIJBmQm1LMVj6MAA=="}

````


## prior-admission-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"c181dac1a1557c3ba6ef03d44c81d9dedd98fb7957eba3ed0941d545e5fc2f0a","plan_id":"ci-review-f9dac155-v1","plan_digest":"c064501dc4f60236afdd98af6382e3ae152c82604f21daf4dbe0f89638954a85","repository":"rodriveracom/zero-employee","head_sha":"f9dac1557ef2e12a8fc71bd7255c8e1471fdf2cd","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8a24cd2af628f26980e5e46dcfb55d6de9fd4ac58ff1597be1ce9de3ffd8b830","generation":"rulingadmission2","created_at":"2026-09-21T21:25:39.214431Z"},"plan_digest":"c064501dc4f60236afdd98af6382e3ae152c82604f21daf4dbe0f89638954a85","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T21:25:47.450935Z","completed_at":"2026-09-21T21:37:00.904118Z","log_digest":"050c4e91e56f8c298bc1137b1f930f337cc5dfbd6307eaddcc5ea0ee225f14ea","log_bytes":25210,"signature":"+qgG7C310dM7ddJmQp302r6jkzLgTCTbUvjHRNtAKvzV+ry9n2eP6Wmz536wLNan2rTfoPYAK7yVWhwHTedKBQ=="}

````


## archive.sha256

````text
b6df828d159f8a976c33a83e2ded2c16b348011628307173cd44db302a67f9cd  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-ce6360f0/guest.tar.gz

````


## retirement.json

````text
{"request_id":"ce6360f06638b4fc2ba378af58e5da8621c372d2dd1094b6727fed908dbf004e","receipt_digest":"2aa30f9721f742b64575a8e146c87b67a20bb9d21363deea2b8fc82fe6c26e21","retired_at":"2026-09-21T21:56:31.67933Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````


## source-delta.diff

````text
diff --git a/docs/work-ledger-runtime.md b/docs/work-ledger-runtime.md
index 963cc525..47774bb5 100644
--- a/docs/work-ledger-runtime.md
+++ b/docs/work-ledger-runtime.md
@@ -201,3 +201,39 @@ of altered commands, sessions, incomplete history and unrelated closure changes.
 The managed Architect socket fixture requires answer/replay, exact-target refusal,
 project-seat refusal, unrelated-parent refusal and offline answer/closure readback.
 These are isolated fixtures, not live provider delivery or native qualification.
+
+## Prepared delivery admission
+
+The trusted organization primitive `AdmitRulingDelivery` prepares an Architect
+packet/session for one exact pending request. Its runtime caller must independently
+verify the original admitted request and current unchanged OPEN question through
+a required guard; a pending-query locator alone is not admission authority.
+Canonical organization binding and ownership locks remain held during journal
+admission, and the guard is rechecked around retained effects.
+
+An immutable request-derived identity retains the original binding, packet,
+session and timestamp before packet/claim/session publication. Complete records
+are installed without overwriting retained bytes, read back through private
+no-follow descriptors, and synced with their directories. An exact retry recovers
+the same identity. A released, handed-over, changed or foreign ownership head is
+refused instead of acquiring a new epoch. Changed bindings and malformed retained
+intents require separate recovery; this primitive cannot silently migrate them.
+
+This is not yet called by a dispatch sweep and does not submit provider work.
+Interruption and contention fixtures exercise admission recovery and release
+fencing; they do not establish native power-loss recovery or automatic delivery.
+
+For `ledger.ask`, the service now retains source authorization under the canonical
+source binding and ownership locks before calling the append writer. It pins the
+exact command digest, question ID, packet and session with a stable timestamp.
+An interrupted append can leave an authorization without a committed request;
+that record alone never permits delivery. Unknown or unsafe retained authorization
+refuses the append callback. Replay preserves the original admission bytes.
+
+`ReadRulingRequestOrigin` separately verifies a completed local append against its
+private intent and receipt, exact committed request, introducing commit and parent.
+It refuses active/unfinished writes or changed witnesses. A fresh clone remains
+readable but cannot manufacture the private runtime witness. Matching that origin
+to retained source authorization does not require the source session to remain
+open; delivery still requires an unchanged OPEN question and current Architect
+admission. Provider dispatch and a bounded restart sweep are not yet connected.
diff --git a/internal/organization/ruling_delivery.go b/internal/organization/ruling_delivery.go
new file mode 100644
index 00000000..f6f6f258
--- /dev/null
+++ b/internal/organization/ruling_delivery.go
@@ -0,0 +1,244 @@
+package organization
+
+import (
+	"bytes"
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"reflect"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+	"golang.org/x/sys/unix"
+)
+
+var ErrRulingDelivery = errors.New("organization.ruling_delivery_refused")
+
+// RulingDelivery retains admission identity, not evidence of provider delivery.
+// A binding replacement or released owner needs a separate recovery decision.
+type RulingDelivery struct {
+	SchemaVersion int                      `json:"schema_version"`
+	ID            string                   `json:"id"`
+	Target        workledger.PendingRuling `json:"target"`
+	Binding       BindingEvent             `json:"binding"`
+	Packet        WorkPacket               `json:"packet"`
+	Session       DeliverySession          `json:"session"`
+}
+
+func rulingDeliveryID(target workledger.PendingRuling) (string, error) {
+	grant := workledger.RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: target.Request, QuestionID: target.QuestionID}
+	if grant.Validate() != nil {
+		return "", ErrRulingDelivery
+	}
+	raw, err := canonical(target)
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(append([]byte("zeo.ruling-delivery/v1\x00"), raw...))
+	return "ruling-" + hex.EncodeToString(sum[:]), nil
+}
+
+func prepareRulingDelivery(project Project, binding BindingEvent, target workledger.PendingRuling, at string) (RulingDelivery, error) {
+	id, err := rulingDeliveryID(target)
+	if err != nil || ValidateProject(project) != nil || project.SchemaVersion != 2 || project.ProjectID != OrganizationScope || target.Request.Scope.Organization != project.OrganizationID || binding.OrganizationID != project.OrganizationID || binding.ProjectID != project.ProjectID || binding.Seat != "architect" || binding.EventID == "" || binding.ProviderSessionID == "" {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	if _, err := parseRecordedTime(at); err != nil {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	target.Request.Scope.Issues = append([]int(nil), target.Request.Scope.Issues...)
+	grant := workledger.RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: target.Request, QuestionID: target.QuestionID}
+	grant.Request.Scope.Issues = append([]int(nil), target.Request.Scope.Issues...)
+	packet := WorkPacket{SchemaVersion: 1, PacketID: id + "-packet", Organization: project.OrganizationID, ProjectID: OrganizationScope, OwnerSeat: "architect", MandateRefs: []string{"runtime:work-ledger-ruling-request/v1", target.Request.Digest}, Scope: []string{"answer-exact-request:" + target.QuestionID}, NonGoals: []string{"execution", "approval", "merge"}, AcceptanceRefs: []string{"resolve-exact-question:" + target.QuestionID}, Baselines: []string{target.Request.Digest}, OwnershipKey: id, AuthorizationID: id, WorkLedgerRulingAdmission: &grant}
+	if packet.Validate(project) != nil {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	session := DeliverySession{SchemaVersion: 1, SessionID: id + "-session", PacketID: packet.PacketID, Seat: "architect", BindingEventID: binding.EventID, ProviderSessionID: binding.ProviderSessionID, OpenedAt: at}
+	return RulingDelivery{SchemaVersion: 1, ID: id, Target: target, Binding: binding, Packet: packet, Session: session}, nil
+}
+
+// AdmitRulingDelivery is a trusted runtime primitive, never a caller-facing grant
+// API. verifyRequest must independently verify the originating admitted request
+// and its current unchanged OPEN question. It runs with binding then ownership
+// locks held and must not acquire either again or invoke a provider. This method
+// persists intent before packet/claim/session and never reclaims released work.
+func (s Store) AdmitRulingDelivery(project Project, binding BindingEvent, target workledger.PendingRuling, verifyRequest func() error) (RulingDelivery, error) {
+	return s.admitRulingDelivery(project, binding, target, verifyRequest, nil)
+}
+
+func (s Store) admitRulingDelivery(project Project, binding BindingEvent, target workledger.PendingRuling, verifyRequest func() error, after func(string)) (RulingDelivery, error) {
+	if verifyRequest == nil {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	proposed, err := prepareRulingDelivery(project, binding, target, time.Now().UTC().Format(time.RFC3339Nano))
+	if err != nil {
+		return RulingDelivery{}, err
+	}
+	permission, err := s.ValidateEffect(project, "architect", binding.CapsuleID, binding.GitHubSubjectID, "")
+	if err != nil {
+		return RulingDelivery{}, err
+	}
+	if permission.Decision != "AUTHORIZED" || permission.EventID != binding.EventID {
+		return RulingDelivery{}, ErrRulingDelivery
+	}
+	boundary := func(stage string) {
+		if after != nil {
+			after(stage)
+		}
+	}
+	var result RulingDelivery
+	err = s.WithCurrentBinding(project, binding, func() error {
+		return s.withOwnershipLock(func() error {
+			guard := func() error {
+				if err := reviewWriterBindingCurrent(binding); err != nil {
+					return err
+				}
+				return verifyRequest()
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			var retained RulingDelivery
+			err := s.readAnalysisWork("ruling-deliveries", proposed.ID, &retained)
+			if err == nil {
+				expected, err := prepareRulingDelivery(project, binding, target, retained.Session.OpenedAt)
+				if err != nil || !reflect.DeepEqual(expected, retained) {
+					return ErrRulingDelivery
+				}
+				proposed = retained
+			} else if !errors.Is(err, os.ErrNotExist) {
+				return err
+			}
+			// Even a retry must prove durability: the previous process may have lost
+			// its reply after the file appeared but before syncing the directory.
+			if err := s.persistRulingWork("ruling-deliveries", proposed.ID, proposed); err != nil {
+				return err
+			}
+			boundary("intent")
+			if err := guard(); err != nil {
+				return err
+			}
+			if err := s.persistRulingWork("packets", proposed.Packet.PacketID, proposed.Packet); err != nil {
+				return err
+			}
+			boundary("packet")
+			claim := OwnershipClaim{SchemaVersion: 1, OwnershipKey: proposed.Packet.OwnershipKey, Epoch: 1, SessionID: proposed.Session.SessionID, PacketID: proposed.Packet.PacketID, Seat: "architect", State: OwnershipHeld, RecordedAt: proposed.Session.OpenedAt}
+			claim.ClaimID = ownershipClaimID(claim.OwnershipKey, 1, claim.SessionID, OwnershipHeld)
+			head, present, err := s.ownershipHead(claim.OwnershipKey)
+			if err != nil {
+				return err
+			}
+			if present && !reflect.DeepEqual(head, claim) {
+				return ErrOwnershipFenceLost
+			}
+			dir, err := s.ownershipClaimsDir(claim.OwnershipKey)
+			if err != nil {
+				return err
+			}
+			for _, path := range []string{filepath.Join(s.Root, "ownership-claims"), dir} {
+				if err := ensureRulingDirectory(path); err != nil {
+					return err
+				}
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			if err := persistRulingRecord(filepath.Join(dir, "1.json"), claim); err != nil {
+				return err
+			}
+			boundary("claim")
+			// Session publication is still under the ownership lock: release/reclaim
+			// cannot slip between this exact first claim and the session's readback.
+			if err := s.persistRulingWork("sessions", proposed.Session.SessionID, proposed.Session); err != nil {
+				return err
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			boundary("session")
+			result = proposed
+			return nil
+		})
+	})
+	if err != nil {
+		return RulingDelivery{}, err
+	}
+	return result, nil
+}
+
+func ensureRulingDirectory(path string) error {
+	if err := os.Mkdir(path, 0700); err != nil && !errors.Is(err, os.ErrExist) {
+		return err
+	}
+	if seatprofile.ValidatePrivateDirectory(path) != nil {
+		return ErrRulingDelivery
+	}
+	return syncScopeDirectory(filepath.Dir(path))
+}
+func (s Store) persistRulingWork(kind, id string, value any) error {
+	if validateRecordID(id) != nil {
+		return ErrRulingDelivery
+	}
+	for _, path := range []string{s.Root, filepath.Join(s.Root, "work"), filepath.Join(s.Root, "work", kind)} {
+		if err := ensureRulingDirectory(path); err != nil {
+			return err
+		}
+	}
+	return persistRulingRecord(filepath.Join(s.Root, "work", kind, id+".json"), value)
+}
+
+// Publish complete bytes without overwriting any retained record. Existing
+// partial, aliased, foreign or changed bytes refuse; no intent is erased.
+func persistRulingRecord(path string, value any) error {
+	data, err := canonical(value)
+	if err != nil || len(data) > 1<<20 {
+		return ErrRulingDelivery
+	}
+	if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+		f, err := os.CreateTemp(filepath.Dir(path), ".ruling-")
+		if err != nil {
+			return err
+		}
+		defer os.Remove(f.Name())
+		if _, err = f.Write(data); err != nil {
+			f.Close()
+			return err
+		}
+		if err = f.Sync(); err != nil {
+			f.Close()
+			return err
+		}
+		if err = f.Close(); err != nil {
+			return err
+		}
+		if err = os.Link(f.Name(), path); err != nil && !errors.Is(err, os.ErrExist) {
+			return err
+		}
+		if err = os.Remove(f.Name()); err != nil {
+			return err
+		}
+	} else if err != nil {
+		return err
+	}
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return err
+	}
+	defer f.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(f.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 {
+		return ErrRulingDelivery
+	}
+	actual, err := io.ReadAll(io.LimitReader(f, 1<<20+1))
+	if err != nil || !bytes.Equal(actual, data) {
+		return ErrRulingDelivery
+	}
+	if err = f.Sync(); err != nil {
+		return err
+	}
+	return syncScopeDirectory(filepath.Dir(path))
+}
diff --git a/internal/organization/ruling_delivery_test.go b/internal/organization/ruling_delivery_test.go
new file mode 100644
index 00000000..2cae6c08
--- /dev/null
+++ b/internal/organization/ruling_delivery_test.go
@@ -0,0 +1,209 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func rulingDeliveryFixture(t *testing.T) (Store, Project, BindingEvent, workledger.PendingRuling) {
+	t.Helper()
+	s, p, b, packet, _ := rulingSessionFixture(t)
+	if err := os.Chmod(s.Root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	canonicalRoot, err := filepath.EvalSymlinks(s.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	s.Root = canonicalRoot
+	target := workledger.PendingRuling{Request: packet.WorkLedgerRulingAdmission.Request, QuestionID: packet.WorkLedgerRulingAdmission.QuestionID}
+	return s, p, b, target
+}
+func TestRulingDeliveryRetainsAdmissionAcrossInterruptions(t *testing.T) {
+	for _, stage := range []string{"intent", "packet", "claim", "session"} {
+		t.Run(stage, func(t *testing.T) {
+			s, p, b, target := rulingDeliveryFixture(t)
+			interrupted := new(int)
+			func() {
+				defer func() {
+					if recover() != interrupted {
+						t.Fatal("missing interruption")
+					}
+				}()
+				_, _ = s.admitRulingDelivery(p, b, target, func() error { return nil }, func(at string) {
+					if at == stage {
+						panic(interrupted)
+					}
+				})
+			}()
+			id, err := rulingDeliveryID(target)
+			if err != nil {
+				t.Fatal(err)
+			}
+			var intent RulingDelivery
+			if err := s.readAnalysisWork("ruling-deliveries", id, &intent); err != nil {
+				t.Fatal(err)
+			}
+			got, err := s.AdmitRulingDelivery(p, b, target, func() error { return nil })
+			if err != nil || !reflect.DeepEqual(got, intent) {
+				t.Fatal("admission recovery changed retained identity", err)
+			}
+			again, err := s.AdmitRulingDelivery(p, b, target, func() error { return nil })
+			if err != nil || !reflect.DeepEqual(again, got) {
+				t.Fatal("admission retry changed identity", err)
+			}
+			var packet WorkPacket
+			var session DeliverySession
+			if s.readAnalysisWork("packets", got.Packet.PacketID, &packet) != nil || s.readAnalysisWork("sessions", got.Session.SessionID, &session) != nil || !reflect.DeepEqual(packet, got.Packet) || !reflect.DeepEqual(session, got.Session) {
+				t.Fatal("admission records differ")
+			}
+			claim, present, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+			if err != nil || !present || claim.Epoch != 1 || claim.State != OwnershipHeld || claim.SessionID != got.Session.SessionID {
+				t.Fatal("recovery duplicated ownership", claim, err)
+			}
+			calls := 0
+			receipt, err := s.WithBoundWorkLedgerRulingSession(p, got.Session.SessionID, target.Request, target.QuestionID, b.CapsuleID, b.GitHubSubjectID, b.EventID, b.ProviderSessionID, func(grant workledger.RulingAdmission, seat string, current func() error) error {
+				calls++
+				if !grant.Allows(target.Request, target.QuestionID) || seat != "architect" {
+					t.Fatal("wrong answer authority")
+				}
+				return current()
+			})
+			if err != nil || receipt.Decision != "AUTHORIZED" || calls != 1 {
+				t.Fatal("recovered session cannot authorize exact answer", receipt, err)
+			}
+		})
+	}
+}
+
+func TestRulingDeliveryNeverReclaimsReleasedOwnership(t *testing.T) {
+	s, p, b, target := rulingDeliveryFixture(t)
+	got, err := s.AdmitRulingDelivery(p, b, target, func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	claim, _, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+	if err != nil {
+		t.Fatal(err)
+	}
+	receipt, err := s.CloseSession(p, got.Packet, got.Session, claim.Epoch, b.CapsuleID, b.GitHubSubjectID, time.Now().UTC().Format(time.RFC3339Nano))
+	if err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	before, _, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AdmitRulingDelivery(p, b, target, func() error { return nil }); !errors.Is(err, ErrOwnershipFenceLost) {
+		t.Fatal("released request readmitted", err)
+	}
+	after, _, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("refused retry changed released ownership", err)
+	}
+}
+
+func TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent(t *testing.T) {
+	for _, mode := range []string{"guard", "nil-guard", "binding", "operator", "foreign", "symlink", "partial", "changed-packet"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, target := rulingDeliveryFixture(t)
+			got, err := s.AdmitRulingDelivery(p, b, target, func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			claim, _, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+			if err != nil {
+				t.Fatal(err)
+			}
+			verify := func() error { return nil }
+			path := filepath.Join(s.Root, "work", "ruling-deliveries", got.ID+".json")
+			switch mode {
+			case "guard":
+				verify = func() error { return errors.New("request no longer eligible") }
+			case "nil-guard":
+				verify = nil
+			case "binding":
+				b.ProviderSessionID = "replacement"
+			case "operator":
+				b.Seat = "operator"
+			case "foreign":
+				target.Request.Scope.Organization = "foreign"
+			case "symlink":
+				saved := path + ".saved"
+				if os.Rename(path, saved) != nil || os.Symlink(saved, path) != nil {
+					t.Fatal("symlink fixture")
+				}
+			case "partial":
+				if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "changed-packet":
+				got.Packet.Scope = []string{"broader authority"}
+				raw, _ := canonical(got)
+				if err := os.WriteFile(path, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			refused, err := s.AdmitRulingDelivery(p, b, target, verify)
+			if err == nil || !reflect.DeepEqual(refused, RulingDelivery{}) {
+				t.Fatal("invalid admission accepted", refused, err)
+			}
+			after, _, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+			if err != nil || !reflect.DeepEqual(claim, after) {
+				t.Fatal("refusal changed ownership", err)
+			}
+		})
+	}
+}
+
+func TestRulingDeliveryConcurrentRetryAndRelease(t *testing.T) {
+	s, p, b, target := rulingDeliveryFixture(t)
+	type outcome struct {
+		delivery RulingDelivery
+		err      error
+	}
+	done := make(chan outcome, 2)
+	for i := 0; i < 2; i++ {
+		go func() {
+			v, err := (Store{Root: s.Root}).AdmitRulingDelivery(p, b, target, func() error { return nil })
+			done <- outcome{v, err}
+		}()
+	}
+	a, c := <-done, <-done
+	if a.err != nil || c.err != nil || !reflect.DeepEqual(a.delivery, c.delivery) {
+		t.Fatal("concurrent admission diverged", a.err, c.err)
+	}
+	got := a.delivery
+	claim, _, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+	if err != nil {
+		t.Fatal(err)
+	}
+	released := make(chan error, 1)
+	go func() {
+		r, err := s.CloseSession(p, got.Packet, got.Session, claim.Epoch, b.CapsuleID, b.GitHubSubjectID, time.Now().UTC().Format(time.RFC3339Nano))
+		if err == nil && r.Decision != "AUTHORIZED" {
+			err = ErrOwnershipFenceLost
+		}
+		released <- err
+	}()
+	retry, err := s.AdmitRulingDelivery(p, b, target, func() error { return nil })
+	if err != nil && !errors.Is(err, ErrOwnershipFenceLost) {
+		t.Fatal(err)
+	}
+	if err == nil && !reflect.DeepEqual(retry, got) {
+		t.Fatal("retry changed admission while releasing")
+	}
+	if err := <-released; err != nil {
+		t.Fatal("release failed", err)
+	}
+	final, present, err := s.OwnershipStatusFor(got.Packet.OwnershipKey)
+	if err != nil || !present || final.State != OwnershipReleased || final.Epoch != 2 {
+		t.Fatal("retry reclaimed released work", final, err)
+	}
+}
diff --git a/internal/organization/ruling_request_authorization.go b/internal/organization/ruling_request_authorization.go
new file mode 100644
index 00000000..c7e2c63c
--- /dev/null
+++ b/internal/organization/ruling_request_authorization.go
@@ -0,0 +1,92 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"reflect"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+// RulingRequestAuthorization records canonical admission before an ask append.
+// It does not prove that the request committed or that an Architect received it.
+type RulingRequestAuthorization struct {
+	SchemaVersion int                              `json:"schema_version"`
+	ID            string                           `json:"id"`
+	Identity      workledger.RulingRequestIdentity `json:"identity"`
+	Packet        WorkPacket                       `json:"packet"`
+	Session       DeliverySession                  `json:"session"`
+	RecordedAt    string                           `json:"recorded_at"`
+}
+
+func (s Store) WithBoundRulingRequestSession(project Project, sessionID string, scope workledger.Scope, operation string, payload []byte, capsule string, subject int64, bindingID, providerSessionID string, commit func(workledger.Scope, string, func() error) error) (Receipt, error) {
+	if commit == nil || scope.Validate() != nil || bindingID == "" || providerSessionID == "" {
+		return refused(sessionID, ErrRulingDelivery), nil
+	}
+	return s.withGuardedCanonicalWorkSession(project, sessionID, capsule, subject, "work_ledger_request", func(packet WorkPacket, session DeliverySession, recheck func() error) error {
+		if session.Seat == "operator" || session.BindingEventID != bindingID || session.ProviderSessionID != providerSessionID || packet.WorkLedgerAdmission == nil || !packet.WorkLedgerAdmission.Allows(scope, "ask") {
+			return ErrRulingDelivery
+		}
+		canonicalScope := packet.WorkLedgerAdmission.Scope
+		canonicalScope.Issues = append([]int(nil), canonicalScope.Issues...)
+		identity, err := workledger.IdentifyRulingRequest(canonicalScope, session.Seat, session.SessionID, operation, payload)
+		if err != nil {
+			return err
+		}
+		id := "request-" + strings.TrimPrefix(identity.RequestDigest, "sha256:")
+		expected := RulingRequestAuthorization{SchemaVersion: 1, ID: id, Identity: identity, Packet: packet, Session: session, RecordedAt: time.Now().UTC().Format(time.RFC3339Nano)}
+		var retained RulingRequestAuthorization
+		if err := s.readAnalysisWork("ruling-requests", id, &retained); err == nil {
+			if _, err := parseRecordedTime(retained.RecordedAt); err != nil {
+				return ErrRulingDelivery
+			}
+			expected.RecordedAt = retained.RecordedAt
+			if !reflect.DeepEqual(retained, expected) {
+				return ErrRulingDelivery
+			}
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return err
+		}
+		if err := recheck(); err != nil {
+			return err
+		}
+		if err := s.persistRulingWork("ruling-requests", id, expected); err != nil {
+			return err
+		}
+		if err := recheck(); err != nil {
+			return err
+		}
+		return commit(canonicalScope, session.Seat, recheck)
+	})
+}
+
+// ReadRulingRequestAuthorization matches retained historical admission to a
+// separately verified completed local append. It does not require the source
+// session to remain current: the admission predates the committed request.
+// The runtime must supply the configured source journal and verified origin;
+// caller-supplied values cannot establish either of those facts.
+func (s Store) ReadRulingRequestAuthorization(project Project, origin workledger.RulingRequestOrigin) (RulingRequestAuthorization, error) {
+	if !reviewRequestDigestPattern.MatchString(origin.RequestDigest) || origin.RecordedAt.IsZero() {
+		return RulingRequestAuthorization{}, ErrRulingDelivery
+	}
+	id := "request-" + strings.TrimPrefix(origin.RequestDigest, "sha256:")
+	var retained RulingRequestAuthorization
+	if err := s.readAnalysisWork("ruling-requests", id, &retained); err != nil {
+		return RulingRequestAuthorization{}, err
+	}
+	identity := retained.Identity
+	if retained.SchemaVersion != 1 || retained.ID != id || retained.Packet.Validate(project) != nil || retained.Packet.WorkLedgerAdmission == nil || !retained.Packet.WorkLedgerAdmission.Allows(identity.Scope, "ask") || retained.Session.SchemaVersion != 1 || retained.Session.BindingEventID == "" || retained.Session.ProviderSessionID == "" || identity.Seat == "operator" || retained.Session.PacketID != retained.Packet.PacketID || retained.Session.Seat != retained.Packet.OwnerSeat || retained.Session.SessionID != identity.SessionID || retained.Session.Seat != identity.Seat || identity.SessionID != origin.SessionID || identity.Seat != origin.Seat || identity.OperationID != origin.OperationID || identity.QuestionID != origin.Target.QuestionID || identity.RequestDigest != origin.RequestDigest || !reflect.DeepEqual(identity.Scope, origin.Target.Request.Scope) {
+		return RulingRequestAuthorization{}, ErrRulingDelivery
+	}
+	admitted, err := parseRecordedTime(retained.RecordedAt)
+	if err != nil || origin.RecordedAt.Before(admitted) {
+		return RulingRequestAuthorization{}, ErrRulingDelivery
+	}
+	opened, err := parseRecordedTime(retained.Session.OpenedAt)
+	if err != nil || admitted.Before(opened) {
+		return RulingRequestAuthorization{}, ErrRulingDelivery
+	}
+	return retained, nil
+}
diff --git a/internal/organization/ruling_request_authorization_test.go b/internal/organization/ruling_request_authorization_test.go
new file mode 100644
index 00000000..265fee53
--- /dev/null
+++ b/internal/organization/ruling_request_authorization_test.go
@@ -0,0 +1,82 @@
+package organization
+
+import (
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func TestRulingRequestAuthorizationPrecedesAppendAndSurvivesLostReply(t *testing.T) {
+	s, p, b, packet, session := workLedgerFixture(t, time.Time{})
+	if err := os.Chmod(s.Root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	root, err := filepath.EvalSymlinks(s.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	s.Root = root
+	packet.PacketID, packet.OwnershipKey = "request-packet", "request-work"
+	packet.WorkLedgerAdmission.Verbs = []string{"ask"}
+	session.SessionID, session.PacketID = "request-session", packet.PacketID
+	if r, err := s.AdmitPacket(p, packet, b.CapsuleID, b.GitHubSubjectID); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	if r, err := s.OpenSession(p, packet, session, b.CapsuleID, b.GitHubSubjectID); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal(r, err)
+	}
+	payload, _ := json.Marshal(workledger.AskCommand{ID: "capacity", Question: "Which capacity?", Reason: "Needs decision."})
+	identity, err := workledger.IdentifyRulingRequest(packet.WorkLedgerAdmission.Scope, session.Seat, session.SessionID, "ask", payload)
+	if err != nil {
+		t.Fatal(err)
+	}
+	id := "request-" + strings.TrimPrefix(identity.RequestDigest, "sha256:")
+	interrupted := errors.New("append outcome unknown")
+	var first RulingRequestAuthorization
+	callback := func(scope workledger.Scope, seat string, guard func() error) error {
+		var retained RulingRequestAuthorization
+		if err := s.readAnalysisWork("ruling-requests", id, &retained); err != nil {
+			t.Fatal("append ran before authorization was retained", err)
+		}
+		if !reflect.DeepEqual(retained.Identity, identity) || !reflect.DeepEqual(retained.Packet, packet) || !reflect.DeepEqual(retained.Session, session) {
+			t.Fatal("source authorization not canonical")
+		}
+		if first.ID == "" {
+			first = retained
+		} else if !reflect.DeepEqual(first, retained) {
+			t.Fatal("retry changed retained timestamp or authority")
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		return interrupted
+	}
+	for i := 0; i < 2; i++ {
+		_, err := s.WithBoundRulingRequestSession(p, session.SessionID, identity.Scope, "ask", payload, b.CapsuleID, b.GitHubSubjectID, b.EventID, b.ProviderSessionID, callback)
+		if !errors.Is(err, interrupted) {
+			t.Fatal("lost append outcome not retained", err)
+		}
+	}
+	// A changed provider never reaches the local append or creates new authority.
+	calls := 0
+	r, err := s.WithBoundRulingRequestSession(p, session.SessionID, identity.Scope, "other", payload, b.CapsuleID, b.GitHubSubjectID, b.EventID, "replacement", func(workledger.Scope, string, func() error) error { calls++; return nil })
+	if calls != 0 || (err == nil && r.Decision != "REFUSED") {
+		t.Fatal("changed provider admitted", r, err)
+	}
+	// Unsafe authority storage also prevents the callback, even for exact replay.
+	path := filepath.Join(s.Root, "work", "ruling-requests", id+".json")
+	if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	_, err = s.WithBoundRulingRequestSession(p, session.SessionID, identity.Scope, "ask", payload, b.CapsuleID, b.GitHubSubjectID, b.EventID, b.ProviderSessionID, func(workledger.Scope, string, func() error) error { calls++; return nil })
+	if err == nil || calls != 0 {
+		t.Fatal("corrupt admission reached append", err)
+	}
+}
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index 59c3535e..44c79e69 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -75,7 +75,7 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 			}
 			project := organization.Project{SchemaVersion: version, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
 			journal := organization.Store{Root: endpoint.BindingRoot}
-			admission, err := journal.WithBoundWorkLedgerSession(project, input.SessionID, input.Scope, verb, endpoint.CapsuleID, endpoint.ExternalSubjectID, endpoint.BindingID, endpoint.ProviderSessionID, func(scope workledger.Scope, seat string, bindingCurrent func() error) error {
+			commit := func(scope workledger.Scope, seat string, bindingCurrent func() error) error {
 				if seat != endpoint.Seat {
 					return errWorkLedgerRefused
 				}
@@ -107,7 +107,14 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 				}
 				result, err = writer.AppendGuardedCommand(ctx, scope, seat, "runtime-session:"+input.SessionID, input.OperationID, verb, input.Command, guard)
 				return err
-			})
+			}
+			var admission organization.Receipt
+			var err error
+			if verb == "ask" {
+				admission, err = journal.WithBoundRulingRequestSession(project, input.SessionID, input.Scope, input.OperationID, input.Command, endpoint.CapsuleID, endpoint.ExternalSubjectID, endpoint.BindingID, endpoint.ProviderSessionID, commit)
+			} else {
+				admission, err = journal.WithBoundWorkLedgerSession(project, input.SessionID, input.Scope, verb, endpoint.CapsuleID, endpoint.ExternalSubjectID, endpoint.BindingID, endpoint.ProviderSessionID, commit)
+			}
 			if err != nil {
 				return err
 			}
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 8e6c3472..1da357f6 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -503,6 +503,23 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool) {
 		if err != nil || json.Unmarshal(auditRaw, &audit) != nil || audit.Method != "rulings" || audit.Commit != pending.Commit || audit.Reader.SessionID != fixture.Input.SessionID || audit.Reader.Seat != "master" {
 			t.Fatal("pending ruling audit lost identity or snapshot", err)
 		}
+		origin, err := c.WorkLedgerStores[scope.Organization].ReadRulingRequestOrigin(ctx, pending.Requests[0])
+		if err != nil {
+			t.Fatal("socket request lacks completed local origin", err)
+		}
+		sourceAdmission, err := journal.ReadRulingRequestAuthorization(project, origin)
+		if err != nil || !reflect.DeepEqual(sourceAdmission.Packet, packet) || !reflect.DeepEqual(sourceAdmission.Session, session) {
+			t.Fatal("request lost canonical source admission", err)
+		}
+		claim, present, err := journal.OwnershipStatusFor(packet.OwnershipKey)
+		if err != nil || !present {
+			t.Fatal("source ownership missing", err)
+		}
+		check(journal.CloseSession(project, packet, session, claim.Epoch, binding.CapsuleID, binding.GitHubSubjectID, time.Now().UTC().Format(time.RFC3339Nano)))
+		historical, err := journal.ReadRulingRequestAuthorization(project, origin)
+		if err != nil || !reflect.DeepEqual(historical, sourceAdmission) {
+			t.Fatal("closed source session erased request admission", err)
+		}
 		if outcome.Error != "" || len(outcome.Replies) != 8 {
 			t.Fatalf("ruling socket outcome %+v", outcome)
 		}
diff --git a/internal/workledger/command.go b/internal/workledger/command.go
index 81f6220d..b4086746 100644
--- a/internal/workledger/command.go
+++ b/internal/workledger/command.go
@@ -79,7 +79,9 @@ func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat,
 	switch verb {
 	case "ask":
 		kind = "ruling-request"
-		if authorityjson.Decode(payload, &ask) != nil || !questionID.MatchString(ask.ID) || !commandText(ask.Question, 8192) || !commandText(ask.Reason, 16384) || !commandEvidence(ask.Evidence) {
+		var err error
+		ask, err = decodeAskCommand(payload)
+		if err != nil {
 			return AppendReceipt{}, ErrCommand
 		}
 	case "open":
@@ -120,12 +122,8 @@ func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat,
 	}
 	// The installed session reference is retained in the exact operation digest,
 	// including on retries; it cannot change silently when a seat is rebound.
-	request, _ := json.Marshal(struct {
-		Verb    string          `json:"verb"`
-		Session string          `json:"session"`
-		Params  json.RawMessage `json:"params"`
-	}{verb, requestedBy, payload})
-	return s.appendSOW(ctx, scope, seat, SOWOperation{ID: operation, Kind: kind, Payload: request}, func(current *Record) ([]byte, error) {
+	op := commandOperation(requestedBy, operation, verb, kind, payload)
+	return s.appendSOW(ctx, scope, seat, op, func(current *Record) ([]byte, error) {
 		if verb == "open" {
 			if current != nil {
 				return nil, ErrCommand
diff --git a/internal/workledger/ruling_origin.go b/internal/workledger/ruling_origin.go
new file mode 100644
index 00000000..80b83390
--- /dev/null
+++ b/internal/workledger/ruling_origin.go
@@ -0,0 +1,131 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+// RulingRequestOrigin binds committed request data to a completed local runtime
+// append. It is evidence for independent organization admission, not a grant.
+// A fresh Git clone can expose pending requests but cannot invent this witness.
+type RulingRequestOrigin struct {
+	Target        PendingRuling `json:"target"`
+	SessionID     string        `json:"session_id"`
+	Seat          string        `json:"seat"`
+	OperationID   string        `json:"operation_id"`
+	RequestDigest string        `json:"request_digest"`
+	Commit        string        `json:"commit"`
+	RecordedAt    time.Time     `json:"recorded_at"`
+}
+
+func (s *GitStore) ReadRulingRequestOrigin(ctx context.Context, target PendingRuling) (RulingRequestOrigin, error) {
+	if (RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: target.Request, QuestionID: target.QuestionID}).Validate() != nil {
+		return RulingRequestOrigin{}, ErrScope
+	}
+	pending, err := s.QueryPendingRulings(ctx, target.Request.Scope)
+	if err != nil {
+		return RulingRequestOrigin{}, err
+	}
+	found := false
+	for _, candidate := range pending.Requests {
+		if reflect.DeepEqual(candidate, target) {
+			found = true
+			break
+		}
+	}
+	if !found {
+		return RulingRequestOrigin{}, ErrOperationConflict
+	}
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return RulingRequestOrigin{}, err
+	}
+	defer unlock()
+	head, err := s.head(ctx)
+	if err != nil {
+		return RulingRequestOrigin{}, err
+	}
+	if head != pending.Commit {
+		return RulingRequestOrigin{}, ErrHeadChanged
+	}
+	if _, err := readOwned(filepath.Join(s.control, "active.json"), 4*MaxRecordBytes, 0600); err == nil {
+		return RulingRequestOrigin{}, ErrPendingOperation
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return RulingRequestOrigin{}, err
+	}
+	// Resolve the exact historical request; do not select the latest copied row.
+	var original Record
+	_, _, err = s.withLaneIndex(ctx, head, target.Request.Scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+		var path string
+		if err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE digest=?`, target.Request.Digest).Scan(&path); err != nil {
+			return nil, nil, ErrRecord
+		}
+		raw, err := s.object(ctx, head, path)
+		if err != nil {
+			return nil, nil, err
+		}
+		original, err = ReadSOWRecord(s.root, target.Request.Scope, path, raw)
+		return nil, nil, err
+	})
+	if err != nil {
+		return RulingRequestOrigin{}, err
+	}
+	key := operationKey(target.Request.Scope, original.Envelope.OperationID)
+	raw, err := readOwned(filepath.Join(s.control, key+".intent.json"), 4*MaxRecordBytes, 0600)
+	if err != nil {
+		return RulingRequestOrigin{}, err
+	}
+	var intent appendIntent
+	if authorityjson.Decode(raw, &intent) != nil {
+		return RulingRequestOrigin{}, ErrStore
+	}
+	encoded, err := json.Marshal(intent)
+	if err != nil || !bytes.Equal(raw, encoded) || intent.Schema != "zeo.work-ledger-intent/v1" || !reflect.DeepEqual(intent.Record, original) || !reflect.DeepEqual(intent.Scope, target.Request.Scope) || intent.Seat != original.Envelope.Seat || intent.Operation.ID != original.Envelope.OperationID || intent.Operation.Kind != "ruling-request" || intent.RequestDigest != original.Envelope.RequestDigest || requestDigest(intent.Scope, intent.Seat, intent.Operation) != intent.RequestDigest || !gitObjectID.MatchString(intent.OldHead) {
+		return RulingRequestOrigin{}, ErrStore
+	}
+	var command struct {
+		Verb    string          `json:"verb"`
+		Session string          `json:"session"`
+		Params  json.RawMessage `json:"params"`
+	}
+	var ask AskCommand
+	if authorityjson.Decode(intent.Operation.Payload, &command) != nil || command.Verb != "ask" || !strings.HasPrefix(command.Session, "runtime-session:") || authorityjson.Decode(command.Params, &ask) != nil || ask.ID != target.QuestionID {
+		return RulingRequestOrigin{}, ErrCommand
+	}
+	session := strings.TrimPrefix(command.Session, "runtime-session:")
+	if !commandText(session, 200) {
+		return RulingRequestOrigin{}, ErrCommand
+	}
+	retained, err := readOwned(filepath.Join(s.control, key+".receipt.json"), 65536, 0600)
+	if err != nil {
+		return RulingRequestOrigin{}, err
+	}
+	var receipt AppendReceipt
+	if authorityjson.Decode(retained, &receipt) != nil || !gitObjectID.MatchString(receipt.Commit) || !reflect.DeepEqual(receipt, receiptFor(intent.Scope, intent.Operation.ID, intent.RequestDigest, original, receipt.Commit)) {
+		return RulingRequestOrigin{}, ErrStore
+	}
+	encoded, err = json.Marshal(receipt)
+	if err != nil || !bytes.Equal(encoded, retained) {
+		return RulingRequestOrigin{}, ErrStore
+	}
+	introducing, err := s.run(ctx, nil, nil, 4096, "log", "-1", "--format=%H", head, "--", original.RelativePath)
+	if err != nil || strings.TrimSpace(string(introducing)) != receipt.Commit {
+		return RulingRequestOrigin{}, ErrStore
+	}
+	parent, err := s.run(ctx, nil, nil, 4096, "rev-parse", receipt.Commit+"^")
+	if err != nil || strings.TrimSpace(string(parent)) != intent.OldHead {
+		return RulingRequestOrigin{}, ErrStore
+	}
+	target.Request.Scope.Issues = append([]int(nil), target.Request.Scope.Issues...)
+	return RulingRequestOrigin{Target: target, SessionID: session, Seat: intent.Seat, OperationID: intent.Operation.ID, RequestDigest: intent.RequestDigest, Commit: receipt.Commit, RecordedAt: original.Envelope.RecordedAt}, nil
+}
diff --git a/internal/workledger/ruling_origin_test.go b/internal/workledger/ruling_origin_test.go
new file mode 100644
index 00000000..62aeab75
--- /dev/null
+++ b/internal/workledger/ruling_origin_test.go
@@ -0,0 +1,109 @@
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
+)
+
+func rulingOriginFixture(t *testing.T) (*GitStore, PendingRuling, AppendReceipt) {
+	t.Helper()
+	s, scope, source := storeFixture(t)
+	openFixture(t, s, scope, source)
+	receipt, err := s.AppendCommand(context.Background(), scope, "master", "runtime-session:request-session", "origin-request", "ask", commandJSON(t, AskCommand{ID: "capacity", Question: "Which capacity?", Reason: "Needs a ruling."}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	return s, PendingRuling{Request: RecordReference{Scope: scope, Digest: receipt.RecordDigest}, QuestionID: "capacity"}, receipt
+}
+func TestRulingOriginRequiresCompletedLocalAppend(t *testing.T) {
+	s, target, receipt := rulingOriginFixture(t)
+	ctx := context.Background()
+	origin, err := s.ReadRulingRequestOrigin(ctx, target)
+	if err != nil || origin.SessionID != "request-session" || origin.Seat != "master" || origin.Commit != receipt.Commit || origin.RequestDigest != receipt.RequestDigest || !reflect.DeepEqual(origin.Target, target) {
+		t.Fatal("lost local request provenance", origin, err)
+	}
+	again, err := s.ReadRulingRequestOrigin(ctx, target)
+	if err != nil || !reflect.DeepEqual(origin, again) {
+		t.Fatal("origin replay changed", err)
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
+	pending, err := offline.QueryPendingRulings(ctx, target.Request.Scope)
+	if err != nil || len(pending.Requests) != 1 {
+		t.Fatal("clone lost readable request", err)
+	}
+	if got, err := offline.ReadRulingRequestOrigin(ctx, target); err == nil || !reflect.DeepEqual(got, RulingRequestOrigin{}) {
+		t.Fatal("clone invented runtime admission evidence", got, err)
+	}
+}
+func TestRulingOriginRefusesUnfinishedOrChangedEvidence(t *testing.T) {
+	for _, mode := range []string{"active", "receipt", "session", "question", "commit", "symlink"} {
+		t.Run(mode, func(t *testing.T) {
+			s, target, receipt := rulingOriginFixture(t)
+			key := operationKey(target.Request.Scope, receipt.OperationID)
+			intentPath := filepath.Join(s.control, key+".intent.json")
+			receiptPath := filepath.Join(s.control, key+".receipt.json")
+			raw, err := os.ReadFile(intentPath)
+			if err != nil {
+				t.Fatal(err)
+			}
+			switch mode {
+			case "active":
+				if err := os.WriteFile(filepath.Join(s.control, "active.json"), raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "receipt":
+				if err := os.Remove(receiptPath); err != nil {
+					t.Fatal(err)
+				}
+			case "session":
+				var intent appendIntent
+				if json.Unmarshal(raw, &intent) != nil {
+					t.Fatal("fixture")
+				}
+				intent.Operation.Payload = []byte(`{"verb":"ask","session":"runtime-session:forged","params":{"id":"capacity"}}`)
+				raw, _ = json.Marshal(intent)
+				if err := os.WriteFile(intentPath, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "question":
+				target.QuestionID = "different"
+			case "commit":
+				receipt.Commit = storeGit(t, s.root, "rev-parse", "HEAD^")
+				raw, _ = json.Marshal(receipt)
+				if err := os.WriteFile(receiptPath, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "symlink":
+				if os.Rename(intentPath, intentPath+".saved") != nil || os.Symlink(intentPath+".saved", intentPath) != nil {
+					t.Fatal("symlink fixture")
+				}
+			}
+			before := storeGit(t, s.root, "rev-parse", "HEAD")
+			got, err := s.ReadRulingRequestOrigin(context.Background(), target)
+			if err == nil || !reflect.DeepEqual(got, RulingRequestOrigin{}) {
+				t.Fatal("invalid provenance accepted", got, err)
+			}
+			if mode == "active" && !errors.Is(err, ErrPendingOperation) {
+				t.Fatal("active append not fenced", err)
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != before || storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("provenance read changed checkout")
+			}
+		})
+	}
+}
diff --git a/internal/workledger/ruling_request_identity.go b/internal/workledger/ruling_request_identity.go
new file mode 100644
index 00000000..4e999cf0
--- /dev/null
+++ b/internal/workledger/ruling_request_identity.go
@@ -0,0 +1,45 @@
+package workledger
+
+import (
+	"encoding/json"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+)
+
+// RulingRequestIdentity names exact command bytes before the append. It records
+// neither authorization nor successful commit; those are separate witnesses.
+type RulingRequestIdentity struct {
+	Scope         Scope  `json:"scope"`
+	Seat          string `json:"seat"`
+	SessionID     string `json:"session_id"`
+	OperationID   string `json:"operation_id"`
+	QuestionID    string `json:"question_id"`
+	RequestDigest string `json:"request_digest"`
+}
+
+func decodeAskCommand(payload []byte) (AskCommand, error) {
+	var ask AskCommand
+	if len(payload) == 0 || len(payload) > MaxCommandBytes || authorityjson.Decode(payload, &ask) != nil || !questionID.MatchString(ask.ID) || !commandText(ask.Question, 8192) || !commandText(ask.Reason, 16384) || !commandEvidence(ask.Evidence) {
+		return AskCommand{}, ErrCommand
+	}
+	return ask, nil
+}
+
+func commandOperation(session, operation, verb, kind string, payload []byte) SOWOperation {
+	request, _ := json.Marshal(struct {
+		Verb    string          `json:"verb"`
+		Session string          `json:"session"`
+		Params  json.RawMessage `json:"params"`
+	}{verb, session, payload})
+	return SOWOperation{ID: operation, Kind: kind, Payload: request}
+}
+
+func IdentifyRulingRequest(scope Scope, seat, sessionID, operation string, payload []byte) (RulingRequestIdentity, error) {
+	ask, err := decodeAskCommand(payload)
+	if err != nil || scope.Validate() != nil || !opaque.MatchString(seat) || !commandText(sessionID, 200) || !opaque.MatchString(operation) {
+		return RulingRequestIdentity{}, ErrCommand
+	}
+	scope.Issues = append([]int(nil), scope.Issues...)
+	op := commandOperation("runtime-session:"+sessionID, operation, "ask", "ruling-request", payload)
+	return RulingRequestIdentity{Scope: scope, Seat: seat, SessionID: sessionID, OperationID: operation, QuestionID: ask.ID, RequestDigest: requestDigest(scope, seat, op)}, nil
+}

````


## failed-admission.log

````text
Note: switching to '189e7d743eb37308efea65871a18ee8a25c4b10a'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "189e7d743eb37308efea65871a18ee8a25c4b10a"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:2s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:16s] go: downloading modernc.org/libc v1.74.4
[verification:L14:24s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:24s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:24s] go: downloading modernc.org/memory v1.11.0
[verification:L17:24s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:83s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	36.318s
[verification:L19:83s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:84s] go: downloading golang.org/x/text v0.14.0
[verification:L21:112s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.335s
[verification:L22:113s] --- FAIL: TestRulingDeliveryRetainsAdmissionAcrossInterruptions (0.04s)
[verification:L23:113s]     --- FAIL: TestRulingDeliveryRetainsAdmissionAcrossInterruptions/intent (0.03s)
[verification:L24:113s]         ruling_delivery_test.go:28: missing interruption
[verification:L25:113s]     --- FAIL: TestRulingDeliveryRetainsAdmissionAcrossInterruptions/packet (0.01s)
[verification:L26:113s]         ruling_delivery_test.go:28: missing interruption
[verification:L27:113s]     --- FAIL: TestRulingDeliveryRetainsAdmissionAcrossInterruptions/claim (0.01s)
[verification:L28:113s]         ruling_delivery_test.go:28: missing interruption
[verification:L29:113s]     --- FAIL: TestRulingDeliveryRetainsAdmissionAcrossInterruptions/session (0.01s)
[verification:L30:113s]         ruling_delivery_test.go:28: missing interruption
[verification:L31:113s] --- FAIL: TestRulingDeliveryNeverReclaimsReleasedOwnership (0.00s)
[verification:L32:113s]     ruling_delivery_test.go:81: organization.ruling_delivery_refused
[verification:L33:113s] --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent (0.04s)
[verification:L34:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/guard (0.01s)
[verification:L35:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L36:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/nil-guard (0.01s)
[verification:L37:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L38:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/binding (0.01s)
[verification:L39:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L40:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/operator (0.01s)
[verification:L41:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L42:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/foreign (0.00s)
[verification:L43:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L44:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/symlink (0.01s)
[verification:L45:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L46:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/partial (0.01s)
[verification:L47:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L48:113s]     --- FAIL: TestRulingDeliveryRefusesChangedAuthorityAndUnsafeIntent/changed-packet (0.00s)
[verification:L49:113s]         ruling_delivery_test.go:110: organization.ruling_delivery_refused
[verification:L50:113s] --- FAIL: TestRulingDeliveryConcurrentRetryAndRelease (0.01s)
[verification:L51:113s]     ruling_delivery_test.go:172: concurrent admission diverged organization.ruling_delivery_refused organization.ruling_delivery_refused
[verification:L52:113s] FAIL
[verification:L53:113s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/organization	0.168s
[verification:L54:113s] FAIL
uuid=01M32XBAXSESECAY4199F4Q2GT: exit code 1

{"level":"fatal","error":"uuid=01M32XBAXSESECAY4199F4Q2GT: exit code 1","time":"2026-09-21T22:20:24+01:00","message":"error running cli"}

````


## verified-full-gate.log

````text
Note: switching to 'f97e9323a68579c8c4ede58669d82591f48aeeea'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "f97e9323a68579c8c4ede58669d82591f48aeeea"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:11s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:12s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:13s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:46s] go: downloading modernc.org/libc v1.74.4
[verification:L14:77s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:77s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:78s] go: downloading modernc.org/memory v1.11.0
[verification:L17:79s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	35.826s
[verification:L19:139s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:140s] go: downloading golang.org/x/text v0.14.0
[verification:L21:265s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.335s
[verification:L22:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.302s
[verification:L23:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	34.481s
[verification:L24:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.234s
[verification:L25:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	5.569s
[verification:L26:316s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.028s
[verification:L27:316s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.343s
[verification:L28:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	67.586s
[verification:L29:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.125s
[verification:L30:384s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.381s
[verification:L31:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.032s
[verification:L32:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.324s
[verification:L33:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.792s
[verification:L34:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L35:384s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.368s
[verification:L36:440s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.017s
[verification:L37:440s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.135s
[verification:L38:440s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	46.759s
[verification:L39:450s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L40:471s] project registry valid
[verification:L41:471s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L42:471s]   zeo-app: PLANNED (verify-app)
[verification:L43:471s] [34mRunning Go Unit 1 gate...(B[m
[verification:L44:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.426s
[verification:L45:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.009s
[verification:L46:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.021s
[verification:L47:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.016s
[verification:L48:517s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L49:517s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L50:517s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L51:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.059s
[verification:L52:517s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L53:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.014s
[verification:L54:517s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L55:517s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.020s
[verification:L56:517s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L57:517s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.330s
[verification:L58:517s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.336s
[verification:L59:517s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.120s
[verification:L60:517s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.544s
[verification:L61:517s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.038s
[verification:L62:517s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.111s
[verification:L63:517s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.038s
[verification:L64:518s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.361s
[verification:L65:523s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.838s
[verification:L66:523s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.005s
[verification:L67:523s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
[verification:L68:523s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.596s
[verification:L69:523s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L70:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.283s
[verification:L71:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.102s
[verification:L72:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.034s
[verification:L73:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.008s
[verification:L74:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.036s
[verification:L75:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.090s
[verification:L76:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.657s
[verification:L77:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.188s
[verification:L78:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.838s
[verification:L79:562s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.614s
[verification:L80:562s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.032s
[verification:L81:563s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.018s
[verification:L82:563s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L83:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.986s
[verification:L84:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L85:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.094s
[verification:L86:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L87:628s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.195s
[verification:L88:628s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.644s
[verification:L89:628s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L90:628s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.327s
[verification:L91:628s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L92:628s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.414s
[verification:L93:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	125.986s
[verification:L94:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.924s
[verification:L95:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.672s
[verification:L96:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.251s
[verification:L97:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.923s
[verification:L98:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.097s
[verification:L99:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.192s
[verification:L100:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L101:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.385s
[verification:L102:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
[verification:L103:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L104:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.092s
[verification:L105:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.060s
[verification:L106:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L107:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L108:755s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L109:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L110:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.511s
[verification:L111:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L112:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.751s
[verification:L113:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.070s
[verification:L114:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.194s
[verification:L115:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.042s
[verification:L116:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.411s
[verification:L117:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.376s
[verification:L118:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.168s
[verification:L119:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	22.187s
[verification:L120:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.121s
[verification:L121:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.746s
[verification:L122:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L123:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.769s
[verification:L124:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.076s
[verification:L125:755s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
[verification:L126:767s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	16.431s
[verification:L127:767s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.461s
[verification:L128:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.254s
[verification:L129:836s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	69.079s
[verification:L130:836s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.175s
[verification:L131:836s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.994s
[verification:L132:837s] [32m=== make verify-go GREEN ===(B[m
[verification:L133:837s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L134:837s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L135:837s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L136:837s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L137:837s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L138:837s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L139:837s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L140:837s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L141:837s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L142:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L143:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L144:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L145:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L146:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L147:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L148:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L149:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L150:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L151:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L152:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L153:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L154:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L155:837s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L156:837s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L157:837s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L158:837s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L159:837s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L160:837s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L161:837s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L162:837s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L163:837s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L164:837s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L165:837s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L166:837s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L167:837s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L168:837s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L169:837s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L170:837s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L171:837s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L172:837s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L173:837s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L174:837s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L175:837s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L176:837s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L177:837s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L178:837s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L179:837s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L180:837s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L181:837s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L182:837s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L183:837s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L184:837s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L185:837s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L186:837s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L187:837s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L188:837s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L189:837s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L190:837s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L191:837s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L192:837s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L193:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L194:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L195:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L196:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L197:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L198:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L199:837s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L200:837s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L201:837s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L202:837s] 
[verification:L203:837s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````
