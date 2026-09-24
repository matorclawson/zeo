# Qualification checkpoint v25 — ledger lane admission

# Ledger lane admission and retained packet identity

The admitted work packet now has an optional, closed work-ledger grant: exact organization/project/stream/SOW number, work repository, record repository, ordered issue set, and sorted explicit verbs. Missing grants confer no ledger permission; textual packet Scope is not a substitute. Existing packets without the optional field retain their canonical encoding.

WithWorkLedgerSession resolves the retained session and packet, validates runtime-held capsule/subject and exact binding/provider-session identity, verifies a HELD ownership claim, and executes the local callback under the existing binding -> ownership lock order. Lease expiry is rechecked after waiting for ownership. It passes a copy of canonical scope and the canonical session seat to the writer. Review admission shares the same private guard while retaining its existing diagnostics.

OpenSession previously loaded a packet only to check existence and then used the caller's packet copy. It now reads the canonical private packet and requires exact identity before any ownership claim or session write. This prevents changing the ownership key, scope, authorization reference or ledger grant when opening a session.

Tests cover every scope field, ungranted/malformed verbs, canonical callback attribution and held locks, missing grant/session, foreign capsule/subject, changed binding/ownership, forged session-opening packets, no journal effects on refusal, and lease expiry while waiting for ownership. Existing review tests run in the same full gate.

This is runtime admission infrastructure, not a socket endpoint or durable ledger writer. It does not authenticate caller-supplied credentials, issue grants, implement role-specific ruling policy, authorize human ledger writes, append records, or perform provider/model calls. The trusted runtime must supply admitted grants and credential custody; the later writer must implement intent/replay, verb semantics, record persistence, Git commit and offline query behavior. All #717/#719 remaining acceptance stays outstanding.

The first exact-head run (9d80e24c / request05309120) failed the Go-to-JSON-schema parity check because the new optional packet field lacked a contract property. Organization admission and expiry tests passed. That receipt is retained and cannot authorize publication. Correction 0d1518c3 adds closed admission/scope definitions to the existing work-packet contract and nested field parity plus valid/invalid schema tests. Sorted grant/issue order and project/scope equality remain runtime semantic checks, beyond JSON Schema's uniqueness/shape checks.

## Exact-head plan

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-0d1518c3-v1",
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

## Verified signed receipt

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"7ba7014796d84907057742a3b28bf15ee96c590faaecd5d3febdea0277cc9d2e","plan_id":"ci-review-0d1518c3-v1","plan_digest":"69c7073ce82abc9965d5a5c96bbf041ed1d9a4c6341e3d91d937cc7cd9974e14","repository":"rodriveracom/zero-employee","head_sha":"0d1518c3a79a57bc9e56e5b1821b2f5ee6ddfcea","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"1debc2bed3a89c755bac3bd3aeb8cbc0bcbcbe11a5359ea041bb7280cab18417","generation":"ledgeradmission2","created_at":"2026-09-21T14:18:27.846662Z"},"plan_digest":"69c7073ce82abc9965d5a5c96bbf041ed1d9a4c6341e3d91d937cc7cd9974e14","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T14:18:37.725955Z","completed_at":"2026-09-21T14:25:56.630152Z","log_digest":"711e63451255facf55a69db7efdf9cdb545c09c62c4a039ba3944617a910cd8b","log_bytes":23383,"signature":"SmzF4D5GIKjiHt2+DO028IF8PrY5ujLxN/kZ5EoGkKJxz6j5iLmbSyJOR9GN3lYP6T6HmB+O3TGdzECT/XiBCw=="}

