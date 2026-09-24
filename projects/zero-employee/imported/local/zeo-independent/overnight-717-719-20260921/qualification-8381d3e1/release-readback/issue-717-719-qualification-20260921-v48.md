
## qualification-summary.md

````text
# #717/#719 project-budget qualification and publication

Exact head8381d3e1ab3ede99e98dd80849d7becf4689ac10, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci qualification PASSED 2026-09-22T05:56:55.651629Z–06:12:14.812016Z. Requestadc1f883703ffcf10b114c0d71396d68b9e874fae2f01f04ced3dc415d8d7036; plan ci-review-8381d3e1-v1 / digest8927ef36fd44a8473bdb4fc663b228597748bce78660b720452b8be226ad22ec. Source SHA256 a3631e23e07f5e54d381e6184ef93dcdf4628de672d8380f7738633ee7119b25. Qualified CLI verified signed receipt; retained source/output hashes matched. Output27281bytes/SHA256549964439064cf640321ed144e961a04f7e62fca2167031b9f29b949035f7e63.

Expanded focused budget/launch/recovery/selection/generic-closure regressions, observation/queue/source/generation tests, five automatic ruling-completion repetitions, ledger/provider/socket suites,13 race packages,6 Darwin cross-compilations and full make verify all PASSED. Candidate ran as nobody in the admitted pinned zeoci image. Cross-compilation is not native macOS execution qualification.

Guest archive retained externally as retained-adc1f883/guest.tar.gz SHA256ecea7c69fcff0bf0ceb49be005cad9850afaf7186dbd6a2152907be49fce6202. Archived source hash matched, outcome0, worker26701bytes exactly matched signed-output suffix. Post06:13:03Z NTP synchronized, lima-guestagent lacked CAP_SYS_TIME, no containers. Qualified retirement06:13:28.430621Z retained host evidence.

Receipt-bound publication PUBLISHED digestsha256:d44e64484838334569540cb4cc1fd115f70584b504bdf880203058c4e674efd3. Independent GitHub ref matched exact head. Woodpecker83/pipeline990/workflow202/agent4 is RUNNING: clone991SUCCESS, fullgate992RUNNING. Authenticated pipeline HTTP200; GitHub independently pending. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/83/1. No current-head App check. This provider snapshot is not terminal success.

The first budget run2cec2a7b/request28ad7ab4 FAILED full lifecycle cleanup because operational closure still required usage reservations to reach zero. Its receipt/output/source/archive were verified and retained before qualified retirement05:55:56.842136Z. Failed-head archiveSHA b6bce13647364edd3a207a272c19ac09550614eead948ee561c86c075b05cc65. No failed-head publication occurred. The correction preserves only exact protected token/time obligations under independent recovery authority; physical balances and exposures must still clear. Generic authority cannot bypass closure. Full corrected qualification is separate from that failed evidence.

The user explicitly delegated existing-zeoci qualification and receipt-bound publication, including fixes. Both issues remain incomplete. See implementation-notes for behavior/source references and remaining usage settlement, production observer/queue/worker, panels/cost/author-fix, ledger/distillation/retention and native/recovery/operator work. No merge, production activation, controller retry, credential/ruleset change, owner or reserved venue/DuckTyper act occurred. Original operator checkout untouched.

````

## implementation-notes.md

````text
# Project review budgets: 8381d3e1 (full qualification passed)

New review execution requires explicit protected project/window/policy budgets. Concurrency, tokens and review milliseconds share keys across independent PRs/grants within the same project/window. Exact per-attempt reservations join the existing atomic job/resource transaction. Conflicting policy envelopes refuse against retained history. No production limits are invented. Source admission verifies canonical endpoint project before occupancy; current assignment verification repeats project scope under the existing authority fences. Missing budget refuses before fresh execution ownership and in the atomic writer. Historical grants remain readable for recovery.

The deadline is bounded by reserved milliseconds and grant expiry. Before model execution, the pinned profile requires a conservative token reservation covering context plus maximum completion. These amounts are reservations, not observed usage or monetary cost. Recovery retains exact project token/time obligations while releasing physical resources and shared concurrency after its existing independent custody/process-absence checks. Unknown or aborted calls are not silently refunded.

The first budget qualification, 2cec2a7b/request28ad7ab4..., exposed an integration failure: the composite journal still rejected all nonzero reservations at operational closure. Corrected head8381d3e1 permits only exact protected token/time amounts for the same job/organization under the private independent recovery authority. Generic authorities, physical reservations and outstanding exposures retain the zero-balance requirement. The new generic-authority refusal test protects this boundary. Existing launch, recovery-after-revocation and selection-cleanup cases now pass the focused qualification group.

Source references: internal/lifecycle/review_budget.go (policy, project keys, retained usage); evidence_ownership.go (atomic admission and recovery authority); evidence_transaction.go (exact held-usage exception); evidence_assignment.go (canonical project scope); review_source_admission.go and review_admission.go (mandatory new-execution budget); evidence_resources.go (profile bound and recovery). Tests: review_budget_test.go, review_launch_test.go, review_recovery_test.go, review_profile_test.go, evidence_transaction_test.go, service/review_source_test.go. Full source delta is included with this packet.

The full isolated qualification PASSED from 2026-09-22T05:56:55.651629Z to 06:12:14.812016Z. Expanded focused regressions, five ruling-completion repetitions, ledger/provider/socket checks, all 13 race packages, six Darwin cross-compilations and full make verify passed. The qualified CLI verified the signed receipt and the source/log/archive bytes matched. Native execution is not claimed.

Remaining: authenticated observed usage and late settlement/corrections, distinction between generation time and whole-job time, usage projection, production dynamic observer/queue scheduling, explicit retry generations, panels, cost attribution and finite author-fix loops, production worker capacity/custody, broader ledger/distillation/retention, and all #717 operational/native/recovery acceptance. AccountingClosed closes operational recovery; held token/time postings remain obligations. Late settlement still needs a narrowly authorized journal path. No merge, activation, controller retry, credentials/ruleset or reserved operator/venue act is included.

Exact-head citations: review_budget.go:9,20,44 define explicit policy, validation and shared keys; :63 bounds execution duration; :73 retains token/time during recovery; :87 derives the exact held-usage exception. evidence_transaction.go:354 applies that exception after authority validation. evidence_resources.go:30 bounds profile tokens. evidence_assignment.go:94 checks canonical project; review_source_admission.go:24,74 requires budget and checks project before occupancy; review_admission.go:39,42 refuses missing budget and fixes deadline. evidence_ownership.go:213 repeats missing-budget refusal in the writer; :225 revalidates deadline. Tests: review_budget_test.go:72,134,163,193 and evidence_transaction_test.go:42. All abbreviated filenames in this paragraph are under internal/lifecycle.

````

## source-delta.patch

