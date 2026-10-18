# #717/#719 state interval origin qualification

Published head cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

The admitted ledger.lane snapshot now retains the beginning of the current uninterrupted state interval: status, time, seat, exact origin record locator, and a reason/evidence pair when present in a verified structured runtime event. Later claims, bindings, messages, learnings or repeated same-state transitions cannot reset that origin. Leaving and re-entering a state creates a new interval. Arbitrary prose supplies no machine reason. The origin reason is historical attribution, not the latest explanation or current permission.

Full isolated zeoci qualification PASSED, 2026-09-22T10:35:50.49886Z–10:55:46.76682Z. Request 8e5b2d848f8017da8b25d6f1df165047192905f9433bbeb4e51df2e7af263e65; plan ci-review-cbe64e50-v1, digest ce57d7cfe9994a97b260fc7d5c051fbc94cb699bbd3a8b160b6b0a2fadcc34a4. Source SHA256 8701bc7cac96f6d99735d3d7cfe397a1a48184fd47acf6be15d736668ae84a98; output 28866 bytes, SHA256 d8bb91b702ead39a9fc1de31671aad390863b83039b6fec38b8e139bccac4461.

Focused lane/state/learning tests passed in 24.970s; actual managed socket in 7.976s. All other focused suites, repeated ruling completion, thirteen race packages, six Darwin cross-compiles and make verify GREEN passed. Tests cover persistent same-state origin, re-entry, exact historical locators, unmarked prose, malformed structured events and socket attribution. Cross-compilation is not native execution acceptance.

Capacity, clock, capability and binary/image pins passed preflight. Qualified receipt signature and exact source/output hashes and size verified. External retained-8e5b2d84/guest.tar.gz SHA256 3daca2ca1f95c2e6cb4e581855c2b0c8e0a3a9a1d8f8912dd51b8cc7ee6a8eeb: source byte-identical, outcome 0, worker log 28286 bytes exactly matches the signed output suffix. Post-run 11:02:19Z: NTP synchronized, no CAP_SYS_TIME, no running worker container. Qualified retirement completed 11:02:54.045886Z after archive verification.

Receipt-bound publication sha256:c04d6abaf46670af2df52f215b1105f089a42372a21206abb525e5be3377e954. Independent GitHub ref confirms the exact head. GitHub reports ci/woodpecker/pr/runtime-go-v1 pending at https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/91/1. Provider terminal success and current-head runtime App attestation are not yet established.

Both issues remain incomplete. Global blocked-work discovery, complete lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration and remaining cost/native/recovery/operator acceptance remain. Separate history-preservation changes are uncommitted, unqualified and unpublished. No merge, activation or reserved operator act occurred.


## gate-plan.json

```text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason\" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-cbe64e50-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

```


## request.json

```text
{"schema":"zeo.ci-request/v1","id":"8e5b2d848f8017da8b25d6f1df165047192905f9433bbeb4e51df2e7af263e65","plan_id":"ci-review-cbe64e50-v1","plan_digest":"ce57d7cfe9994a97b260fc7d5c051fbc94cb699bbd3a8b160b6b0a2fadcc34a4","repository":"rodriveracom/zero-employee","head_sha":"cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8701bc7cac96f6d99735d3d7cfe397a1a48184fd47acf6be15d736668ae84a98","generation":"ledgerstateorigin1","created_at":"2026-09-22T10:35:39.051711Z"}

```


## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8e5b2d848f8017da8b25d6f1df165047192905f9433bbeb4e51df2e7af263e65","plan_id":"ci-review-cbe64e50-v1","plan_digest":"ce57d7cfe9994a97b260fc7d5c051fbc94cb699bbd3a8b160b6b0a2fadcc34a4","repository":"rodriveracom/zero-employee","head_sha":"cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8701bc7cac96f6d99735d3d7cfe397a1a48184fd47acf6be15d736668ae84a98","generation":"ledgerstateorigin1","created_at":"2026-09-22T10:35:39.051711Z"},"plan_digest":"ce57d7cfe9994a97b260fc7d5c051fbc94cb699bbd3a8b160b6b0a2fadcc34a4","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T10:35:50.49886Z","completed_at":"2026-09-22T10:55:46.76682Z","log_digest":"d8bb91b702ead39a9fc1de31671aad390863b83039b6fec38b8e139bccac4461","log_bytes":28866,"signature":"RZWeRn8xz4M0oghiq4SWfaVsvg+S+4Lj8+/jOSdS9XVUpvK5lKoDgNtAibqehXVsrqSq7tnVVHWcYzXoGAR2Bw=="}
```


## preflight.txt

```text
Tue Sep 22 10:35:39 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889696   1315168      94% /
/dev/vdb1         40971488 15177436  23680620      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

