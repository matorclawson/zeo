# #717/#719 SOW record codec qualification

Prepared head b929493c07f49eb93184f07975c3d8dddfe9409f was qualified on the
explicitly delegated existing zeoci venue and published through the qualified
receipt-bound publisher to https://github.com/rodriveracom/zero-employee/pull/138.
Both issues remain incomplete; PR remains draft. No live activation was performed.
Previous checkpoint and evidence:
https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5760959355.

## Change and qualification boundaries
The new workledger codec wraps existing SOW frontmatter-plus-body documents with
a closed runtime attribution envelope. It reuses corpus.ParseFrontmatter,
RenderFrontmatter and authoring.ValidateSOW/SchemaRev17, preserving the existing
SOW status and claim-check validator. Complete record documents retain canonical
SOW basenames in the single project/stream directory; the filename slug contains
kind, sequence and full content hash. Frontmatter rev remains the SOW revision.

The envelope binds organization, project, stream, SOW number, work/record
repositories, sorted issue scope, kind, sequence, predecessor hash, operation ID,
seat, recorded time and canonical source-document digest. Complete bytes supply
the record's content hash; no recursive self-hash is embedded. First SOW record
is a revision-1 DRAFT/DESIGN charter with no predecessor. Subsequent SOW snapshots
explicitly supersede the predecessor hash. Supported snapshot kinds are charter,
transition, claim, bind, finding and closeout. Ruling, message, learning and mirror
event codecs remain to be implemented using their corresponding record genres.

Build/read refuse invalid paths or scope, caller-supplied envelopes, unknown
metadata fields, ambiguous Unicode/case aliases (including nested fields), invalid
schema/claim checks, noncanonical bytes, changed source links and hash/path
mismatch. Embedding never rounds uint64 sequences through float64. Successor
validation re-parses both full documents, checking exact prior hash, sequence,
increasing SOW revision, distinct operation and nondecreasing recorded time.
Public Record fields cannot substitute metadata independently of stored bytes.

Tests cover sow-lint compatibility, offline readback under a different clone
root without writes/provider access, caller-data ownership, scope/schema/claim
refusal, tampering and rehashed malformed records, predecessor/revision checks,
uint64 maximum sequence, case aliases and full corpus stream/revision identity.
The corpus regression demonstrates that per-record directories would produce an
ambiguous stream, verifies the corrected single-directory chain passes the whole
corpus grader, and verifies duplicate SOW revision claims still produce n-collision.

The earlier 47f8db6a gate passed but did not contain that corpus regression. It was
retained, not published; read-only inspection of StreamIndex exposed the layout
gap. b929493c corrects it and requires its own full qualification receipt.

This is record encoding/verification, not durable append, authenticated seat
admission, socket verbs, live ledger activation, or evidence that a claimed check
actually succeeded. Attribution and lane scope are trusted-runtime inputs, not
self-authenticating proof. Append must derive them under current admission and
serialize lineage and operation replay. Rulings, mirrors, queries, CLI/native
projection and distillation remain under the full #719 program. No live org-repo
charter was opened; that remains sequenced after SOW01 SHIPPED and SOW02 underway.
Native runtime and power-loss behavior are not established by these tests.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-b929493c-v1",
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
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"91e4de20a39cd347a296855db31ad31ef99ec0e248980f9f9df08f03c569dbd4","plan_id":"ci-review-b929493c-v1","plan_digest":"d9c6ca8ddca6f1138bdc95dba61981ba555ec9ccb1f5ddf154ba4319fab0c255","repository":"rodriveracom/zero-employee","head_sha":"b929493c07f49eb93184f07975c3d8dddfe9409f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"7cfcbc9f07be7b0f69d713cb51ce7be32140962405c5eb18e032f0608e129b27","generation":"sowrecord2","created_at":"2026-09-21T13:23:57.413754Z"},"plan_digest":"d9c6ca8ddca6f1138bdc95dba61981ba555ec9ccb1f5ddf154ba4319fab0c255","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T13:27:48.715325Z","completed_at":"2026-09-21T13:35:24.303402Z","log_digest":"f6dda343a17ff19be75bb96e0b134e1918964f5e889b799421e8f2e7e4f81538","log_bytes":23273,"signature":"NeiZrXqqPtAEKfToed6onDXjY2bcUVvUNyNMuphs6sD4kKduRdPkRNmbzJbrBn2zkwdbDWMRPoJKS5uzPcsWAg=="}
```

## Receipt-bound source publication result
```json
{"receipt_digest":"sha256:986d8f79ab239753b2b822c24770e52579c25101cf1438d738eeb20e029d9d44","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"91e4de20a39cd347a296855db31ad31ef99ec0e248980f9f9df08f03c569dbd4","sha":"b929493c07f49eb93184f07975c3d8dddfe9409f","state":"PUBLISHED"}
```

## Independent GitHub readback
```json
{
  "title": "Prepare durable worker custody, reviews, and work history (#717/#719)",
  "url": "https://github.com/rodriveracom/zero-employee/pull/138",
  "headRefOid": "b929493c07f49eb93184f07975c3d8dddfe9409f",
  "baseRefOid": "9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b",
  "mergeable": "MERGEABLE",
  "isDraft": true,
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/runtime-go-v1",
      "startedAt": "2026-09-21T13:36:49Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/61/1"
    }
  ]
}
```

## Post-gate venue and clock readback
```text
Mon Sep 21 13:36:20 UTC 2026
       Server: 91.189.91.157 (ntp.ubuntu.com)