````text
diff --git a/internal/lifecycle/evidence_assignment.go b/internal/lifecycle/evidence_assignment.go
index 3b0e2399..64bcaecc 100644
--- a/internal/lifecycle/evidence_assignment.go
+++ b/internal/lifecycle/evidence_assignment.go
@@ -91,13 +91,16 @@ func (s *Store) verifyEvidenceAssignment(g EvidenceGrant) error {
 		return ErrEvidenceAuthority
 	}
 	if proof.Capability == ReviewFindingsCapability {
+		if g.ReviewBudget != nil && (g.validateReviewBudget() != nil || g.ReviewBudget.ProjectID != endpoint.ProjectID) {
+			return ErrEvidenceAuthority
+		}
 		root, err := canonicalReviewBindingRoot(endpoint.BindingRoot)
 		if err != nil || proof.BindingRoot != root {
 			return ErrEvidenceAuthority
 		}
 		// Read and later fence the pinned physical journal, not an endpoint alias.
 		endpoint.BindingRoot = proof.BindingRoot
-	} else if proof.BindingRoot != "" {
+	} else if proof.BindingRoot != "" || g.ReviewBudget != nil {
 		return ErrEvidenceAuthority
 	}
 	if err := (OrganizationBindingVerifier{}).VerifyBinding(endpoint); err != nil {
diff --git a/internal/lifecycle/evidence_ownership.go b/internal/lifecycle/evidence_ownership.go
index e48e5e8f..b19d4749 100644
--- a/internal/lifecycle/evidence_ownership.go
+++ b/internal/lifecycle/evidence_ownership.go
@@ -32,6 +32,7 @@ type EvidenceOwnership struct {
 // Legacy grants retain effects and slots only; physical venue admission remains
 // separate and must cover consumers outside this journal.
 type EvidenceGrant struct {
+	ReviewBudget      *ReviewProjectBudget     `json:"review_budget,omitempty"`
 	GenerationCalls   int                      `json:"generation_calls,omitempty"`
 	Resources         *EvidenceResourceGrant   `json:"resources,omitempty"`
 	Assignment        *EvidenceAssignment      `json:"assignment,omitempty"`
@@ -52,6 +53,9 @@ type EvidenceGrant struct {
 }
 
 func (g EvidenceGrant) validate() error {
+	if err := g.validateReviewBudget(); err != nil {
+		return err
+	}
 	if err := g.validateGenerationPolicy(); err != nil {
 		return err
 	}
@@ -76,6 +80,9 @@ func (g EvidenceGrant) envelopes() []StaffingResourceEnvelope {
 	for _, r := range g.resourceReservations() {
 		all = append(all, r.envelope)
 	}
+	for _, r := range g.reviewBudgetReservations() {
+		all = append(all, r.envelope)
+	}
 	return all
 }
 func (s *Store) readEvidenceGrant(id string) (EvidenceGrant, error) {
@@ -163,7 +170,7 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 	}
 	switch j.Capability {
 	case "":
-		if g.Assignment != nil && g.Assignment.Capability != "" {
+		if g.ReviewBudget != nil || (g.Assignment != nil && g.Assignment.Capability != "") {
 			return nil, ErrEvidenceAuthority
 		}
 	case ReviewFindingsCapability:
@@ -203,6 +210,9 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 		return nil, err
 	}
 	previous, exists := state.Jobs[j.ID]
+	if j.Capability == ReviewFindingsCapability && !exists && g.ReviewBudget == nil {
+		return nil, ErrEvidenceAuthority
+	}
 	if j.Capability == ReviewFindingsCapability && !a.recovery && !a.abort && !a.selection && (t.ExpectedJobRevision != 0 || a.launch || !exists) {
 		if err := reviewCallNotConsumed(g); err != nil {
 			return nil, err
@@ -212,7 +222,7 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 		return nil, ErrEvidenceAuthority
 	}
 	if execution := j.Execution; execution != nil {
-		if !validEvidenceDigest(execution.ProfileSHA256) || execution.AdmittedAt.IsZero() || !execution.Deadline.After(execution.AdmittedAt) || execution.Deadline.Sub(execution.AdmittedAt) > 420*time.Second || execution.Deadline.After(g.ExpiresAt) {
+		if !validEvidenceDigest(execution.ProfileSHA256) || execution.AdmittedAt.IsZero() || !execution.Deadline.After(execution.AdmittedAt) || execution.Deadline.Sub(execution.AdmittedAt) > g.reviewExecutionLimit() || execution.Deadline.After(g.ExpiresAt) {
 			return nil, ErrEvidenceAuthority
 		}
 		if !a.recovery && !a.abort && (!a.store.now().Before(execution.Deadline) || a.store.now().Before(execution.AdmittedAt)) {
@@ -315,6 +325,9 @@ func evidenceAdmissionResources(g EvidenceGrant, id string) []StaffingResourceOp
 	for _, r := range g.resourceReservations() {
 		ops = append(ops, StaffingResourceOperation{ID: r.name + "-" + id, Kind: StaffingReserve, Key: r.envelope.Key, OrganizationID: g.OrganizationID, ReservationID: id, Amount: r.amount})
 	}
+	for _, r := range g.reviewBudgetReservations() {
+		ops = append(ops, StaffingResourceOperation{ID: r.name + "-" + id, Kind: StaffingReserve, Key: r.envelope.Key, OrganizationID: g.OrganizationID, ReservationID: id, Amount: r.amount})
+	}
 	return ops
 }
 func evidenceSlotRelease(g EvidenceGrant, j EvidenceJob) StaffingResourceOperation {
diff --git a/internal/lifecycle/evidence_resources.go b/internal/lifecycle/evidence_resources.go
index f252e1a9..30fdb2a6 100644
--- a/internal/lifecycle/evidence_resources.go
+++ b/internal/lifecycle/evidence_resources.go
@@ -25,6 +25,11 @@ func (p EvidenceProfile) matchesResourceGrant(g EvidenceGrant) bool {
 		if g.Assignment.ReviewInput == nil || p.ReviewModelID == "" || p.ReviewModelID != g.Assignment.ReviewInput.ModelID || p.Resources == nil || g.Resources == nil {
 			return false
 		}
+		// Reserve a conservative upper bound covering the admitted context and
+		// maximum completion, before any model call. This is not observed usage.
+		if g.ReviewBudget != nil && g.ReviewBudget.ReserveTokens < p.Resources.ContextTokens+int64(p.outputTokenLimit()) {
+			return false
+		}
 	} else if p.ReviewModelID != "" {
 		return false
 	}
@@ -109,5 +114,6 @@ func evidenceRecoveryResources(g EvidenceGrant, j EvidenceJob) []StaffingResourc
 		key := r.envelope.Key
 		ops = append(ops, StaffingResourceOperation{ID: id, Kind: StaffingRelease, Key: key, OrganizationID: g.OrganizationID, ReservationID: j.ID, Amount: r.amount, ReleaseEvidence: &StaffingResourceReleaseEvidence{ID: id, Digest: slot.ReleaseEvidence.Digest, Key: key, OrganizationID: g.OrganizationID, ReservationID: j.ID, Reclaimable: r.amount, Final: true}})
 	}
+	ops = append(ops, g.reviewBudgetRecovery(j, slot.ReleaseEvidence.Digest)...)
 	return ops
 }
diff --git a/internal/lifecycle/evidence_transaction.go b/internal/lifecycle/evidence_transaction.go
index 63ba5b70..576d3696 100644
--- a/internal/lifecycle/evidence_transaction.go
+++ b/internal/lifecycle/evidence_transaction.go
@@ -34,6 +34,8 @@ var (
 
 // EvidenceJob identifies a frozen job revision. Result selection and delivery
 // are different facts: a persisted outbox intent is never an actor receipt.
+// AccountingClosed closes operational recovery; explicit project token/time
+// obligations may remain reserved for independent usage settlement.
 type EvidenceJob struct {
 	Capability       string             `json:"capability,omitempty"`
 	Execution        *EvidenceExecution `json:"execution,omitempty"`
@@ -347,11 +349,18 @@ func (s *Store) commitFrozenEvidenceTransaction(frozen, authorizationInput Evide
 	}
 	if t.Job.AccountingClosed {
 		// The authority must independently verify physical reclamation evidence.
-		// Zero ledger balances are necessary, but do not prove process termination.
+		// Physical reservations must be zero. Exact protected project usage can
+		// remain held; process absence never proves unused tokens or elapsed time.
+		holds, err := s.reviewRecoveryUsageHolds(t, authority)
+		if err != nil {
+			return zero, err
+		}
 		for _, account := range resources.States {
 			for _, reservation := range account.Reservations {
 				if reservation.ID == t.Job.ID && reservation.Remaining != 0 {
-					return zero, ErrEvidenceInvalid
+					if amount, allowed := holds[account.Envelope.Key]; !allowed || reservation.Remaining != amount || reservation.OrganizationID != t.Job.OrganizationID {
+						return zero, ErrEvidenceInvalid
+					}
 				}
 			}
 			for _, exposure := range account.Exposures {
diff --git a/internal/lifecycle/evidence_transaction_test.go b/internal/lifecycle/evidence_transaction_test.go
index c9d35ea8..879810f8 100644
--- a/internal/lifecycle/evidence_transaction_test.go
+++ b/internal/lifecycle/evidence_transaction_test.go
@@ -39,6 +39,35 @@ func evidenceTestCompletion(t EvidenceTransaction) EvidenceTransaction {
 	return t
 }
 
+func TestEvidenceTransactionClosureCannotKeepArbitraryTokenReservation(t *testing.T) {
+	s, err := NewStore(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	a := evidenceTestAuthority{limit: 10}
+	request := evidenceTestAdmission("held-tokens")
+	if _, err := s.CommitEvidenceTransaction(request, a); err != nil {
+		t.Fatal(err)
+	}
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	closure := request
+	closure.ID = "close-held-tokens"
+	closure.ExpectedJobRevision = 1
+	closure.Job.Revision = 2
+	closure.Job.AccountingClosed = true
+	closure.Resources = nil
+	if _, err := s.CommitEvidenceTransaction(closure, a); !errors.Is(err, ErrEvidenceInvalid) {
+		t.Fatal("generic token hold bypassed recovery authority", err)
+	}
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("refusal changed retained state", err)
+	}
+}
+
 func TestEvidenceTransactionAtomicResultAndRetry(t *testing.T) {
 	root := t.TempDir()
 	s, err := NewStore(root)
diff --git a/internal/lifecycle/review_admission.go b/internal/lifecycle/review_admission.go
index 7e6a0ec2..dfba4839 100644
--- a/internal/lifecycle/review_admission.go
+++ b/internal/lifecycle/review_admission.go
@@ -4,7 +4,6 @@ import (
 	"errors"
 	"os"
 	"path/filepath"
-	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
@@ -37,7 +36,10 @@ func (s *Store) AdmitReviewFindings(jobID, grantID, attemptID, principal, profil
 		execution := *old.Execution
 		j.Execution = &execution
 	} else {
-		deadline := now.Add(420 * time.Second)
+		if g.ReviewBudget == nil {
+			return zero, ErrEvidenceAuthority
+		}
+		deadline := now.Add(g.reviewExecutionLimit())
 		if g.ExpiresAt.Before(deadline) {
 			deadline = g.ExpiresAt
 		}
diff --git a/internal/lifecycle/review_assignment_test.go b/internal/lifecycle/review_assignment_test.go
index 835e57d2..9b4cc988 100644
--- a/internal/lifecycle/review_assignment_test.go
+++ b/internal/lifecycle/review_assignment_test.go
@@ -55,6 +55,7 @@ func assignedReviewFixture(t *testing.T, permit bool) (*Store, EvidenceGrant, or
 	check(o.RecordOccupancy(claim.Attempt, organization.OccupancyEvent{SchemaVersion: 1, EventID: "review-occupancy", AttemptID: claim.Attempt.AttemptID, State: "ACTIVE", CreatedAt: now.Format(time.RFC3339Nano), RecordedAt: now.Format(time.RFC3339Nano), NextAction: "review admitted source", LastEvidence: digest, ExpectedCheckpointAt: now.Add(time.Hour).Format(time.RFC3339Nano)}))
 	g.AssignmentID = packet.PacketID
 	g.MaxEffects, g.Slots.Limit = 1, 1
+	g.ReviewBudget = &ReviewProjectBudget{ProjectID: e.ProjectID, PolicyID: "fixture-policy", WindowID: "fixture-window", Concurrency: 1, Tokens: 10000, Milliseconds: 420000, ReserveTokens: 10000, ReserveMillis: 420000}
 	g.Resources = resourceGrant().Resources
 	for _, envelope := range []*StaffingResourceEnvelope{&g.Resources.Memory, &g.Resources.Context} {
 		envelope.Key.OrganizationID = g.OrganizationID
diff --git a/internal/lifecycle/review_budget.go b/internal/lifecycle/review_budget.go
new file mode 100644
index 00000000..065202bd
--- /dev/null
+++ b/internal/lifecycle/review_budget.go
@@ -0,0 +1,106 @@
+package lifecycle
+
+import "time"
+
+// ReviewProjectBudget is protected control-plane policy, never actor-supplied
+// allowance. All grants in one project/window share these limits. Changing a
+// limit at the same key refuses against retained journal history. A new window
+// is an explicit policy act, not something a retry or head update can choose.
+type ReviewProjectBudget struct {
+	ProjectID     string `json:"project_id"`
+	WindowID      string `json:"window_id"`
+	PolicyID      string `json:"policy_id"`
+	Concurrency   int64  `json:"concurrency"`
+	Tokens        int64  `json:"tokens"`
+	Milliseconds  int64  `json:"milliseconds"`
+	ReserveTokens int64  `json:"reserve_tokens"`
+	ReserveMillis int64  `json:"reserve_milliseconds"`
+}
+
+func (g EvidenceGrant) validateReviewBudget() error {
+	b := g.ReviewBudget
+	if b == nil {
+		return nil // Retained legacy grants remain readable for recovery.
+	}
+	for _, id := range []string{b.ProjectID, b.WindowID, b.PolicyID} {
+		if !staffingCanonicalID(id) || len(id) > 128 {
+			return ErrEvidenceInvalid
+		}
+	}
+	if g.Resources == nil || evidenceGenerationCalls(g.GenerationCalls) != 1 || b.Concurrency < 1 || b.ReserveTokens < 1 || b.ReserveTokens > b.Tokens || b.ReserveMillis < 1 || b.ReserveMillis > 420000 || b.ReserveMillis > b.Milliseconds {
+		return ErrEvidenceInvalid
+	}
+	if g.Assignment != nil && g.Assignment.Capability != ReviewFindingsCapability {
+		return ErrEvidenceAuthority
+	}
+	for _, r := range g.reviewBudgetReservations() {
+		if staffingValidateEnvelope(r.envelope) != nil {
+			return ErrEvidenceInvalid
+		}
+	}
+	return nil
+}
+
+func (g EvidenceGrant) reviewBudgetReservations() []evidenceResourceReservation {
+	b := g.ReviewBudget
+	if b == nil {
+		return nil
+	}
+	makeReservation := func(name string, unit StaffingResourceUnit, limit, amount int64) evidenceResourceReservation {
+		return evidenceResourceReservation{name, StaffingResourceEnvelope{
+			Key:  StaffingResourceKey{OrganizationID: g.OrganizationID, PoolID: b.ProjectID, ConstraintID: "review-" + string(unit), Unit: unit, WindowID: b.WindowID},
+			Mode: StaffingResourceBounded, Limit: limit,
+			AuthorizedOrganizations: []string{g.OrganizationID}, GrantReferences: []string{b.PolicyID},
+		}, amount}
+	}
+	return []evidenceResourceReservation{
+		makeReservation("project-review-slot", StaffingConcurrency, b.Concurrency, 1),
+		makeReservation("project-review-tokens", StaffingTokens, b.Tokens, b.ReserveTokens),
+		makeReservation("project-review-time", StaffingReviewMillis, b.Milliseconds, b.ReserveMillis),
+	}
+}
+
+func (g EvidenceGrant) reviewExecutionLimit() time.Duration {
+	if g.ReviewBudget != nil {
+		return time.Duration(g.ReviewBudget.ReserveMillis) * time.Millisecond
+	}
+	return 420 * time.Second
+}
+
+// Recovery proves process absence, not final token/time usage. Only the shared
+// concurrency reservation can be reclaimed here; usage stays reserved until
+// separately authenticated settlement exists, including unknown calls.
+func (g EvidenceGrant) reviewBudgetRecovery(j EvidenceJob, digest string) []StaffingResourceOperation {
+	if g.ReviewBudget == nil {
+		return nil
+	}
+	r := g.reviewBudgetReservations()[0]
+	id := "reclaim-" + r.name + "-" + j.ID
+	return []StaffingResourceOperation{{ID: id, Kind: StaffingRelease, Key: r.envelope.Key, OrganizationID: g.OrganizationID, ReservationID: j.ID, Amount: 1,
+		ReleaseEvidence: &StaffingResourceReleaseEvidence{ID: id, Digest: digest, Key: r.envelope.Key, OrganizationID: g.OrganizationID, ReservationID: j.ID, Reclaimable: 1, Final: true}}}
+}
+
+// Called under the journal lock after AuthorizeEvidence verified independent
+// recovery authority, exact ownership/process absence and the release payload.
+// Operational closure may retain only these exact project usage reservations.
+// Generic authorities, other resources and unresolved exposures get no exception.
+func (s *Store) reviewRecoveryUsageHolds(t EvidenceTransaction, authority EvidenceAuthority) (map[StaffingResourceKey]int64, error) {
+	a, ok := authority.(*evidenceJournalAuthority)
+	if !ok || a.store != s || !a.recovery || !t.Job.AccountingClosed || t.Job.Capability != ReviewFindingsCapability || t.Job.Ownership == nil {
+		return nil, nil
+	}
+	g, err := s.readEvidenceGrant(t.Job.Ownership.GrantID)
+	if err != nil {
+		return nil, err
+	}
+	if g.ReviewBudget == nil {
+		return nil, nil
+	}
+	holds := make(map[StaffingResourceKey]int64)
+	for _, r := range g.reviewBudgetReservations() {
+		if r.envelope.Key.Unit == StaffingTokens || r.envelope.Key.Unit == StaffingReviewMillis {
+			holds[r.envelope.Key] = r.amount
+		}
+	}
+	return holds, nil
+}
diff --git a/internal/lifecycle/review_budget_test.go b/internal/lifecycle/review_budget_test.go
new file mode 100644
index 00000000..cdc86eed
--- /dev/null
+++ b/internal/lifecycle/review_budget_test.go
@@ -0,0 +1,213 @@
+package lifecycle
+
+import (
+	"encoding/json"
+	"errors"
+	"os"
+	"reflect"
+	"sync"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+)
+
+func reviewBudgetFixture(t *testing.T) (*Store, EvidenceGrant, EvidenceGrant) {
+	t.Helper()
+	s, g, journal, work := assignedReviewFixture(t, true)
+	ep, err := s.Endpoint(g.EndpointID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	g.ReviewBudget = &ReviewProjectBudget{ProjectID: ep.ProjectID, PolicyID: "policy-one", WindowID: "window-one", Concurrency: 2, Tokens: 20000, Milliseconds: 120000, ReserveTokens: 10000, ReserveMillis: 60000}
+	g.Slots.Key.PoolID = g.ID
+	g.Resources.Memory.Limit = 32 << 30
+	g.Resources.Context.Limit = 32768
+	raw, err := json.Marshal(g)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var other EvidenceGrant
+	if err := json.Unmarshal(raw, &other); err != nil {
+		t.Fatal(err)
+	}
+	other.ID, other.AssignmentID = "second-grant", "second-packet"
+	other.Slots.Key.PoolID = other.ID
+	source, err := journal.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	source.Input.PullRequest++
+	digest, err := source.Digest()
+	if err != nil {
+		t.Fatal(err)
+	}
+	p := organization.Project{SchemaVersion: 1, OrganizationID: ep.OrganizationID, ProjectID: ep.ProjectID, Seats: ep.DeclaredSeats}
+	packet := work.Packet
+	packet.PacketID, packet.OwnershipKey = other.AssignmentID, "second-lane"
+	admission := *packet.ReviewAdmission
+	admission.PullRequests = []int{source.Input.PullRequest}
+	packet.ReviewAdmission = &admission
+	packet.Targets = []string{"review-request:" + digest}
+	check := func(r organization.Receipt, err error) {
+		t.Helper()
+		if err != nil || r.Decision != "AUTHORIZED" {
+			t.Fatal(r, err)
+		}
+	}
+	check(journal.AdmitPacket(p, packet, ep.CapsuleID, ep.ExternalSubjectID))
+	session := work.Session
+	session.SessionID, session.PacketID = "second-session", packet.PacketID
+	check(journal.OpenSession(p, packet, session, ep.CapsuleID, ep.ExternalSubjectID))
+	claim, err := journal.BeginReviewAttempt(p, organization.ReviewAttemptRequest{SessionID: session.SessionID, Input: source.Input, Generation: 1, SourceRequest: &source}, ep.CapsuleID, ep.ExternalSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := journal.EnsureReviewOccupancy(p, claim.Attempt.AttemptID, ep.CapsuleID, ep.ExternalSubjectID); err != nil {
+		t.Fatal(err)
+	}
+	return s, g, other
+}
+
+func TestReviewBudgetAtomicProjectPressure(t *testing.T) {
+	for _, constraint := range []string{"concurrency", "tokens", "time"} {
+		t.Run(constraint, func(t *testing.T) {
+			s, first, second := reviewBudgetFixture(t)
+			for _, g := range []*EvidenceGrant{&first, &second} {
+				switch constraint {
+				case "concurrency":
+					g.ReviewBudget.Concurrency = 1
+				case "tokens":
+					g.ReviewBudget.Tokens = 10000
+				case "time":
+					g.ReviewBudget.Milliseconds = 60000
+				}
+				if err := s.ProvisionReviewAssignment(*g); err != nil {
+					t.Fatal(err)
+				}
+			}
+			grants := []EvidenceGrant{first, second}
+			results := make([]error, 2)
+			var wg sync.WaitGroup
+			for i := range grants {
+				wg.Add(1)
+				go func(i int) {
+					defer wg.Done()
+					g := grants[i]
+					_, results[i] = s.AdmitReviewFindings("job-"+g.ID, g.ID, "generation-one", g.ActorID, g.Resources.ProfileSHA256)
+				}(i)
+			}
+			wg.Wait()
+			passed, refused := 0, 0
+			for _, err := range results {
+				if err == nil {
+					passed++
+				} else if errors.Is(err, ErrStaffingResourceCapacity) || errors.Is(err, ErrStaffingReviewCapacity) {
+					refused++
+				} else {
+					t.Fatal(err)
+				}
+			}
+			if passed != 1 || refused != 1 {
+				t.Fatal("shared project limit bypass", results)
+			}
+			before, err := s.readEvidenceState()
+			if err != nil || len(before.Jobs) != 1 {
+				t.Fatal("non-atomic admission", err)
+			}
+			for _, g := range grants {
+				_, _ = s.AdmitReviewFindings("job-"+g.ID, g.ID, "generation-one", g.ActorID, g.Resources.ProfileSHA256)
+			}
+			after, err := s.readEvidenceState()
+			if err != nil || !reflect.DeepEqual(before, after) {
+				t.Fatal("replay changed accounting", err)
+			}
+			for _, job := range after.Jobs {
+				if job.Execution.Deadline.Sub(job.Execution.AdmittedAt) != time.Minute {
+					t.Fatal("budget did not bound deadline")
+				}
+			}
+		})
+	}
+}
+
+func TestReviewBudgetPolicyAndProjectRefusal(t *testing.T) {
+	s, first, second := reviewBudgetFixture(t)
+	wrong := *first.ReviewBudget
+	wrong.ProjectID = "another-project"
+	first.ReviewBudget = &wrong
+	if err := s.ProvisionReviewAssignment(first); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("foreign project admitted", err)
+	}
+	first.ReviewBudget.ProjectID = second.ReviewBudget.ProjectID
+	if err := s.ProvisionReviewAssignment(first); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AdmitReviewFindings("first-job", first.ID, "generation-one", first.ActorID, first.Resources.ProfileSHA256); err != nil {
+		t.Fatal(err)
+	}
+	second.ReviewBudget.Tokens++
+	if err := s.ProvisionReviewAssignment(second); err != nil {
+		t.Fatal(err)
+	}
+	before, _ := s.readEvidenceState()
+	if _, err := s.AdmitReviewFindings("second-job", second.ID, "generation-one", second.ActorID, second.Resources.ProfileSHA256); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("conflicting shared policy admitted", err)
+	}
+	after, _ := s.readEvidenceState()
+	if !reflect.DeepEqual(before, after) {
+		t.Fatal("conflict changed accounting")
+	}
+}
+
+func TestReviewBudgetRecoveryRetainsUnknownUsage(t *testing.T) {
+	_, g, _ := reviewBudgetFixture(t)
+	ops := evidenceAdmissionResources(g, "unknown-job")
+	initial, err := ApplyStaffingResources(g.envelopes(), nil, ops)
+	if err != nil {
+		t.Fatal(err)
+	}
+	job := EvidenceJob{ID: "unknown-job", Ownership: &EvidenceOwnership{GrantID: g.ID, AttemptID: "unknown-attempt", LaunchAborted: true}}
+	final, err := ApplyStaffingResources(g.envelopes(), initial.Postings, evidenceRecoveryResources(g, job))
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, state := range final.States {
+		switch state.Envelope.Key.Unit {
+		case StaffingTokens:
+			if state.Reserved != g.ReviewBudget.ReserveTokens {
+				t.Fatal("unknown tokens refunded")
+			}
+		case StaffingReviewMillis:
+			if state.Reserved != g.ReviewBudget.ReserveMillis {
+				t.Fatal("unknown time refunded")
+			}
+		case StaffingConcurrency:
+			if state.Reserved != 0 {
+				t.Fatal("concurrency not reclaimed")
+			}
+		}
+	}
+}
+
+func TestReviewBudgetMissingRefusesNewExecution(t *testing.T) {
+	s, g, journal, work := assignedReviewFixture(t, true)
+	g.ReviewBudget = nil
+	if err := (ReviewSourceAdmission{Grant: g, JobID: "unbudgeted", GenerationID: "generation-one"}).Validate(); err == nil {
+		t.Fatal("source admission silently supplied a budget")
+	}
+	// Legacy bytes remain readable, but cannot authorize a fresh execution.
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AdmitReviewFindings("unbudgeted", g.ID, "generation-one", g.ActorID, g.Resources.ProfileSHA256); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("unbudgeted execution admitted", err)
+	}
+	if _, err := journal.ReadReviewExecution(work.Attempt.AttemptID); !errors.Is(err, os.ErrNotExist) {
+		t.Fatal("missing budget consumed execution ownership", err)
+	}
+	state, err := s.readEvidenceState()
+	if err != nil || len(state.Jobs) != 0 || len(state.Postings) != 0 {
+		t.Fatal("missing budget changed accounting", err)
+	}
+}
diff --git a/internal/lifecycle/review_launch_test.go b/internal/lifecycle/review_launch_test.go
index f2baccc9..320a17fe 100644
--- a/internal/lifecycle/review_launch_test.go
+++ b/internal/lifecycle/review_launch_test.go
@@ -110,7 +110,14 @@ func TestReviewLaunchUsesOwnedGateAndIndependentCleanup(t *testing.T) {
 				t.Fatal(err)
 			}
 			for _, balance := range balances.States {
-				if balance.Reserved != 0 || (balance.Envelope.Key.Unit == StaffingEffects && balance.Consumption != 1) {
+				expected := int64(0)
+				if balance.Envelope.Key.Unit == StaffingTokens {
+					expected = g.ReviewBudget.ReserveTokens
+				}
+				if balance.Envelope.Key.Unit == StaffingReviewMillis {
+					expected = g.ReviewBudget.ReserveMillis
+				}
+				if balance.Reserved != expected || (balance.Envelope.Key.Unit == StaffingEffects && balance.Consumption != 1) {
 					t.Fatal("cleanup lost charge or retained reservation", balance.Envelope.Key)
 				}
 			}
diff --git a/internal/lifecycle/review_profile_test.go b/internal/lifecycle/review_profile_test.go
index fed112f6..26f23049 100644
--- a/internal/lifecycle/review_profile_test.go
+++ b/internal/lifecycle/review_profile_test.go
@@ -17,6 +17,14 @@ func TestReviewProfileBindsModelNameAndExactPinnedConfiguration(t *testing.T) {
 	if !p.matchesResourceGrant(g) {
 		t.Fatal("matching review profile refused")
 	}
+	g.ReviewBudget = &ReviewProjectBudget{ProjectID: "project", PolicyID: "policy", WindowID: "window", Concurrency: 1, Tokens: 10000, Milliseconds: 420000, ReserveTokens: 9727, ReserveMillis: 420000}
+	if p.matchesResourceGrant(g) {
+		t.Fatal("profile exceeds reserved token bound")
+	}
+	g.ReviewBudget.ReserveTokens = 9728
+	if !p.matchesResourceGrant(g) {
+		t.Fatal("context and output reservation refused")
+	}
 	for _, change := range []func(*EvidenceProfile){
 		func(p *EvidenceProfile) { p.ReviewModelID = "" },
 		func(p *EvidenceProfile) { p.ReviewModelID = "other-model" },
diff --git a/internal/lifecycle/review_recovery_test.go b/internal/lifecycle/review_recovery_test.go
index 0c9c5179..8e6e57db 100644
--- a/internal/lifecycle/review_recovery_test.go
+++ b/internal/lifecycle/review_recovery_test.go
@@ -92,8 +92,15 @@ func TestReviewRecoveryPreservesSelectedOutboxAndChargeAfterActorRevocation(t *t
 		t.Fatal(err)
 	}
 	for _, balance := range balances.States {
-		if balance.Reserved != 0 {
-			t.Fatal("cleanup retained a resource reservation", balance.Envelope.Key)
+		expected := int64(0)
+		if balance.Envelope.Key.Unit == StaffingTokens {
+			expected = g.ReviewBudget.ReserveTokens
+		}
+		if balance.Envelope.Key.Unit == StaffingReviewMillis {
+			expected = g.ReviewBudget.ReserveMillis
+		}
+		if balance.Reserved != expected {
+			t.Fatal("cleanup changed unresolved usage or retained concurrency", balance.Envelope.Key)
 		}
 	}
 }
diff --git a/internal/lifecycle/review_source_admission.go b/internal/lifecycle/review_source_admission.go
index fd3b9f02..c241a9f3 100644
--- a/internal/lifecycle/review_source_admission.go
+++ b/internal/lifecycle/review_source_admission.go
@@ -21,7 +21,7 @@ type ReviewSourceAdmission struct {
 
 func (a ReviewSourceAdmission) Validate() error {
 	g := a.Grant
-	if g.validate() != nil || g.Assignment != nil || g.Resources == nil || g.Revoked || g.MaxEffects != 1 || g.Slots.Limit != 1 || evidenceGenerationCalls(g.GenerationCalls) != 1 || g.ActorID != g.EndpointID {
+	if g.validate() != nil || g.Assignment != nil || g.Resources == nil || g.ReviewBudget == nil || g.Revoked || g.MaxEffects != 1 || g.Slots.Limit != 1 || evidenceGenerationCalls(g.GenerationCalls) != 1 || g.ActorID != g.EndpointID {
 		return ErrEvidenceInvalid
 	}
 	for _, id := range []string{a.JobID, a.GenerationID} {
@@ -71,7 +71,7 @@ func (s *Store) AdmitReviewSource(workAttemptID string, admission ReviewSourceAd
 		return zero, ErrEvidenceAuthority
 	}
 	ep, err := s.Endpoint(g.EndpointID)
-	if err != nil || ep.OrganizationID != g.OrganizationID || ep.Generation != g.Generation || ep.State != EndpointActive || ep.Validate(now) != nil {
+	if err != nil || ep.OrganizationID != g.OrganizationID || ep.ProjectID != g.ReviewBudget.ProjectID || ep.Generation != g.Generation || ep.State != EndpointActive || ep.Validate(now) != nil {
 		return zero, ErrEvidenceAuthority
 	}
 	if err := (OrganizationBindingVerifier{}).VerifyBinding(ep); err != nil {
diff --git a/internal/service/review_source_test.go b/internal/service/review_source_test.go
index 910c3665..d47692b4 100644
--- a/internal/service/review_source_test.go
+++ b/internal/service/review_source_test.go
@@ -270,6 +270,7 @@ func reviewSourceAdmissionFixture(t *testing.T) reviewSourceFixture {
 	}
 	now := time.Now().UTC()
 	source.Admission = &lifecycle.ReviewSourceAdmission{JobID: "review-job", GenerationID: "generation-one", Grant: lifecycle.EvidenceGrant{ID: "review-grant", ActorID: ep.EndpointID, WorkerID: "review-worker", RecoveryID: "review-recovery", OrganizationID: ep.OrganizationID, AssignmentID: f.packet.PacketID, EndpointID: ep.EndpointID, Generation: ep.Generation, IssuedAt: now.Add(-time.Minute), ExpiresAt: now.Add(time.Hour), RecoveryExpiresAt: now.Add(2 * time.Hour), MaxEffects: 1, GenerationCalls: 1, Slots: envelope(lifecycle.StaffingConcurrency, 1), Resources: &lifecycle.EvidenceResourceGrant{ProfileSHA256: strings.Repeat("b", 64), Memory: envelope(lifecycle.StaffingMemoryBytes, 8<<30), MemoryBytes: 8 << 30, Context: envelope(lifecycle.StaffingContextTokens, 8192), ContextTokens: 8192}}}
+	source.Admission.Grant.ReviewBudget = &lifecycle.ReviewProjectBudget{ProjectID: ep.ProjectID, PolicyID: "review-budget-policy", WindowID: "fixture-window", Concurrency: 1, Tokens: 10000, Milliseconds: 420000, ReserveTokens: 10000, ReserveMillis: 420000}
 	reloadReviewSourceFixture(t, &f)
 	return f
 }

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-8381d3e1-v1",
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
{"schema":"zeo.ci-request/v1","id":"adc1f883703ffcf10b114c0d71396d68b9e874fae2f01f04ced3dc415d8d7036","plan_id":"ci-review-8381d3e1-v1","plan_digest":"8927ef36fd44a8473bdb4fc663b228597748bce78660b720452b8be226ad22ec","repository":"rodriveracom/zero-employee","head_sha":"8381d3e1ab3ede99e98dd80849d7becf4689ac10","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"a3631e23e07f5e54d381e6184ef93dcdf4628de672d8380f7738633ee7119b25","generation":"reviewprojectbudget2","created_at":"2026-09-22T05:56:44.613604Z"}
````

## preflight.txt

````text
Tue Sep 22 05:56:22 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889648   1315216      94% /
/dev/vdb1         40971488 15177288  23680768      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 445552260  13625980    98%    /System/Volumes/Data
/dev/disk4s1   976760032 428553260 548206772    44%    /Volumes/AIPEMedia1

````

## receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"adc1f883703ffcf10b114c0d71396d68b9e874fae2f01f04ced3dc415d8d7036","plan_id":"ci-review-8381d3e1-v1","plan_digest":"8927ef36fd44a8473bdb4fc663b228597748bce78660b720452b8be226ad22ec","repository":"rodriveracom/zero-employee","head_sha":"8381d3e1ab3ede99e98dd80849d7becf4689ac10","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"a3631e23e07f5e54d381e6184ef93dcdf4628de672d8380f7738633ee7119b25","generation":"reviewprojectbudget2","created_at":"2026-09-22T05:56:44.613604Z"},"plan_digest":"8927ef36fd44a8473bdb4fc663b228597748bce78660b720452b8be226ad22ec","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T05:56:55.651629Z","completed_at":"2026-09-22T06:12:14.812016Z","log_digest":"549964439064cf640321ed144e961a04f7e62fca2167031b9f29b949035f7e63","log_bytes":27281,"signature":"hH7W7WTTsOOtsLUSi18Sy0sopzkLr5FDL1BQHDx2h1/rI9eeLNlG9UhZ5OC1bfI9VIneYieZNMj6UEDYe6FvDg=="}

````

## output.log

````text
Note: switching to '8381d3e1ab3ede99e98dd80849d7becf4689ac10'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "8381d3e1ab3ede99e98dd80849d7becf4689ac10"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:11s] go: downloading modernc.org/libc v1.74.4
[verification:L14:14s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:14s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:15s] go: downloading modernc.org/memory v1.11.0
[verification:L17:15s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:40s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.949s
[verification:L19:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.015s
[verification:L20:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.244s
[verification:L21:56s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.551s
[verification:L22:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.154s
[verification:L23:59s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.285s
[verification:L24:66s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.386s
[verification:L25:131s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	63.782s
[verification:L26:176s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	44.001s
[verification:L27:176s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L28:176s] go: downloading golang.org/x/text v0.14.0
[verification:L29:186s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.310s
[verification:L30:205s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.856s
[verification:L31:249s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.128s
[verification:L32:250s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.247s
[verification:L33:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.370s
[verification:L34:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	50.167s
[verification:L35:305s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.024s
[verification:L36:305s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.353s
[verification:L37:382s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	77.010s
[verification:L38:382s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.132s
[verification:L39:382s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.377s
[verification:L40:382s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.039s
[verification:L41:382s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.250s
[verification:L42:382s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.646s
[verification:L43:382s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L44:383s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.774s
[verification:L45:454s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.500s
[verification:L46:454s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.096s
[verification:L47:479s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	93.808s
[verification:L48:489s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L49:504s] project registry valid
[verification:L50:504s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L51:504s]   zeo-app: PLANNED (verify-app)
[verification:L52:504s] [34mRunning Go Unit 1 gate...(B[m
[verification:L53:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.224s
[verification:L54:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
[verification:L55:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.027s
[verification:L56:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.016s
[verification:L57:550s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L58:550s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L59:550s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L60:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.053s
[verification:L61:550s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L62:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
[verification:L63:550s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L64:550s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L65:550s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L66:550s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.330s
[verification:L67:550s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.353s
[verification:L68:550s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.155s
[verification:L69:550s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.590s
[verification:L70:550s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.030s
[verification:L71:550s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.132s
[verification:L72:550s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.035s
[verification:L73:551s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.306s
[verification:L74:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.738s
[verification:L75:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L76:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
[verification:L77:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.570s
[verification:L78:556s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L79:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.402s
[verification:L80:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.015s
[verification:L81:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.029s
[verification:L82:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.010s
[verification:L83:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.041s
[verification:L84:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.124s
[verification:L85:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.516s
[verification:L86:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.264s
[verification:L87:594s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.794s
[verification:L88:595s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.779s
[verification:L89:596s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
[verification:L90:596s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.020s
[verification:L91:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L92:600s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.999s
[verification:L93:600s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L94:600s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.109s
[verification:L95:600s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L96:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.350s
[verification:L97:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.560s
[verification:L98:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L99:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.266s
[verification:L100:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L101:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.974s
[verification:L102:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.141s
[verification:L103:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.963s
[verification:L104:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.678s
[verification:L105:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.253s
[verification:L106:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.912s
[verification:L107:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.088s
[verification:L108:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.657s
[verification:L109:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
[verification:L110:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.419s
[verification:L111:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
[verification:L112:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
[verification:L113:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.091s
[verification:L114:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.063s
[verification:L115:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.005s
[verification:L116:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L117:786s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L118:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
[verification:L119:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.505s
[verification:L120:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L121:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.690s
[verification:L122:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.060s
[verification:L123:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.184s
[verification:L124:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.043s
[verification:L125:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.361s
[verification:L126:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.362s
[verification:L127:786s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.073s
[verification:L128:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	70.779s
[verification:L129:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.121s
[verification:L130:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.782s
[verification:L131:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L132:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.793s
[verification:L133:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.082s
[verification:L134:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.089s
[verification:L135:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.868s
[verification:L136:844s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.449s
[verification:L137:845s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.248s
[verification:L138:916s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.342s
[verification:L139:916s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.196s
[verification:L140:916s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.910s
[verification:L141:917s] [32m=== make verify-go GREEN ===(B[m
[verification:L142:917s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L143:917s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L144:917s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L145:917s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L146:917s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L147:917s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L148:917s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L149:917s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L150:917s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L151:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L152:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L153:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L154:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L155:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L156:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L157:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L158:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L159:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L160:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L161:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L162:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L163:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L164:917s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L165:917s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L166:917s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L167:917s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L168:917s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L169:917s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L170:917s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L171:917s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L172:917s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L173:917s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L174:917s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L175:917s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L176:917s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L177:917s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L178:917s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L179:917s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L180:917s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L181:917s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L182:917s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L183:917s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L184:917s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L185:917s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L186:917s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L187:917s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L188:917s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L189:917s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L190:917s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L191:917s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L192:917s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L193:917s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L194:917s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L195:917s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L196:917s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L197:917s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L198:917s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L199:917s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L200:917s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L201:917s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L202:917s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L203:917s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L204:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L205:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L206:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L207:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L208:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L209:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L210:917s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L211:917s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L212:917s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L213:917s] 
[verification:L214:917s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````text
ecea7c69fcff0bf0ceb49be005cad9850afaf7186dbd6a2152907be49fce6202  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-adc1f883/guest.tar.gz

````

## post-clock.txt

````text
Tue Sep 22 06:13:03 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971792   1233072      94% /
/dev/vdb1         40971488 15177300  23680756      40% /var/lib/docker

````

## retirement.json

````text
{"request_id":"adc1f883703ffcf10b114c0d71396d68b9e874fae2f01f04ced3dc415d8d7036","receipt_digest":"d44e64484838334569540cb4cc1fd115f70584b504bdf880203058c4e674efd3","retired_at":"2026-09-22T06:13:28.430621Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````text
{"receipt_digest":"sha256:d44e64484838334569540cb4cc1fd115f70584b504bdf880203058c4e674efd3","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"adc1f883703ffcf10b114c0d71396d68b9e874fae2f01f04ced3dc415d8d7036","sha":"8381d3e1ab3ede99e98dd80849d7becf4689ac10","state":"PUBLISHED"}

````

## remote-ref.json

````text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"8381d3e1ab3ede99e98dd80849d7becf4689ac10","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/8381d3e1ab3ede99e98dd80849d7becf4689ac10"}}
````

## github-status.json

````text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/8381d3e1ab3ede99e98dd80849d7becf4689ac10","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54641910798,"node_id":"SC_kwDOTyiKvc8AAAAMuOlkDg","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/83/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T06:14:05Z","updated_at":"2026-09-22T06:14:05Z"}],"sha":"8381d3e1ab3ede99e98dd80849d7becf4689ac10","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/8381d3e1ab3ede99e98dd80849d7becf4689ac10","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/8381d3e1ab3ede99e98dd80849d7becf4689ac10/status"}
````

## github-check-runs.json

````text
{"total_count":0,"check_runs":[]}
````

## woodpecker-83-running.json

````text
{"id":990,"number":83,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790057639,"updated":1790057643,"started":1790057643,"finished":0,"deploy_to":"","deploy_task":"","commit":"8381d3e1ab3ede99e98dd80849d7becf4689ac10","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":202,"pipeline_id":990,"pid":1,"name":"runtime-go-v1","state":"running","started":1790057643,"agent_id":4,"children":[{"id":991,"uuid":"01M33VZWY2EDYN2X94ERQH2GS4","pipeline_id":990,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790057645,"finished":1790057652,"type":"clone"},{"id":992,"uuid":"01M33VZWY2EDYN2X94EVZDJ78N","pipeline_id":990,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790057652,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## failed-budget-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"28ad7ab446682305c7217905089adba015862a923ab849877faa45876720ee22","plan_id":"ci-review-2cec2a7b-v1","plan_digest":"6b34560a4217b49512fe9c04e0d55b8b305a6453983584288d3a7dbadebeacef","repository":"rodriveracom/zero-employee","head_sha":"2cec2a7ba9e6232d7cdc93b697469d0ec15ce605","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"fe1f4c9c8773f463587af91197e9816ce9dd2283e9ceace47cbdc3efbb0406f3","generation":"reviewprojectbudget1","created_at":"2026-09-22T05:45:19.55684Z"},"plan_digest":"6b34560a4217b49512fe9c04e0d55b8b305a6453983584288d3a7dbadebeacef","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-22T05:45:26.705132Z","completed_at":"2026-09-22T05:53:32.018449Z","log_digest":"bb4a254806e647116854736f44a0d9ca3ccfbf93f837086de7d34c96160a33a6","log_bytes":9027,"signature":"7J440BculmrH/98kBX2QZPE2UKP8iXX8oW36kFw7PvBYPbexu5bLH9smXpNXubu1tmLZvAljElVGha07U6yGBA=="}

````

## failed-budget-output.log

````text
Note: switching to '2cec2a7ba9e6232d7cdc93b697469d0ec15ce605'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "2cec2a7ba9e6232d7cdc93b697469d0ec15ce605"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/lifecycle -run TestReviewBudget -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:3s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:18s] go: downloading modernc.org/libc v1.74.4
[verification:L14:22s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:22s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:23s] go: downloading modernc.org/memory v1.11.0
[verification:L17:23s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.372s
[verification:L19:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.021s
[verification:L20:58s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.189s
[verification:L21:63s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.579s
[verification:L22:64s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.147s
[verification:L23:66s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.290s
[verification:L24:74s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.392s
[verification:L25:137s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	63.111s
[verification:L26:182s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.505s
[verification:L27:182s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L28:182s] go: downloading golang.org/x/text v0.14.0
[verification:L29:191s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.331s
[verification:L30:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.767s
[verification:L31:253s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.685s
[verification:L32:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.238s
[verification:L33:256s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.352s
[verification:L34:306s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	49.775s
[verification:L35:309s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.024s
[verification:L36:309s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.370s
[verification:L37:386s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.961s
[verification:L38:386s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.135s
[verification:L39:386s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.371s
[verification:L40:386s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.031s
[verification:L41:386s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.408s
[verification:L42:386s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.718s
[verification:L43:386s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L44:387s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.842s
[verification:L45:458s] --- FAIL: TestReviewLaunchUsesOwnedGateAndIndependentCleanup (0.30s)
[verification:L46:458s]     --- FAIL: TestReviewLaunchUsesOwnedGateAndIndependentCleanup/bound (0.09s)
[verification:L47:458s]         review_launch_test.go:102: independent cleanup failed lifecycle.evidence_transaction_invalid
[verification:L48:458s]     --- FAIL: TestReviewLaunchUsesOwnedGateAndIndependentCleanup/spawn-failed (0.07s)
[verification:L49:458s]         review_launch_test.go:102: independent cleanup failed lifecycle.evidence_transaction_invalid
[verification:L50:458s]     --- FAIL: TestReviewLaunchUsesOwnedGateAndIndependentCleanup/authority-lost (0.08s)
[verification:L51:458s]         review_launch_test.go:102: independent cleanup failed lifecycle.evidence_transaction_invalid
[verification:L52:458s]     --- FAIL: TestReviewLaunchUsesOwnedGateAndIndependentCleanup/spent (0.06s)
[verification:L53:458s]         review_launch_test.go:102: independent cleanup failed lifecycle.evidence_transaction_invalid
[verification:L54:458s] --- FAIL: TestReviewRecoveryPreservesSelectedOutboxAndChargeAfterActorRevocation (0.05s)
[verification:L55:458s]     review_recovery_test.go:79: independent cleanup required actor journal lifecycle.evidence_transaction_invalid
[verification:L56:458s] --- FAIL: TestReviewSelectionRetryCleanupAndDelivery (0.16s)
[verification:L57:458s]     review_selection_integration_test.go:108: lifecycle.evidence_transaction_invalid
[verification:L58:458s] FAIL
[verification:L59:458s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.681s
[verification:L60:458s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.095s
[verification:L61:484s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	93.956s
[verification:L62:484s] FAIL
uuid=01M33TBKMCTQ6PR4RA7SXT6XEM: exit code 1

{"level":"fatal","error":"uuid=01M33TBKMCTQ6PR4RA7SXT6XEM: exit code 1","time":"2026-09-22T06:53:31+01:00","message":"error running cli"}

````
