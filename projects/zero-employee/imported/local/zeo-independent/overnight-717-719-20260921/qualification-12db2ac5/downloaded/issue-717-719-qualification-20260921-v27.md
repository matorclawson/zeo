# Bounded offline ledger chain queries

Source 12db2ac588c27d2b3723d816dcea6b00a341675a, parent 52757020b9681de7752a418476db8f026c8a5184.

QueryChain adds chain and since primitives over committed SOW records, preserving the writer's complete history validation through a shared disposable disk-backed index. Cursor binds exact Git commit, full scope digest, and exact last record digest. Resumed snapshot must remain an ancestor of the admitted current ref. Concurrent appends do not move the snapshot. A fresh Since query observes new committed records. Missing records, invalid/cross-scope cursors and malformed history outside the requested page refuse the whole result.

Response bounded to 64 records and 4 MiB serialized JSON, with an explicit continuation at count or byte limits and no skipped record. One record and bounded page are held in memory; no total raw-history length cap. Cancellation propagates to index and Git commands. No provider call, fetch or transport is enabled; read APIs use the writer's isolated Git environment. Offline clone tests resume the exact cursor with no runtime append sidecars and no derived index retained after the call.

New tests: pinned-snapshot pagination while another seat appends; Since resumes into the current snapshot; fresh clone identical read; changed issue-scope cursor refusal; removed snapshot ancestry refusal; missing-record cursor; full history corruption outside first page; 700KB bodies force byte pagination and preserve every sequence; empty and canceled queries. Existing writer tests exercise the shared index refactor.

Limits: internal Go API, not socket exposure or actor authorization. Caller must authenticate/admit/log reads including cross-lane reads. Reads attest committed content, not completion of the append receipt, claimed checks, or publication. Full index rebuild remains linear per page; durable reusable index and lifecycle/ruling/blocked projections remain. The internal 4 MiB response bound exceeds service.MaxFrameSize (1 MiB); socket integration must use metadata pages plus bounded document chunks or an explicit transport-compatible representation, never blindly forward this internal DTO. No native Darwin execution, live charter, owner or controller operations.

Next runtime integration findings: service/api.go authenticates only same-UID ownership for generic routes; kernel peer context is currently attached only to architect/terminal/console/project/operator routes. A ledger route must explicitly resolve authenticated actor custody and canonical session from that context; payload-supplied capsule, seat, subject or filesystem root cannot grant authority. Existing organization.WithWorkLedgerSession provides locked packet/binding/ownership admission for writes, but no read-audit path. Existing operator.request is human/device-facing and cannot be used as a human ledger writer. Build a seat-facing route using runtime-installed GitStore config, fixed verbs with role checks and authenticated custody, and separately journal reads across lanes. Non-SOW messages/rulings/learnings/mirror events still need canonical existing doctrine shapes.