```


## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450580744   8597492    99%    /System/Volumes/Data

```


## post-clock.txt

```text
Tue Sep 22 11:02:19 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972288   1232576      94% /
/dev/vdb1         40971488 15177448  23680608      40% /var/lib/docker

```


## retirement.json

```text
{"request_id":"8e5b2d848f8017da8b25d6f1df165047192905f9433bbeb4e51df2e7af263e65","receipt_digest":"c04d6abaf46670af2df52f215b1105f089a42372a21206abb525e5be3377e954","retired_at":"2026-09-22T11:02:54.045886Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```


## archive.sha256

```text
3daca2ca1f95c2e6cb4e581855c2b0c8e0a3a9a1d8f8912dd51b8cc7ee6a8eeb  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-8e5b2d84/guest.tar.gz

```


## publication.json

```text
{"receipt_digest":"sha256:c04d6abaf46670af2df52f215b1105f089a42372a21206abb525e5be3377e954","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"8e5b2d848f8017da8b25d6f1df165047192905f9433bbeb4e51df2e7af263e65","sha":"cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","state":"PUBLISHED"}

```


## remote-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc"}}
```


## github-status-published.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54657850742,"node_id":"SC_kwDOTyiKvc8AAAAMudyddg","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/91/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T11:03:25Z","updated_at":"2026-09-22T11:03:25Z"}],"sha":"cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc/status"}
```


## source-delta.patch

