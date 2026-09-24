# #717/#719 context ledger integrity qualification

Prepared head d6cf6b16de0d10c1c3c45707625cbd4956603a18 was qualified on the
explicitly delegated existing zeoci venue and published through the qualified
receipt-bound publisher to https://github.com/rodriveracom/zero-employee/pull/138.
Both issues remain incomplete; PR remains draft. No live activation was performed.
Previous checkpoint and evidence:
https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5760710602.

## Change and qualification boundaries
The context ledger now validates bounded organization/project/session components
and record IDs before filesystem access. Source identity includes unique message
ID and sequence within its session; exact replay preserves the existing record.

Cooperating runtime processes acquire shared/exclusive flock on the private
session directory, with a five-second contention deadline. Read-only queries do
not create missing directories or lock files. Writers serialize source admission,
summary creation and cursor advancement. Immutable records use a synced unique
temporary file, atomic link without replacement, temporary-link removal, parent
sync and exact readback. Cursor replacement uses its own unique temporary file
under the same exclusive session lock. Records and directories must be private,
owned, regular/non-symlink, canonical and bounded; reads reject unknown JSON
fields, duplicate keys, hardlinked records and foreign embedded scope.

Complete inventories are bounded to 4,096 entries and 16 MiB of canonical records
per source/summary directory; individual records are limited to 1 MiB. A summary
must reproduce a complete contiguous source interval and its exact digest list
and aggregate. Cursor readback requires a currently retained valid summary;
advancement preserves exact replay and refuses sequence regression, conflicting
same-sequence updates and backward timestamps. A corrupt cursor is not absence.

New tests cover invalid scope before IO, missing read-only scopes, competing
same-sequence appends from 16 goroutines and four separate test processes, exact
replay without overwrite, foreign scope, rehashed changed source, changed summary
links, unknown JSON fields, symlink/hardlink records, corrupt cursor preservation,
monotonic cursor/replay and an orphaned summary. The processes are isolated test
children on the delegated qualification venue; they are not live runtime workers.

This is integrity work on the existing context-ledger schema, not the full #719
organization work ledger or actor authorization. The private runtime UID remains
a trust boundary; directory flocks coordinate cooperating processes, not a hostile
same-UID attacker. A power loss or interrupted hardlink publication is not proven
by these tests. Uncommitted .pending files remain retained and count toward the
bounded inventory; a surviving extra link causes a conservative unsafe-record
refusal. No automated repair or destructive cleanup is introduced. Darwin
cross-compilation cannot establish native filesystem/runtime behavior.

## Exact required gate plan
```json
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-d6cf6b16-v1",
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

## Signed receipt, verified by qualified binary
```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"f0b8b0d47dbc431457e150133b68cf40ef3f92a69469a6bcd7a58d16fe56aafa","plan_id":"ci-review-d6cf6b16-v1","plan_digest":"11d1da516fb6ff826d342b8a97cd4e55cbd2f02464ca0c191dcbb99c79d86e42","repository":"rodriveracom/zero-employee","head_sha":"d6cf6b16de0d10c1c3c45707625cbd4956603a18","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"a4245aec8850bf051aa0b8d5a6a3bdfe418257cf6e58027fb44f30fdd84547fe","generation":"ledger1","created_at":"2026-09-21T12:54:21.534357Z"},"plan_digest":"11d1da516fb6ff826d342b8a97cd4e55cbd2f02464ca0c191dcbb99c79d86e42","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T12:54:38.610353Z","completed_at":"2026-09-21T13:02:16.019247Z","log_digest":"3f5036af32278680691c2a65a471e2fc1a76af8c24e53aeafb0d590686947c50","log_bytes":22937,"signature":"pp2U77ezTZDYsWvWFnjNCLpYnCuGr3FdbjO36rTcOZH+vlmMIZS3TStOZL8xegiI8Xb2RBg50fjy4v6xnEEMAA=="}
```

## Receipt-bound source publication result
```json
{"receipt_digest":"sha256:33a166187f037e094f2a6592aa801dcb8cbce6f68bb4dd6ccf7c20b0d79b688b","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"f0b8b0d47dbc431457e150133b68cf40ef3f92a69469a6bcd7a58d16fe56aafa","sha":"d6cf6b16de0d10c1c3c45707625cbd4956603a18","state":"PUBLISHED"}
```

## Independent GitHub readback
```json
{
  "title": "Prepare durable worker custody, reviews, and work history (#717/#719)",
  "url": "https://github.com/rodriveracom/zero-employee/pull/138",
  "headRefOid": "d6cf6b16de0d10c1c3c45707625cbd4956603a18",
  "baseRefOid": "9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b",
  "mergeable": "MERGEABLE",
  "isDraft": true,
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/runtime-go-v1",
      "startedAt": "2026-09-21T13:03:32Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/60/1"
    }
  ]
}
```

## Post-gate venue and clock readback
```text
Mon Sep 21 13:02:51 UTC 2026
       Server: 91.189.91.157 (ntp.ubuntu.com)
Poll interval: 34min 8s (min: 32s; max 34min 8s)
         Leap: normal
      Version: 4
      Stratum: 2
    Reference: 84A36001
    Precision: 1us (-24)