Poll interval: 34min 8s (min: 32s; max 34min 8s)
         Leap: normal
      Version: 4
      Stratum: 2
    Reference: 84A36001
    Precision: 1us (-24)
Root distance: 22.124ms (max: 5s)
       Offset: -24.677ms
        Delay: 120.860ms
       Jitter: 74.031ms
 Packet count: 1765
    Frequency: -3.814ppm
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17969144   1235720  94% /
/dev/vdb1       40971488 15176500  23681556  40% /var/lib/docker
```

## Complete change since the previous published checkpoint
```diff
diff --git a/internal/workledger/record.go b/internal/workledger/record.go
new file mode 100644
index 00000000..b1c3b753
--- /dev/null
+++ b/internal/workledger/record.go
@@ -0,0 +1,294 @@
+// Package workledger encodes runtime-attributed, content-addressed work records
+// using the organization's existing SOW schema. Record validation is not actor,
+// execution, publication, review, or merge authority.
+package workledger
+
+import (
+	"bytes"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"path/filepath"
+	"reflect"
+	"regexp"
+	"slices"
+	"strconv"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+const MaxRecordBytes = 1 << 20
+const envelopeField = "work_ledger_record"
+
+var ErrRecord = errors.New("workledger.record_invalid")
+var ErrScope = errors.New("workledger.scope_refused")
+var component = regexp.MustCompile(`^[a-z0-9]+(?:-[a-z0-9]+)*$`)
+var opaque = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9_.:-]{0,127}$`)
+var hash = regexp.MustCompile(`^sha256:[0-9a-f]{64}$`)
+
+// Scope is supplied by the trusted runtime after lane admission. It contains no
+// filesystem path and cannot itself authenticate a caller or authorize a write.
+type Scope struct {
+	Organization     string `json:"organization"`
+	Project          string `json:"project"`
+	Stream           string `json:"stream"`
+	Number           int    `json:"number"`
+	WorkRepository   string `json:"work_repository"`
+	RecordRepository string `json:"record_repository"`
+	Issues           []int  `json:"issues"`
+}
+
+// Envelope is part of the hashed frontmatter, never a sidecar acknowledgement.
+// SourceDigest binds the SOW document with this envelope removed. The record's
+// own digest is computed over all bytes, so it is not embedded recursively.
+type Envelope struct {
+	Schema       string    `json:"schema"`
+	Scope        Scope     `json:"scope"`
+	Kind         string    `json:"kind"`
+	Sequence     uint64    `json:"sequence"`
+	Previous     string    `json:"previous"`
+	OperationID  string    `json:"operation_id"`
+	Seat         string    `json:"seat"`
+	RecordedAt   time.Time `json:"recorded_at"`
+	SourceDigest string    `json:"source_digest"`
+}
+
+type Record struct {
+	Envelope     Envelope
+	Digest       string
+	RelativePath string
+	Document     []byte
+}
+
+func repository(v string) bool {
+	parts := strings.Split(v, "/")
+	return len(parts) == 2 && opaque.MatchString(parts[0]) && opaque.MatchString(parts[1]) && !strings.ContainsAny(v, ":")
+}
+func (s Scope) Validate() error {
+	if !opaque.MatchString(s.Organization) || !component.MatchString(s.Project) || len(s.Project) > 64 || !component.MatchString(s.Stream) || len(s.Stream) > 64 || s.Number < 1 || s.Number > 999999 || !repository(s.WorkRepository) || !repository(s.RecordRepository) || len(s.Issues) == 0 || len(s.Issues) > 128 {
+		return ErrScope
+	}
+	prior := 0
+	for _, issue := range s.Issues {
+		if issue <= prior {
+			return ErrScope
+		}
+		prior = issue
+	}
+	return nil
+}
+func (e Envelope) validate() error {
+	if e.Schema != "zeo.work-ledger-record/v1" || e.Scope.Validate() != nil || e.Sequence == 0 || !opaque.MatchString(e.OperationID) || !opaque.MatchString(e.Seat) || e.RecordedAt.IsZero() || !hash.MatchString(e.SourceDigest) {
+		return ErrRecord
+	}
+	if e.Sequence == 1 {
+		if e.Previous != "" || e.Kind != "charter" {
+			return ErrRecord
+		}
+	} else if !hash.MatchString(e.Previous) || e.Kind == "charter" {
+		return ErrRecord
+	}
+	switch e.Kind {
+	case "charter", "transition", "claim", "bind", "finding", "closeout":
+	default:
+		return ErrRecord
+	}
+	return nil
+}
+func digest(data []byte) string {
+	sum := sha256.Sum256(data)
+	return "sha256:" + hex.EncodeToString(sum[:])
+}
+func unambiguousFields(fm map[string]any) bool {
+	data, err := json.Marshal(fm)
+	if err != nil {
+		return false
+	}
+	var projection map[string]any
+	return authorityjson.DecodeProjection(data, &projection) == nil
+}
+func recordPath(e Envelope, d string) string {
+	// Keep the existing corpus's one-directory-per-stream identity. A canonical
+	// slug carries the event sequence/hash; rev remains solely in frontmatter.
+	slug := fmt.Sprintf("%s-%020d-%s", e.Kind, e.Sequence, strings.TrimPrefix(d, "sha256:"))
+	return filepath.ToSlash(filepath.Join("projects", e.Scope.Project, "sow", e.Scope.Stream, authoring.CanonicalSOWFilename(e.Scope.Stream, e.Scope.Number, slug)))
+}
+func documentScope(fm map[string]any, e Envelope) error {
+	if corpus.String(fm["sow"]) != e.Scope.Stream || corpus.String(fm["project"]) != e.Scope.Project || corpus.String(fm["work_repo"]) != e.Scope.WorkRepository || corpus.String(fm["sow_repo"]) != e.Scope.RecordRepository || corpus.String(fm["n"]) != strconv.Itoa(e.Scope.Number) {
+		return ErrScope
+	}
+	rev, ok := fm["rev"].(int)
+	if !ok || rev < 1 {
+		return ErrRecord
+	}
+	if e.Sequence == 1 {
+		if rev != 1 || corpus.String(fm["supersedes"]) != "none" {
+			return ErrRecord
+		}
+	} else if corpus.String(fm["supersedes"]) != e.Previous {
+		return ErrRecord
+	}
+	status, ok := fm["status"].(string)
+	if !ok {
+		return ErrRecord
+	}
+	// The existing SOW validator owns the status vocabulary. These restrictions
+	// bind the envelope kind to its document, not to evidence of actual success.
+	switch e.Kind {
+	case "charter":
+		if status != "DRAFT" && status != "DESIGN" {
+			return ErrRecord
+		}
+	case "finding":
+		if status != "FINDING" {
+			return ErrRecord
+		}
+	case "closeout":
+		if status != "CLOSEOUT" && status != "HANDOVER" {
+			return ErrRecord
+		}
+	case "claim", "bind":
+		if rows, ok := fm["ledger"].([]any); !ok || len(rows) == 0 {
+			return ErrRecord
+		}
+	}
+	return nil
+}
+func validateDocument(root string, e Envelope, data []byte) error {
+	path := filepath.Join(root, filepath.FromSlash(recordPath(e, "sha256:"+strings.Repeat("0", 64))))
+	if authoring.ValidateSOW(root, path, data) != nil {
+		return ErrRecord
+	}
+	return nil
+}
+
+// BuildSOWRecord is a pure preparation operation: no files, git, provider calls,
+// or actor effects. root supplies the existing SOW validator's doctrine context.
+// The caller must derive attribution and lineage under runtime admission before
+// committing this record. No missing identity is filled from the environment.
+func BuildSOWRecord(root string, e Envelope, document []byte) (Record, error) {
+	if !filepath.IsAbs(root) || len(document) == 0 || len(document) > MaxRecordBytes {
+		return Record{}, ErrRecord
+	}
+	if e.SourceDigest != "" {
+		return Record{}, ErrRecord
+	}
+	// Copy caller-owned slices before adding them to the immutable representation.
+	e.Scope.Issues = slices.Clone(e.Scope.Issues)
+	fm, body, err := corpus.ParseFrontmatter(document)
+	if err != nil || !unambiguousFields(fm) {
+		return Record{}, ErrRecord
+	}
+	for key := range fm {
+		if strings.EqualFold(key, envelopeField) {
+			return Record{}, ErrRecord
+		}
+	}
+	source, err := corpus.RenderFrontmatter(fm, body)
+	if err != nil || len(source) > MaxRecordBytes {
+		return Record{}, ErrRecord
+	}
+	e.SourceDigest = digest(source)
+	if e.validate() != nil {
+		return Record{}, ErrRecord
+	}
+	if err := documentScope(fm, e); err != nil {
+		return Record{}, err
+	}
+	if err := validateDocument(root, e, source); err != nil {
+		return Record{}, err
+	}
+	// The same closed JSON envelope is embedded as an ordinary YAML mapping.
+	// JSON supplies time formatting and prevents an independent YAML schema.
+	data, err := json.Marshal(e)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	// JSON is a YAML mapping too. Use the existing parser so uint64 sequence
+	// values never round through a float64 during embedding.
+	header := append([]byte("---\n"), data...)
+	header = append(header, []byte("\n---\n")...)
+	fields, _, err := corpus.ParseFrontmatter(header)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	fm[envelopeField] = fields
+	encoded, err := corpus.RenderFrontmatter(fm, body)
+	if err != nil || len(encoded) > MaxRecordBytes {
+		return Record{}, ErrRecord
+	}
+	d := digest(encoded)
+	return ReadSOWRecord(root, e.Scope, recordPath(e, d), encoded)
+}
+
+// ReadSOWRecord verifies complete content identity, canonical bytes, original
+// source binding, lane identity and the existing SOW validator. Previous is a
+// reference only: chain validation must separately inspect the predecessor.
+// This works with an offline clone and never treats embedded checks as commands.
+func ReadSOWRecord(root string, scope Scope, relativePath string, data []byte) (Record, error) {
+	if !filepath.IsAbs(root) || scope.Validate() != nil || len(data) == 0 || len(data) > MaxRecordBytes || !filepath.IsLocal(relativePath) || filepath.ToSlash(filepath.Clean(relativePath)) != relativePath {
+		return Record{}, ErrRecord
+	}
+	fm, body, err := corpus.ParseFrontmatter(data)
+	if err != nil || !unambiguousFields(fm) {
+		return Record{}, ErrRecord
+	}
+	encoded, err := json.Marshal(fm[envelopeField])
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	var e Envelope
+	if authorityjson.Decode(encoded, &e) != nil || e.validate() != nil || !reflect.DeepEqual(e.Scope, scope) {
+		return Record{}, ErrScope
+	}
+	d := digest(data)
+	if relativePath != recordPath(e, d) {
+		return Record{}, ErrRecord
+	}
+	if err := documentScope(fm, e); err != nil {
+		return Record{}, err
+	}
+	canonical, err := corpus.RenderFrontmatter(fm, body)
+	if err != nil || !bytes.Equal(canonical, data) {
+		return Record{}, ErrRecord
+	}
+	delete(fm, envelopeField)
+	source, err := corpus.RenderFrontmatter(fm, body)
+	if err != nil || digest(source) != e.SourceDigest {
+		return Record{}, ErrRecord
+	}
+	if err := validateDocument(root, e, source); err != nil {
+		return Record{}, err
+	}
+	return Record{Envelope: e, Digest: d, RelativePath: relativePath, Document: bytes.Clone(data)}, nil
+}
+
+// VerifySuccessor binds an already verified record to the exact previous bytes.
+// It does not authorize a state transition or prove a claimed check succeeded.
+func VerifySuccessor(root string, scope Scope, previous, current Record) error {
+	p, err := ReadSOWRecord(root, scope, previous.RelativePath, previous.Document)
+	if err != nil || p.Digest != previous.Digest || !reflect.DeepEqual(p.Envelope, previous.Envelope) {
+		return ErrRecord
+	}
+	c, err := ReadSOWRecord(root, scope, current.RelativePath, current.Document)
+	if err != nil || c.Digest != current.Digest || !reflect.DeepEqual(c.Envelope, current.Envelope) {
+		return ErrRecord
+	}
+	if p.Envelope.Sequence == ^uint64(0) || c.Envelope.Sequence != p.Envelope.Sequence+1 || c.Envelope.Previous != p.Digest || c.Envelope.RecordedAt.Before(p.Envelope.RecordedAt) || c.Envelope.OperationID == p.Envelope.OperationID {
+		return ErrRecord
+	}
+	priorFields, _, _ := corpus.ParseFrontmatter(p.Document)
+	currentFields, _, _ := corpus.ParseFrontmatter(c.Document)
+	priorRev := priorFields["rev"].(int)
+	currentRev := currentFields["rev"].(int)
+	if currentRev <= priorRev || currentRev-priorRev != 1 {
+		return ErrRecord
+	}
+	return nil
+}
diff --git a/internal/workledger/record_test.go b/internal/workledger/record_test.go
new file mode 100644
index 00000000..58c413e8
--- /dev/null
+++ b/internal/workledger/record_test.go
@@ -0,0 +1,321 @@
+package workledger
+
+import (
+	"bytes"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func fixture(t *testing.T) (string, Envelope, []byte) {
+	t.Helper()
+	root := t.TempDir()
+	e := Envelope{Schema: "zeo.work-ledger-record/v1", Scope: Scope{Organization: "org", Project: "project", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}, Kind: "charter", Sequence: 1, OperationID: "charter-one", Seat: "principal", RecordedAt: time.Date(2026, 9, 21, 0, 0, 0, 0, time.UTC)}
+	fm, err := authoring.BuildFrontmatter(root, authoring.SOWSpec{Project: e.Scope.Project, Stream: e.Scope.Stream, Title: "Work ledger", Status: "DESIGN", Lifecycle: "DESIGN-MEMO", DoneWhen: "The scoped work history remains readable offline.", RequestedBy: "retained-operator-direction", WorkRepo: e.Scope.WorkRepository, SOWRepo: e.Scope.RecordRepository, Today: e.RecordedAt, Extra: map[string]any{"rev": 1, "supersedes": "none"}}, 1)
+	if err != nil {
+		t.Fatal(err)
+	}
+	data, err := authoring.RenderSOW(fm, "# Work ledger\n\nThis is retained data, not permission to run a command.\n")
+	if err != nil {
+		t.Fatal(err)
+	}
+	return root, e, data
+}
+func modify(t *testing.T, data []byte, fn func(map[string]any)) []byte {
+	t.Helper()
+	fm, body, err := corpus.ParseFrontmatter(data)
+	if err != nil {
+		t.Fatal(err)
+	}
+	fn(fm)
+	out, err := corpus.RenderFrontmatter(fm, body)
+	if err != nil {
+		t.Fatal(err)
+	}
+	return out
+}
+func TestSOWRecordUsesExistingSchemaAndOfflineIdentity(t *testing.T) {
+	root, e, data := fixture(t)
+	original := bytes.Clone(data)
+	record, err := BuildSOWRecord(root, e, data)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if !bytes.Equal(data, original) || e.SourceDigest != "" {
+		t.Fatal("builder mutated caller data")
+	}
+	if record.Digest != digest(record.Document) || record.Envelope.SourceDigest == "" || record.Envelope.Seat != e.Seat {
+		t.Fatal("lost record identity", record)
+	}
+	path := filepath.Join(root, filepath.FromSlash(record.RelativePath))
+	if err := authoring.ValidateSOW(root, path, record.Document); err != nil {
+		t.Fatal("existing sow-lint rejected record", err)
+	}
+	entries, err := os.ReadDir(root)
+	if err != nil || len(entries) != 0 {
+		t.Fatal("pure codec wrote files", entries, err)
+	}
+	// A different offline clone root is sufficient; no repository/provider lookup.
+	clone := t.TempDir()
+	reopened, err := ReadSOWRecord(clone, e.Scope, record.RelativePath, record.Document)
+	if err != nil || !reflect.DeepEqual(reopened, record) {
+		t.Fatal("offline read changed identity", err)
+	}
+	data[0] = 'x'
+	e.Scope.Issues[0] = 1
+	if record.Envelope.Scope.Issues[0] != 717 || record.Document[0] != '-' {
+		t.Fatal("retained data aliases caller memory")
+	}
+}
+func TestSOWRecordRefusesScopeSchemaAndCallerEnvelope(t *testing.T) {
+	for _, mode := range []string{"work-repo", "record-repo", "project", "stream", "number", "schema", "missing-check", "duplicate-yaml", "caller-envelope", "missing-revision", "charter-supersedes", "unknown-kind", "unsorted-issues", "unsafe-seat", "unsafe-stream"} {
+		t.Run(mode, func(t *testing.T) {
+			root, e, data := fixture(t)
+			switch mode {
+			case "work-repo":
+				e.Scope.WorkRepository = "other/runtime"
+			case "record-repo":
+				e.Scope.RecordRepository = "other/org"
+			case "project":
+				e.Scope.Project = "other"
+			case "stream":
+				e.Scope.Stream = "other"
+			case "number":
+				e.Scope.Number = 2
+			case "schema":
+				data = modify(t, data, func(fm map[string]any) { fm["schema_rev"] = 18 })
+			case "missing-check":
+				data = modify(t, data, func(fm map[string]any) {
+					fm["ledger"] = []any{map[string]any{"claim": "shipped", "state": "SHIPPED", "commit": strings.Repeat("a", 40), "check": ""}}
+				})
+			case "duplicate-yaml":
+				data = bytes.Replace(data, []byte("---\n"), []byte("---\nstatus: DESIGN\n"), 1)
+			case "caller-envelope":
+				data = modify(t, data, func(fm map[string]any) { fm[envelopeField] = map[string]any{"seat": "forged"} })
+			case "missing-revision":
+				data = modify(t, data, func(fm map[string]any) { delete(fm, "rev") })
+			case "charter-supersedes":
+				data = modify(t, data, func(fm map[string]any) { fm["supersedes"] = "sha256:" + strings.Repeat("a", 64) })
+			case "unknown-kind":
+				e.Kind = "run-command"
+			case "unsorted-issues":
+				e.Scope.Issues = []int{719, 717}
+			case "unsafe-seat":
+				e.Seat = "../principal"
+			case "unsafe-stream":
+				e.Scope.Stream = "../stream"
+			}
+			if _, err := BuildSOWRecord(root, e, data); err == nil {
+				t.Fatal("invalid record prepared", mode)
+			}
+		})
+	}
+}
+func TestSOWRecordReadbackRefusesTamperingAndNoncanonicalBytes(t *testing.T) {
+	for _, mode := range []string{"body", "path", "scope", "unknown-envelope-field", "metadata", "format", "source-digest"} {
+		t.Run(mode, func(t *testing.T) {
+			root, e, data := fixture(t)
+			record, err := BuildSOWRecord(root, e, data)
+			if err != nil {
+				t.Fatal(err)
+			}
+			path := record.RelativePath
+			encoded := record.Document
+			scope := e.Scope
+			switch mode {
+			case "body":
+				encoded = append(bytes.Clone(encoded), []byte("changed\n")...)
+			case "path":
+				path = "../" + path
+			case "scope":
+				scope.Issues = []int{717}
+			case "format":
+				encoded = bytes.Replace(encoded, []byte("schema_rev: 17"), []byte("schema_rev:  17"), 1)
+			default:
+				encoded = modify(t, encoded, func(fm map[string]any) {
+					meta := fm[envelopeField].(map[string]any)
+					switch mode {
+					case "unknown-envelope-field":
+						meta["execute"] = true
+					case "metadata":
+						meta["seat"] = "other"
+					case "source-digest":
+						meta["source_digest"] = "sha256:" + strings.Repeat("e", 64)
+					}
+				})
+			}
+			if _, err := ReadSOWRecord(root, scope, path, encoded); err == nil {
+				t.Fatal("changed record accepted", mode)
+			}
+			if mode == "unknown-envelope-field" || mode == "source-digest" || mode == "format" {
+				// A newly computed filename cannot bless malformed structure/source links.
+				path = recordPath(record.Envelope, digest(encoded))
+				if _, err := ReadSOWRecord(root, scope, path, encoded); err == nil {
+					t.Fatal("rehashing blessed invalid record", mode)
+				}
+			}
+		})
+	}
+}
+func TestSOWRecordSuccessorBindsExactPriorAndRevision(t *testing.T) {
+	root, e, data := fixture(t)
+	first, err := BuildSOWRecord(root, e, data)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"valid", "wrong-prior", "wrong-sequence", "old-revision", "backward-time", "reused-operation", "forged-envelope"} {
+		t.Run(mode, func(t *testing.T) {
+			next := e
+			next.Kind = "transition"
+			next.Sequence = 2
+			next.Previous = first.Digest
+			next.OperationID = "transition-two"
+			next.RecordedAt = e.RecordedAt.Add(time.Minute)
+			revision := 2
+			switch mode {
+			case "wrong-prior":
+				next.Previous = "sha256:" + strings.Repeat("a", 64)
+			case "wrong-sequence":
+				next.Sequence = 3
+			case "old-revision":
+				revision = 1
+			case "backward-time":
+				next.RecordedAt = e.RecordedAt.Add(-time.Minute)
+			case "reused-operation":
+				next.OperationID = e.OperationID
+			}
+			changed := modify(t, data, func(fm map[string]any) {
+				fm["rev"] = revision
+				fm["supersedes"] = next.Previous
+				fm["status"] = "PROGRESS"
+			})
+			second, err := BuildSOWRecord(root, next, changed)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if mode == "forged-envelope" {
+				second.Envelope.Previous = "sha256:" + strings.Repeat("f", 64)
+			}
+			err = VerifySuccessor(root, e.Scope, first, second)
+			if (err == nil) != (mode == "valid") {
+				t.Fatal(mode, err)
+			}
+		})
+	}
+}
+func TestSOWRecordPreservesLargeSequenceWithoutFloatRounding(t *testing.T) {
+	root, e, data := fixture(t)
+	e.Kind = "transition"
+	e.Sequence = ^uint64(0)
+	e.Previous = "sha256:" + strings.Repeat("a", 64)
+	data = modify(t, data, func(fm map[string]any) { fm["rev"] = 2; fm["supersedes"] = e.Previous; fm["status"] = "PROGRESS" })
+	record, err := BuildSOWRecord(root, e, data)
+	if err != nil || record.Envelope.Sequence != e.Sequence {
+		t.Fatal("sequence rounded", record.Envelope.Sequence, err)
+	}
+}
+
+func TestSOWRecordRefusesCaseAliasesOfAuthorityFields(t *testing.T) {
+	root, e, data := fixture(t)
+	for _, key := range []string{"WORK_LEDGER_RECORD", "Work_Repo", "STATUS"} {
+		changed := modify(t, data, func(fm map[string]any) { fm[key] = "forged" })
+		if _, err := BuildSOWRecord(root, e, changed); err == nil {
+			t.Fatal("case alias accepted", key)
+		}
+	}
+	record, err := BuildSOWRecord(root, e, data)
+	if err != nil {
+		t.Fatal(err)
+	}
+	changed := modify(t, record.Document, func(fm map[string]any) { fm["WORK_LEDGER_RECORD"] = fm[envelopeField] })
+	if _, err := ReadSOWRecord(root, e.Scope, recordPath(e, digest(changed)), changed); err == nil {
+		t.Fatal("rehashing blessed duplicate envelope aliases")
+	}
+}
+
+func TestSOWRecordChainKeepsCorpusStreamAndRevisionIdentity(t *testing.T) {
+	root, e, data := fixture(t)
+	first, err := BuildSOWRecord(root, e, data)
+	if err != nil {
+		t.Fatal(err)
+	}
+	next := e
+	next.Kind = "transition"
+	next.Sequence = 2
+	next.Previous = first.Digest
+	next.OperationID = "next"
+	next.RecordedAt = e.RecordedAt.Add(time.Minute)
+	changed := modify(t, data, func(fm map[string]any) { fm["rev"] = 2; fm["supersedes"] = first.Digest; fm["status"] = "PROGRESS" })
+	second, err := BuildSOWRecord(root, next, changed)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if filepath.Dir(first.RelativePath) != filepath.Dir(second.RelativePath) || filepath.Base(first.RelativePath) == filepath.Base(second.RelativePath) {
+		t.Fatal("record layout lost stream or unique stem")
+	}
+	var docs []corpus.Document
+	for _, record := range []Record{first, second} {
+		fm, body, err := corpus.ParseFrontmatter(record.Document)
+		if err != nil {
+			t.Fatal(err)
+		}
+		docs = append(docs, corpus.Document{Path: filepath.Join(root, record.RelativePath), Frontmatter: fm, Body: body, Raw: record.Document})
+	}
+	index := corpus.StreamIndex(docs)[e.Scope.Stream]
+	if index.Ambiguous || len(index.Candidates) != 1 || index.Project != e.Scope.Project {
+		t.Fatal("corpus stream ambiguous", index)
+	}
+	reports := corpus.GradeCorpus(docs, docs, corpus.Options{Root: root, CurrentRev: authoring.SchemaRev, CommitMode: true})
+	for _, report := range reports {
+		if report.Status != "PASS" {
+			t.Fatal("full corpus rejected revision chain", report)
+		}
+	}
+	// Reproduce the rejected layout: per-record directories confuse the existing
+	// stream index even though each individual SOW document passes its validator.
+	old := append([]corpus.Document(nil), docs...)
+	for i := range old {
+		old[i].Path = filepath.Join(filepath.Dir(old[i].Path), []string{"record-one", "record-two"}[i], filepath.Base(old[i].Path))
+	}
+	if !corpus.StreamIndex(old)[e.Scope.Stream].Ambiguous {
+		t.Fatal("fixture failed to expose per-record-directory ambiguity")
+	}
+	// Distinct hashes must not let two documents claim the same SOW revision.
+	duplicate := append([]corpus.Document(nil), docs...)
+	duplicate[1].Raw = modify(t, second.Document, func(fm map[string]any) { fm["rev"] = 1 })
+	duplicate[1].Frontmatter, duplicate[1].Body, err = corpus.ParseFrontmatter(duplicate[1].Raw)
+	if err != nil {
+		t.Fatal(err)
+	}
+	found := false
+	for _, report := range corpus.GradeCorpus(duplicate, duplicate, corpus.Options{Root: root, CurrentRev: authoring.SchemaRev, CommitMode: true}) {
+		for _, finding := range report.Findings {
+			if finding.Code == "n-collision" {
+				found = true
+			}
+		}
+	}
+	if !found {
+		t.Fatal("duplicate SOW revision was not detected")
+	}
+}
+
+func TestSOWRecordRefusesUnicodeAndNestedFieldAliases(t *testing.T) {
+	root, e, data := fixture(t)
+	for _, change := range []func(map[string]any){
+		func(fm map[string]any) { fm["ſtatus"] = "DESIGN" },
+		func(fm map[string]any) {
+			fm["ledger"] = []any{map[string]any{"claim": "one", "CLAIM": "two", "state": "DESIGN"}}
+		},
+	} {
+		if _, err := BuildSOWRecord(root, e, modify(t, data, change)); err == nil {
+			t.Fatal("ambiguous authority fields accepted")
+		}
+	}
+}
```