```

## Receipt-bound publication

```json
{"receipt_digest":"sha256:6e2c3ff36aedbc491f57a8def4bfec57250ac02f2dce2bf8409e11df617fe326","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"7ba7014796d84907057742a3b28bf15ee96c590faaecd5d3febdea0277cc9d2e","sha":"0d1518c3a79a57bc9e56e5b1821b2f5ee6ddfcea","state":"PUBLISHED"}

```

## Retained earlier failed receipt

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"053091205f796c4b9dc54448f543603d226276ae219c933d459aa7e798f9bc25","plan_id":"ci-review-9d80e24c-v1","plan_digest":"1540a486d155b714c28d6da8e21cd81728219b63383cb644d85c289a8b895e00","repository":"rodriveracom/zero-employee","head_sha":"9d80e24c76d9d5cc6d2913f6844efd0ab7ccf277","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"0b4cf5123358f61be26243f84da0e740a3fa4d7925f3521f2612b696109869f0","generation":"ledgeradmission1","created_at":"2026-09-21T14:14:05.131105Z"},"plan_digest":"1540a486d155b714c28d6da8e21cd81728219b63383cb644d85c289a8b895e00","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T14:14:14.602944Z","completed_at":"2026-09-21T14:16:21.749918Z","log_digest":"2173d9bc159bca229a693dbc10d8ca185bfcc895ab73f86924ffeb8121d35ade","log_bytes":4521,"signature":"1ThR6lbN39xpHILan9sYP7joj9cdEM2aIaIZenEayyqDI/CYKIPz8xTl2FAHJAh/xHZwHBsZEIUV+SNgIyyMAw=="}

```

## Capacity and clock

```text
Mon Sep 21 14:18:15 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889364   1315500  94% /
/dev/vdb1       40971488 15176524  23681532  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
CLOCK_AND_CAPACITY_PASS
Mon Sep 21 14:26:47 UTC 2026
CLOCK_PASS_NO_CONTAINERS

```

Earlier terminal guest runs ecfcf574 and 05309120 were archived and their source, log and outcome verified before qualified retirement. Host receipts/source/log remain retained. Host available space was above 3 GiB at admission. No host candidate execution or operational activation.

## Complete source/test/contract delta

```diff
diff --git a/contracts/organization_work_packet.schema.json b/contracts/organization_work_packet.schema.json
index e385f189..e12acfb0 100644
--- a/contracts/organization_work_packet.schema.json
+++ b/contracts/organization_work_packet.schema.json
@@ -1 +1 @@
-{"$id":"https://zeroemployee.org/contracts/organization_work_packet.schema.json","type":"object","additionalProperties":false,"required":["schema_version","packet_id","organization","project_id","mandate_refs","owner_seat","scope","non_goals","dependencies","acceptance_refs","targets","baselines","ownership_key","authorization_id"],"properties":{"schema_version":{"const":1},"packet_id":{"type":"string","minLength":1},"organization":{"type":"string","minLength":1},"project_id":{"type":"string","minLength":1},"mandate_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"owner_seat":{"enum":["operator","principal","master","sparring"]},"scope":{"type":"array","minItems":1,"items":{"type":"string"}},"non_goals":{"type":"array","items":{"type":"string"}},"dependencies":{"type":"array","items":{"type":"string"}},"acceptance_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"targets":{"type":"array","items":{"type":"string"}},"baselines":{"type":"array","minItems":1,"items":{"type":"string"}},"ownership_key":{"type":"string","minLength":1},"authorization_id":{"type":"string","minLength":1},"review_disposition_targets":{"type":"array","maxItems":128,"uniqueItems":true,"items":{"type":"string","pattern":"^review-[a-f0-9]{64}$"}},"review_admission":{"$ref":"#/$defs/review_admission"}},"$defs":{"review_admission":{"type":"object","additionalProperties":false,"required":["repository","review_policy_digest","reviewer_role","model_id","prompt_digest","pull_requests"],"properties":{"repository":{"type":"string","maxLength":200,"pattern":"^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$"},"review_policy_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"reviewer_role":{"type":"string","pattern":"^([A-Za-z0-9][A-Za-z0-9._-]{0,127}|master:[a-z][a-z0-9_-]{0,63})$"},"model_id":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$"},"prompt_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"pull_requests":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}}}}
+{"$id":"https://zeroemployee.org/contracts/organization_work_packet.schema.json","type":"object","additionalProperties":false,"required":["schema_version","packet_id","organization","project_id","mandate_refs","owner_seat","scope","non_goals","dependencies","acceptance_refs","targets","baselines","ownership_key","authorization_id"],"properties":{"schema_version":{"const":1},"packet_id":{"type":"string","minLength":1},"organization":{"type":"string","minLength":1},"project_id":{"type":"string","minLength":1},"mandate_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"owner_seat":{"enum":["operator","principal","master","sparring"]},"scope":{"type":"array","minItems":1,"items":{"type":"string"}},"non_goals":{"type":"array","items":{"type":"string"}},"dependencies":{"type":"array","items":{"type":"string"}},"acceptance_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"targets":{"type":"array","items":{"type":"string"}},"baselines":{"type":"array","minItems":1,"items":{"type":"string"}},"ownership_key":{"type":"string","minLength":1},"authorization_id":{"type":"string","minLength":1},"review_disposition_targets":{"type":"array","maxItems":128,"uniqueItems":true,"items":{"type":"string","pattern":"^review-[a-f0-9]{64}$"}},"review_admission":{"$ref":"#/$defs/review_admission"},"work_ledger_admission":{"$ref":"#/$defs/work_ledger_admission"}},"$defs":{"review_admission":{"type":"object","additionalProperties":false,"required":["repository","review_policy_digest","reviewer_role","model_id","prompt_digest","pull_requests"],"properties":{"repository":{"type":"string","maxLength":200,"pattern":"^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$"},"review_policy_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"reviewer_role":{"type":"string","pattern":"^([A-Za-z0-9][A-Za-z0-9._-]{0,127}|master:[a-z][a-z0-9_-]{0,63})$"},"model_id":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$"},"prompt_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"pull_requests":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}},"work_ledger_admission":{"type":"object","additionalProperties":false,"required":["schema","scope","verbs"],"properties":{"schema":{"const":"zeo.work-ledger-admission/v1"},"scope":{"$ref":"#/$defs/work_ledger_scope"},"verbs":{"type":"array","minItems":1,"maxItems":10,"uniqueItems":true,"items":{"enum":["open","transition","claim","bind","say","ask","rule","find","distill","close"]}}}},"work_ledger_scope":{"type":"object","additionalProperties":false,"required":["organization","project","stream","number","work_repository","record_repository","issues"],"properties":{"organization":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.:-]{0,127}$"},"project":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},"stream":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},"number":{"type":"integer","minimum":1,"maximum":999999},"work_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},"record_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},"issues":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}}}}
diff --git a/contracts/work_ledger_test.go b/contracts/work_ledger_test.go
new file mode 100644
index 00000000..ac6f1a31
--- /dev/null
+++ b/contracts/work_ledger_test.go
@@ -0,0 +1,77 @@
+package contracts
+
+import (
+	"encoding/json"
+	"os"
+	"testing"
+
+	"github.com/santhosh-tekuri/jsonschema/v6"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func TestWorkLedgerAdmissionContract(t *testing.T) {
+	const schemaPath = "organization_work_packet.schema.json"
+	assertSchemaDefinitionFields(t, schemaPath, "work_ledger_admission", workledger.Admission{})
+	assertSchemaDefinitionFields(t, schemaPath, "work_ledger_scope", workledger.Scope{})
+	raw, err := os.ReadFile(schemaPath)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var document any
+	if err := json.Unmarshal(raw, &document); err != nil {
+		t.Fatal(err)
+	}
+	compiler := jsonschema.NewCompiler()
+	if err := compiler.AddResource(schemaPath, document); err != nil {
+		t.Fatal(err)
+	}
+	schema, err := compiler.Compile(schemaPath)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, scenario := range []string{"valid", "missing-scope", "unknown-grant-field", "unknown-scope-field", "unknown-verb", "duplicate-verb", "empty-verbs", "missing-repository", "unsafe-repository", "duplicate-issue", "empty-issues", "zero-number", "fractional-number"} {
+		t.Run(scenario, func(t *testing.T) {
+			fixture, err := os.ReadFile("fixtures/organization-work-packet-v1.json")
+			if err != nil {
+				t.Fatal(err)
+			}
+			var value map[string]any
+			if err := json.Unmarshal(fixture, &value); err != nil {
+				t.Fatal(err)
+			}
+			scope := map[string]any{"organization": "zeroemployeeorg", "project": "zero-employee", "stream": "work-ledger", "number": float64(1), "work_repository": "owner/runtime", "record_repository": "owner/org", "issues": []any{float64(717), float64(719)}}
+			grant := map[string]any{"schema": "zeo.work-ledger-admission/v1", "scope": scope, "verbs": []any{"open", "transition"}}
+			value["work_ledger_admission"] = grant
+			switch scenario {
+			case "missing-scope":
+				delete(grant, "scope")
+			case "unknown-grant-field":
+				grant["all_lanes"] = true
+			case "unknown-scope-field":
+				scope["path"] = "/tmp/foreign"
+			case "unknown-verb":
+				grant["verbs"] = []any{"delete"}
+			case "duplicate-verb":
+				grant["verbs"] = []any{"open", "open"}
+			case "empty-verbs":
+				grant["verbs"] = []any{}
+			case "missing-repository":
+				delete(scope, "record_repository")
+			case "unsafe-repository":
+				scope["work_repository"] = "owner/../foreign"
+			case "duplicate-issue":
+				scope["issues"] = []any{float64(717), float64(717)}
+			case "empty-issues":
+				scope["issues"] = []any{}
+			case "zero-number":
+				scope["number"] = float64(0)
+			case "fractional-number":
+				scope["number"] = 1.5
+			}
+			err = schema.Validate(value)
+			if (err == nil) != (scenario == "valid") {
+				t.Fatalf("schema result: %v", err)
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_attempt.go b/internal/organization/review_attempt.go
index 0670999c..a7edb33f 100644
--- a/internal/organization/review_attempt.go
+++ b/internal/organization/review_attempt.go
@@ -148,6 +148,14 @@ func ReviewEligible(attempt Attempt, current reviewartifact.Input) bool {
 // Callbacks may append journal data only, never invoke models or providers while
 // holding the existing canonical binding -> ownership lock order.
 func (s Store) withReviewSession(project Project, sessionID, capsule string, subject int64, commit func(WorkPacket, DeliverySession) error) (Receipt, error) {
+	return s.withCanonicalWorkSession(project, sessionID, capsule, subject, "review", commit)
+}
+
+func (s Store) withCanonicalWorkSession(project Project, sessionID, capsule string, subject int64, diagnostic string, commit func(WorkPacket, DeliverySession) error) (Receipt, error) {
+	failure := func(suffix string) error { return errors.New("organization." + diagnostic + "_" + suffix) }
+	if commit == nil {
+		return refused(sessionID, failure("commit_missing")), nil
+	}
 	var session DeliverySession
 	if err := s.readAnalysisWork("sessions", sessionID, &session); err != nil {
 		return Receipt{}, err
@@ -157,14 +165,14 @@ func (s Store) withReviewSession(project Project, sessionID, capsule string, sub
 		return Receipt{}, err
 	}
 	if session.SessionID != sessionID || session.SchemaVersion != 1 || packet.Validate(project) != nil || packet.PacketID != session.PacketID || packet.OwnerSeat != session.Seat {
-		return refused(sessionID, errors.New("organization.review_lane_mismatch")), nil
+		return refused(sessionID, failure("lane_mismatch")), nil
 	}
 	permission, err := s.ValidateEffect(project, session.Seat, capsule, subject, "")
 	if err != nil || permission.Decision == "REFUSED" {
 		return permission, err
 	}
 	if permission.EventID != session.BindingEventID {
-		return refused(sessionID, errors.New("organization.review_binding_changed")), nil
+		return refused(sessionID, failure("binding_changed")), nil
 	}
 	status, err := s.InspectStatus(project)
 	if err != nil {
@@ -177,7 +185,7 @@ func (s Store) withReviewSession(project Project, sessionID, capsule string, sub
 		}
 	}
 	if expected.EventID == "" {
-		return refused(sessionID, errors.New("organization.review_binding_changed")), nil
+		return refused(sessionID, failure("binding_changed")), nil
 	}
 	claim, present, err := s.OwnershipStatusFor(packet.OwnershipKey)
 	if err != nil {
diff --git a/internal/organization/work.go b/internal/organization/work.go
index 1352c331..60f7250b 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -6,14 +6,17 @@ import (
 	"errors"
 	"os"
 	"path/filepath"
+	"reflect"
 	"sort"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
 )
 
 // WorkPacket is immutable authorized work; amendments are later records, never edits.
 type WorkPacket struct {
+	WorkLedgerAdmission      *workledger.Admission     `json:"work_ledger_admission,omitempty"`
 	ReviewDispositionTargets []string                  `json:"review_disposition_targets,omitempty"`
 	ReviewAdmission          *reviewartifact.Admission `json:"review_admission,omitempty"`
 	SchemaVersion            int                       `json:"schema_version"`
@@ -83,6 +86,9 @@ type WorkStatus struct {
 }
 
 func (p WorkPacket) Validate(project Project) error {
+	if p.WorkLedgerAdmission != nil && (p.WorkLedgerAdmission.Validate() != nil || p.WorkLedgerAdmission.Scope.Organization != p.Organization || p.WorkLedgerAdmission.Scope.Project != p.ProjectID) {
+		return errors.New("organization.work_ledger_admission_invalid")
+	}
 	if len(p.ReviewDispositionTargets) > 128 {
 		return errors.New("organization.review_disposition_scope_invalid")
 	}
@@ -154,9 +160,13 @@ func (s Store) AdmitPacket(project Project, packet WorkPacket, capsule string, s
 	return s.writeWork("packets", packet.PacketID, packet)
 }
 func (s Store) OpenSession(project Project, packet WorkPacket, session DeliverySession, capsule string, subject int64) (Receipt, error) {
-	if err := s.loadWork("packets", packet.PacketID, &WorkPacket{}); err != nil {
+	var admitted WorkPacket
+	if err := s.readAnalysisWork("packets", packet.PacketID, &admitted); err != nil {
 		return refused(session.SessionID, errors.New("organization.packet_not_admitted")), nil
 	}
+	if admitted.Validate(project) != nil || !reflect.DeepEqual(admitted, packet) {
+		return refused(session.SessionID, errors.New("organization.packet_identity_mismatch")), nil
+	}
 	receipt, err := s.ValidateEffect(project, packet.OwnerSeat, capsule, subject, "")
 	if err != nil || receipt.Decision == "REFUSED" {
 		return receipt, err
diff --git a/internal/organization/work_ledger.go b/internal/organization/work_ledger.go
new file mode 100644
index 00000000..cb5f1ee8
--- /dev/null
+++ b/internal/organization/work_ledger.go
@@ -0,0 +1,29 @@
+package organization
+
+import (
+	"errors"
+	"slices"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+// WithWorkLedgerSession admits a local ledger commit against the retained work
+// packet and the current seat and ownership fences. The caller supplies the
+// authenticated capsule/subject from runtime custody, never from a payload.
+// The callback receives canonical scope and attribution, not caller metadata.
+// It may journal and commit local records only: no model/provider calls and no
+// binding or ownership mutations while these locks are held. Append durability,
+// operation replay, and verb-specific role policy belong to the ledger writer.
+func (s Store) WithWorkLedgerSession(project Project, sessionID string, scope workledger.Scope, verb, capsule string, subject int64, commit func(workledger.Scope, string) error) (Receipt, error) {
+	if commit == nil || scope.Validate() != nil {
+		return refused(sessionID, errors.New("organization.work_ledger_request_invalid")), nil
+	}
+	return s.withCanonicalWorkSession(project, sessionID, capsule, subject, "work_ledger", func(packet WorkPacket, session DeliverySession) error {
+		if packet.WorkLedgerAdmission == nil || !packet.WorkLedgerAdmission.Allows(scope, verb) {
+			return errors.New("organization.work_ledger_scope_refused")
+		}
+		canonicalScope := packet.WorkLedgerAdmission.Scope
+		canonicalScope.Issues = slices.Clone(canonicalScope.Issues)
+		return commit(canonicalScope, session.Seat)
+	})
+}
diff --git a/internal/organization/work_ledger_test.go b/internal/organization/work_ledger_test.go
new file mode 100644
index 00000000..d2f98e75
--- /dev/null
+++ b/internal/organization/work_ledger_test.go
@@ -0,0 +1,237 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+	"golang.org/x/sys/unix"
+)
+
+func workLedgerFixture(t *testing.T, expires time.Time) (Store, Project, BindingEvent, WorkPacket, DeliverySession) {
+	t.Helper()
+	s := Store{Root: t.TempDir()}
+	p := project()
+	b := binding("ledger-binding", "master", "ledger-capsule", 103)
+	if !expires.IsZero() {
+		b.ExpiresAt = expires.UTC().Format(time.RFC3339Nano)
+	}
+	if receipt, err := s.Bind(p, b); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	admission := &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: workledger.Scope{Organization: p.OrganizationID, Project: p.ProjectID, Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}, Verbs: []string{"claim", "open", "transition"}}
+	packet := WorkPacket{SchemaVersion: 1, PacketID: "ledger-packet", Organization: p.OrganizationID, ProjectID: p.ProjectID, OwnerSeat: b.Seat, MandateRefs: []string{"ledger-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"retained-record"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "ledger-admission", WorkLedgerAdmission: admission}
+	if receipt, err := s.AdmitPacket(p, packet, b.CapsuleID, b.GitHubSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	session := DeliverySession{SchemaVersion: 1, SessionID: "ledger-session", PacketID: packet.PacketID, Seat: b.Seat, BindingEventID: b.EventID, ProviderSessionID: b.ProviderSessionID, OpenedAt: time.Now().UTC().Format(time.RFC3339Nano)}
+	if receipt, err := s.OpenSession(p, packet, session, b.CapsuleID, b.GitHubSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	return s, p, b, packet, session
+}
+
+func TestWorkLedgerAdmissionUsesRetainedScopeAndBothFences(t *testing.T) {
+	s, p, b, packet, session := workLedgerFixture(t, time.Time{})
+	calls := 0
+	receipt, err := s.WithWorkLedgerSession(p, session.SessionID, packet.WorkLedgerAdmission.Scope, "open", b.CapsuleID, b.GitHubSubjectID, func(scope workledger.Scope, seat string) error {
+		calls++
+		if !reflect.DeepEqual(scope, packet.WorkLedgerAdmission.Scope) || seat != b.Seat {
+			t.Fatal("caller metadata replaced canonical attribution")
+		}
+		for _, name := range []string{".binding.lock", ".ownership.lock"} {
+			f, err := os.OpenFile(filepath.Join(s.Root, name), os.O_RDWR, 0600)
+			if err != nil {
+				return err
+			}
+			defer f.Close()
+			err = unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+			if err == nil {
+				_ = unix.Flock(int(f.Fd()), unix.LOCK_UN)
+				return errors.New("callback lacks canonical fence")
+			}
+			if !errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN) {
+				return err
+			}
+		}
+		scope.Issues[0] = 999 // A callback cannot mutate the stored grant or caller slice.
+		return nil
+	})
+	if err != nil || receipt.Decision != "AUTHORIZED" || calls != 1 {
+		t.Fatal(receipt, err, calls)
+	}
+	var retained WorkPacket
+	if err := s.readAnalysisWork("packets", packet.PacketID, &retained); err != nil || !reflect.DeepEqual(retained, packet) {
+		t.Fatal("grant changed", err)
+	}
+}
+
+func TestWorkLedgerAdmissionRefusesBeforeCallback(t *testing.T) {
+	for _, scenario := range []string{"foreign-scope", "unadmitted-verb", "wrong-capsule", "wrong-subject", "missing-session", "nil-callback", "packet-without-grant", "changed-binding", "changed-owner"} {
+		t.Run(scenario, func(t *testing.T) {
+			s, p, b, packet, session := workLedgerFixture(t, time.Time{})
+			scope, verb, capsule, subject := packet.WorkLedgerAdmission.Scope, "open", b.CapsuleID, b.GitHubSubjectID
+			calls := 0
+			callback := func(workledger.Scope, string) error { calls++; return nil }
+			switch scenario {
+			case "foreign-scope":
+				scope.Issues = []int{720}
+			case "unadmitted-verb":
+				verb = "rule"
+			case "wrong-capsule":
+				capsule = "foreign"
+			case "wrong-subject":
+				subject++
+			case "missing-session":
+				session.SessionID = "missing"
+			case "nil-callback":
+				callback = nil
+			case "packet-without-grant":
+				packet.WorkLedgerAdmission = nil
+				data, err := canonical(packet)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(filepath.Join(s.Root, "work", "packets", packet.PacketID+".json"), data, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "changed-binding":
+				next := b
+				next.EventID = "ledger-binding-next"
+				next.LeaseEpoch++
+				next.SupersedesEventID = b.EventID
+				next.ProviderSessionID = "new-provider"
+				next.RecordedAt = time.Now().UTC().Add(time.Second).Format(time.RFC3339Nano)
+				if r, err := s.Bind(p, next); err != nil || r.Decision != "AUTHORIZED" {
+					t.Fatal(r, err)
+				}
+			case "changed-owner":
+				claim, ok, err := s.OwnershipStatusFor(packet.OwnershipKey)
+				if err != nil || !ok {
+					t.Fatal(err)
+				}
+				if r, err := s.CloseSession(p, packet, session, claim.Epoch, b.CapsuleID, b.GitHubSubjectID, time.Now().UTC().Format(time.RFC3339Nano)); err != nil || r.Decision != "AUTHORIZED" {
+					t.Fatal(r, err)
+				}
+			}
+			before, err := snapshotTree(s.Root)
+			if err != nil {
+				t.Fatal(err)
+			}
+			r, err := s.WithWorkLedgerSession(p, session.SessionID, scope, verb, capsule, subject, callback)
+			if calls != 0 || (err == nil && r.Decision != "REFUSED") {
+				t.Fatalf("refusal bypass: %+v %v calls=%d", r, err, calls)
+			}
+			after, e := snapshotTree(s.Root)
+			if e != nil || after != before {
+				t.Fatal("refusal changed journal", e)
+			}
+		})
+	}
+}
+
+func TestOpenSessionCannotReplaceAdmittedPacket(t *testing.T) {
+	for _, change := range []string{"ownership-key", "issues", "verbs", "scope", "authorization"} {
+		t.Run(change, func(t *testing.T) {
+			s, p, b, packet, session := workLedgerFixture(t, time.Time{})
+			session.SessionID = "forged-session"
+			switch change {
+			case "ownership-key":
+				packet.OwnershipKey = "foreign-work"
+			case "issues":
+				packet.WorkLedgerAdmission.Scope.Issues = []int{720}
+			case "verbs":
+				packet.WorkLedgerAdmission.Verbs = []string{"rule"}
+			case "scope":
+				packet.Scope = []string{"everything"}
+			case "authorization":
+				packet.AuthorizationID = "foreign"
+			}
+			before, err := snapshotTree(s.Root)
+			if err != nil {
+				t.Fatal(err)
+			}
+			receipt, err := s.OpenSession(p, packet, session, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil || receipt.Decision != "REFUSED" {
+				t.Fatal("forged packet opened session", receipt, err)
+			}
+			after, err := snapshotTree(s.Root)
+			if err != nil || before != after {
+				t.Fatal("forged packet changed custody", err)
+			}
+		})
+	}
+}
+
+func TestWorkLedgerWriterLeaseExpiresWhileWaitingForOwnership(t *testing.T) {
+	expiry := time.Now().Add(3 * time.Second)
+	s, p, b, packet, session := workLedgerFixture(t, expiry)
+	held, release := make(chan struct{}), make(chan struct{})
+	holderDone := make(chan error, 1)
+	go func() { holderDone <- s.withOwnershipLock(func() error { close(held); <-release; return nil }) }()
+	var once sync.Once
+	unlock := func() { once.Do(func() { close(release) }) }
+	defer unlock()
+	select {
+	case <-held:
+	case err := <-holderDone:
+		t.Fatal(err)
+	case <-time.After(time.Second):
+		t.Fatal("ownership holder timeout")
+	}
+	done := make(chan error, 1)
+	marker := filepath.Join(s.Root, "unexpected-ledger-effect")
+	go func() {
+		_, err := s.WithWorkLedgerSession(p, session.SessionID, packet.WorkLedgerAdmission.Scope, "open", b.CapsuleID, b.GitHubSubjectID, func(workledger.Scope, string) error { return os.WriteFile(marker, []byte("effect"), 0600) })
+		done <- err
+	}()
+	lock, err := os.OpenFile(filepath.Join(s.Root, ".binding.lock"), os.O_RDWR, 0600)
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer lock.Close()
+	waiting := false
+	for time.Now().Before(expiry) {
+		err := unix.Flock(int(lock.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+		if errors.Is(err, unix.EWOULDBLOCK) || errors.Is(err, unix.EAGAIN) {
+			waiting = true
+			break
+		}
+		if err != nil {
+			t.Fatal(err)
+		}
+		if err := unix.Flock(int(lock.Fd()), unix.LOCK_UN); err != nil {
+			t.Fatal(err)
+		}
+		select {
+		case err := <-done:
+			t.Fatal("writer finished before ownership release", err)
+		case <-time.After(5 * time.Millisecond):
+		}
+	}
+	if !waiting {
+		t.Fatal("writer did not reach binding fence")
+	}
+	time.Sleep(time.Until(expiry.Add(20 * time.Millisecond)))
+	unlock()
+	if err := <-holderDone; err != nil {
+		t.Fatal(err)
+	}
+	select {
+	case err := <-done:
+		if err == nil || !strings.Contains(err.Error(), "organization.binding_expired") {
+			t.Fatal("expired writer admitted", err)
+		}
+	case <-time.After(time.Second):
+		t.Fatal("writer did not finish")
+	}
+	if _, err := os.Stat(marker); !os.IsNotExist(err) {
+		t.Fatal("expired lease produced ledger effect", err)
+	}
+}
diff --git a/internal/workledger/admission.go b/internal/workledger/admission.go
new file mode 100644
index 00000000..c0bd3dd7
--- /dev/null
+++ b/internal/workledger/admission.go
@@ -0,0 +1,43 @@
+package workledger
+
+import "slices"
+
+// Admission is an immutable work-packet grant installed by the trusted runtime.
+// It grants no authority when supplied directly by a socket caller. The runtime
+// must resolve it from the admitted packet under current seat/ownership fences.
+type Admission struct {
+	Schema string   `json:"schema"`
+	Scope  Scope    `json:"scope"`
+	Verbs  []string `json:"verbs"`
+}
+
+func ledgerVerb(verb string) bool {
+	switch verb {
+	case "open", "transition", "claim", "bind", "say", "ask", "rule", "find", "distill", "close":
+		return true
+	}
+	return false
+}
+
+func (a Admission) Validate() error {
+	if a.Schema != "zeo.work-ledger-admission/v1" || a.Scope.Validate() != nil || len(a.Verbs) == 0 || len(a.Verbs) > 10 {
+		return ErrScope
+	}
+	for i, verb := range a.Verbs {
+		if !ledgerVerb(verb) || (i > 0 && a.Verbs[i-1] >= verb) {
+			return ErrScope
+		}
+	}
+	return nil
+}
+
+// Allows requires the complete lane identity, including both repositories and
+// the ordered issue set. Textual packet scope or a matching stream name alone
+// cannot authorize a ledger effect.
+func (a Admission) Allows(scope Scope, verb string) bool {
+	return a.Validate() == nil && scope.Validate() == nil &&
+		a.Scope.Organization == scope.Organization && a.Scope.Project == scope.Project &&
+		a.Scope.Stream == scope.Stream && a.Scope.Number == scope.Number &&
+		a.Scope.WorkRepository == scope.WorkRepository && a.Scope.RecordRepository == scope.RecordRepository &&
+		slices.Equal(a.Scope.Issues, scope.Issues) && slices.Contains(a.Verbs, verb)
+}
diff --git a/internal/workledger/admission_test.go b/internal/workledger/admission_test.go
new file mode 100644
index 00000000..1a21648f
--- /dev/null
+++ b/internal/workledger/admission_test.go
@@ -0,0 +1,41 @@
+package workledger
+
+import "testing"
+
+func TestAdmissionRequiresExactLaneAndExplicitVerb(t *testing.T) {
+	scope := Scope{Organization: "org", Project: "project", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}
+	admission := Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"claim", "open", "transition"}}
+	if admission.Validate() != nil || !admission.Allows(scope, "open") {
+		t.Fatal("valid grant rejected")
+	}
+	changes := map[string]func(*Scope){
+		"organization": func(s *Scope) { s.Organization = "foreign" }, "project": func(s *Scope) { s.Project = "foreign" },
+		"stream": func(s *Scope) { s.Stream = "foreign" }, "number": func(s *Scope) { s.Number++ },
+		"work repository": func(s *Scope) { s.WorkRepository = "owner/foreign" }, "record repository": func(s *Scope) { s.RecordRepository = "owner/foreign" },
+		"issues": func(s *Scope) { s.Issues = []int{717} },
+	}
+	for name, change := range changes {
+		t.Run(name, func(t *testing.T) {
+			altered := scope
+			change(&altered)
+			if admission.Allows(altered, "open") {
+				t.Fatal("expanded lane accepted")
+			}
+		})
+	}
+	for _, verb := range []string{"", "rule", "OPEN", "open ", "delete"} {
+		if admission.Allows(scope, verb) {
+			t.Fatalf("unadmitted verb %q", verb)
+		}
+	}
+	for _, verbs := range [][]string{nil, {"open", "open"}, {"transition", "open"}, {"delete"}, {"open", "rule", "say", "transition"}} {
+		bad := admission
+		bad.Verbs = verbs
+		if len(verbs) == 4 {
+			bad.Schema = "unknown"
+		}
+		if bad.Validate() == nil {
+			t.Fatalf("invalid grant accepted: %+v", bad)
+		}
+	}
+}

```

## Full successful gate log

```text
Note: switching to '0d1518c3a79a57bc9e56e5b1821b2f5ee6ddfcea'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "0d1518c3a79a57bc9e56e5b1821b2f5ee6ddfcea"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L10:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L11:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:1s] go: downloading modernc.org/sqlite v1.57.0
[verification:L13:1s] go: downloading golang.org/x/text v0.14.0
[verification:L14:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L15:7s] go: downloading modernc.org/libc v1.74.4
[verification:L16:10s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:10s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L18:11s] go: downloading modernc.org/memory v1.11.0
[verification:L19:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:25s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.359s
[verification:L21:25s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.278s
[verification:L22:27s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.130s
[verification:L23:42s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.350s
[verification:L24:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.024s
[verification:L25:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.306s
[verification:L26:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.279s
[verification:L27:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.054s
[verification:L28:68s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	16.439s
[verification:L29:125s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.118s
[verification:L30:125s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.111s
[verification:L31:125s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	35.749s
[verification:L32:136s] project registry valid
[verification:L33:136s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L34:136s]   zeo-app: PLANNED (verify-app)
[verification:L35:136s] [34mRunning Go Unit 1 gate...(B[m
[verification:L36:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.131s
[verification:L37:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.016s
[verification:L38:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.030s
[verification:L39:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.015s
[verification:L40:182s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L41:182s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L42:182s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L43:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.059s
[verification:L44:182s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L45:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.023s
[verification:L46:182s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L47:182s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.017s
[verification:L48:182s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L49:182s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.318s
[verification:L50:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.324s
[verification:L51:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.167s
[verification:L52:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.568s
[verification:L53:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.039s
[verification:L54:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.114s
[verification:L55:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
[verification:L56:183s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.345s
[verification:L57:188s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.771s
[verification:L58:188s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L59:188s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.012s
[verification:L60:188s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.648s
[verification:L61:188s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L62:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	37.566s
[verification:L63:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.013s
[verification:L64:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.023s
[verification:L65:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.012s
[verification:L66:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.049s
[verification:L67:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.123s
[verification:L68:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.671s
[verification:L69:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.257s
[verification:L70:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.725s
[verification:L71:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.371s
[verification:L72:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.027s
[verification:L73:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.011s
[verification:L74:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L75:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.871s
[verification:L76:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.025s
[verification:L77:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.116s
[verification:L78:232s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L79:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.829s
[verification:L80:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.771s
[verification:L81:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.027s
[verification:L82:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.270s
[verification:L83:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L84:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.954s
[verification:L85:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.324s
[verification:L86:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.981s
[verification:L87:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.674s
[verification:L88:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.237s
[verification:L89:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.926s
[verification:L90:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.094s
[verification:L91:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	16.312s
[verification:L92:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
[verification:L93:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.367s
[verification:L94:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
[verification:L95:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
[verification:L96:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.100s
[verification:L97:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.066s
[verification:L98:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L99:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.015s
[verification:L100:417s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L101:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L102:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.484s
[verification:L103:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L104:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.659s
[verification:L105:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.065s
[verification:L106:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.198s
[verification:L107:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L108:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.281s
[verification:L109:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.367s
[verification:L110:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.148s
[verification:L111:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.098s
[verification:L112:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L113:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.665s
[verification:L114:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.024s
[verification:L115:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.566s
[verification:L116:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.063s
[verification:L117:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.079s
[verification:L118:417s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.658s
[verification:L119:423s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.460s
[verification:L120:436s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.535s
[verification:L121:436s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.267s
[verification:L122:436s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.142s
[verification:L123:436s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.842s
[verification:L124:436s] [32m=== make verify-go GREEN ===(B[m
[verification:L125:437s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L126:437s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L127:437s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L128:437s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L129:437s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L130:437s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L131:437s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L132:437s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L133:437s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L134:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L135:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L136:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L137:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L138:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L139:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L140:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L141:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L142:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L143:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L144:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L145:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L146:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L147:437s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L148:437s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L149:437s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L150:437s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L151:437s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L152:437s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L153:437s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L154:437s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L155:437s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L156:437s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L157:437s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L158:437s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L159:437s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L160:437s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L161:437s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L162:437s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L163:437s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L164:437s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L165:437s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L166:437s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L167:437s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L168:437s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L169:437s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L170:437s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L171:437s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L172:437s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L173:437s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L174:437s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L175:437s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L176:437s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L177:437s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L178:437s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L179:437s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L180:437s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L181:437s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L182:437s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L183:437s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L184:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L185:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L186:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L187:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L188:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L189:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L190:437s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L191:437s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L192:437s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L193:437s] 
[verification:L194:437s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
