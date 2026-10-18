# #717/#719 historical lane preservation qualification

Published head8f37079345436d7536a707e33a784a261998fb44, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

Deleting a whole lane or a coherent tail previously could produce an empty or shorter valid current index. The store now compares historically added SOW/EVENT paths and Git blobs with the complete current validated index at one immutable snapshot. Missing or changed records refuse reads and appends, including referenced lanes. Rulings retain their paired SOW transaction/origin checks. Complete root/merge ancestry is streamed with bounded tokens; shallow or unavailable history refuses, and graft/replacement/commit-graph shortcuts cannot hide additions. Full offline clones need no fetch. This proves snapshot preservation, not remote freshness or absence of every intermediate modification/restoration.

Full isolated zeoci PASSED2026-09-22T11:07:44.542311Z–11:24:59.662489Z. Request8d900ed1bf9fc287ad726dd55fcd6d499713812acf38357d22eecc772dc11e01; plan ci-review-8f370793-v1 digest86db8c3c1c709f9d24b4099d87418c9157d2dbaa4f08be4ea335f4d377f5a3c4. SourceSHA256918ba4922e3ad7a8c002249db5ba33472bf0231fba4757bdd17025051280a47a; output28830bytes SHA256c29ec8ed4ba1247b6351ae4714a451575ae60415b19e0d399a37a77f16c3ed9c.

Focused historical/lane/state/learning tests26.459s, actual managed socket8.175s; all other focused suites, repeated ruling completion,13race packages,sixDarwin cross-compiles and make verify GREEN passed. Regression fixtures cover whole/tail deletion, append refusal after loss, shallow/graft refusal, root/both merge parents/old snapshot,40/64-character IDs and malformed/truncated/oversized NUL grammar. Existing full tests cover reference closure, offline clones and ruling transactions. Native execution acceptance is not claimed.

Qualified signature and exact source/output hashes and size verified. External retained-8d900ed1/guest.tar.gz SHA256c11f1ab471fc8d3c69065f6c240b0f0beaf1f935209a4793ca71d729be6b70ec: source byte-identical,outcome0,worker28250bytes exactly matches signed output suffix. Fresh capacity/clock/capability/pins passed. Post11:26:12Z NTP synchronized/noCAP_SYS_TIME/idle; qualified retirement11:26:36.629503Z.

Receipt-bound PUBLISHED sha256:8793220530a41108cb6b3118cce128959a4e69a407245ffd596069b1bfbaf899; independent GitHub ref exact. GitHub reports ci/woodpecker/pr/runtime-go-v1 pending at https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/92/1. Provider terminal success and current-head runtime App attestation are not established.

