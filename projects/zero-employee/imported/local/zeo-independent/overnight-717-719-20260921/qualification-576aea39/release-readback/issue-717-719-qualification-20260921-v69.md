# #717/#719 retained lane inventory qualification

Published head 576aea39cf734f0e89a62893ea8717dd5c67869e, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

QueryLanes derives runtime scopes from current records and all reachable historical additions at one immutable Git snapshot. A private disposable disk index deduplicates records and holds verified lane pages. Every discovered lane and reference closure is validated before selection, including unreturned lanes and lanes outside the requested project. Deleted or replaced scope history cannot silently vanish. Malformed recognized runtime records and incomplete/shallow ancestry refuse. Legacy unmarked documents do not become invented runtime charters.

Pages contain at most eight lanes within the existing wire budget. Ordering is project/stream/number. Continuations bind the exact commit, project and verified preceding lane; later writes cannot change old pages. Full offline clones rebuild identical views. This is currently a store API, not socket disclosure or a complete blocked/project lifecycle view. Runtime integration must audit actual targets and resolve current permitted actors independently from historical authors. Rebuilding remains proportional to retained history/reference validation.

Full isolated zeoci PASSED, 2026-09-22T11:28:20.999463Z–11:45:56.082377Z. Request da99234c3acbc66ba86c0ae8fab0ded81de8b2b8be1c354a548a95107d324c26; plan ci-review-576aea39-v1, digest 6c931ca7737ad158999409208cf563c62c7926b7be53b614b88cc75c23f96fcd. Source SHA256 015684915ea329060022604cbd6f6c93ffc7ff0312d8c4677f6b1a029ee0a00b; output 28849 bytes, SHA256 f14047c1c1573fdcee67106750ea3125f0829e702b4191abe8e6aba5e2852202.

Focused inventory/history/lane/state/learning tests passed in 29.056s; actual managed socket in 8.242s. All other focused suites, repeated ruling completion, thirteen race packages, six Darwin cross-compiles and make verify GREEN passed. Tests cover multi-project discovery, stable pagination across append, offline equality, cursor refusal, deleted/recreated/corrupt unreturned scopes, empty repositories, shallow refusal and cancellation. Native execution acceptance is not claimed.

Qualified signature and exact source/output hashes and size verified. External retained-da99234c/guest.tar.gz SHA256 327b51598abd376f63893ef0c691449b72cc38f693a27ed6d73229ac157a5cf5: source byte-identical, outcome0, worker28269 bytes exactly matches the signed output suffix. Capacity/clock/capability/pins passed preflight. Post11:47:37Z NTP synchronized/noCAP_SYS_TIME/idle; qualified retirement11:48:00.789349Z.

Receipt-bound PUBLISHED sha256:c8b159c1ee1a5b1c8b303a530de7c8c7c5e78584f643398cfadd9467ae9c2752; independent GitHub ref exact. At readback, authenticated Woodpecker listing contains no pipeline for this head and GitHub has no reported status entries. No current provider run, provider terminal success or runtime App attestation is claimed. No retry or provider administration was performed.