Socket authority review: lifecycle.ActorEndpoint's ControllerInstanceID and ProcessIncarnation are runtime fences, not kernel process identities. lifecycle/provider_custody.go reports driver-owned process state but does not authenticate an incoming socket caller. processidentity.Peer provides kernel PID/birth/UID/executable only; it explicitly does not grant organizational authority. A seat gateway must bind that identity to current canonical endpoint/session custody and refuse ambiguous or stale mappings. The current architect heartbeat route's presence-of-peer plus execution token pattern cannot simply be copied as a ledger mutation authorization design.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-12db2ac5-v1",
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
{"schema":"zeo.ci-request/v1","id":"fa5790bcb1382aa0bbaf1db0fe84b63cd2bdaa7fd9a5b0f1b7ec772a8e9529f4","plan_id":"ci-review-12db2ac5-v1","plan_digest":"72b2a77fd38c2e8763d9b7e2212593b1be3c16afed1b555382889a7f7c0e3638","repository":"rodriveracom/zero-employee","head_sha":"12db2ac588c27d2b3723d816dcea6b00a341675a","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"44469758bf3fcb9f4e2a083b98eac39e04acddc31738be1542003137cfcf0903","generation":"ledgerquery1","created_at":"2026-09-21T15:31:09.019452Z"}

```

## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"fa5790bcb1382aa0bbaf1db0fe84b63cd2bdaa7fd9a5b0f1b7ec772a8e9529f4","plan_id":"ci-review-12db2ac5-v1","plan_digest":"72b2a77fd38c2e8763d9b7e2212593b1be3c16afed1b555382889a7f7c0e3638","repository":"rodriveracom/zero-employee","head_sha":"12db2ac588c27d2b3723d816dcea6b00a341675a","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"44469758bf3fcb9f4e2a083b98eac39e04acddc31738be1542003137cfcf0903","generation":"ledgerquery1","created_at":"2026-09-21T15:31:09.019452Z"},"plan_digest":"72b2a77fd38c2e8763d9b7e2212593b1be3c16afed1b555382889a7f7c0e3638","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T15:31:18.791604Z","completed_at":"2026-09-21T15:38:46.75363Z","log_digest":"e3da1e9ada8c548877cf051ac57de106f20d1ddff9038c49b2125f25e3b93aa6","log_bytes":23586,"signature":"53fyw7nw5wv/GK+9vVlz6m7/03P6F7+48QxbL2F1Fy83czCShVUklDSPsVIuz4gLSwMeMhGXS+Nli6x18NiGAQ=="}

```

## source-publication.json

```text
{"receipt_digest":"sha256:5adbd54c97395b37114b842d68b1bdfee8e9e4513ee60386435b7697844a0fd8","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"fa5790bcb1382aa0bbaf1db0fe84b63cd2bdaa7fd9a5b0f1b7ec772a8e9529f4","sha":"12db2ac588c27d2b3723d816dcea6b00a341675a","state":"PUBLISHED"}

```

## published-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"12db2ac588c27d2b3723d816dcea6b00a341675a","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/12db2ac588c27d2b3723d816dcea6b00a341675a"}}
```

## preflight.txt

```text
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889396   1315468  94% /
/dev/vdb1       40971488 15176572  23681484  40% /var/lib/docker
Mon Sep 21 15:30:59 UTC 2026

```

## clock-after.txt

```text
Mon Sep 21 15:39:07 UTC 2026
clock-and-custody-passed

```

## source-delta.diff

```text
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 7615f91f..01ca47cf 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -433,6 +433,33 @@ func receiptFor(scope Scope, id, want string, record Record, commit string) Appe
 // authority. Its uniqueness constraints and joins validate the complete chain
 // without retaining all record bodies or imposing a maximum history length.
 func (s *GitStore) scanLane(ctx context.Context, head string, scope Scope, operation string) (*Record, *Record, error) {
+	return s.withLaneIndex(ctx, head, scope, func(db *sql.DB, maxSeq int64) (*Record, *Record, error) {
+		load := func(query string, arg any) (*Record, error) {
+			var path string
+			err := db.QueryRowContext(ctx, query, arg).Scan(&path)
+			if errors.Is(err, sql.ErrNoRows) {
+				return nil, nil
+			}
+			if err != nil {
+				return nil, ErrStore
+			}
+			data, err := s.object(ctx, head, path)
+			if err != nil {
+				return nil, err
+			}
+			r, err := ReadSOWRecord(s.root, scope, path, data)
+			return &r, err
+		}
+		tip, err := load(`SELECT path FROM records WHERE seq=?`, maxSeq)
+		if err != nil {
+			return nil, nil, err
+		}
+		existing, err := load(`SELECT path FROM records WHERE operation=?`, operation)
+		return tip, existing, err
+	})
+}
+
+func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope, use func(*sql.DB, int64) (*Record, *Record, error)) (*Record, *Record, error) {
 	temp, err := os.CreateTemp(s.control, "scan-*.sqlite")
 	if err != nil {
 		return nil, nil, ErrStore
@@ -491,28 +518,7 @@ func (s *GitStore) scanLane(ctx context.Context, head string, scope Scope, opera
 	if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records r LEFT JOIN records p ON p.seq=r.seq-1 WHERE (r.seq=1 AND (r.previous!='' OR r.rev!=1)) OR (r.seq>1 AND (p.seq IS NULL OR r.previous!=p.digest OR r.rev!=p.rev+1 OR r.seconds<p.seconds OR (r.seconds=p.seconds AND r.nanos<p.nanos)))`).Scan(&bad); err != nil || bad != 0 {
 		return nil, nil, ErrRecord
 	}
-	load := func(query string, arg any) (*Record, error) {
-		var path string
-		err := db.QueryRowContext(ctx, query, arg).Scan(&path)
-		if errors.Is(err, sql.ErrNoRows) {
-			return nil, nil
-		}
-		if err != nil {
-			return nil, ErrStore
-		}
-		data, err := s.object(ctx, head, path)
-		if err != nil {
-			return nil, err
-		}
-		r, err := ReadSOWRecord(s.root, scope, path, data)
-		return &r, err
-	}
-	tip, err := load(`SELECT path FROM records WHERE seq=?`, maxSeq)
-	if err != nil {
-		return nil, nil, err
-	}
-	existing, err := load(`SELECT path FROM records WHERE operation=?`, operation)
-	return tip, existing, err
+	return use(db, maxSeq)
 }
 
 func (s *GitStore) walkTree(ctx context.Context, head, dir string, visit func(string, string) error) error {
diff --git a/internal/workledger/query.go b/internal/workledger/query.go
new file mode 100644
index 00000000..8b6d57a3
--- /dev/null
+++ b/internal/workledger/query.go
@@ -0,0 +1,132 @@
+package workledger
+
+import (
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+)
+
+var ErrCursor = errors.New("workledger.cursor_refused")
+
+const MaxPageRecords = 64
+const MaxPageBytes = 4 << 20
+
+// ChainCursor names a verified record at an immutable Git snapshot. It is a
+// locator, not an authorization token; the runtime must admit and log reads.
+type ChainCursor struct {
+	Commit      string `json:"commit"`
+	ScopeDigest string `json:"scope_digest"`
+	After       string `json:"after"`
+}
+
+type ChainQuery struct {
+	Limit int `json:"limit"`
+	// Since starts a new snapshot after an exact record digest. Cursor resumes
+	// an existing snapshot. They are mutually exclusive.
+	Since  string       `json:"since,omitempty"`
+	Cursor *ChainCursor `json:"cursor,omitempty"`
+}
+
+type ChainPage struct {
+	Schema  string       `json:"schema"`
+	Scope   Scope        `json:"scope"`
+	Commit  string       `json:"commit"`
+	Records []Record     `json:"records"`
+	Next    *ChainCursor `json:"next,omitempty"`
+}
+
+// QueryChain reads committed SOW records without a provider call. A complete
+// disk-backed chain validation precedes every page; malformed history outside
+// the returned page also refuses the query. Only a bounded page resides in
+// memory. Rebuilding the disposable index is currently linear in raw history.
+// Callers must authorize/log the read separately, including cross-lane reads.
+// Records prove committed content, not append-receipt completion or execution.
+func (s *GitStore) QueryChain(ctx context.Context, scope Scope, query ChainQuery) (ChainPage, error) {
+	if scope.Validate() != nil || scope.Organization != s.organization || scope.RecordRepository != s.repository {
+		return ChainPage{}, ErrScope
+	}
+	if query.Limit < 1 || query.Limit > MaxPageRecords || (query.Since != "" && !hash.MatchString(query.Since)) || (query.Since != "" && query.Cursor != nil) {
+		return ChainPage{}, ErrCursor
+	}
+	scope.Issues = append([]int(nil), scope.Issues...)
+	scopeBytes, _ := json.Marshal(scope)
+	scopeDigest := digest(scopeBytes)
+	var cursor ChainCursor
+	if query.Cursor != nil {
+		cursor = *query.Cursor
+		if !gitObjectID.MatchString(cursor.Commit) || cursor.ScopeDigest != scopeDigest || !hash.MatchString(cursor.After) {
+			return ChainPage{}, ErrCursor
+		}
+	}
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return ChainPage{}, err
+	}
+	defer unlock()
+	head, err := s.head(ctx)
+	if err != nil {
+		return ChainPage{}, err
+	}
+	after := query.Since
+	if query.Cursor != nil {
+		if _, err := s.run(ctx, nil, nil, 4096, "merge-base", "--is-ancestor", cursor.Commit, head); err != nil {
+			return ChainPage{}, ErrCursor
+		}
+		head, after = cursor.Commit, cursor.After
+	}
+	if err := privateDirectory(s.control); err != nil {
+		return ChainPage{}, err
+	}
+	page := ChainPage{Schema: "zeo.work-ledger-chain/v1", Scope: scope, Commit: head, Records: []Record{}}
+	_, _, err = s.withLaneIndex(ctx, head, scope, func(db *sql.DB, maxSeq int64) (*Record, *Record, error) {
+		var sequence int64
+		if after != "" {
+			if err := db.QueryRowContext(ctx, `SELECT seq FROM records WHERE digest=?`, after).Scan(&sequence); err != nil {
+				return nil, nil, ErrCursor
+			}
+		}
+		rows, err := db.QueryContext(ctx, `SELECT path FROM records WHERE seq>? ORDER BY seq LIMIT ?`, sequence, query.Limit)
+		if err != nil {
+			return nil, nil, ErrStore
+		}
+		defer rows.Close()
+		for rows.Next() {
+			var path string
+			if err := rows.Scan(&path); err != nil {
+				return nil, nil, ErrStore
+			}
+			data, err := s.object(ctx, head, path)
+			if err != nil {
+				return nil, nil, err
+			}
+			record, err := ReadSOWRecord(s.root, scope, path, data)
+			if err != nil {
+				return nil, nil, err
+			}
+			previousNext := page.Next
+			page.Records = append(page.Records, record)
+			page.Next = nil
+			if record.Envelope.Sequence < uint64(maxSeq) {
+				page.Next = &ChainCursor{Commit: head, ScopeDigest: scopeDigest, After: record.Digest}
+			}
+			encoded, err := json.Marshal(page)
+			if err != nil {
+				return nil, nil, ErrStore
+			}
+			if len(encoded) > MaxPageBytes {
+				page.Records = page.Records[:len(page.Records)-1]
+				page.Next = previousNext
+				if len(page.Records) == 0 {
+					return nil, nil, ErrStore
+				}
+				break
+			}
+		}
+		return nil, nil, rows.Err()
+	})
+	if err != nil {
+		return ChainPage{}, err
+	}
+	return page, nil
+}
diff --git a/internal/workledger/query_test.go b/internal/workledger/query_test.go
new file mode 100644
index 00000000..9a1baf65
--- /dev/null
+++ b/internal/workledger/query_test.go
@@ -0,0 +1,162 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+)
+
+func TestChainSnapshotResumeAndOfflineClone(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	second, err := s.AppendSOW(context.Background(), scope, "master", transition("second"), appendMarker("second"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1})
+	if err != nil || len(page.Records) != 1 || page.Records[0].Digest != first.RecordDigest || page.Next == nil {
+		t.Fatalf("first page: %+v %v", page, err)
+	}
+	third, err := s.AppendSOW(context.Background(), scope, "sparring", transition("third"), appendMarker("third"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	resumed, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1, Cursor: page.Next})
+	if err != nil || len(resumed.Records) != 1 || resumed.Records[0].Digest != second.RecordDigest || resumed.Next != nil || resumed.Commit != page.Commit {
+		t.Fatalf("snapshot changed: %+v %v", resumed, err)
+	}
+	delta, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: MaxPageRecords, Since: second.RecordDigest})
+	if err != nil || len(delta.Records) != 1 || delta.Records[0].Digest != third.RecordDigest || delta.Next != nil {
+		t.Fatalf("delta: %+v %v", delta, err)
+	}
+	clone := filepath.Join(t.TempDir(), "clone")
+	storeGit(t, s.root, "clone", "--no-hardlinks", s.root, clone)
+	clone, err = filepath.EvalSymlinks(clone)
+	if err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	offline, err := NewGitStore(context.Background(), GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	copied, err := offline.QueryChain(context.Background(), scope, ChainQuery{Limit: 1, Cursor: page.Next})
+	if err != nil || !reflect.DeepEqual(copied, resumed) {
+		t.Fatalf("offline resume differs: %+v %v", copied, err)
+	}
+	// The derived scan index is disposable; queries never leave one as authority.
+	entries, err := os.ReadDir(offline.control)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if len(entries) != 0 {
+		t.Fatalf("query retained sidecars: %v", entries)
+	}
+}
+
+func TestChainRejectsCursorScopeAndMissingRecord(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	_, err := s.AppendSOW(context.Background(), scope, "master", transition("second"), appendMarker("second"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1})
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, query := range []ChainQuery{{Limit: 0}, {Limit: MaxPageRecords + 1}, {Limit: 1, Since: "bad"}, {Limit: 1, Since: first.RecordDigest, Cursor: page.Next}, {Limit: 1, Since: "sha256:" + strings.Repeat("0", 64)}} {
+		if _, err := s.QueryChain(context.Background(), scope, query); !errors.Is(err, ErrCursor) {
+			t.Fatalf("accepted bad query %+v: %v", query, err)
+		}
+	}
+	changed := scope
+	changed.Issues = append(append([]int(nil), scope.Issues...), scope.Issues[len(scope.Issues)-1]+1)
+	if _, err := s.QueryChain(context.Background(), changed, ChainQuery{Limit: 1, Cursor: page.Next}); !errors.Is(err, ErrCursor) {
+		t.Fatalf("cross-scope cursor: %v", err)
+	}
+	// Cursor commits must remain ancestors of the current admitted ref.
+	storeGit(t, s.root, "reset", "--hard", first.Commit)
+	if _, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1, Cursor: page.Next}); !errors.Is(err, ErrCursor) {
+		t.Fatalf("removed snapshot accepted: %v", err)
+	}
+}
+
+func TestChainValidatesBeyondRequestedPage(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	openFixture(t, s, scope, source)
+	second, err := s.AppendSOW(context.Background(), scope, "master", transition("second"), appendMarker("second"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	_, err = s.AppendSOW(context.Background(), scope, "master", transition("third"), appendMarker("third"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, s.root, "rm", second.RecordPath)
+	storeGit(t, s.root, "commit", "-m", "Broken history fixture")
+	page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1})
+	if !errors.Is(err, ErrRecord) || len(page.Records) != 0 {
+		t.Fatalf("partial success for broken tail: %+v %v", page, err)
+	}
+}
+
+func TestChainPageByteBoundDoesNotDropRecords(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	source = append(source, []byte("\n"+strings.Repeat("x", 700000)+"\n")...)
+	openFixture(t, s, scope, source)
+	for _, id := range []string{"two", "three", "four", "five"} {
+		if _, err := s.AppendSOW(context.Background(), scope, "master", transition(id), appendMarker(id)); err != nil {
+			t.Fatal(err)
+		}
+	}
+	var cursor *ChainCursor
+	var seen int
+	for pages := 0; ; pages++ {
+		if pages > 5 {
+			t.Fatal("cursor failed to advance")
+		}
+		page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: MaxPageRecords, Cursor: cursor})
+		if err != nil {
+			t.Fatal(err)
+		}
+		encoded, err := json.Marshal(page)
+		if err != nil || len(encoded) > MaxPageBytes {
+			t.Fatalf("unbounded response: %d %v", len(encoded), err)
+		}
+		for _, record := range page.Records {
+			seen++
+			if record.Envelope.Sequence != uint64(seen) {
+				t.Fatalf("skipped/duplicate sequence: %d", record.Envelope.Sequence)
+			}
+		}
+		if pages == 0 && page.Next == nil {
+			t.Fatal("fixture did not exercise byte pagination")
+		}
+		cursor = page.Next
+		if cursor == nil {
+			break
+		}
+	}
+	if seen != 5 {
+		t.Fatalf("lost records: %d", seen)
+	}
+}
+
+func TestChainEmptyAndCanceledRead(t *testing.T) {
+	s, scope, _ := storeFixture(t)
+	page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1})
+	if err != nil || len(page.Records) != 0 || page.Next != nil || page.Commit == "" {
+		t.Fatalf("empty: %+v %v", page, err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	cancel()
+	if _, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 1}); err == nil {
+		t.Fatal("canceled query succeeded")
+	}
+}

```

## verified-full-gate.log

```text
Note: switching to '12db2ac588c27d2b3723d816dcea6b00a341675a'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "12db2ac588c27d2b3723d816dcea6b00a341675a"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L11:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:1s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L13:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:1s] go: downloading golang.org/x/text v0.14.0
[verification:L15:7s] go: downloading modernc.org/libc v1.74.4
[verification:L16:10s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:10s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:10s] go: downloading modernc.org/memory v1.11.0
[verification:L19:10s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:24s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.395s
[verification:L21:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	8.120s
[verification:L22:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.124s
[verification:L23:42s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.314s
[verification:L24:43s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
[verification:L25:55s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.349s
[verification:L26:55s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.499s
[verification:L27:55s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.044s
[verification:L28:72s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	17.708s
[verification:L29:128s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.827s
[verification:L30:128s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.086s
[verification:L31:128s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	35.530s
[verification:L32:138s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L33:146s] project registry valid
[verification:L34:146s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L35:146s]   zeo-app: PLANNED (verify-app)
[verification:L36:146s] [34mRunning Go Unit 1 gate...(B[m
[verification:L37:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.100s
[verification:L38:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.017s
[verification:L39:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.031s
[verification:L40:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.021s
[verification:L41:191s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L42:191s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L43:191s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L44:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.051s
[verification:L45:191s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L46:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.019s
[verification:L47:191s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L48:191s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.018s
[verification:L49:191s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L50:191s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.324s
[verification:L51:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.344s
[verification:L52:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.117s
[verification:L53:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.553s
[verification:L54:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.038s
[verification:L55:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.122s
[verification:L56:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
[verification:L57:193s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.300s
[verification:L58:197s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.763s
[verification:L59:197s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.008s
[verification:L60:197s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L61:197s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.612s
[verification:L62:197s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L63:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	37.971s
[verification:L64:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.932s
[verification:L65:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.043s
[verification:L66:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.007s
[verification:L67:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.032s
[verification:L68:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.125s
[verification:L69:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.516s
[verification:L70:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.280s
[verification:L71:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.753s
[verification:L72:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.361s
[verification:L73:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
[verification:L74:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.008s
[verification:L75:238s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L76:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.836s
[verification:L77:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.029s
[verification:L78:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.090s
[verification:L79:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.009s
[verification:L80:301s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.379s
[verification:L81:301s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.602s
[verification:L82:301s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.026s
[verification:L83:301s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.300s
[verification:L84:301s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L85:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.807s
[verification:L86:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.939s
[verification:L87:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.964s
[verification:L88:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.657s
[verification:L89:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.238s
[verification:L90:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.930s
[verification:L91:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.095s
[verification:L92:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	17.574s
[verification:L93:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L94:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.409s
[verification:L95:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.021s
[verification:L96:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
[verification:L97:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.101s
[verification:L98:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.068s
[verification:L99:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.008s
[verification:L100:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.012s
[verification:L101:426s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L102:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L103:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.495s
[verification:L104:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L105:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.679s
[verification:L106:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.070s
[verification:L107:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.202s
[verification:L108:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L109:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.405s
[verification:L110:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.373s
[verification:L111:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.172s
[verification:L112:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.250s
[verification:L113:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.118s
[verification:L114:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.727s
[verification:L115:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L116:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.588s
[verification:L117:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.057s
[verification:L118:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.087s
[verification:L119:426s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.415s
[verification:L120:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.475s
[verification:L121:445s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.466s
[verification:L122:445s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	7.224s
[verification:L123:445s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.151s
[verification:L124:445s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.769s
[verification:L125:445s] [32m=== make verify-go GREEN ===(B[m
[verification:L126:446s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L127:446s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L128:446s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L129:446s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L130:446s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L131:446s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L132:446s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L133:446s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L134:446s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L135:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L136:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L137:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L138:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L139:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L140:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L141:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L142:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L143:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L144:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L145:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L146:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L147:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L148:446s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L149:446s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L150:446s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L151:446s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L152:446s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L153:446s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L154:446s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L155:446s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L156:446s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L157:446s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L158:446s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L159:446s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L160:446s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L161:446s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L162:446s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L163:446s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L164:446s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L165:446s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L166:446s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L167:446s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L168:446s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L169:446s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L170:446s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L171:446s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L172:446s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L173:446s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L174:446s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L175:446s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L176:446s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L177:446s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L178:446s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L179:446s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L180:446s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L181:446s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L182:446s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L183:446s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L184:446s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L185:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L186:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L187:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L188:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L189:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L190:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L191:446s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L192:446s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L193:446s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L194:446s] 
[verification:L195:446s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