Both issues remain incomplete. Inventory576aea39 is separately under isolated qualification, unpublished. Admitted blocked-work disclosure/current next-actor policy, complete lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration and remaining cost/native/recovery/operator acceptance remain. No merge, activation or reserved operator act occurred.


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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason\" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-8f370793-v1",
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
{"schema":"zeo.ci-request/v1","id":"8d900ed1bf9fc287ad726dd55fcd6d499713812acf38357d22eecc772dc11e01","plan_id":"ci-review-8f370793-v1","plan_digest":"86db8c3c1c709f9d24b4099d87418c9157d2dbaa4f08be4ea335f4d377f5a3c4","repository":"rodriveracom/zero-employee","head_sha":"8f37079345436d7536a707e33a784a261998fb44","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"918ba4922e3ad7a8c002249db5ba33472bf0231fba4757bdd17025051280a47a","generation":"ledgerhistorypreservation1","created_at":"2026-09-22T11:07:38.201133Z"}

```


## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8d900ed1bf9fc287ad726dd55fcd6d499713812acf38357d22eecc772dc11e01","plan_id":"ci-review-8f370793-v1","plan_digest":"86db8c3c1c709f9d24b4099d87418c9157d2dbaa4f08be4ea335f4d377f5a3c4","repository":"rodriveracom/zero-employee","head_sha":"8f37079345436d7536a707e33a784a261998fb44","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"918ba4922e3ad7a8c002249db5ba33472bf0231fba4757bdd17025051280a47a","generation":"ledgerhistorypreservation1","created_at":"2026-09-22T11:07:38.201133Z"},"plan_digest":"86db8c3c1c709f9d24b4099d87418c9157d2dbaa4f08be4ea335f4d377f5a3c4","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T11:07:44.542311Z","completed_at":"2026-09-22T11:24:59.662489Z","log_digest":"c29ec8ed4ba1247b6351ae4714a451575ae60415b19e0d399a37a77f16c3ed9c","log_bytes":28830,"signature":"2BzHX1LOxuKGXDRVD8k2T8CjkESaCXNfmqZ2CxAt8b/rJHzk0aGl2p+VBryz+ozID37NQQKXz+l5C6Mhp6dRDw=="}
```


## preflight.txt

```text
Tue Sep 22 11:07:25 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889700   1315164      94% /
/dev/vdb1         40971488 15177448  23680608      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

```


## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450979684   8198552    99%    /System/Volumes/Data

```


## post-clock.txt

```text
Tue Sep 22 11:26:12 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972320   1232544      94% /
/dev/vdb1         40971488 15177460  23680596      40% /var/lib/docker

```


## retirement.json

```text
{"request_id":"8d900ed1bf9fc287ad726dd55fcd6d499713812acf38357d22eecc772dc11e01","receipt_digest":"8793220530a41108cb6b3118cce128959a4e69a407245ffd596069b1bfbaf899","retired_at":"2026-09-22T11:26:36.629503Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```


## archive.sha256

```text
c11f1ab471fc8d3c69065f6c240b0f0beaf1f935209a4793ca71d729be6b70ec  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-8d900ed1/guest.tar.gz

```


## publication.json

```text
{"receipt_digest":"sha256:8793220530a41108cb6b3118cce128959a4e69a407245ffd596069b1bfbaf899","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"8d900ed1bf9fc287ad726dd55fcd6d499713812acf38357d22eecc772dc11e01","sha":"8f37079345436d7536a707e33a784a261998fb44","state":"PUBLISHED"}

```


## remote-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"8f37079345436d7536a707e33a784a261998fb44","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/8f37079345436d7536a707e33a784a261998fb44"}}
```


## github-status-published.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/8f37079345436d7536a707e33a784a261998fb44","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54659239047,"node_id":"SC_kwDOTyiKvc8AAAAMufHMhw","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/92/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T11:27:06Z","updated_at":"2026-09-22T11:27:06Z"}],"sha":"8f37079345436d7536a707e33a784a261998fb44","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/8f37079345436d7536a707e33a784a261998fb44","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/8f37079345436d7536a707e33a784a261998fb44/status"}
```


## source-delta.patch

```text
diff --git a/docs/work-ledger-lane-query.md b/docs/work-ledger-lane-query.md
index 367a85cc..4c3fceef 100644
--- a/docs/work-ledger-lane-query.md
+++ b/docs/work-ledger-lane-query.md
@@ -47,3 +47,13 @@ This is one charter's lane view, not organization-wide discovery, a blocked-work
 query or the final lifecycle projection. The runtime boot consumer, scheduled
 distillation packages, doctrine selection and measured complete boot-read bound
 remain separate work. Bounded metadata alone does not prove those requirements.
+
+Lane validation also checks additions in the selected commit's complete Git
+ancestry against the current validated record blobs. Deleting an entire lane
+or a tail cannot turn retained history into an empty or shorter valid response.
+This applies to appends as well as reads and referenced lanes. Shallow or
+unavailable ancestry refuses; replacement objects, grafts and commit-graph
+shortcuts cannot hide additions. A full offline clone needs no network fetch.
+The check proves preservation at that selected snapshot, not remote freshness
+or organization-wide scope discovery. It does not claim that no intermediate
+commit ever modified and later restored a record.
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 6bbb8ec5..69810695 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -480,13 +480,13 @@ func (s *GitStore) withLaneIndexRaw(ctx context.Context, head string, scope Scop
 	}
 	defer db.Close()
 	db.SetMaxOpenConns(1)
-	if _, err := db.ExecContext(ctx, `CREATE TABLE records(seq INTEGER PRIMARY KEY CHECK(seq>0), digest TEXT UNIQUE NOT NULL, previous TEXT NOT NULL, operation TEXT UNIQUE NOT NULL, path TEXT NOT NULL, seconds INTEGER NOT NULL, nanos INTEGER NOT NULL, rev INTEGER NOT NULL, kind TEXT NOT NULL, sow_previous TEXT NOT NULL, transaction_id TEXT NOT NULL, ordinal INTEGER NOT NULL)`); err != nil {
+	if _, err := db.ExecContext(ctx, `CREATE TABLE records(seq INTEGER PRIMARY KEY CHECK(seq>0), digest TEXT UNIQUE NOT NULL, previous TEXT NOT NULL, operation TEXT UNIQUE NOT NULL, path TEXT NOT NULL, seconds INTEGER NOT NULL, nanos INTEGER NOT NULL, rev INTEGER NOT NULL, kind TEXT NOT NULL, sow_previous TEXT NOT NULL, transaction_id TEXT NOT NULL, ordinal INTEGER NOT NULL, git_blob TEXT NOT NULL)`); err != nil {
 		return nil, nil, ErrStore
 	}
 	prefix := fmt.Sprintf("%s-SOW-%02d-", scope.Stream, scope.Number)
 	eventPrefix := fmt.Sprintf("%s-EVENT-%02d-", scope.Stream, scope.Number)
 	dir := filepath.ToSlash(filepath.Join("projects", scope.Project, "sow", scope.Stream))
-	insert := func(path string, data []byte) error {
+	insert := func(path, blob string, data []byte) error {
 		record, err := ReadRecord(s.root, scope, path, data)
 		if err != nil || record.Envelope.RequestDigest == "" || record.Envelope.Sequence > math.MaxInt64 {
 			return ErrRecord
@@ -511,7 +511,7 @@ func (s *GitStore) withLaneIndexRaw(ctx context.Context, head string, scope Scop
 			}
 			sowPrevious = record.Envelope.sowPredecessor()
 		}
-		_, err = db.ExecContext(ctx, `INSERT INTO records VALUES(?,?,?,?,?,?,?,?,?,?,?,?)`, record.Envelope.Sequence, record.Digest, record.Envelope.Previous, record.Envelope.OperationID, path, record.Envelope.RecordedAt.Unix(), record.Envelope.RecordedAt.Nanosecond(), rev, record.Envelope.Kind, sowPrevious, transaction, ordinal)
+		_, err = db.ExecContext(ctx, `INSERT INTO records VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)`, record.Envelope.Sequence, record.Digest, record.Envelope.Previous, record.Envelope.OperationID, path, record.Envelope.RecordedAt.Unix(), record.Envelope.RecordedAt.Nanosecond(), rev, record.Envelope.Kind, sowPrevious, transaction, ordinal, blob)
 		if err != nil {
 			return ErrRecord
 		}
@@ -528,7 +528,7 @@ func (s *GitStore) withLaneIndexRaw(ctx context.Context, head string, scope Scop
 		if err != nil {
 			return err
 		}
-		return insert(path, data)
+		return insert(path, blob, data)
 	})
 	if err != nil {
 		return nil, nil, err
@@ -551,6 +551,9 @@ func (s *GitStore) withLaneIndexRaw(ctx context.Context, head string, scope Scop
 	if err := s.validateRulingTransactions(ctx, head, scope, db); err != nil {
 		return nil, nil, err
 	}
+	if err := s.validateHistoricalLane(ctx, head, scope, db); err != nil {
+		return nil, nil, err
+	}
 	return use(db, maxSeq)
 }
 
diff --git a/internal/workledger/history_preservation.go b/internal/workledger/history_preservation.go
new file mode 100644
index 00000000..db7fbf7f
--- /dev/null
+++ b/internal/workledger/history_preservation.go
@@ -0,0 +1,124 @@
+package workledger
+
+import (
+	"bufio"
+	"context"
+	"database/sql"
+	"errors"
+	"fmt"
+	"io"
+	"path/filepath"
+	"strings"
+)
+
+var ErrHistory = errors.New("workledger.history_unavailable")
+
+// validateHistoricalLane prevents deletion of a complete lane or a suffix from
+// being mistaken for a shorter valid history. The disposable current index has
+// already validated canonical record bytes; historical Git blob identity must
+// still match it. Rulings are bound to their retained SOW transaction member by
+// the existing transaction validator. This supplies no remote freshness proof.
+func (s *GitStore) validateHistoricalLane(ctx context.Context, head string, scope Scope, db *sql.DB) error {
+	shallow, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--is-shallow-repository")
+	if err != nil || strings.TrimSpace(string(shallow)) != "false" {
+		return ErrHistory
+	}
+	dir := filepath.ToSlash(filepath.Join("projects", scope.Project, "sow", scope.Stream))
+	sowPrefix := fmt.Sprintf("%s-SOW-%02d-", scope.Stream, scope.Number)
+	eventPrefix := fmt.Sprintf("%s-EVENT-%02d-", scope.Stream, scope.Number)
+	return s.walkHistoricalAdditions(ctx, head, dir, func(path, mode, blob string) error {
+		name := filepath.Base(path)
+		if !strings.HasPrefix(name, sowPrefix) && !strings.HasPrefix(name, eventPrefix) {
+			return nil
+		}
+		if filepath.ToSlash(filepath.Dir(path)) != dir || mode != "100644" {
+			return ErrRecord
+		}
+		var current string
+		if err := db.QueryRowContext(ctx, `SELECT git_blob FROM records WHERE path=?`, path).Scan(&current); err != nil || current != blob {
+			return ErrRecord
+		}
+		return nil
+	})
+}
+
+// walkHistoricalAdditions streams complete reachable history, including root
+// and merge additions, with bounded tokens. It disables graft/replacement and
+// commit-graph shortcuts so ancestry comes from the immutable commit objects.
+// It never fetches missing objects. Callers hold the checkout lock and pin head.
+func (s *GitStore) walkHistoricalAdditions(ctx context.Context, head, dir string, visit func(string, string, string) error) error {
+	if err := s.verifyGit(); err != nil {
+		return err
+	}
+	ctx, cancel := context.WithCancel(ctx)
+	defer cancel()
+	cmd := s.command(ctx, []string{"GIT_GRAFT_FILE=/dev/null"}, "-c", "core.commitGraph=false", "log", "--root", "--full-history", "--diff-merges=separate", "--no-renames", "--no-ext-diff", "--no-textconv", "--diff-filter=A", "--raw", "-r", "--no-abbrev", "-z", "--format=%H", head, "--", dir)
+	pipe, err := cmd.StdoutPipe()
+	if err != nil {
+		return ErrHistory
+	}
+	cmd.Stderr = &boundedOutput{limit: 8192}
+	if err := cmd.Start(); err != nil {
+		return ErrHistory
+	}
+	result := readHistoricalAdditions(pipe, visit)
+	if result != nil {
+		cancel()
+	}
+	waitErr := cmd.Wait()
+	if ctx.Err() != nil && result == nil {
+		return ctx.Err()
+	}
+	if result != nil {
+		return result
+	}
+	if waitErr != nil {
+		return ErrHistory
+	}
+	return nil
+}
+
+func readHistoricalAdditions(input io.Reader, visit func(string, string, string) error) error {
+	reader := bufio.NewReaderSize(input, 8192)
+	objectLength := 0
+	for {
+		token, err := reader.ReadSlice(0)
+		if err == io.EOF && len(token) == 0 {
+			return nil
+		}
+		if err != nil {
+			return ErrHistory
+		}
+		value := strings.TrimLeft(string(token[:len(token)-1]), "\n")
+		if value == "" {
+			continue
+		}
+		if gitObjectID.MatchString(value) {
+			if objectLength != 0 && objectLength != len(value) {
+				return ErrHistory
+			}
+			objectLength = len(value)
+			continue
+		}
+		parts := strings.Fields(value)
+		if objectLength == 0 || len(parts) != 5 || parts[0] != ":000000" || !gitObjectID.MatchString(parts[2]) || !gitObjectID.MatchString(parts[3]) || len(parts[3]) != objectLength || parts[2] != strings.Repeat("0", objectLength) || parts[3] == parts[2] || parts[4] != "A" {
+			return ErrHistory
+		}
+		switch parts[1] {
+		case "100644", "100755", "120000", "160000":
+		default:
+			return ErrHistory
+		}
+		pathToken, err := reader.ReadSlice(0)
+		if err != nil {
+			return ErrHistory
+		}
+		path := string(pathToken[:len(pathToken)-1])
+		if !filepath.IsLocal(path) || filepath.ToSlash(filepath.Clean(path)) != path {
+			return ErrHistory
+		}
+		if err := visit(path, parts[1], parts[3]); err != nil {
+			return err
+		}
+	}
+}
diff --git a/internal/workledger/history_preservation_test.go b/internal/workledger/history_preservation_test.go
new file mode 100644
index 00000000..ae7464e2
--- /dev/null
+++ b/internal/workledger/history_preservation_test.go
@@ -0,0 +1,139 @@
+package workledger
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+)
+
+func TestHistoricalLaneDeletionRefusesReadsAndAppend(t *testing.T) {
+	for _, whole := range []bool{false, true} {
+		t.Run(map[bool]string{false: "tail", true: "whole"}[whole], func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			second, err := s.AppendSOW(context.Background(), scope, "master", transition("second"), appendMarker("second"))
+			if err != nil {
+				t.Fatal(err)
+			}
+			paths := []string{second.RecordPath}
+			if whole {
+				paths = append(paths, first.RecordPath)
+			}
+			storeGit(t, s.root, append([]string{"rm", "--"}, paths...)...)
+			storeGit(t, s.root, "commit", "-m", "Remove immutable history")
+			if _, err := s.QueryLane(context.Background(), scope); !errors.Is(err, ErrRecord) {
+				t.Fatal("lost history accepted", err)
+			}
+			if _, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1}); !errors.Is(err, ErrRecord) {
+				t.Fatal("shortened chain accepted", err)
+			}
+			called := false
+			_, err = s.AppendSOW(context.Background(), scope, "master", transition("after-loss"), func(*Record) ([]byte, error) { called = true; return source, nil })
+			if !errors.Is(err, ErrRecord) || called {
+				t.Fatal("append passed lost history", called, err)
+			}
+		})
+	}
+}
+
+func TestHistoricalLaneShallowRefuses(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	if err := os.WriteFile(filepath.Join(s.root, ".git", "shallow"), []byte(first.Commit+"\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.QueryLane(context.Background(), scope); !errors.Is(err, ErrHistory) {
+		t.Fatal("shallow history accepted", err)
+	}
+}
+
+func TestHistoricalLaneGraftCannotHideDeletedRecord(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	storeGit(t, s.root, "rm", "--", first.RecordPath)
+	storeGit(t, s.root, "commit", "-m", "Delete lane")
+	head := storeGit(t, s.root, "rev-parse", "HEAD")
+	if err := os.WriteFile(filepath.Join(s.root, ".git", "info", "grafts"), []byte(head+"\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.QueryLane(context.Background(), scope); !errors.Is(err, ErrRecord) {
+		t.Fatal("graft hid deleted lane", err)
+	}
+}
+
+func TestHistoricalAdditionsParser(t *testing.T) {
+	for _, size := range []int{40, 64} {
+		commit, blob, zero := strings.Repeat("a", size), strings.Repeat("b", size), strings.Repeat("0", size)
+		raw := commit + "\x00\n:000000 100644 " + zero + " " + blob + " A\x00projects/test/record.md\x00"
+		count := 0
+		visit := func(path, mode, id string) error {
+			count++
+			if path != "projects/test/record.md" || mode != "100644" || id != blob {
+				t.Fatal(path, mode, id)
+			}
+			return nil
+		}
+		if err := readHistoricalAdditions(strings.NewReader(raw+raw), visit); err != nil || count != 2 {
+			t.Fatal("root/merge grammar", count, err)
+		}
+		for _, bad := range []string{
+			raw[:len(raw)-1],
+			strings.Replace(raw, "100644", "100600", 1),
+			strings.Replace(raw, " A\x00", " M\x00", 1),
+			strings.Replace(raw, zero, commit, 1),
+			strings.Replace(raw, blob, zero, 1),
+			strings.Replace(raw, "projects/test/record.md", "../escape", 1),
+			strings.Replace(raw, "projects/test/record.md", strings.Repeat("x", 8193), 1),
+			raw + "truncated",
+		} {
+			if err := readHistoricalAdditions(strings.NewReader(bad), func(string, string, string) error { return nil }); !errors.Is(err, ErrHistory) {
+				t.Fatal("malformed history accepted", err)
+			}
+		}
+		sentinel := errors.New("stop")
+		if err := readHistoricalAdditions(strings.NewReader(raw), func(string, string, string) error { return sentinel }); err != sentinel {
+			t.Fatal("visitor error lost", err)
+		}
+	}
+	if err := readHistoricalAdditions(strings.NewReader(""), func(string, string, string) error { t.Fatal("empty visit"); return nil }); err != nil {
+		t.Fatal(err)
+	}
+}
+
+func TestHistoricalAdditionsWalksRootAndBothMergeParents(t *testing.T) {
+	s, _, _ := storeFixture(t)
+	root := storeGit(t, s.root, "rev-parse", "HEAD")
+	storeGit(t, s.root, "checkout", "-b", "side")
+	if err := os.WriteFile(filepath.Join(s.root, "side.md"), []byte("side\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, s.root, "add", "side.md")
+	storeGit(t, s.root, "commit", "-m", "Side addition")
+	storeGit(t, s.root, "checkout", "ledger")
+	if err := os.WriteFile(filepath.Join(s.root, "main.md"), []byte("main\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, s.root, "add", "main.md")
+	storeGit(t, s.root, "commit", "-m", "Main addition")
+	storeGit(t, s.root, "merge", "--no-ff", "side", "-m", "Merge both histories")
+	head := storeGit(t, s.root, "rev-parse", "HEAD")
+	found := map[string]bool{}
+	if err := s.walkHistoricalAdditions(context.Background(), head, ".", func(path, mode, blob string) error { found[path] = true; return nil }); err != nil {
+		t.Fatal(err)
+	}
+	for _, path := range []string{"README.md", "side.md", "main.md"} {
+		if !found[path] {
+			t.Fatal("missing reachable addition", path, found)
+		}
+	}
+	found = map[string]bool{}
+	if err := s.walkHistoricalAdditions(context.Background(), root, ".", func(path, mode, blob string) error { found[path] = true; return nil }); err != nil {
+		t.Fatal(err)
+	}
+	if len(found) != 1 || !found["README.md"] {
+		t.Fatal("snapshot crossed into future", found)
+	}
+}
diff --git a/internal/workledger/ruling_history.go b/internal/workledger/ruling_history.go
index f0729c9c..e5cc479e 100644
--- a/internal/workledger/ruling_history.go
+++ b/internal/workledger/ruling_history.go
@@ -27,7 +27,7 @@ func isSOWKind(kind string) bool {
 	}
 }
 
-func (s *GitStore) indexRulingRecords(ctx context.Context, head string, scope Scope, insert func(string, []byte) error) error {
+func (s *GitStore) indexRulingRecords(ctx context.Context, head string, scope Scope, insert func(string, string, []byte) error) error {
 	return s.walkTree(ctx, head, "ruling", func(path, blob string) error {
 		if !strings.HasPrefix(filepath.Base(path), "RULING-") {
 			return nil
@@ -59,7 +59,7 @@ func (s *GitStore) indexRulingRecords(ctx context.Context, head string, scope Sc
 		if !reflect.DeepEqual(e.Scope, scope) {
 			return nil
 		}
-		return insert(path, data)
+		return insert(path, blob, data)
 	})
 }
 

```


## output.log

```text
Note: switching to '8f37079345436d7536a707e33a784a261998fb44'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "8f37079345436d7536a707e33a784a261998fb44"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:1s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:6s] go: downloading modernc.org/libc v1.74.4
[verification:L14:11s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:11s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:12s] go: downloading modernc.org/memory v1.11.0
[verification:L17:12s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:59s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	26.459s
[verification:L19:75s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	8.175s
[verification:L20:76s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.048s
[verification:L21:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.731s
[verification:L22:84s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.975s
[verification:L23:85s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.015s
[verification:L24:95s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.378s
[verification:L25:100s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.510s
[verification:L26:101s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.149s
[verification:L27:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.295s
[verification:L28:103s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:103s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:103s] go: downloading golang.org/x/text v0.14.0
[verification:L31:110s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.039s
[verification:L32:112s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.405s
[verification:L33:186s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	73.749s
[verification:L34:234s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	47.986s
[verification:L35:236s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.328s
[verification:L36:256s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.101s
[verification:L37:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	46.392s
[verification:L38:304s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.237s
[verification:L39:305s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.367s
[verification:L40:360s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	54.616s
[verification:L41:363s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.019s
[verification:L42:363s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.351s
[verification:L43:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	106.792s
[verification:L44:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.110s
[verification:L45:470s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.372s
[verification:L46:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.037s
[verification:L47:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.127s
[verification:L48:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.944s
[verification:L49:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.035s
[verification:L50:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.773s
[verification:L51:512s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.287s
[verification:L52:512s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.156s
[verification:L53:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	94.734s
[verification:L54:576s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:592s] project registry valid
[verification:L56:592s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:592s]   zeo-app: PLANNED (verify-app)
[verification:L58:592s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.365s
[verification:L60:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
[verification:L61:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.012s
[verification:L62:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.011s
[verification:L63:636s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:636s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:636s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.046s
[verification:L67:636s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.024s
[verification:L69:636s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:636s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L71:636s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:636s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.325s
[verification:L73:636s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.356s
[verification:L74:636s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.147s
[verification:L75:636s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.534s
[verification:L76:636s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
[verification:L77:636s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.158s
[verification:L78:636s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.052s
[verification:L79:637s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.353s
[verification:L80:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.768s
[verification:L81:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
[verification:L82:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L83:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.580s
[verification:L84:642s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.761s
[verification:L86:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.931s
[verification:L87:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.034s
[verification:L88:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.007s
[verification:L89:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.031s
[verification:L90:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.128s
[verification:L91:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.478s
[verification:L92:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.268s
[verification:L93:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.934s
[verification:L94:681s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.541s
[verification:L95:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.041s
[verification:L96:682s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.008s
[verification:L97:683s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L98:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.885s
[verification:L99:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.018s
[verification:L100:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.084s
[verification:L101:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.015s
[verification:L102:749s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	62.918s
[verification:L103:749s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.683s
[verification:L104:749s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.028s
[verification:L105:749s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.267s
[verification:L106:749s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L107:749s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.094s
[verification:L108:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.390s
[verification:L109:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.955s
[verification:L110:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.650s
[verification:L111:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.242s
[verification:L112:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.931s
[verification:L113:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.092s
[verification:L114:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.636s
[verification:L115:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
[verification:L116:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.411s
[verification:L117:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L118:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L119:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.094s
[verification:L120:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.062s
[verification:L121:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L122:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.017s
[verification:L123:872s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L125:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.473s
[verification:L126:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L127:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.678s
[verification:L128:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.075s
[verification:L129:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.208s
[verification:L130:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.044s
[verification:L131:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.361s
[verification:L132:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.386s
[verification:L133:872s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.139s
[verification:L134:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	76.902s
[verification:L135:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.117s
[verification:L136:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.885s
[verification:L137:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L138:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.779s
[verification:L139:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.075s
[verification:L140:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.093s
[verification:L141:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.015s
[verification:L142:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.480s
[verification:L143:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.201s
[verification:L144:1032s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	100.179s
[verification:L145:1032s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.143s
[verification:L146:1032s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.945s
[verification:L147:1033s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1033s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1033s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1033s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1033s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1033s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1033s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1033s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1033s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1033s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1033s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1033s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1033s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1033s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1033s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1033s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1033s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1033s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1033s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1033s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1033s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1033s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1033s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1033s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1033s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1033s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1033s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1033s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1033s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1033s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1033s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1033s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1033s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1033s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1033s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1033s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1033s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1033s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1033s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1033s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1033s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1033s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1033s] 
[verification:L222:1033s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