Both issues remain incomplete. The next head2f951872 combines multi-target disclosure auditing and non-mutating ownership inspection and is separately under isolated qualification, unpublished. Admitted blocked/project queries, current actor policy and endpoint custody, full lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration and remaining cost/native/recovery/operator acceptance remain. No merge, activation or reserved operator act occurred.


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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason\" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-576aea39-v1",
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
{"schema":"zeo.ci-request/v1","id":"da99234c3acbc66ba86c0ae8fab0ded81de8b2b8be1c354a548a95107d324c26","plan_id":"ci-review-576aea39-v1","plan_digest":"6c931ca7737ad158999409208cf563c62c7926b7be53b614b88cc75c23f96fcd","repository":"rodriveracom/zero-employee","head_sha":"576aea39cf734f0e89a62893ea8717dd5c67869e","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"015684915ea329060022604cbd6f6c93ffc7ff0312d8c4677f6b1a029ee0a00b","generation":"ledgerinventory1","created_at":"2026-09-22T11:28:01.745244Z"}

```


## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"da99234c3acbc66ba86c0ae8fab0ded81de8b2b8be1c354a548a95107d324c26","plan_id":"ci-review-576aea39-v1","plan_digest":"6c931ca7737ad158999409208cf563c62c7926b7be53b614b88cc75c23f96fcd","repository":"rodriveracom/zero-employee","head_sha":"576aea39cf734f0e89a62893ea8717dd5c67869e","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"015684915ea329060022604cbd6f6c93ffc7ff0312d8c4677f6b1a029ee0a00b","generation":"ledgerinventory1","created_at":"2026-09-22T11:28:01.745244Z"},"plan_digest":"6c931ca7737ad158999409208cf563c62c7926b7be53b614b88cc75c23f96fcd","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T11:28:20.999463Z","completed_at":"2026-09-22T11:45:56.082377Z","log_digest":"f14047c1c1573fdcee67106750ea3125f0829e702b4191abe8e6aba5e2852202","log_bytes":28849,"signature":"vsgFkWJUrQ23tk1GPtdOGMl2NWXrVyqDIrQHwfplhSqgl4ft3sUUXlEEzYB+CcoyAWCtm3gT2KhB0bmtUXp5Aw=="}
```


## preflight.txt

```text
Tue Sep 22 11:27:46 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889704   1315160      94% /
/dev/vdb1         40971488 15177460  23680596      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

```


## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 451825964   7352272    99%    /System/Volumes/Data

```


## post-clock.txt

```text
Tue Sep 22 11:47:37 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972356   1232508      94% /
/dev/vdb1         40971488 15177472  23680584      40% /var/lib/docker

```


## retirement.json

```text
{"request_id":"da99234c3acbc66ba86c0ae8fab0ded81de8b2b8be1c354a548a95107d324c26","receipt_digest":"c8b159c1ee1a5b1c8b303a530de7c8c7c5e78584f643398cfadd9467ae9c2752","retired_at":"2026-09-22T11:48:00.789349Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```


## archive.sha256

```text
327b51598abd376f63893ef0c691449b72cc38f693a27ed6d73229ac157a5cf5  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-da99234c/guest.tar.gz

```


## publication.json

```text
{"receipt_digest":"sha256:c8b159c1ee1a5b1c8b303a530de7c8c7c5e78584f643398cfadd9467ae9c2752","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"da99234c3acbc66ba86c0ae8fab0ded81de8b2b8be1c354a548a95107d324c26","sha":"576aea39cf734f0e89a62893ea8717dd5c67869e","state":"PUBLISHED"}

```


## remote-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"576aea39cf734f0e89a62893ea8717dd5c67869e","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/576aea39cf734f0e89a62893ea8717dd5c67869e"}}
```


## github-status-published.json

```text
{"state":"pending","statuses":[],"sha":"576aea39cf734f0e89a62893ea8717dd5c67869e","total_count":0,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/576aea39cf734f0e89a62893ea8717dd5c67869e","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/576aea39cf734f0e89a62893ea8717dd5c67869e/status"}
```


## source-delta.patch

```text
diff --git a/docs/work-ledger-lane-query.md b/docs/work-ledger-lane-query.md
index 4c3fceef..f3aedcbe 100644
--- a/docs/work-ledger-lane-query.md
+++ b/docs/work-ledger-lane-query.md
@@ -57,3 +57,24 @@ shortcuts cannot hide additions. A full offline clone needs no network fetch.
 The check proves preservation at that selected snapshot, not remote freshness
 or organization-wide scope discovery. It does not claim that no intermediate
 commit ever modified and later restored a record.
+
+The store's QueryLanes inventory derives runtime scopes from current records and
+all reachable record additions at one pinned Git commit. It rebuilds a private,
+disposable disk index; no separate scope registry becomes authoritative. Every
+discovered lane and its reference closure is validated before any page is
+returned, including lanes outside a project filter or later in pagination.
+Whole-lane deletion and replacement cannot make an obligation vanish. Legacy
+unmarked documents are not invented into runtime charters; malformed recognized
+runtime records refuse discovery. Shallow or unavailable ancestry also refuses.
+
+Pages contain at most eight lane views and fit the existing wire budget. The
+ordering is project, stream, number. Continuations bind the exact commit,
+project filter and a verified preceding lane; later writes cannot change an
+older page sequence. Full offline clones rebuild the same inventory. The cost
+of rebuilding remains proportional to retained history and reference validation;
+this is not a claim of constant-time boot or complete lifecycle projection.
+
+This inventory is currently a store API. Socket integration must retain canonical
+reader admission and audit every scope disclosed before returning it. In
+particular, attributed HELD/BLOCKED origins do not identify the actor currently
+permitted to act; that requires current runtime policy and lifecycle facts.
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 69810695..96609829 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -558,6 +558,15 @@ func (s *GitStore) withLaneIndexRaw(ctx context.Context, head string, scope Scop
 }
 
 func (s *GitStore) walkTree(ctx context.Context, head, dir string, visit func(string, string) error) error {
+	return s.walkTreeEntries(ctx, head, dir, func(path, mode, blob string) error {
+		if mode != "100644" {
+			return ErrStore
+		}
+		return visit(path, blob)
+	})
+}
+
+func (s *GitStore) walkTreeEntries(ctx context.Context, head, dir string, visit func(string, string, string) error) error {
 	if err := s.verifyGit(); err != nil {
 		return err
 	}
@@ -576,7 +585,7 @@ func (s *GitStore) walkTree(ctx context.Context, head, dir string, visit func(st
 	var result error
 	for {
 		row, err := reader.ReadSlice(0)
-		if err == io.EOF {
+		if err == io.EOF && len(row) == 0 {
 			break
 		}
 		if err != nil {
@@ -585,11 +594,11 @@ func (s *GitStore) walkTree(ctx context.Context, head, dir string, visit func(st
 		}
 		fields, path, ok := strings.Cut(string(row[:len(row)-1]), "\t")
 		parts := strings.Fields(fields)
-		if !ok || len(parts) != 3 || parts[0] != "100644" || parts[1] != "blob" || !gitObjectID.MatchString(parts[2]) || !filepath.IsLocal(path) {
+		if !ok || len(parts) != 3 || (parts[0] != "100644" && parts[0] != "100755" && parts[0] != "120000") || parts[1] != "blob" || !gitObjectID.MatchString(parts[2]) || !filepath.IsLocal(path) || filepath.ToSlash(filepath.Clean(path)) != path {
 			result = ErrStore
 			break
 		}
-		if err := visit(path, parts[2]); err != nil {
+		if err := visit(path, parts[0], parts[2]); err != nil {
 			result = err
 			break
 		}
diff --git a/internal/workledger/lane_inventory.go b/internal/workledger/lane_inventory.go
new file mode 100644
index 00000000..96a346b2
--- /dev/null
+++ b/internal/workledger/lane_inventory.go
@@ -0,0 +1,245 @@
+package workledger
+
+import (
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"net/url"
+	"os"
+	"path/filepath"
+	"regexp"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+const MaxInventoryLanes = 8
+
+// InventoryCursor is a snapshot locator, never a disclosure grant.
+type InventoryCursor struct {
+	Commit  string `json:"commit"`
+	Project string `json:"project"`
+	After   string `json:"after"`
+}
+type InventoryQuery struct {
+	Project string           `json:"project,omitempty"`
+	Limit   int              `json:"limit"`
+	Cursor  *InventoryCursor `json:"cursor,omitempty"`
+}
+type InventoryPage struct {
+	Schema  string           `json:"schema"`
+	Commit  string           `json:"commit"`
+	Project string           `json:"project,omitempty"`
+	Lanes   []LanePage       `json:"lanes"`
+	Next    *InventoryCursor `json:"next,omitempty"`
+}
+
+var runtimeLaneName = regexp.MustCompile(`-(SOW|EVENT)-[0-9]+-[a-z-]+-[0-9]{20}-[0-9a-f]{64}\.md$`)
+
+// QueryLanes discovers scopes from both current records and reachable additions.
+// It validates every discovered lane before selecting a bounded page. Deleted
+// lanes and unreturned corruption cannot silently disappear from the inventory.
+// This store-only view carries attributed data, not current actor permissions.
+// A runtime caller must admit and durably audit every disclosed scope.
+func (s *GitStore) QueryLanes(ctx context.Context, query InventoryQuery) (InventoryPage, error) {
+	if query.Limit < 1 || query.Limit > MaxInventoryLanes || (query.Project != "" && (!component.MatchString(query.Project) || len(query.Project) > 64)) {
+		return InventoryPage{}, ErrCursor
+	}
+	var cursor InventoryCursor
+	if query.Cursor != nil {
+		cursor = *query.Cursor
+		if !gitObjectID.MatchString(cursor.Commit) || cursor.Project != query.Project || len(cursor.After) == 0 || len(cursor.After) > 140 {
+			return InventoryPage{}, ErrCursor
+		}
+	}
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return InventoryPage{}, err
+	}
+	defer unlock()
+	head, err := s.head(ctx)
+	if err != nil {
+		return InventoryPage{}, err
+	}
+	if query.Cursor != nil {
+		if _, err := s.run(ctx, []string{"GIT_GRAFT_FILE=/dev/null"}, nil, 4096, "-c", "core.commitGraph=false", "merge-base", "--is-ancestor", cursor.Commit, head); err != nil {
+			return InventoryPage{}, ErrCursor
+		}
+		head = cursor.Commit
+	}
+	shallow, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--is-shallow-repository")
+	if err != nil || strings.TrimSpace(string(shallow)) != "false" {
+		return InventoryPage{}, ErrHistory
+	}
+	if err := privateDirectory(s.control); err != nil {
+		return InventoryPage{}, err
+	}
+	file, err := os.CreateTemp(s.control, "inventory-*.sqlite")
+	if err != nil {
+		return InventoryPage{}, ErrStore
+	}
+	name := file.Name()
+	file.Close()
+	defer os.Remove(name)
+	db, err := sql.Open("sqlite", (&url.URL{Scheme: "file", Path: name}).String())
+	if err != nil {
+		return InventoryPage{}, ErrStore
+	}
+	defer db.Close()
+	db.SetMaxOpenConns(1)
+	if _, err := db.ExecContext(ctx, `CREATE TABLE seen(path TEXT NOT NULL,blob TEXT NOT NULL,PRIMARY KEY(path,blob)); CREATE TABLE lanes(key TEXT PRIMARY KEY,scope TEXT NOT NULL,project TEXT NOT NULL,page BLOB)`); err != nil {
+		return InventoryPage{}, ErrStore
+	}
+	discover := func(path, mode, blob string) error {
+		parts := strings.Split(path, "/")
+		if len(parts) < 5 || parts[0] != "projects" || parts[2] != "sow" || !strings.HasSuffix(path, ".md") {
+			return nil
+		}
+		if mode != "100644" {
+			return ErrRecord
+		}
+		result, err := db.ExecContext(ctx, `INSERT OR IGNORE INTO seen VALUES(?,?)`, path, blob)
+		if err != nil {
+			return ErrStore
+		}
+		count, err := result.RowsAffected()
+		if err != nil {
+			return ErrStore
+		}
+		if count == 0 {
+			return nil
+		}
+		data, err := s.run(ctx, nil, nil, MaxRecordBytes, "cat-file", "blob", blob)
+		if err != nil {
+			return err
+		}
+		fields, _, err := corpus.ParseFrontmatter(data)
+		if err != nil {
+			if runtimeLaneName.MatchString(filepath.Base(path)) {
+				return ErrRecord
+			}
+			return nil
+		}
+		value, present := fields[envelopeField]
+		if !present && !runtimeLaneName.MatchString(filepath.Base(path)) {
+			return nil
+		}
+		encoded, err := json.Marshal(value)
+		var envelope Envelope
+		if err != nil || authorityjson.Decode(encoded, &envelope) != nil {
+			return ErrRecord
+		}
+		record, err := ReadRecord(s.root, envelope.Scope, path, data)
+		if err != nil || record.Envelope.Scope.Organization != s.organization || record.Envelope.Scope.RecordRepository != s.repository {
+			return ErrRecord
+		}
+		scope := record.Envelope.Scope
+		key := fmt.Sprintf("%s/%s/%06d", scope.Project, scope.Stream, scope.Number)
+		raw, _ := json.Marshal(scope)
+		if _, err := db.ExecContext(ctx, `INSERT OR IGNORE INTO lanes(key,scope,project) VALUES(?,?,?)`, key, string(raw), scope.Project); err != nil {
+			return ErrStore
+		}
+		var existing string
+		if err := db.QueryRowContext(ctx, `SELECT scope FROM lanes WHERE key=?`, key).Scan(&existing); err != nil {
+			return ErrStore
+		}
+		if existing != string(raw) {
+			return ErrScope
+		}
+		return nil
+	}
+	if err := s.walkTreeEntries(ctx, head, "projects", discover); err != nil {
+		return InventoryPage{}, err
+	}
+	if err := s.walkHistoricalAdditions(ctx, head, "projects", discover); err != nil {
+		return InventoryPage{}, err
+	}
+	// One scope at a time keeps both in-memory selection and SQL connections
+	// bounded. Validate even lanes outside the requested project or returned page.
+	after := ""
+	for {
+		var key, raw string
+		err := db.QueryRowContext(ctx, `SELECT key,scope FROM lanes WHERE key>? ORDER BY key LIMIT 1`, after).Scan(&key, &raw)
+		if errors.Is(err, sql.ErrNoRows) {
+			break
+		}
+		if err != nil {
+			return InventoryPage{}, ErrStore
+		}
+		var scope Scope
+		if authorityjson.Decode([]byte(raw), &scope) != nil {
+			return InventoryPage{}, ErrStore
+		}
+		lane, err := s.laneAt(ctx, head, scope)
+		if err != nil {
+			return InventoryPage{}, err
+		}
+		if lane.Charter == nil {
+			return InventoryPage{}, ErrRecord
+		}
+		encoded, err := json.Marshal(lane)
+		if err != nil {
+			return InventoryPage{}, ErrStore
+		}
+		if _, err := db.ExecContext(ctx, `UPDATE lanes SET page=? WHERE key=?`, encoded, key); err != nil {
+			return InventoryPage{}, ErrStore
+		}
+		after = key
+	}
+	if query.Cursor != nil {
+		var found string
+		if err := db.QueryRowContext(ctx, `SELECT key FROM lanes WHERE key=? AND (?='' OR project=?)`, cursor.After, query.Project, query.Project).Scan(&found); err != nil {
+			return InventoryPage{}, ErrCursor
+		}
+	}
+	page := InventoryPage{Schema: "zeo.work-ledger-inventory/v1", Commit: head, Project: query.Project, Lanes: []LanePage{}}
+	rows, err := db.QueryContext(ctx, `SELECT key,page FROM lanes WHERE key>? AND (?='' OR project=?) ORDER BY key LIMIT ?`, cursor.After, query.Project, query.Project, query.Limit+1)
+	if err != nil {
+		return InventoryPage{}, ErrStore
+	}
+	defer rows.Close()
+	last := ""
+	for rows.Next() {
+		var key string
+		var raw []byte
+		if rows.Scan(&key, &raw) != nil {
+			return InventoryPage{}, ErrStore
+		}
+		if len(page.Lanes) == query.Limit {
+			page.Next = &InventoryCursor{Commit: head, Project: query.Project, After: last}
+			break
+		}
+		var lane LanePage
+		if authorityjson.Decode(raw, &lane) != nil {
+			return InventoryPage{}, ErrStore
+		}
+		page.Lanes = append(page.Lanes, lane)
+		// Reserve cursor overhead even for a terminal selection, so overflow can
+		// return the prior full page with a usable exact-snapshot continuation.
+		page.Next = &InventoryCursor{Commit: head, Project: query.Project, After: key}
+		encoded, err := json.Marshal(page)
+		if err != nil {
+			return InventoryPage{}, ErrStore
+		}
+		if len(encoded) > MaxWireBytes {
+			page.Lanes = page.Lanes[:len(page.Lanes)-1]
+			if len(page.Lanes) == 0 {
+				return InventoryPage{}, ErrStore
+			}
+			page.Next = &InventoryCursor{Commit: head, Project: query.Project, After: last}
+			break
+		}
+		last = key
+		page.Next = nil
+	}
+	if err := rows.Err(); err != nil {
+		return InventoryPage{}, err
+	}
+	if err := ctx.Err(); err != nil {
+		return InventoryPage{}, err
+	}
+	return page, nil
+}
diff --git a/internal/workledger/lane_inventory_test.go b/internal/workledger/lane_inventory_test.go
new file mode 100644
index 00000000..596f07b6
--- /dev/null
+++ b/internal/workledger/lane_inventory_test.go
@@ -0,0 +1,143 @@
+package workledger
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+)
+
+func inventoryFixtureLane(t *testing.T, s *GitStore, scope Scope, source []byte, project string, number int) (Scope, AppendReceipt) {
+	t.Helper()
+	scope.Project, scope.Number = project, number
+	data := modify(t, source, func(fields map[string]any) { fields["project"] = project; fields["n"] = number })
+	return scope, openFixture(t, s, scope, data)
+}
+
+func TestLaneInventoryStablePagesAndOfflineClone(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	ctx := context.Background()
+	_, one := inventoryFixtureLane(t, s, scope, source, "alpha", 1)
+	second, _ := inventoryFixtureLane(t, s, scope, source, "alpha", 2)
+	inventoryFixtureLane(t, s, scope, source, "beta", 1)
+	page, err := s.QueryLanes(ctx, InventoryQuery{Limit: 1, Project: "alpha"})
+	if err != nil || len(page.Lanes) != 1 || page.Lanes[0].Charter.Digest != one.RecordDigest || page.Next == nil {
+		t.Fatal("first page", page, err)
+	}
+	oldHead := page.Commit
+	if _, err := s.AppendCommand(ctx, second, "master", "session", "hold", "transition", commandJSON(t, StateCommand{Status: "HELD", Reason: "Retain blocked obligation."})); err != nil {
+		t.Fatal(err)
+	}
+	tail, err := s.QueryLanes(ctx, InventoryQuery{Limit: 1, Project: "alpha", Cursor: page.Next})
+	if err != nil || len(tail.Lanes) != 1 || tail.Next != nil || tail.Commit != oldHead || tail.Lanes[0].Status != "DESIGN" || tail.Lanes[0].Scope.Number != 2 {
+		t.Fatal("snapshot drift", tail, err)
+	}
+	fresh, err := s.QueryLanes(ctx, InventoryQuery{Limit: MaxInventoryLanes})
+	if err != nil || len(fresh.Lanes) != 3 || fresh.Next != nil || fresh.Lanes[1].Status != "HELD" || fresh.Lanes[1].State == nil {
+		t.Fatal("fresh inventory", err)
+	}
+	for _, lane := range fresh.Lanes {
+		if lane.Commit != fresh.Commit || lane.Charter == nil {
+			t.Fatal("mixed inventory snapshot")
+		}
+	}
+	clone := filepath.Join(t.TempDir(), "clone")
+	storeGit(t, s.root, "clone", "--no-local", s.root, clone)
+	clone, err = filepath.EvalSymlinks(clone)
+	if err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	reader, err := NewGitStore(ctx, GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: s.organization, RecordRepository: s.repository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	offline, err := reader.QueryLanes(ctx, InventoryQuery{Limit: MaxInventoryLanes})
+	if err != nil || !reflect.DeepEqual(fresh, offline) {
+		t.Fatal("offline inventory differs", err)
+	}
+	altered := *page.Next
+	altered.Project = "beta"
+	if _, err := s.QueryLanes(ctx, InventoryQuery{Limit: 1, Project: "alpha", Cursor: &altered}); !errors.Is(err, ErrCursor) {
+		t.Fatal("foreign project cursor", err)
+	}
+	altered = *page.Next
+	altered.After = "alpha/missing/000001"
+	if _, err := s.QueryLanes(ctx, InventoryQuery{Limit: 1, Project: "alpha", Cursor: &altered}); !errors.Is(err, ErrCursor) {
+		t.Fatal("unknown cursor anchor", err)
+	}
+	entries, err := os.ReadDir(s.control)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, entry := range entries {
+		if filepath.Ext(entry.Name()) == ".sqlite" {
+			t.Fatal("disposable inventory leaked", entry.Name())
+		}
+	}
+}
+
+func TestLaneInventoryRefusesUnreturnedDeletedOrRecreatedLane(t *testing.T) {
+	for _, mode := range []string{"deleted", "recreated", "corrupt"} {
+		t.Run(mode, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			inventoryFixtureLane(t, s, scope, source, "alpha", 1)
+			_, other := inventoryFixtureLane(t, s, scope, source, "beta", 1)
+			if mode == "corrupt" {
+				if err := os.WriteFile(filepath.Join(s.root, other.RecordPath), []byte("corrupt\n"), 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", other.RecordPath)
+			} else {
+				storeGit(t, s.root, "rm", other.RecordPath)
+			}
+			storeGit(t, s.root, "commit", "-m", "Damage unselected scope")
+			if mode == "recreated" {
+				// A replacement is canonical in isolation but cannot erase its old genesis.
+				_, e, _ := fixture(t)
+				e.Scope.Project = "beta"
+				e.OperationID = "replacement"
+				e.RequestDigest = digest([]byte("replacement"))
+				changed := modify(t, source, func(fields map[string]any) { fields["project"] = "beta" })
+				record, err := BuildSOWRecord(s.root, e, changed)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.MkdirAll(filepath.Dir(filepath.Join(s.root, record.RelativePath)), 0755); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(filepath.Join(s.root, record.RelativePath), record.Document, 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", record.RelativePath)
+				storeGit(t, s.root, "commit", "-m", "Recreate scope")
+			}
+			page, err := s.QueryLanes(context.Background(), InventoryQuery{Limit: 1, Project: "alpha"})
+			if err == nil || !reflect.DeepEqual(page, InventoryPage{}) {
+				t.Fatal("unreturned damage hidden", err)
+			}
+		})
+	}
+}
+
+func TestLaneInventoryEmptyShallowAndCancellation(t *testing.T) {
+	s, _, _ := storeFixture(t)
+	page, err := s.QueryLanes(context.Background(), InventoryQuery{Limit: 1})
+	if err != nil || len(page.Lanes) != 0 || page.Next != nil {
+		t.Fatal("empty repository", err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	cancel()
+	if _, err := s.QueryLanes(ctx, InventoryQuery{Limit: 1}); err == nil {
+		t.Fatal("canceled query accepted")
+	}
+	head := storeGit(t, s.root, "rev-parse", "HEAD")
+	if err := os.WriteFile(filepath.Join(s.root, ".git", "shallow"), []byte(head+"\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.QueryLanes(context.Background(), InventoryQuery{Limit: 1}); !errors.Is(err, ErrHistory) {
+		t.Fatal("shallow empty inventory accepted", err)
+	}
+}
diff --git a/internal/workledger/lane_query.go b/internal/workledger/lane_query.go
index 29de5884..e30b104a 100644
--- a/internal/workledger/lane_query.go
+++ b/internal/workledger/lane_query.go
@@ -53,8 +53,13 @@ func (s *GitStore) QueryLane(ctx context.Context, scope Scope) (LanePage, error)
 	if err = privateDirectory(s.control); err != nil {
 		return LanePage{}, err
 	}
+	return s.laneAt(ctx, head, scope)
+}
+
+// laneAt requires the checkout lock and a pinned immutable commit.
+func (s *GitStore) laneAt(ctx context.Context, head string, scope Scope) (LanePage, error) {
 	page := LanePage{Schema: "zeo.work-ledger-lane/v1", Scope: scope, Commit: head, OpenArchitectRulings: []PendingRuling{}, Learnings: []RecordSummary{}}
-	_, _, err = s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+	_, _, err := s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
 		read := func(path string) (*RecordSummary, *Record, error) {
 			raw, err := s.object(ctx, head, path)
 			if err != nil {

```


## output.log

```text
Note: switching to '576aea39cf734f0e89a62893ea8717dd5c67869e'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "576aea39cf734f0e89a62893ea8717dd5c67869e"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:8s] go: downloading modernc.org/libc v1.74.4
[verification:L14:14s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:14s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:14s] go: downloading modernc.org/memory v1.11.0
[verification:L17:14s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:64s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	29.056s
[verification:L19:80s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	8.242s
[verification:L20:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.066s
[verification:L21:87s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.699s
[verification:L22:89s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.988s
[verification:L23:90s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.009s
[verification:L24:100s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.273s
[verification:L25:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.536s
[verification:L26:106s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.169s
[verification:L27:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.301s
[verification:L28:108s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:108s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:109s] go: downloading golang.org/x/text v0.14.0
[verification:L31:119s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.049s
[verification:L32:121s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.404s
[verification:L33:193s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	72.268s
[verification:L34:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	47.531s
[verification:L35:243s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.331s
[verification:L36:262s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.097s
[verification:L37:310s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	47.376s
[verification:L38:311s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.258s
[verification:L39:313s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.332s
[verification:L40:371s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	57.913s
[verification:L41:374s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L42:374s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.362s
[verification:L43:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	113.254s
[verification:L44:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.115s
[verification:L45:487s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.383s
[verification:L46:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.031s
[verification:L47:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.578s
[verification:L48:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.189s
[verification:L49:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L50:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	50.300s
[verification:L51:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	66.823s
[verification:L52:521s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.113s
[verification:L53:582s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	92.891s
[verification:L54:592s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:608s] project registry valid
[verification:L56:608s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:608s]   zeo-app: PLANNED (verify-app)
[verification:L58:608s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.355s
[verification:L60:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.019s
[verification:L61:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.021s
[verification:L62:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.010s
[verification:L63:652s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:652s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:652s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.046s
[verification:L67:652s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.019s
[verification:L69:652s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:652s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.016s
[verification:L71:652s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:652s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.332s
[verification:L73:652s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.356s
[verification:L74:652s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.189s
[verification:L75:652s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.551s
[verification:L76:652s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.023s
[verification:L77:652s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.134s
[verification:L78:652s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.043s
[verification:L79:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.355s
[verification:L80:658s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.788s
[verification:L81:658s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.011s
[verification:L82:658s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
[verification:L83:658s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.564s
[verification:L84:658s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.520s
[verification:L86:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.863s
[verification:L87:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.031s
[verification:L88:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.025s
[verification:L89:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.032s
[verification:L90:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.131s
[verification:L91:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.778s
[verification:L92:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.148s
[verification:L93:697s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.919s
[verification:L94:698s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.982s
[verification:L95:698s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.031s
[verification:L96:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.023s
[verification:L97:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L98:702s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.928s
[verification:L99:702s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L100:702s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.099s
[verification:L101:703s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.010s
[verification:L102:766s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	63.302s
[verification:L103:766s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.726s
[verification:L104:766s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.033s
[verification:L105:766s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.312s
[verification:L106:766s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L107:766s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.226s
[verification:L108:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.867s
[verification:L109:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.969s
[verification:L110:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.644s
[verification:L111:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.246s
[verification:L112:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.929s
[verification:L113:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.100s
[verification:L114:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.030s
[verification:L115:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L116:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.402s
[verification:L117:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.017s
[verification:L118:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L119:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.096s
[verification:L120:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.062s
[verification:L121:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L122:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L123:889s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L125:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.502s
[verification:L126:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L127:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.686s
[verification:L128:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.068s
[verification:L129:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.188s
[verification:L130:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.042s
[verification:L131:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.389s
[verification:L132:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.351s
[verification:L133:889s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.201s
[verification:L134:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	80.436s
[verification:L135:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.120s
[verification:L136:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.817s
[verification:L137:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L138:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.663s
[verification:L139:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.085s
[verification:L140:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.099s
[verification:L141:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.160s
[verification:L142:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.485s
[verification:L143:958s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.210s
[verification:L144:1052s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	103.251s
[verification:L145:1052s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.171s
[verification:L146:1052s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.911s
[verification:L147:1052s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1053s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1053s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1053s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1053s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1053s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1053s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1053s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1053s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1053s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1053s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1053s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1053s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1053s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1053s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1053s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1053s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1053s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1053s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1053s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1053s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1053s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1053s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1053s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1053s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1053s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1053s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1053s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1053s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1053s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1053s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1053s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1053s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1053s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1053s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1053s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1053s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1053s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1053s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1053s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1053s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1053s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1053s] 
[verification:L222:1053s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