```text
diff --git a/docs/work-ledger-lane-query.md b/docs/work-ledger-lane-query.md
index 3e4f694f..367a85cc 100644
--- a/docs/work-ledger-lane-query.md
+++ b/docs/work-ledger-lane-query.md
@@ -10,6 +10,8 @@ The response describes one exact charter scope at one immutable Git commit:
 
 - Original charter, current SOW and latest global record summaries.
 - Attributed current SOW status.
+- The origin of its uninterrupted status interval: exact record, time, seat and
+  origin reason/evidence when a verified machine event supplies them.
 - Exact open Architect ruling request locators, oldest first.
 - Up to eight newest learning summaries, newest first, and an explicit
   more_learnings flag.
@@ -31,6 +33,16 @@ the existing 512 KiB wire budget. Disclosure is audited before returning through
 the existing peer, endpoint, session and binding guards. Audit refusal prevents
 disclosure. The runtime does not grant authority through these locators.
 
+State origin is reconstructed through verified SOW history. Later claims,
+bindings, messages and repeated same-status transitions do not reset its time
+or author. Leaving and re-entering a status starts a new interval. Origin reason
+means the reason recorded at that interval's start, not the latest explanation.
+Later updates remain available through current/history document locators.
+Unmarked legacy prose is never parsed as a command, even when it resembles the
+runtime marker; origin_reason_known remains false. A marked state event with
+malformed fields or a mismatched kind/status refuses the projection. Attribution
+does not identify the actor currently permitted to unblock or execute work.
+
 This is one charter's lane view, not organization-wide discovery, a blocked-work
 query or the final lifecycle projection. The runtime boot consumer, scheduled
 distillation packages, doctrine selection and measured complete boot-read bound
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 669e9151..9cb91c1e 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -775,6 +775,9 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 	if err != nil || !reflect.DeepEqual(socketLane, offlineLane) || socketLane.Status != "CLOSEOUT" || socketLane.Latest == nil || socketLane.Latest.Digest != page.Records[4].Digest || len(socketLane.Learnings) != 1 {
 		t.Fatal("socket lane differs from verified offline snapshot", err)
 	}
+	if socketLane.State == nil || socketLane.State.Origin.Digest != page.Records[3].Digest || socketLane.State.By != "master" || !socketLane.State.OriginReasonKnown || socketLane.State.OriginReason != "Retain the fixture source chain." {
+		t.Fatal("socket lane lost attributed closeout origin")
+	}
 	encoded, _ = json.Marshal(outcome.Reads[1].Result)
 	var chunk workledger.DocumentChunk
 	if json.Unmarshal(encoded, &chunk) != nil || !reflect.DeepEqual(chunk.Data, page.Records[0].Document) || chunk.Digest != page.Records[0].Digest {
diff --git a/internal/workledger/lane_query.go b/internal/workledger/lane_query.go
index 9922b418..29de5884 100644
--- a/internal/workledger/lane_query.go
+++ b/internal/workledger/lane_query.go
@@ -16,16 +16,17 @@ const MaxLaneLearnings = 8
 // Latest.Digest is the starting point for a fresh since query. Documents remain
 // available through separately audited document reads at Commit.
 type LanePage struct {
-	Schema               string          `json:"schema"`
-	Scope                Scope           `json:"scope"`
-	Commit               string          `json:"commit"`
-	Charter              *RecordSummary  `json:"charter,omitempty"`
-	Current              *RecordSummary  `json:"current,omitempty"`
-	Latest               *RecordSummary  `json:"latest,omitempty"`
-	Status               string          `json:"status,omitempty"`
-	OpenArchitectRulings []PendingRuling `json:"open_architect_rulings"`
-	Learnings            []RecordSummary `json:"learnings"`
-	MoreLearnings        bool            `json:"more_learnings"`
+	Schema               string            `json:"schema"`
+	Scope                Scope             `json:"scope"`
+	Commit               string            `json:"commit"`
+	Charter              *RecordSummary    `json:"charter,omitempty"`
+	Current              *RecordSummary    `json:"current,omitempty"`
+	Latest               *RecordSummary    `json:"latest,omitempty"`
+	Status               string            `json:"status,omitempty"`
+	State                *StateObservation `json:"state,omitempty"`
+	OpenArchitectRulings []PendingRuling   `json:"open_architect_rulings"`
+	Learnings            []RecordSummary   `json:"learnings"`
+	MoreLearnings        bool              `json:"more_learnings"`
 }
 
 // QueryLane validates the complete lane and referenced history before selecting
@@ -92,6 +93,11 @@ func (s *GitStore) QueryLane(ctx context.Context, scope Scope) (LanePage, error)
 				page.Status = corpus.String(fields["status"])
 			}
 		}
+		state, err := s.stateObservationAt(ctx, head, scope, db, page.Status)
+		if err != nil {
+			return nil, nil, err
+		}
+		page.State = state
 		pending := PendingRulings{Commit: head, Requests: []PendingRuling{}}
 		if _, _, err := s.pendingRulingsAt(ctx, head, scope, db, &pending); err != nil {
 			return nil, nil, err
diff --git a/internal/workledger/state_observation.go b/internal/workledger/state_observation.go
new file mode 100644
index 00000000..ef803133
--- /dev/null
+++ b/internal/workledger/state_observation.go
@@ -0,0 +1,115 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"database/sql"
+	"encoding/json"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+// StateObservation describes attributed history, never current permission.
+// Since is the start of the current uninterrupted status interval. A later
+// claim, binding or message does not transfer its attribution to another seat.
+type StateObservation struct {
+	Status            string        `json:"status"`
+	Since             time.Time     `json:"since"`
+	By                string        `json:"by"`
+	Origin            RecordSummary `json:"origin"`
+	OriginReasonKnown bool          `json:"origin_reason_known"`
+	OriginReason      string        `json:"origin_reason,omitempty"`
+	OriginEvidence    []string      `json:"origin_evidence"`
+}
+
+// recordedStateReason recognizes only the hashed machine suffix. Legacy prose,
+// including text resembling the marker, is never interpreted as a command.
+func recordedStateReason(record Record, fields map[string]any, body []byte, status string) (StateCommand, bool, error) {
+	if _, present := fields[commandBodyField]; !present {
+		return StateCommand{}, false, nil
+	}
+	prefix, err := commandBodyPrefix(fields, body)
+	if err != nil {
+		return StateCommand{}, false, err
+	}
+	raw := bytes.TrimPrefix(body[prefix:], []byte("\n\nRuntime ledger event:\n\n    "))
+	var event struct {
+		Verb   string          `json:"verb"`
+		Params json.RawMessage `json:"params"`
+	}
+	if authorityjson.Decode(raw, &event) != nil {
+		return StateCommand{}, false, ErrRecord
+	}
+	expected := ""
+	switch event.Verb {
+	case "transition":
+		expected = "transition"
+	case "find":
+		expected = "finding"
+	case "close":
+		expected = "closeout"
+	default:
+		return StateCommand{}, false, nil
+	}
+	var command StateCommand
+	if record.Envelope.Kind != expected || authorityjson.Decode(event.Params, &command) != nil || command.Status != status || !commandText(command.Reason, 16384) || !commandEvidence(command.Evidence) {
+		return StateCommand{}, false, ErrRecord
+	}
+	return command, true, nil
+}
+
+// stateObservationAt runs only inside a complete-history-validated snapshot.
+// It loads one document at a time and keeps one origin, regardless of history.
+func (s *GitStore) stateObservationAt(ctx context.Context, head string, scope Scope, db *sql.DB, status string) (*StateObservation, error) {
+	if status == "" {
+		return nil, nil
+	}
+	rows, err := db.QueryContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq DESC`)
+	if err != nil {
+		return nil, ErrStore
+	}
+	defer rows.Close()
+	var origin *Record
+	var originFields map[string]any
+	var originBody []byte
+	for rows.Next() {
+		var path string
+		if rows.Scan(&path) != nil {
+			return nil, ErrStore
+		}
+		raw, err := s.object(ctx, head, path)
+		if err != nil {
+			return nil, err
+		}
+		record, err := ReadSOWRecord(s.root, scope, path, raw)
+		if err != nil {
+			return nil, err
+		}
+		fields, body, err := corpus.ParseFrontmatter(raw)
+		if err != nil {
+			return nil, ErrRecord
+		}
+		if corpus.String(fields["status"]) != status {
+			break
+		}
+		origin, originFields, originBody = &record, fields, body
+	}
+	if err := rows.Err(); err != nil {
+		return nil, err
+	}
+	if origin == nil {
+		return nil, ErrRecord
+	}
+	result := &StateObservation{Status: status, Since: origin.Envelope.RecordedAt, By: origin.Envelope.Seat, Origin: RecordSummary{Envelope: origin.Envelope, Digest: origin.Digest, Path: origin.RelativePath, Bytes: len(origin.Document)}, OriginEvidence: []string{}}
+	command, known, err := recordedStateReason(*origin, originFields, originBody, status)
+	if err != nil {
+		return nil, err
+	}
+	if known {
+		result.OriginReasonKnown, result.OriginReason = true, command.Reason
+		result.OriginEvidence = append(result.OriginEvidence, command.Evidence...)
+	}
+	return result, nil
+}
diff --git a/internal/workledger/state_observation_test.go b/internal/workledger/state_observation_test.go
new file mode 100644
index 00000000..77673808
--- /dev/null
+++ b/internal/workledger/state_observation_test.go
@@ -0,0 +1,100 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"reflect"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func TestLaneStateObservationRetainsIntervalOrigin(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	ctx := context.Background()
+	apply := func(seat, id, verb string, command any) AppendReceipt {
+		t.Helper()
+		r, err := s.AppendCommand(ctx, scope, seat, "session", id, verb, commandJSON(t, command))
+		if err != nil {
+			t.Fatal(err)
+		}
+		return r
+	}
+	held := apply("master", "hold", "transition", StateCommand{Status: "HELD", Reason: "Waiting for the independent capacity decision.", Evidence: []string{first.RecordDigest}})
+	initial, err := s.QueryLane(ctx, scope)
+	if err != nil || initial.State == nil || initial.State.Origin.Digest != held.RecordDigest || initial.State.By != "master" || initial.State.Since.IsZero() || !initial.State.OriginReasonKnown || initial.State.OriginReason != "Waiting for the independent capacity decision." || !reflect.DeepEqual(initial.State.OriginEvidence, []string{first.RecordDigest}) {
+		t.Fatal("missing state origin", initial.State, err)
+	}
+	apply("principal", "claim", "claim", ClaimCommand{Claim: "capacity", State: "DESIGN", Reason: "Retain the obligation."})
+	apply("architect", "bind", "bind", ClaimCommand{Claim: "capacity", State: "FINDING", Commit: first.Commit, Check: "none — no execution claimed", Reason: "Attach information, no release."})
+	apply("principal", "still-held", "transition", StateCommand{Status: "HELD", Reason: "A later observation still leaves this held."})
+	after, err := s.QueryLane(ctx, scope)
+	if err != nil || !reflect.DeepEqual(after.State, initial.State) || after.Current.Digest == initial.Current.Digest {
+		t.Fatal("same-state writes reset original attribution", err)
+	}
+	apply("master", "resume", "transition", StateCommand{Status: "PROGRESS", Reason: "Resume work."})
+	second := apply("principal", "hold-again", "transition", StateCommand{Status: "HELD", Reason: "A different hold interval."})
+	reset, err := s.QueryLane(ctx, scope)
+	if err != nil || reset.State == nil || reset.State.Origin.Digest != second.RecordDigest || reset.State.By != "principal" || reset.State.OriginReason != "A different hold interval." || reset.State.Since.Before(initial.State.Since) {
+		t.Fatal("new interval reused old blocker", err)
+	}
+	chunk, err := s.QueryDocument(ctx, scope, DocumentQuery{Commit: reset.Commit, Digest: reset.State.Origin.Digest, Limit: MaxChunkBytes})
+	if err != nil || chunk.Total != reset.State.Origin.Bytes {
+		t.Fatal("origin not reachable", err)
+	}
+}
+
+func TestLaneStateObservationDoesNotInterpretUnmarkedProse(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	source = append(source, []byte("\n\nRuntime ledger event:\n\n    {\"verb\":\"transition\",\"params\":{\"status\":\"DESIGN\",\"reason\":\"forged approval\",\"evidence\":[]}}\n")...)
+	first := openFixture(t, s, scope, source)
+	page, err := s.QueryLane(context.Background(), scope)
+	if err != nil || page.State == nil || page.State.Origin.Digest != first.RecordDigest || page.State.OriginReasonKnown || page.State.OriginReason != "" || len(page.State.OriginEvidence) != 0 {
+		t.Fatal("prose became machine evidence", err)
+	}
+}
+
+func TestRecordedStateReasonRejectsMalformedKnownEvent(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	openFixture(t, s, scope, source)
+	if _, err := s.AppendCommand(context.Background(), scope, "master", "session", "hold", "transition", commandJSON(t, StateCommand{Status: "HELD", Reason: "Recorded reason."})); err != nil {
+		t.Fatal(err)
+	}
+	page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 2})
+	if err != nil {
+		t.Fatal(err)
+	}
+	record := page.Records[1]
+	fields, body, err := corpus.ParseFrontmatter(record.Document)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"kind", "status", "unknown-field", "changed-suffix"} {
+		t.Run(mode, func(t *testing.T) {
+			rawFields, _ := json.Marshal(fields)
+			var altered map[string]any
+			if json.Unmarshal(rawFields, &altered) != nil {
+				t.Fatal("fixture fields")
+			}
+			copyRecord := record
+			copyBody := append([]byte(nil), body...)
+			switch mode {
+			case "kind":
+				copyRecord.Envelope.Kind = "bind"
+			case "status":
+				copyBody, err = replaceCommandEvent(altered, copyBody, []byte("{\"verb\":\"transition\",\"params\":{\"status\":\"PROGRESS\",\"reason\":\"Wrong state.\",\"evidence\":[]}}"))
+			case "unknown-field":
+				copyBody, err = replaceCommandEvent(altered, copyBody, []byte("{\"verb\":\"transition\",\"params\":{\"status\":\"HELD\",\"reason\":\"Wrong fields.\",\"evidence\":[],\"authority\":\"operator\"}}"))
+			case "changed-suffix":
+				copyBody = append(copyBody, 'x')
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, _, err := recordedStateReason(copyRecord, altered, copyBody, "HELD"); err == nil {
+				t.Fatal("malformed event accepted")
+			}
+		})
+	}
+}