Root distance: 22.170ms (max: 5s)
       Offset: -28.660ms
        Delay: 146.592ms
       Jitter: 76.065ms
 Packet count: 1764
    Frequency: +5.221ppm
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17969092   1235772  94% /
/dev/vdb1       40971488 15176476  23681580  40% /var/lib/docker
```

## Complete change since the previous checkpoint
```diff
diff --git a/internal/contextledger/integrity_test.go b/internal/contextledger/integrity_test.go
new file mode 100644
index 00000000..d1e4cb86
--- /dev/null
+++ b/internal/contextledger/integrity_test.go
@@ -0,0 +1,309 @@
+package contextledger
+
+import (
+	"bytes"
+	"fmt"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+)
+
+func integritySource() SourceMessage {
+	return SourceMessage{SchemaVersion: 1, MessageID: "message", OrganizationID: "org", ProjectID: "project", SessionID: "session", Role: "user", Content: "original", Sequence: 1, OccurredAt: time.Date(2026, 9, 21, 0, 0, 0, 0, time.UTC)}
+}
+func integrityStore(t *testing.T) *Store {
+	t.Helper()
+	s, err := NewStore(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	return s
+}
+func retainTestRecord(t *testing.T, path string, v any) {
+	t.Helper()
+	data, err := canonical(v)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, data, 0600); err != nil {
+		t.Fatal(err)
+	}
+}
+func admitTestSummary(t *testing.T, s *Store, id string, through uint64) Summary {
+	t.Helper()
+	v := Summary{SchemaVersion: 1, SummaryID: id, OrganizationID: "org", ProjectID: "project", SessionID: "session", Content: "retained summary", FromSequence: 1, ToSequence: through, CreatedAt: integritySource().OccurredAt}
+	if err := s.AdmitSummary(v); err != nil {
+		t.Fatal(err)
+	}
+	manifest, err := s.Manifest("org", "project", "session")
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, item := range manifest.Summaries {
+		if item.SummaryID == id {
+			return item
+		}
+	}
+	t.Fatal("admitted summary absent")
+	return Summary{}
+}
+func TestContextScopeRefusedBeforeFilesystemAccess(t *testing.T) {
+	for _, bad := range []string{"../escape", "..", "*", "project?", "[org]", "a/b", "a\\b", "tab\tvalue", strings.Repeat("a", 129)} {
+		t.Run(fmt.Sprintf("%q", bad), func(t *testing.T) {
+			s := integrityStore(t)
+			m := integritySource()
+			m.OrganizationID = bad
+			if s.AddSource(m) == nil {
+				t.Fatal("source scope accepted")
+			}
+			if _, err := s.Manifest(bad, "project", "session"); err == nil {
+				t.Fatal("manifest scope accepted")
+			}
+			if _, err := s.Cursor("org", bad, "session"); err == nil {
+				t.Fatal("cursor scope accepted")
+			}
+			summary := Summary{SchemaVersion: 1, SummaryID: bad, OrganizationID: "org", ProjectID: "project", SessionID: "session", Content: "summary", FromSequence: 1, ToSequence: 1, CreatedAt: time.Now()}
+			if s.AdmitSummary(summary) == nil {
+				t.Fatal("summary path accepted")
+			}
+			if s.AdvanceCursor(CompactionCursor{OrganizationID: "org", ProjectID: "project", SessionID: bad, SummaryID: "summary", AdvancedAt: time.Now()}) == nil {
+				t.Fatal("cursor path accepted")
+			}
+			entries, err := os.ReadDir(s.Root)
+			if err != nil || len(entries) != 0 {
+				t.Fatal("invalid scope changed filesystem", entries, err)
+			}
+		})
+	}
+}
+func TestContextMissingReadIsReadOnly(t *testing.T) {
+	s := integrityStore(t)
+	if m, err := s.Manifest("org", "project", "absent"); err != nil || len(m.Sources) != 0 {
+		t.Fatal(m, err)
+	}
+	if _, err := s.Cursor("org", "project", "absent"); !os.IsNotExist(err) {
+		t.Fatal(err)
+	}
+	entries, err := os.ReadDir(s.Root)
+	if err != nil || len(entries) != 0 {
+		t.Fatal(entries, err)
+	}
+}
+func TestContextConflictingAppendsKeepOneCompleteRecord(t *testing.T) {
+	s := integrityStore(t)
+	var wg sync.WaitGroup
+	results := make(chan error, 16)
+	for i := 0; i < 16; i++ {
+		wg.Add(1)
+		go func(i int) {
+			defer wg.Done()
+			m := integritySource()
+			m.MessageID = fmt.Sprintf("message-%02d", i)
+			m.Content = fmt.Sprint(i)
+			results <- (&Store{Root: s.Root}).AddSource(m)
+		}(i)
+	}
+	wg.Wait()
+	close(results)
+	successes := 0
+	for err := range results {
+		if err == nil {
+			successes++
+		}
+	}
+	if successes != 1 {
+		t.Fatal("sequence was not unique", successes)
+	}
+	manifest, err := s.Manifest("org", "project", "session")
+	if err != nil || len(manifest.Sources) != 1 {
+		t.Fatal(manifest, err)
+	}
+	selected := manifest.Sources[0]
+	path := filepath.Join(s.Root, "org", "project", "session", "sources", filename(1, selected.MessageID))
+	before, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for i := 0; i < 4; i++ {
+		if err := (&Store{Root: s.Root}).AddSource(selected); err != nil {
+			t.Fatal("exact replay", err)
+		}
+	}
+	selected.Content = "overwrite"
+	if s.AddSource(selected) == nil {
+		t.Fatal("conflicting replay accepted")
+	}
+	after, err := os.ReadFile(path)
+	if err != nil || !bytes.Equal(before, after) {
+		t.Fatal("history overwritten", err)
+	}
+}
+func TestContextAppendProcess(t *testing.T) {
+	root := os.Getenv("ZEO_CONTEXT_TEST_ROOT")
+	if root == "" {
+		return
+	}
+	m := integritySource()
+	m.Content = os.Getenv("ZEO_CONTEXT_TEST_CONTENT")
+	if err := (&Store{Root: root}).AddSource(m); err != nil {
+		os.Exit(23)
+	}
+	os.Exit(0)
+}
+func TestContextIndependentProcessesCannotOverwrite(t *testing.T) {
+	s := integrityStore(t)
+	var children []*exec.Cmd
+	for i := 0; i < 4; i++ {
+		cmd := exec.Command(os.Args[0], "-test.run=^TestContextAppendProcess$")
+		cmd.Env = append(os.Environ(), "ZEO_CONTEXT_TEST_ROOT="+s.Root, "ZEO_CONTEXT_TEST_CONTENT="+fmt.Sprint(i))
+		if err := cmd.Start(); err != nil {
+			t.Fatal(err)
+		}
+		children = append(children, cmd)
+	}
+	successes := 0
+	for _, cmd := range children {
+		err := cmd.Wait()
+		if err == nil {
+			successes++
+		} else if exit, ok := err.(*exec.ExitError); !ok || exit.ExitCode() != 23 {
+			t.Fatal(err)
+		}
+	}
+	if successes != 1 {
+		t.Fatal("cross-process overwrite", successes)
+	}
+	manifest, err := s.Manifest("org", "project", "session")
+	if err != nil || len(manifest.Sources) != 1 {
+		t.Fatal(manifest, err)
+	}
+}
+func TestContextReadbackRejectsCorruptOrForeignEvidence(t *testing.T) {
+	for _, mode := range []string{"foreign-scope", "source-changed", "summary-link", "unknown-field", "symlink", "hardlink", "malformed-cursor"} {
+		t.Run(mode, func(t *testing.T) {
+			s := integrityStore(t)
+			m := integritySource()
+			if err := s.AddSource(m); err != nil {
+				t.Fatal(err)
+			}
+			summary := admitTestSummary(t, s, "summary", 1)
+			dir := filepath.Join(s.Root, "org", "project", "session")
+			path := filepath.Join(dir, "sources", filename(1, m.MessageID))
+			switch mode {
+			case "foreign-scope":
+				m.ProjectID = "foreign"
+				m.Digest = digest([]byte(m.Content))
+				retainTestRecord(t, path, m)
+			case "source-changed":
+				m.Content = "substituted"
+				m.Digest = digest([]byte(m.Content))
+				retainTestRecord(t, path, m)
+			case "summary-link":
+				summary.SourceDigests = []string{strings.Repeat("a", 64)}
+				retainTestRecord(t, filepath.Join(dir, "summaries", "summary.json"), summary)
+			case "unknown-field":
+				data, err := os.ReadFile(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				data = bytes.Replace(data, []byte("{\n"), []byte("{\n  \"injected\": true,\n"), 1)
+				if err := os.WriteFile(path, data, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "symlink":
+				moved := filepath.Join(t.TempDir(), "outside.json")
+				if err := os.Rename(path, moved); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(moved, path); err != nil {
+					t.Fatal(err)
+				}
+			case "hardlink":
+				if err := os.Link(path, filepath.Join(t.TempDir(), "alias.json")); err != nil {
+					t.Fatal(err)
+				}
+			case "malformed-cursor":
+				cursorPath := filepath.Join(dir, "cursor.json")
+				if err := os.WriteFile(cursorPath, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+				cursor := CompactionCursor{OrganizationID: "org", ProjectID: "project", SessionID: "session", SummaryID: summary.SummaryID, AggregateDigest: summary.AggregateDigest, ThroughSequence: 1, AdvancedAt: time.Now()}
+				if s.AdvanceCursor(cursor) == nil {
+					t.Fatal("corrupt cursor replaced")
+				}
+				retained, err := os.ReadFile(cursorPath)
+				if err != nil || string(retained) != "{" {
+					t.Fatal("corrupt cursor erased", err)
+				}
+				return
+			}
+			if _, err := s.Manifest("org", "project", "session"); err == nil {
+				t.Fatal("invalid history accepted", mode)
+			}
+		})
+	}
+}
+func TestContextCursorMonotonicReplayAndSourceVerification(t *testing.T) {
+	s := integrityStore(t)
+	m := integritySource()
+	if err := s.AddSource(m); err != nil {
+		t.Fatal(err)
+	}
+	one := admitTestSummary(t, s, "one", 1)
+	m.MessageID = "second"
+	m.Sequence = 2
+	m.Content = "second"
+	if err := s.AddSource(m); err != nil {
+		t.Fatal(err)
+	}
+	two := admitTestSummary(t, s, "two", 2)
+	now := time.Now().UTC()
+	cursor := func(v Summary, at time.Time) CompactionCursor {
+		return CompactionCursor{OrganizationID: "org", ProjectID: "project", SessionID: "session", SummaryID: v.SummaryID, AggregateDigest: v.AggregateDigest, ThroughSequence: v.ToSequence, AdvancedAt: at}
+	}
+	first := cursor(one, now)
+	second := cursor(two, now.Add(time.Second))
+	if err := s.AdvanceCursor(first); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.AdvanceCursor(second); err != nil {
+		t.Fatal(err)
+	}
+	if err := s.AdvanceCursor(second); err != nil {
+		t.Fatal("exact replay refused", err)
+	}
+	if s.AdvanceCursor(first) == nil {
+		t.Fatal("cursor regressed")
+	}
+	changed := second
+	changed.AdvancedAt = now.Add(2 * time.Second)
+	if s.AdvanceCursor(changed) == nil {
+		t.Fatal("same-sequence history rewritten")
+	}
+	retained, err := s.Cursor("org", "project", "session")
+	if err != nil || retained.SummaryID != "two" || !retained.AdvancedAt.Equal(second.AdvancedAt) {
+		t.Fatal(retained, err)
+	}
+	if err := os.Remove(filepath.Join(s.Root, "org", "project", "session", "summaries", "two.json")); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.Cursor("org", "project", "session"); err == nil {
+		t.Fatal("orphan cursor trusted")
+	}
+}
+func TestContextDirectoryAliasRefused(t *testing.T) {
+	s := integrityStore(t)
+	if err := os.Symlink(t.TempDir(), filepath.Join(s.Root, "org")); err != nil {
+		t.Fatal(err)
+	}
+	if s.AddSource(integritySource()) == nil {
+		t.Fatal("aliased scope written")
+	}
+	if _, err := s.Manifest("org", "project", "session"); err == nil {
+		t.Fatal("aliased scope read")
+	}
+}
diff --git a/internal/contextledger/ledger.go b/internal/contextledger/ledger.go
index cdee6197..8c829a28 100644
--- a/internal/contextledger/ledger.go
+++ b/internal/contextledger/ledger.go
@@ -5,12 +5,11 @@ package contextledger
 import (
 	"crypto/sha256"
 	"encoding/hex"
-	"encoding/json"
 	"errors"
+	"fmt"
 	"os"
 	"path/filepath"
-	"sort"
-	"strings"
+	"reflect"
 	"time"
 )
 
@@ -56,30 +55,71 @@ type CompactionCursor struct {
 type Store struct{ Root string }
 
 func NewStore(runtimeRoot string) (*Store, error) {
-	r := filepath.Join(runtimeRoot, "context-ledger")
-	if err := os.MkdirAll(r, 0o700); err != nil {
+	root, err := filepath.EvalSymlinks(runtimeRoot)
+	if err != nil {
 		return nil, err
 	}
-	return &Store{r}, nil
-}
-func (s *Store) AddSource(m SourceMessage) error {
-	if m.SchemaVersion != 1 || !safe(m.MessageID) || !safe(m.OrganizationID) || !safe(m.ProjectID) || !safe(m.SessionID) || m.Sequence == 0 || m.Content == "" || m.OccurredAt.IsZero() {
-		return errors.New("context.source_invalid")
+	root, err = filepath.Abs(root)
+	if err != nil {
+		return nil, err
 	}
-	sum := sha256.Sum256([]byte(m.Content))
-	m.Digest = hex.EncodeToString(sum[:])
-	return immutable(filepath.Join(s.Root, m.OrganizationID, m.ProjectID, m.SessionID, "sources", filename(m.Sequence, m.MessageID)), m)
+	root = filepath.Join(root, "context-ledger")
+	if err := privateDirectory(root, true); err != nil {
+		return nil, err
+	}
+	return &Store{Root: root}, nil
 }
+
 func safe(v string) bool {
-	return v != "" && v != "." && v != ".." && !strings.ContainsAny(v, "/\\\x00\n\r")
+	if len(v) == 0 || len(v) > 128 || v == "." || v == ".." {
+		return false
+	}
+	for _, r := range v {
+		if !(r >= 'a' && r <= 'z' || r >= 'A' && r <= 'Z' || r >= '0' && r <= '9' || r == '-' || r == '_' || r == '.' || r == ':') {
+			return false
+		}
+	}
+	return true
 }
-func (s *Store) AdmitSummary(v Summary) error {
-	sources, err := s.sources(v.OrganizationID, v.ProjectID, v.SessionID)
+func scope(org, project, session string) bool { return safe(org) && safe(project) && safe(session) }
+func validSource(m SourceMessage) bool {
+	return m.SchemaVersion == 1 && safe(m.MessageID) && scope(m.OrganizationID, m.ProjectID, m.SessionID) && m.Sequence > 0 && m.Content != "" && len(m.Content) <= maxRecordBytes/2 && safe(m.Role) && !m.OccurredAt.IsZero()
+}
+func validSummary(v Summary) bool {
+	return v.SchemaVersion == 1 && safe(v.SummaryID) && scope(v.OrganizationID, v.ProjectID, v.SessionID) && v.FromSequence > 0 && v.ToSequence >= v.FromSequence && v.ToSequence-v.FromSequence < maxRecords && v.Content != "" && len(v.Content) <= maxRecordBytes/2 && !v.CreatedAt.IsZero()
+}
+
+func (s *Store) AddSource(m SourceMessage) error {
+	if !validSource(m) {
+		return errors.New("context.source_invalid")
+	}
+	m.Digest = digest([]byte(m.Content))
+	dir, release, err := s.lockSession(m.OrganizationID, m.ProjectID, m.SessionID, true)
 	if err != nil {
 		return err
 	}
-	if v.SchemaVersion != 1 || v.SummaryID == "" || v.FromSequence == 0 || v.ToSequence < v.FromSequence || v.Content == "" || v.CreatedAt.IsZero() {
-		return errors.New("context.summary_invalid")
+	defer release()
+	sources, err := readSources(dir, m.OrganizationID, m.ProjectID, m.SessionID)
+	if err != nil {
+		return err
+	}
+	for _, prior := range sources {
+		if prior.Sequence == m.Sequence || prior.MessageID == m.MessageID {
+			if reflect.DeepEqual(prior, m) {
+				return syncDirectory(filepath.Join(dir, "sources"))
+			}
+			return errors.New("context.source_identity_conflict")
+		}
+	}
+	if len(sources) >= maxRecords {
+		return errors.New("context.inventory_limit")
+	}
+	return immutable(filepath.Join(dir, "sources", filename(m.Sequence, m.MessageID)), m)
+}
+
+func bindSummary(v Summary, sources []SourceMessage) (Summary, error) {
+	if !validSummary(v) {
+		return Summary{}, errors.New("context.summary_invalid")
 	}
 	var selected []SourceMessage
 	for _, m := range sources {
@@ -87,118 +127,186 @@ func (s *Store) AdmitSummary(v Summary) error {
 			selected = append(selected, m)
 		}
 	}
-	if len(selected) != int(v.ToSequence-v.FromSequence+1) {
-		return errors.New("context.summary_source_gap")
+	if uint64(len(selected)) != v.ToSequence-v.FromSequence+1 {
+		return Summary{}, errors.New("context.summary_source_gap")
 	}
 	h := sha256.New()
 	v.SourceDigests = nil
 	for i, m := range selected {
 		if m.Sequence != v.FromSequence+uint64(i) {
-			return errors.New("context.summary_source_gap")
+			return Summary{}, errors.New("context.summary_source_gap")
 		}
 		v.SourceDigests = append(v.SourceDigests, m.Digest)
 		h.Write([]byte(m.Digest))
 	}
 	v.AggregateDigest = hex.EncodeToString(h.Sum(nil))
-	return immutable(filepath.Join(s.Root, v.OrganizationID, v.ProjectID, v.SessionID, "summaries", v.SummaryID+".json"), v)
+	return v, nil
+}
+func (s *Store) AdmitSummary(v Summary) error {
+	if !validSummary(v) {
+		return errors.New("context.summary_invalid")
+	}
+	dir, release, err := s.lockSession(v.OrganizationID, v.ProjectID, v.SessionID, true)
+	if err != nil {
+		return err
+	}
+	defer release()
+	manifest, err := readManifest(dir, v.OrganizationID, v.ProjectID, v.SessionID)
+	if err != nil {
+		return err
+	}
+	bound, err := bindSummary(v, manifest.Sources)
+	if err != nil {
+		return err
+	}
+	for _, prior := range manifest.Summaries {
+		if prior.SummaryID == bound.SummaryID {
+			return immutable(filepath.Join(dir, "summaries", bound.SummaryID+".json"), bound)
+		}
+	}
+	if len(manifest.Summaries) >= maxRecords {
+		return errors.New("context.inventory_limit")
+	}
+	return immutable(filepath.Join(dir, "summaries", bound.SummaryID+".json"), bound)
 }
 func (s *Store) Manifest(org, project, session string) (Manifest, error) {
-	src, err := s.sources(org, project, session)
+	dir, release, err := s.lockSession(org, project, session, false)
+	if errors.Is(err, os.ErrNotExist) {
+		return Manifest{Sources: []SourceMessage{}}, nil
+	}
+	if err != nil {
+		return Manifest{}, err
+	}
+	defer release()
+	return readManifest(dir, org, project, session)
+}
+func readManifest(dir, org, project, session string) (Manifest, error) {
+	sources, err := readSources(dir, org, project, session)
+	if err != nil {
+		return Manifest{}, err
+	}
+	entries, err := documents(filepath.Join(dir, "summaries"))
 	if err != nil {
 		return Manifest{}, err
 	}
-	paths, _ := filepath.Glob(filepath.Join(s.Root, org, project, session, "summaries", "*.json"))
-	sort.Strings(paths)
-	out := Manifest{Sources: src}
-	for _, p := range paths {
+	out := Manifest{Sources: sources}
+	total := 0
+	for _, name := range entries {
 		var v Summary
-		if err := read(p, &v); err != nil {
+		data, err := readRecord(filepath.Join(dir, "summaries", name), &v)
+		total += len(data)
+		if err != nil {
 			return Manifest{}, err
 		}
+		if total > maxInventoryBytes {
+			return Manifest{}, errors.New("context.inventory_limit")
+		}
+		if !validSummary(v) || v.OrganizationID != org || v.ProjectID != project || v.SessionID != session || name != v.SummaryID+".json" {
+			return Manifest{}, errors.New("context.summary_identity_invalid")
+		}
+		expected, err := bindSummary(v, sources)
+		if err != nil || !reflect.DeepEqual(expected, v) {
+			return Manifest{}, errors.New("context.summary_sources_changed")
+		}
 		out.Summaries = append(out.Summaries, v)
 	}
 	return out, nil
 }
-func (s *Store) AdvanceCursor(v CompactionCursor) error {
-	manifest, err := s.Manifest(v.OrganizationID, v.ProjectID, v.SessionID)
+func readSources(dir, org, project, session string) ([]SourceMessage, error) {
+	entries, err := documents(filepath.Join(dir, "sources"))
 	if err != nil {
-		return err
+		return nil, err
+	}
+	out := make([]SourceMessage, 0, len(entries))
+	ids := map[string]bool{}
+	sequences := map[uint64]bool{}
+	total := 0
+	for _, name := range entries {
+		var m SourceMessage
+		data, err := readRecord(filepath.Join(dir, "sources", name), &m)
+		total += len(data)
+		if err != nil {
+			return nil, err
+		}
+		if total > maxInventoryBytes {
+			return nil, errors.New("context.inventory_limit")
+		}
+		if !validSource(m) || m.OrganizationID != org || m.ProjectID != project || m.SessionID != session || name != filename(m.Sequence, m.MessageID) || m.Digest != digest([]byte(m.Content)) || ids[m.MessageID] || sequences[m.Sequence] {
+			return nil, errors.New("context.source_identity_invalid")
+		}
+		ids[m.MessageID], sequences[m.Sequence] = true, true
+		out = append(out, m)
+	}
+	return out, nil
+}
+func validCursor(v CompactionCursor, org, project, session string, manifest Manifest) bool {
+	if v.SchemaVersion != 1 || !safe(v.SummaryID) || v.OrganizationID != org || v.ProjectID != project || v.SessionID != session || v.AdvancedAt.IsZero() {
+		return false
 	}
-	found := false
 	for _, summary := range manifest.Summaries {
 		if summary.SummaryID == v.SummaryID && summary.AggregateDigest == v.AggregateDigest && summary.ToSequence == v.ThroughSequence {
-			found = true
+			return true
 		}
 	}
-	if !found {
-		return errors.New("context.cursor_summary_unadmitted")
+	return false
+}
+func (s *Store) AdvanceCursor(v CompactionCursor) error {
+	if !scope(v.OrganizationID, v.ProjectID, v.SessionID) || !safe(v.SummaryID) || v.AdvancedAt.IsZero() {
+		return errors.New("context.cursor_invalid")
+	}
+	// Historical callers omit schema_version; the stored contract remains v1.
+	if v.SchemaVersion != 0 && v.SchemaVersion != 1 {
+		return errors.New("context.cursor_invalid")
 	}
 	v.SchemaVersion = 1
-	if v.AdvancedAt.IsZero() {
-		return errors.New("context.cursor_time_missing")
-	}
-	path := filepath.Join(s.Root, v.OrganizationID, v.ProjectID, v.SessionID, "cursor.json")
-	data, _ := json.MarshalIndent(v, "", "  ")
-	data = append(data, '\n')
-	tmp := path + ".tmp"
-	if err := os.WriteFile(tmp, data, 0o600); err != nil {
+	dir, release, err := s.lockSession(v.OrganizationID, v.ProjectID, v.SessionID, true)
+	if err != nil {
 		return err
 	}
-	return os.Rename(tmp, path)
-}
-func (s *Store) Cursor(org, project, session string) (CompactionCursor, error) {
-	var v CompactionCursor
-	err := read(filepath.Join(s.Root, org, project, session, "cursor.json"), &v)
-	return v, err
-}
-func (s *Store) sources(org, project, session string) ([]SourceMessage, error) {
-	paths, _ := filepath.Glob(filepath.Join(s.Root, org, project, session, "sources", "*.json"))
-	sort.Strings(paths)
-	out := make([]SourceMessage, 0, len(paths))
-	for _, p := range paths {
-		var v SourceMessage
-		if err := read(p, &v); err != nil {
-			return nil, err
-		}
-		sum := sha256.Sum256([]byte(v.Content))
-		if v.Digest != hex.EncodeToString(sum[:]) {
-			return nil, errors.New("context.source_digest_mismatch")
-		}
-		out = append(out, v)
+	defer release()
+	manifest, err := readManifest(dir, v.OrganizationID, v.ProjectID, v.SessionID)
+	if err != nil {
+		return err
 	}
-	return out, nil
-}
-func filename(seq uint64, id string) string { return fmtSequence(seq) + "-" + id + ".json" }
-func fmtSequence(v uint64) string {
-	const d = "00000000000000000000"
-	s := ""
-	for {
-		s = string(rune('0'+v%10)) + s
-		v /= 10
-		if v == 0 {
-			break
-		}
+	if !validCursor(v, v.OrganizationID, v.ProjectID, v.SessionID, manifest) {
+		return errors.New("context.cursor_summary_unadmitted")
 	}
-	return d[:len(d)-len(s)] + s
-}
-func immutable(path string, v any) error {
-	data, _ := json.MarshalIndent(v, "", "  ")
-	data = append(data, '\n')
-	if old, err := os.ReadFile(path); err == nil {
-		if string(old) == string(data) {
-			return nil
+	path := filepath.Join(dir, "cursor.json")
+	var prior CompactionCursor
+	_, err = readRecord(path, &prior)
+	if err == nil {
+		if !validCursor(prior, v.OrganizationID, v.ProjectID, v.SessionID, manifest) {
+			return errors.New("context.cursor_invalid")
 		}
-		return errors.New("context.immutable_conflict")
-	}
-	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
+		if reflect.DeepEqual(prior, v) {
+			return syncDirectory(dir)
+		}
+		if v.ThroughSequence <= prior.ThroughSequence || v.AdvancedAt.Before(prior.AdvancedAt) {
+			return errors.New("context.cursor_regression_or_conflict")
+		}
+	} else if !errors.Is(err, os.ErrNotExist) {
 		return err
 	}
-	return os.WriteFile(path, data, 0o600)
+	return replaceRecord(path, v)
 }
-func read(path string, v any) error {
-	data, err := os.ReadFile(path)
+func (s *Store) Cursor(org, project, session string) (CompactionCursor, error) {
+	dir, release, err := s.lockSession(org, project, session, false)
 	if err != nil {
-		return err
+		return CompactionCursor{}, err
+	}
+	defer release()
+	manifest, err := readManifest(dir, org, project, session)
+	if err != nil {
+		return CompactionCursor{}, err
+	}
+	var v CompactionCursor
+	if _, err := readRecord(filepath.Join(dir, "cursor.json"), &v); err != nil {
+		return CompactionCursor{}, err
+	}
+	if !validCursor(v, org, project, session, manifest) {
+		return CompactionCursor{}, errors.New("context.cursor_invalid")
 	}
-	return json.Unmarshal(data, v)
+	return v, nil
 }
+func filename(seq uint64, id string) string { return fmt.Sprintf("%020d-%s.json", seq, id) }
+func digest(data []byte) string             { sum := sha256.Sum256(data); return hex.EncodeToString(sum[:]) }
diff --git a/internal/contextledger/storage.go b/internal/contextledger/storage.go
new file mode 100644
index 00000000..cbf3ab11
--- /dev/null
+++ b/internal/contextledger/storage.go
@@ -0,0 +1,308 @@
+package contextledger
+
+import (
+	"bytes"
+	"encoding/json"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"sort"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"golang.org/x/sys/unix"
+)
+
+const maxRecordBytes = 1 << 20
+const maxInventoryBytes = 16 << 20
+const maxRecords = 4096
+
+// Runtime owns these private directories. Session directory flocks serialize
+// cooperating processes, including readers, without creating files on a read.
+// This is not a sandbox against another process with the runtime's own UID.
+func privateDirectory(path string, create bool) error {
+	if create {
+		if err := os.Mkdir(path, 0700); err != nil && !errors.Is(err, os.ErrExist) {
+			return err
+		}
+	}
+	info, err := os.Lstat(path)
+	if err != nil {
+		return err
+	}
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+	if err != nil {
+		return err
+	}
+	defer f.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(f.Fd()), &st) != nil || st.Mode&0777 != 0700 || st.Uid != uint32(os.Geteuid()) || !info.IsDir() {
+		return errors.New("context.directory_unsafe")
+	}
+	opened, err := f.Stat()
+	if err != nil || !os.SameFile(info, opened) {
+		return errors.New("context.directory_changed")
+	}
+	if create {
+		return syncDirectory(filepath.Dir(path))
+	}
+	return nil
+}
+func syncDirectory(path string) error {
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+	if err != nil {
+		return err
+	}
+	defer f.Close()
+	return f.Sync()
+}
+func (s *Store) lockSession(org, project, session string, write bool) (string, func(), error) {
+	if !scope(org, project, session) {
+		return "", nil, errors.New("context.scope_invalid")
+	}
+	if !filepath.IsAbs(s.Root) || filepath.Clean(s.Root) != s.Root {
+		return "", nil, errors.New("context.root_invalid")
+	}
+	if err := privateDirectory(s.Root, false); err != nil {
+		return "", nil, err
+	}
+	dir := s.Root
+	for _, part := range []string{org, project, session} {
+		dir = filepath.Join(dir, part)
+		if err := privateDirectory(dir, write); err != nil {
+			return "", nil, err
+		}
+	}
+	f, err := os.OpenFile(dir, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+	if err != nil {
+		return "", nil, err
+	}
+	kind := unix.LOCK_SH
+	if write {
+		kind = unix.LOCK_EX
+	}
+	deadline := time.Now().Add(5 * time.Second)
+	for {
+		err = unix.Flock(int(f.Fd()), kind|unix.LOCK_NB)
+		if err == nil {
+			break
+		}
+		if (!errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN)) || !time.Now().Before(deadline) {
+			f.Close()
+			return "", nil, errors.New("context.session_busy")
+		}
+		time.Sleep(5 * time.Millisecond)
+	}
+	release := func() { _ = unix.Flock(int(f.Fd()), unix.LOCK_UN); _ = f.Close() }
+	opened, err := f.Stat()
+	current, statErr := os.Lstat(dir)
+	if err != nil || statErr != nil || !os.SameFile(opened, current) || privateDirectory(dir, false) != nil {
+		release()
+		return "", nil, errors.New("context.session_changed")
+	}
+	return dir, release, nil
+}
+func documents(dir string) ([]string, error) {
+	if err := privateDirectory(dir, false); errors.Is(err, os.ErrNotExist) {
+		return nil, nil
+	} else if err != nil {
+		return nil, err
+	}
+	f, err := os.OpenFile(dir, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+	if err != nil {
+		return nil, err
+	}
+	defer f.Close()
+	entries, err := f.ReadDir(maxRecords + 1)
+	if err != nil && !errors.Is(err, io.EOF) {
+		return nil, err
+	}
+	if len(entries) > maxRecords {
+		return nil, errors.New("context.inventory_limit")
+	}
+	names := make([]string, 0, len(entries))
+	for _, entry := range entries {
+		// A unique temporary file is never a committed record. Interrupted writes
+		// retain it as uncommitted evidence; it still counts against inventory size.
+		if strings.HasPrefix(entry.Name(), ".pending-") {
+			continue
+		}
+		if !strings.HasSuffix(entry.Name(), ".json") || entry.Type()&os.ModeType != 0 {
+			return nil, errors.New("context.inventory_invalid")
+		}
+		names = append(names, entry.Name())
+	}
+	sort.Strings(names)
+	return names, nil
+}
+func canonical(v any) ([]byte, error) {
+	data, err := json.MarshalIndent(v, "", "  ")
+	if err != nil {
+		return nil, err
+	}
+	data = append(data, '\n')
+	if len(data) > maxRecordBytes {
+		return nil, errors.New("context.record_limit")
+	}
+	return data, nil
+}
+func readBytes(path string) ([]byte, error) {
+	if err := privateDirectory(filepath.Dir(path), false); err != nil {
+		return nil, err
+	}
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return nil, err
+	}
+	defer f.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(f.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 || st.Size > maxRecordBytes {
+		return nil, errors.New("context.record_unsafe")
+	}
+	data, err := io.ReadAll(io.LimitReader(f, maxRecordBytes+1))
+	if err != nil {
+		return nil, err
+	}
+	if len(data) > maxRecordBytes {
+		return nil, errors.New("context.record_limit")
+	}
+	before, err := f.Stat()
+	after, statErr := os.Lstat(path)
+	if err != nil || statErr != nil || !os.SameFile(before, after) {
+		return nil, errors.New("context.record_changed")
+	}
+	return data, nil
+}
+func readRecord(path string, v any) ([]byte, error) {
+	data, err := readBytes(path)
+	if err != nil {
+		return nil, err
+	}
+	if err := authorityjson.Decode(data, v); err != nil {
+		return nil, errors.New("context.record_invalid")
+	}
+	expected, err := canonical(v)
+	if err != nil || !bytes.Equal(data, expected) {
+		return nil, errors.New("context.record_noncanonical")
+	}
+	return data, nil
+}
+func stageRecord(path string, data []byte) (string, error) {
+	dir := filepath.Dir(path)
+	if err := privateDirectory(dir, true); err != nil {
+		return "", err
+	}
+	f, err := os.CreateTemp(dir, ".pending-")
+	if err != nil {
+		return "", err
+	}
+	name := f.Name()
+	fail := func(err error) (string, error) { f.Close(); os.Remove(name); return "", err }
+	if err := f.Chmod(0600); err != nil {
+		return fail(err)
+	}
+	if _, err := f.Write(data); err != nil {
+		return fail(err)
+	}
+	if err := f.Sync(); err != nil {
+		return fail(err)
+	}
+	if err := f.Close(); err != nil {
+		os.Remove(name)
+		return "", err
+	}
+	return name, nil
+}
+func immutable(path string, v any) error {
+	data, err := canonical(v)
+	if err != nil {
+		return err
+	}
+	prior, err := readBytes(path)
+	if err == nil {
+		if !bytes.Equal(prior, data) {
+			return errors.New("context.immutable_conflict")
+		}
+		return syncDirectory(filepath.Dir(path))
+	}
+	if !errors.Is(err, os.ErrNotExist) {
+		return err
+	}
+	if err := checkAppendCapacity(path, data); err != nil {
+		return err
+	}
+	tmp, err := stageRecord(path, data)
+	if err != nil {
+		return err
+	}
+	defer os.Remove(tmp)
+	if err := os.Link(tmp, path); err != nil {
+		if !errors.Is(err, os.ErrExist) {
+			return err
+		}
+		prior, readErr := readBytes(path)
+		if readErr != nil || !bytes.Equal(prior, data) {
+			return errors.New("context.immutable_conflict")
+		}
+	} else if err := os.Remove(tmp); err != nil {
+		return err
+	}
+	if err := syncDirectory(filepath.Dir(path)); err != nil {
+		return err
+	}
+	retained, err := readBytes(path)
+	if err != nil || !bytes.Equal(retained, data) {
+		return errors.New("context.record_changed")
+	}
+	return nil
+}
+
+// Called only while holding the session's exclusive lock, after validating the
+// previous cursor and monotonic advancement. Temporary names never collide.
+func replaceRecord(path string, v any) error {
+	data, err := canonical(v)
+	if err != nil {
+		return err
+	}
+	tmp, err := stageRecord(path, data)
+	if err != nil {
+		return err
+	}
+	defer os.Remove(tmp)
+	if err := os.Rename(tmp, path); err != nil {
+		return err
+	}
+	if err := syncDirectory(filepath.Dir(path)); err != nil {
+		return err
+	}
+	retained, err := readBytes(path)
+	if err != nil || !bytes.Equal(retained, data) {
+		return errors.New("context.record_changed")
+	}
+	return nil
+}
+
+func checkAppendCapacity(path string, data []byte) error {
+	dir := filepath.Dir(path)
+	names, err := documents(dir)
+	if err != nil {
+		return err
+	}
+	if len(names) >= maxRecords {
+		return errors.New("context.inventory_limit")
+	}
+	total := len(data)
+	for _, name := range names {
+		prior, err := readBytes(filepath.Join(dir, name))
+		if err != nil {
+			return err
+		}
+		total += len(prior)
+		if total > maxInventoryBytes {
+			return errors.New("context.inventory_limit")
+		}
+	}
+	return nil
+}
```

## Complete signed-receipt log
```text
Note: switching to 'd6cf6b16de0d10c1c3c45707625cbd4956603a18'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "d6cf6b16de0d10c1c3c45707625cbd4956603a18"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L9:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L10:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L13:0s] go: downloading golang.org/x/text v0.14.0
[verification:L14:8s] go: downloading modernc.org/libc v1.74.4
[verification:L15:11s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:11s] go: downloading github.com/google/uuid v1.6.0
[verification:L17:11s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:11s] go: downloading modernc.org/memory v1.11.0
[verification:L19:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:20s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.112s
[verification:L21:38s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.278s
[verification:L22:38s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.033s
[verification:L23:50s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.256s
[verification:L24:50s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.366s
[verification:L25:50s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L26:63s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.250s
[verification:L27:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	73.090s
[verification:L28:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.151s
[verification:L29:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	36.586s
[verification:L30:136s] project registry valid
[verification:L31:136s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L32:136s]   zeo-app: PLANNED (verify-app)
[verification:L33:136s] [34mRunning Go Unit 1 gate...(B[m
[verification:L34:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.552s
[verification:L35:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
[verification:L36:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.012s
[verification:L37:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.010s
[verification:L38:184s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L39:184s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L40:184s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L41:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.053s
[verification:L42:184s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L43:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.009s
[verification:L44:184s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L45:184s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.022s
[verification:L46:184s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L47:184s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.293s
[verification:L48:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.395s
[verification:L49:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.239s
[verification:L50:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.547s
[verification:L51:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L52:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.194s
[verification:L53:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
[verification:L54:185s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.387s
[verification:L55:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.781s
[verification:L56:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.015s
[verification:L57:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L58:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.661s
[verification:L59:190s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L60:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	40.759s
[verification:L61:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.192s
[verification:L62:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.036s
[verification:L63:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.016s
[verification:L64:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.062s
[verification:L65:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.172s
[verification:L66:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.586s
[verification:L67:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.398s
[verification:L68:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	12.083s
[verification:L69:232s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.393s
[verification:L70:232s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.045s
[verification:L71:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.011s
[verification:L72:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.015s
[verification:L73:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.274s
[verification:L74:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
[verification:L75:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.152s
[verification:L76:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.008s
[verification:L77:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	63.145s
[verification:L78:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.503s
[verification:L79:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.028s
[verification:L80:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.343s
[verification:L81:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.008s
[verification:L82:301s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	47.918s
[verification:L83:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	138.252s
[verification:L84:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.001s
[verification:L85:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.633s
[verification:L86:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.248s
[verification:L87:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.965s
[verification:L88:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.109s
[verification:L89:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.646s
[verification:L90:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L91:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.398s
[verification:L92:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.023s
[verification:L93:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.057s
[verification:L94:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.158s
[verification:L95:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.066s
[verification:L96:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L97:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.018s
[verification:L98:439s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L99:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L100:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.541s
[verification:L101:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.008s
[verification:L102:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.755s
[verification:L103:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.078s
[verification:L104:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.221s
[verification:L105:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.039s
[verification:L106:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.592s
[verification:L107:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.457s
[verification:L108:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	5.002s
[verification:L109:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	12.094s
[verification:L110:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L111:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.669s
[verification:L112:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.025s
[verification:L113:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.586s
[verification:L114:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.064s
[verification:L115:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
[verification:L116:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.753s
[verification:L117:439s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	9.335s
[verification:L118:455s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	19.632s
[verification:L119:455s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.212s
[verification:L120:455s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.897s
[verification:L121:455s] [32m=== make verify-go GREEN ===(B[m
[verification:L122:455s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L123:455s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L124:455s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L125:455s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L126:455s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L127:455s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L128:455s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L129:455s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L130:455s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L131:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L132:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L133:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L134:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L135:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L136:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L137:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L138:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L139:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L140:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L141:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L142:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L143:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L144:455s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L145:455s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L146:455s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L147:455s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L148:455s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L149:455s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L150:455s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L151:455s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L152:455s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L153:455s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L154:455s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L155:455s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L156:455s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L157:455s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L158:455s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L159:455s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L160:455s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L161:455s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L162:455s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L163:455s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L164:455s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L165:455s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L166:455s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L167:455s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L168:455s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L169:455s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L170:455s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L171:455s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L172:455s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L173:455s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L174:455s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L175:455s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L176:455s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L177:455s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L178:455s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L179:455s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L180:455s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L181:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L182:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L183:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L184:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L185:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L186:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L187:455s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L188:455s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L189:455s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L190:456s] 
[verification:L191:456s] [32m=== make verify GREEN (registry + active projects) ===(B[m

```

## Remaining work

No App attestation is inferred from local qualification or Woodpecker status.
Live C1/provider recovery, native/window behavior, real model behavior, power-loss
qualification, act9 and the full work-ledger program remain outstanding alongside
the larger #717/#719 acceptance ledger. Existing-zeoci qualification and
receipt-bound publication are delegated; this run made no controller/worker
activation, live owner operation, credential-policy change or bootstrap revocation.

The previous successful guest checkout was externally archived, its source,
outcome and log hashes checked, then retired with the pinned qualified helper.
Host receipt, source bundle and log remain retained. No new venue was provisioned.
The SOW work-ledger specification was re-read from issue719 comment5745116008;
its full acceptance requirements are not replaced by the context-ledger work here.