## Complete signed-receipt log
```text
Note: switching to 'b929493c07f49eb93184f07975c3d8dddfe9409f'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "b929493c07f49eb93184f07975c3d8dddfe9409f"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L10:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:1s] go: downloading golang.org/x/text v0.14.0
[verification:L14:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L15:7s] go: downloading modernc.org/libc v1.74.4
[verification:L16:10s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:10s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L18:11s] go: downloading modernc.org/memory v1.11.0
[verification:L19:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:25s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.292s
[verification:L21:26s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.132s
[verification:L22:43s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.327s
[verification:L23:44s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.024s
[verification:L24:54s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.517s
[verification:L25:54s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.603s
[verification:L26:54s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.039s
[verification:L27:67s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.322s
[verification:L28:128s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.814s
[verification:L29:128s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.113s
[verification:L30:128s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	39.036s
[verification:L31:140s] project registry valid
[verification:L32:140s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L33:140s]   zeo-app: PLANNED (verify-app)
[verification:L34:140s] [34mRunning Go Unit 1 gate...(B[m
[verification:L35:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	37.025s
[verification:L36:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.020s
[verification:L37:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.023s
[verification:L38:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.020s
[verification:L39:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L40:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L41:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L42:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.052s
[verification:L43:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L44:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.020s
[verification:L45:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L46:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
[verification:L47:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L48:190s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.290s
[verification:L49:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.414s
[verification:L50:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.283s
[verification:L51:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.535s
[verification:L52:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L53:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.169s
[verification:L54:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.035s
[verification:L55:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.338s
[verification:L56:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.726s
[verification:L57:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.006s
[verification:L58:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
[verification:L59:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.643s
[verification:L60:196s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L61:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	39.589s
[verification:L62:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.070s
[verification:L63:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.045s
[verification:L64:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.018s
[verification:L65:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.982s
[verification:L66:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.199s
[verification:L67:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.458s
[verification:L68:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.250s
[verification:L69:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.519s
[verification:L70:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.903s
[verification:L71:237s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.030s
[verification:L72:238s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.015s
[verification:L73:238s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L74:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.043s
[verification:L75:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.024s
[verification:L76:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.136s
[verification:L77:242s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L78:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.329s
[verification:L79:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	11.878s
[verification:L80:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L81:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.332s
[verification:L82:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L83:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.786s
[verification:L84:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	127.917s
[verification:L85:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.985s
[verification:L86:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.652s
[verification:L87:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.259s
[verification:L88:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.972s
[verification:L89:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.086s
[verification:L90:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.194s
[verification:L91:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L92:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.428s
[verification:L93:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
[verification:L94:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
[verification:L95:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.116s
[verification:L96:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.070s
[verification:L97:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L98:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
[verification:L99:434s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L100:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
[verification:L101:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.511s
[verification:L102:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L103:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.679s
[verification:L104:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.074s
[verification:L105:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.214s
[verification:L106:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L107:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.634s
[verification:L108:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.362s
[verification:L109:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.336s
[verification:L110:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	13.215s
[verification:L111:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L112:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.798s
[verification:L113:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L114:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.787s
[verification:L115:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.069s
[verification:L116:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.090s
[verification:L117:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.395s
[verification:L118:438s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.457s
[verification:L119:453s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.357s
[verification:L120:453s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.274s
[verification:L121:453s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.162s
[verification:L122:453s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.843s
[verification:L123:453s] [32m=== make verify-go GREEN ===(B[m
[verification:L124:453s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L125:453s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L126:453s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L127:453s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L128:453s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L129:453s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L130:453s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L131:453s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L132:453s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L133:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L134:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L135:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L136:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L137:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L138:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L139:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L140:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L141:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L142:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L143:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L144:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L145:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L146:453s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L147:453s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L148:453s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L149:453s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L150:453s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L151:453s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L152:453s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L153:453s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L154:453s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L155:453s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L156:453s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L157:453s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L158:453s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L159:453s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L160:453s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L161:453s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L162:453s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L163:453s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L164:453s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L165:453s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L166:453s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L167:453s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L168:453s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L169:453s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L170:453s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L171:453s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L172:453s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L173:453s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L174:453s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L175:453s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L176:453s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L177:453s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L178:453s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L179:453s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L180:453s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L181:453s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L182:453s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L183:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L184:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L185:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L186:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L187:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L188:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L189:453s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L190:453s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L191:453s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L192:454s] 
[verification:L193:454s] [32m=== make verify GREEN (registry + active projects) ===(B[m

```

## Remaining work and retained evidence

No App attestation is inferred from local qualification or Woodpecker status.
Live C1/provider recovery, native/window behavior, real model behavior, power-loss
qualification, act9 and the full work-ledger program remain outstanding alongside
the larger #717/#719 acceptance ledger. The new codec does not append records,
authenticate a seat, implement socket verbs, mirror GitHub or distill history.
Existing-zeoci qualification and receipt-bound publication are delegated; this run
made no controller/worker activation, live owner operation, credential-policy
change, live org-ledger charter or bootstrap revocation.

The previous successful guest checkout and the unpublished 47f8db6a qualification
checkout were externally archived; source/outcome/log hashes were verified before
retirement with the pinned qualified helper. Host receipts/source/logs remain.
The inactive host Go module cache was relocated to the external archive volume
after checking no Go compiler/tool process was active. Every file's SHA256 was
verified after relocation; module-directory owner write permission was added to
permit the move. No bytes were discarded. Host headroom was restored before the
new run. No new venue was provisioned or activated.