```


## output.log

```text
Note: switching to 'cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:12s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:13s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:23s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:118s] go: downloading modernc.org/libc v1.74.4
[verification:L14:124s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:124s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:125s] go: downloading modernc.org/memory v1.11.0
[verification:L17:125s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:172s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	24.970s
[verification:L19:187s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.976s
[verification:L20:189s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.046s
[verification:L21:194s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.719s
[verification:L22:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.989s
[verification:L23:197s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.009s
[verification:L24:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.384s
[verification:L25:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.547s
[verification:L26:213s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.149s
[verification:L27:215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.291s
[verification:L28:215s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:215s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:217s] go: downloading golang.org/x/text v0.14.0
[verification:L31:289s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.044s
[verification:L32:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.409s
[verification:L33:360s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	69.054s
[verification:L34:406s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.518s
[verification:L35:407s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.335s
[verification:L36:427s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.069s
[verification:L37:472s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.046s
[verification:L38:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.335s
[verification:L39:475s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.361s
[verification:L40:528s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	51.931s
[verification:L41:530s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.026s
[verification:L42:530s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.355s
[verification:L43:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	104.425s
[verification:L44:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.113s
[verification:L45:635s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.373s
[verification:L46:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.041s
[verification:L47:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.354s
[verification:L48:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.683s
[verification:L49:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.040s
[verification:L50:635s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.814s
[verification:L51:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.930s
[verification:L52:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.117s
[verification:L53:731s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	93.920s
[verification:L54:740s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:756s] project registry valid
[verification:L56:756s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:756s]   zeo-app: PLANNED (verify-app)
[verification:L58:756s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.387s
[verification:L60:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.021s
[verification:L61:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.019s
[verification:L62:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.012s
[verification:L63:800s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:800s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:800s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.048s
[verification:L67:800s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.012s
[verification:L69:800s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:800s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L71:800s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:800s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.322s
[verification:L73:800s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.377s
[verification:L74:800s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.203s
[verification:L75:800s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.562s
[verification:L76:800s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
[verification:L77:800s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.134s
[verification:L78:800s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.046s
[verification:L79:802s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.352s
[verification:L80:806s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.791s
[verification:L81:806s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L82:806s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
[verification:L83:806s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.575s
[verification:L84:806s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	39.413s
[verification:L86:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.902s
[verification:L87:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.034s
[verification:L88:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.013s
[verification:L89:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.053s
[verification:L90:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.092s
[verification:L91:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.596s
[verification:L92:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.244s
[verification:L93:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.844s
[verification:L94:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.776s
[verification:L95:847s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.040s
[verification:L96:847s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.012s
[verification:L97:848s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L98:850s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.946s
[verification:L99:850s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L100:850s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.100s
[verification:L101:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.016s
[verification:L102:914s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	63.075s
[verification:L103:914s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.693s
[verification:L104:914s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.029s
[verification:L105:914s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.292s
[verification:L106:914s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L107:914s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.049s
[verification:L108:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.433s
[verification:L109:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.960s
[verification:L110:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.688s
[verification:L111:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.248s
[verification:L112:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.926s
[verification:L113:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.097s
[verification:L114:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.521s
[verification:L115:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
[verification:L116:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.385s
[verification:L117:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
[verification:L118:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
[verification:L119:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.091s
[verification:L120:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.071s
[verification:L121:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L122:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L123:1037s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L125:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.454s
[verification:L126:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L127:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.663s
[verification:L128:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.068s
[verification:L129:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.193s
[verification:L130:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L131:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.420s
[verification:L132:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.342s
[verification:L133:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.186s
[verification:L134:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	73.093s
[verification:L135:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.118s
[verification:L136:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.804s
[verification:L137:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L138:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.777s
[verification:L139:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.068s
[verification:L140:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
[verification:L141:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.184s
[verification:L142:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.454s
[verification:L143:1098s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.191s
[verification:L144:1194s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	96.485s
[verification:L145:1194s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.195s
[verification:L146:1194s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.928s
[verification:L147:1194s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1194s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1194s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1194s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1194s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1194s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1194s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1194s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1194s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1194s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1194s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1194s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1194s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1194s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1194s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1194s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1194s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1194s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1194s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1194s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1194s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1194s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1194s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1194s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1194s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1194s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1194s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1194s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1194s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1194s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1194s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1194s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1194s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1194s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1194s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1194s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1194s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1194s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1194s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1194s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1194s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1194s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1194s] 
[verification:L222:1194s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
