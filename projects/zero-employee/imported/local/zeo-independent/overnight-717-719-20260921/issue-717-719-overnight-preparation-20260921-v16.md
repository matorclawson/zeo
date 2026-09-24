# Issues 717 and 719 — preparation checkpoint 16

PREPARED / UNQUALIFIED. No completion, activation, deployment or SHIPPED claim.
Repository rodriveracom/zero-employee; branch codex/ci-review-reliability-20260921.
Exact local unpushed head 5a8055bab9b8160678e2b35ecda8674763e92316.
Incremental baseline d16d25f8c3a1ad75313f3a296e831e72b90e89f4 (checkpoint15).

719: Operator REVIEW_PUBLICATION facts now expose exact selected review identity,
retained effect evidence and separate budget state. Disk-only observations never
claim provider freshness; historical receipts stay historical. Budget inspection
shares the strict reservation reader, observes twice, checks installed policy,
and omits unknown counts instead of inventing zero. Cooldown/exhaustion are visible.

The effect executor has a separate reconciliation-only path requiring an exact
retained intent under the cross-process lock. It cannot create comments or clear
auth holds. The coordinator retains canonical-material and current-policy fences.
The operator gateway exposes review.reconcile only under a new separately enrolled
review-reconcile capability, exact job/project/policy/intent, and durable budget.
Existing device capabilities gain no authority. Interrupted reserved operations
return interruption without consuming another attempt; completed operations replay
saved receipts. Fresh explicit operations remain constrained by retained budget.
Provider phase is capped by policy timeout,30seconds,deviceexpiry. Revocation is
serialized by the gateway lock and may wait for that bounded call; local filesystem
stalls are not claimed cancellable. No model rerun or POST in reconciliation.

Existing operator request CLI carries the method. The new candidate procedure
includes request/operation.get shapes, stable operation IDs and honest uncertainty.
Safe fixed errors retain auth/scope/rate/unknown/interruption distinctions without
provider diagnostics. Prepared socket fixture covers denial, missing canonical
material, injected unwind after reservation, operation receipt and revoked replay.
It is NOT process-death proof or successful live provider qualification.

All prepared tests UNRUN. Successful canonical-source/provider integration,
actual process death, expiry/concurrent revocation, containment and full gates
remain outstanding. No live enrollment, command, credentials, installation,
activation, controller/worker restart, source push or provider mutation occurred.
Full717 and719 remain ACTIVE/incomplete, including C1/live recovery, act9,
PR132 current-head App attestation, orchestration/accounting and work-ledger scope.
No narrower completion definition is used.

Permitted static checks at EXACT CLEAN HEAD: qualified checker SHA256
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1 reverified;
release-fragment(base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b), no-python,
test-host-safety exit0. 68 advisories byte-identical to d16d25f8. gofmt-l empty,
diffcheckclean. No candidate compilation/execution. Named venue delegation remains
outstanding under ruling5754861521. Full717 comment poll found nothing after
owncheckpoint15comment5758962697. Silence grants no new authority.

## Incremental commits
7f1fc4d27bcc866a189042b56b0a07df4354b0ee Expose retained review publication facts in operator observations
06f0f128a448d200bfb29dcc9a0440bdcd35702d Observe review publication budgets without consuming attempts
791c721cb7af79258704bb9c9946b8baa571fae4 Separate review reconciliation from permission to create comments
093dd4a0170076e277fc33e78fbda17cbe010886 Route coordinator reconciliation through canonical publication fences
a57f09c0614e654a29f70236c8a305c5217d7b02 Admit explicitly scoped operator review reconciliation
2913a18752c6b69040f4758fb3e2edd55338ece6 Document review reconciliation requests and preserve safe error codes
5a8055bab9b8160678e2b35ecda8674763e92316 Prepare socket coverage for review reconciliation admission and replay

## Exact incremental patch

```diff
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index 187760bd..7e3f6e5f 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -1310,3 +1310,137 @@ Prepared rotation, removed-cursor and oversized-inventory fixtures are UNRUN.
 Installed gofmt and git diff --check pass. Compilation, runtime integration,
 restart/concurrency/credential fault qualification and operator status projection
 remain outstanding. No policy was installed, service activated or provider called.
+
+### Read-only operator publication facts prepared (after d16d25f8)
+
+Recorded review deliveries now contribute a separate REVIEW_PUBLICATION fact to
+Architect/operator observation. Facts bind the selected job/attempt/work record,
+repository/PR/head/comparison revision, lifecycle result and artifact digests,
+publisher policy and retained effect identity. Receipt IDs are explicitly
+historical; provider freshness is always not_observed. No current-source or
+provider existence claim follows from disk readback. Missing/ambiguous publisher
+scope is UNKNOWN, not evidence of no historical publication. Scope omission is
+shown as automatic_publication=not_authorized, separately from effect state.
+
+This uses the existing bounded review delivery projection and one publisher
+inventory per observation, with no provider construction, credentials, directory
+creation, attempt reservation or journal mutation. Installed gofmt/diff checks
+pass; candidate compilation and behavior tests remain UNRUN. Budget cooldown,
+exhaustion and held budget evidence still need a read-only projection. Historical
+inspection after policy revocation remains conservatively UNKNOWN rather than
+reconstructing authority from old policy material.
+
+### Read-only publication budget observation prepared (after 7f1fc4d2)
+
+InspectReviewPublicationBudget reports AVAILABLE, COOLDOWN, EXHAUSTED,
+NOT_AUTHORIZED or UNKNOWN without locks, directory creation, reservations,
+credentials or provider calls. AVAILABLE describes disk budget evidence only;
+it never grants publication permission. Known attempt counts/limits are explicit
+pointers; unknown evidence omits counts rather than presenting zero. Cooldown
+includes the next-attempt timestamp. Two complete record snapshots and repeated
+installed-policy identity checks refuse observed changes.
+
+Reservation and inspection now share one strict 16-slot reader, including private
+ancestor checks, complete bounded directory inventory, contiguous sequence,
+exact intent digest and increasing timestamps. Operator REVIEW_PUBLICATION facts
+include the separate budget state/count/limit/deadline without replacing retained
+effect state or claiming current provider freshness. This supersedes the earlier
+policy-opt-in-only visibility label.
+
+Prepared fixture assertions cover repeated non-consuming reads, absent effect
+directory remaining absent, restart cooldown, available/exhausted counts, changed
+policy identity and damaged evidence retaining UNKNOWN with no invented count or
+repair. All behavioral fixtures remain UNRUN. Installed gofmt and diff-check pass.
+End-to-end operator/production qualification and explicit reconciliation remain
+outstanding; no candidate execution or live activation occurred.
+
+### Reconciliation-only publication boundary prepared (after 06f0f128)
+
+DeliveryEffectStore.ReconcileReview and the current-policy-fenced
+ReconcileReviewWithPolicy now provide a separate reconciliation-only path.
+Under the existing cross-process effect lock, an exact retained publication
+intent is mandatory before any provider call. Missing intent cannot be rebuilt;
+absent provider evidence remains unknown and can never call Create. Existing
+lookup/independent read/uniqueness/source readback and immutable acknowledgement
+logic is shared with publication. Historical superseded effects remain evidence.
+
+This operation may create local lock/directories or acknowledgement/auth-hold
+records; it is not a disk-only inspection. It cannot clear auth holds, refresh
+credentials, restart a model, or create comments. It is not yet exposed as an
+actor/operator command or automatically scheduled. Explicit bounded command
+admission and end-to-end qualification remain outstanding.
+
+Prepared fixtures cover missing intent with zero provider calls, one lost write
+reply reconciled without another POST, absent evidence staying unknown, durable
+auth hold preventing subsequent reads, and superseded historical receipt retention.
+Fixtures are UNRUN; installed gofmt and diff-check pass. No candidate execution
+or live provider operation occurred.
+
+### Coordinator reconciliation bridge prepared (after 791c721c)
+
+The production coordinator now has a separately selected reconciliation path
+through the same lazy provider, exact reserved-intent/unique-policy checks and
+canonical material fence. It delegates to ReconcileReviewWithPolicy, preserving
+the executor's no-Create guarantee. The automatic sweep still selects publication
+only and skips retained intent-only effects. The caller remains responsible for
+explicit operation admission and durable attempt reservation; this helper is not
+an actor or gateway command.
+
+Gateway inspection confirms enrolled-device capabilities and durable operation
+identity already exist. A forthcoming command must bind exact selected job,
+organization/project scope, publisher policy and intent; reserve within existing
+budget; handle replay/uncertain operation state without resetting attempts; and
+retain bounded provider lifetime and device revocation checks. No gateway method
+or enrollment permission has been added by this bridge change. Missing lifecycle
+fixture now covers both modes; all behavioral tests remain UNRUN. Formatting and
+whitespace checks pass, with no candidate execution or live provider operation.
+
+### Explicit operator reconciliation command prepared (after 093dd4a0)
+
+The operator gateway now admits review.reconcile only for a separately enrolled
+review-reconcile capability. Existing read/operate/decide/submit permissions do
+not grant it. Parameters bind scope, job_id, policy_id and intent_digest; the
+publication fact exposes that exact digest. Canonical recorded material and the
+matching endpoint generation must belong to the device's organization/project
+scope. Only retained intent or historical receipt evidence is eligible.
+
+The gateway's existing operation journal owns idempotency. Completed replay uses
+the saved receipt; an interrupted reserved operation returns an interruption
+error without another provider call. A fresh explicit operation still consumes
+the existing immutable lifetime budget under an installed Sweep policy. No budget
+reset, auth-hold clearing or model restart is supplied. The provider phase uses
+the lesser of policy timeout, 30 seconds and device expiry. Device revocation
+serializes with the existing gateway transaction lock; this may delay revocation
+until the bounded call releases that lock. Publisher-policy checks continue at
+each provider method. Reconciliation cannot create a comment.
+
+Prepared gateway fixtures cover dedicated-capability admission, denial for
+ordinary/operate devices, completed receipt replay and changed-operation conflict.
+They are UNRUN. Formatting/diff checks pass. Authenticated socket end-to-end,
+expiry/revocation/interruption faults, CLI affordance and runtime qualification
+remain outstanding. No device enrollment, live command or provider call occurred.
+
+### Reconciliation CLI contract and safe error projection prepared
+
+The existing operator request CLI already carries the new method. The candidate
+procedure in operator-review-reconciliation-719.md supplies exact request and
+operation.get shapes, stable operation identity, explicit capability/scope,
+budget/replay limits and the historical-evidence distinction. No command ran.
+Reconciliation errors now map to fixed operator-prefixed codes so the gateway
+retains useful uncertainty/auth/scope/rate/interruption distinctions without
+exposing provider diagnostics. Prepared error-projection fixtures are UNRUN;
+gofmt/diff-check pass. This does not complete socket or live qualification.
+
+### Socket admission and interrupted-operation fixture prepared
+
+A new service fixture drives review.reconcile through the actual local API socket
+and operator gateway. It checks ordinary-capability denial, explicit-capability
+refusal when canonical material is absent, a durably reserved operation after an
+injected backend unwind, completed interruption receipt through operation.get,
+revoked-device replay refusal, and no publication effect-directory creation.
+The unwind is deliberately not described as process-death qualification.
+
+The fixture uses isolated scratch state and no provider. It is UNRUN under the
+candidate-execution restriction. Installed gofmt and diff-check pass. Successful
+canonical review/provider integration, true process death, expiry during a call,
+concurrent revocation and the full qualification gate remain outstanding.
diff --git a/docs/operator-review-reconciliation-719.md b/docs/operator-review-reconciliation-719.md
new file mode 100644
index 00000000..0acdeaae
--- /dev/null
+++ b/docs/operator-review-reconciliation-719.md
@@ -0,0 +1,83 @@
+# Operator review reconciliation — prepared source
+
+Status: PREPARED / UNQUALIFIED. This procedure describes candidate source, not an
+activated runtime. Compilation, authenticated socket integration and live provider
+qualification are still outstanding. It does not authorize enrollment or activation.
+
+`review.reconcile` observes a previously attempted informational review comment.
+It can retain an independent acknowledgement, but cannot create a comment, clear
+an auth hold, reset a budget or rerun a reviewer. The enrolled device needs the
+explicit `review-reconcile` capability and the matching organization/project
+scope. `read` is also needed for `operation.get`. Existing `operate`, `decide` and
+`submit` capabilities do not implicitly grant reconciliation.
+
+Use the selected `REVIEW_PUBLICATION` operator fact to identify the job, publisher
+policy and `publication_intent_digest`. Check its head, comparison revision and
+artifact identity against the intended review. The effect must be
+`INTENT_RECORDED` or `OBSERVED_HISTORICAL`; an unknown or auth-held record cannot
+be bypassed. The installed publisher must have a Sweep budget with an available
+attempt. A readback consumes the same durable lifetime budget as publication.
+
+Prepare a request file, replacing the illustrative values with exact observed
+identities. Keep the operation ID stable when retrieving or replaying this attempt.
+
+```json
+{
+  "version": 1,
+  "request_id": "review-readback-001",
+  "operation_id": "review-reconcile-001",
+  "method": "review.reconcile",
+  "params": {
+    "scope": {"organization": "ORG", "project": "PROJECT"},
+    "job_id": "EXACT_JOB_ID",
+    "policy_id": "EXACT_POLICY_ID",
+    "intent_digest": "sha256:EXACT_OBSERVED_INTENT_DIGEST"
+  }
+}
+```
+
+The existing host CLI forwards this through the operator gateway:
+
+```sh
+zeo operator request --runtime-root /absolute/runtime --device ENROLLED_DEVICE --file /absolute/reconcile-request.json
+```
+
+A remote enrolled client sends the same Request through its existing framed SSH
+connection; it does not supply a device identity or runtime root in the request.
+
+If the connection or reply is lost, query the saved operation using a separate
+request file, rather than assuming the readback failed:
+
+```json
+{
+  "version": 1,
+  "request_id": "review-readback-status-001",
+  "method": "operation.get",
+  "params": {"id": "review-reconcile-001"}
+}
+```
+
+A completed operation replays its saved result/error without another provider
+call. A reserved operation encountered after interruption is completed with
+`operator.review_reconciliation_interrupted`, without automatically consuming a
+second attempt. Only a new explicit operation can attempt another readback, and
+it remains subject to the unchanged lifetime budget, cooldown, exact identity and
+auth hold. Changing parameters under an existing operation ID is a conflict.
+
+`OBSERVED` acknowledges the exact comment with source current at that observation;
+`SUPERSEDED` retains a historical receipt without current-source eligibility.
+Neither is CI success, approval, merge permission or release qualification.
+Later disk-only facts always label provider freshness as unobserved.
+
+Fixed error codes distinguish `operator.review_publication_unknown`,
+`operator.review_publisher_auth_held`, `operator.review_publisher_scope_held`,
+`operator.review_publisher_rate_held`, and reconciliation interruption, unavailable
+evidence or unavailable budget. Unknown diagnostics remain
+`operator.review_reconciliation_unavailable`; provider bodies and paths are not
+returned. Use the publication/budget facts for current local evidence. This
+command does not supply a repair or hold-reset procedure.
+
+The provider phase is bounded by the installed timeout, 30 seconds and device
+expiry. The gateway transaction lock serializes device revocation with the call;
+revocation may wait for this bounded phase. Publisher authority is rechecked at
+each provider method. Local filesystem stalls are not claimed to be cancellable.
diff --git a/internal/delivery/review_publication.go b/internal/delivery/review_publication.go
index 68e56d61..229f8f06 100644
--- a/internal/delivery/review_publication.go
+++ b/internal/delivery/review_publication.go
@@ -98,6 +98,17 @@ func (i ReviewPublicationIntent) matches(c ReviewComment) bool {
 // another POST. A lost response is reconciled by authentic marker lookup and
 // an independent comment read; model execution is outside this protocol.
 func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, intent ReviewPublicationIntent, provider ReviewCommentProvider) (ReviewPublicationResult, error) {
+	return s.observeReviewPublication(ctx, intent, provider, false)
+}
+
+// ReconcileReview requires an existing exact intent under the publication lock.
+// It may retain readback evidence but never creates a provider comment, clears
+// an auth hold, or reconstructs a missing publication intent.
+func (s DeliveryEffectStore) ReconcileReview(ctx context.Context, intent ReviewPublicationIntent, provider ReviewCommentProvider) (ReviewPublicationResult, error) {
+	return s.observeReviewPublication(ctx, intent, provider, true)
+}
+
+func (s DeliveryEffectStore) observeReviewPublication(ctx context.Context, intent ReviewPublicationIntent, provider ReviewCommentProvider, reconcileOnly bool) (ReviewPublicationResult, error) {
 	out := ReviewPublicationResult{State: "HELD"}
 	if err := intent.validate(); err != nil {
 		return out, err
@@ -136,6 +147,9 @@ func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, inten
 	if priorAck && !priorIntent {
 		return out, errors.New("review.publication_intent_missing")
 	}
+	if reconcileOnly && !priorIntent {
+		return out, errors.New("review.publication_intent_missing")
+	}
 	if priorIntent {
 		var prior ReviewPublicationIntent
 		if readReviewEffect(intentPath, &prior) != nil || localci.Digest(prior) != localci.Digest(intent) {
@@ -174,7 +188,7 @@ func (s DeliveryEffectStore) PublishOrReconcileReview(ctx context.Context, inten
 		return out, err
 	}
 	if found == nil {
-		if priorIntent || priorAck {
+		if reconcileOnly || priorIntent || priorAck {
 			return out, ErrReviewPublicationUnknown
 		}
 		current, err := provider.Current(ctx, intent.Input)
diff --git a/internal/delivery/review_publication_budget.go b/internal/delivery/review_publication_budget.go
index 5ee21b5d..51120267 100644
--- a/internal/delivery/review_publication_budget.go
+++ b/internal/delivery/review_publication_budget.go
@@ -10,6 +10,7 @@ import (
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 )
 
 // Sweep is opt-in installed policy. Attempts include uncertain/crashed runs;
@@ -72,37 +73,11 @@ func (s DeliveryAuthorityStore) ReserveReviewPublicationAttempt(ctx context.Cont
 	if err := prepareReviewEffectDirectory(s.Root, dir); err != nil {
 		return "HELD", err
 	}
-	entries, err := os.ReadDir(dir)
-	if err != nil || len(entries) > 64 {
-		return "HELD", errors.New("review.publication_budget_unknown")
-	}
-	allowedNames := map[string]bool{}
-	for i := 1; i <= 16; i++ {
-		allowedNames[fmt.Sprintf("review-sweep-attempt-%02d.json", i)] = true
-	}
-	for _, entry := range entries {
-		if strings.HasPrefix(entry.Name(), "review-sweep-attempt-") && !allowedNames[entry.Name()] {
-			return "HELD", errors.New("review.publication_budget_unknown")
-		}
-	}
-	count, gap := 0, false
-	var latest time.Time
-	for i := 1; i <= 16; i++ {
-		path := filepath.Join(dir, fmt.Sprintf("review-sweep-attempt-%02d.json", i))
-		exists, err := reviewDocumentExists(path)
-		if err != nil {
-			return "HELD", err
-		}
-		if !exists {
-			gap = true
-			continue
-		}
-		var retained reviewPublicationSweepAttempt
-		if gap || readReviewEffect(path, &retained) != nil || retained.Schema != "zeo.review-publication-sweep-attempt/v1" || retained.EffectID != key || retained.IntentDigest != localci.Digest(findingsIntent) || retained.Sequence != i || retained.StartedAt.IsZero() || (!latest.IsZero() && !retained.StartedAt.After(latest)) {
-			return "HELD", errors.New("review.publication_budget_unknown")
-		}
-		count, latest = i, retained.StartedAt
+	snapshot, err := readReviewPublicationBudget(s.Root, dir, findingsIntent)
+	if err != nil {
+		return "HELD", err
 	}
+	count, latest := snapshot.Count, snapshot.Latest
 	if count >= policy.MaxAttempts {
 		return "EXHAUSTED", nil
 	}
@@ -132,3 +107,57 @@ func (s DeliveryAuthorityStore) ReserveReviewPublicationAttempt(ctx context.Cont
 	}
 	return "READY", nil
 }
+
+type reviewPublicationBudgetSnapshot struct {
+	Count   int
+	Latest  time.Time
+	Records [16]reviewPublicationSweepAttempt
+}
+
+// Shared by reservation and observation so a malformed slot cannot be omitted
+// from the operator's view while still preventing execution.
+func readReviewPublicationBudget(root, dir string, intent ReviewPublicationIntent) (reviewPublicationBudgetSnapshot, error) {
+	var out reviewPublicationBudgetSnapshot
+	unknown := errors.New("review.publication_budget_unknown")
+	if seatprofile.ValidatePrivateDirectory(root) != nil {
+		return out, unknown
+	}
+	for _, path := range []string{filepath.Join(root, "delivery-effects"), dir} {
+		if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+			return out, nil
+		} else if err != nil || seatprofile.ValidatePrivateDirectory(path) != nil {
+			return out, unknown
+		}
+	}
+	entries, err := os.ReadDir(dir)
+	if err != nil || len(entries) > 64 {
+		return out, unknown
+	}
+	allowedNames := map[string]bool{}
+	for i := 1; i <= 16; i++ {
+		allowedNames[fmt.Sprintf("review-sweep-attempt-%02d.json", i)] = true
+	}
+	for _, entry := range entries {
+		if strings.HasPrefix(entry.Name(), "review-sweep-attempt-") && !allowedNames[entry.Name()] {
+			return out, unknown
+		}
+	}
+	gap := false
+	for i := 1; i <= 16; i++ {
+		path := filepath.Join(dir, fmt.Sprintf("review-sweep-attempt-%02d.json", i))
+		exists, err := reviewDocumentExists(path)
+		if err != nil {
+			return out, unknown
+		}
+		if !exists {
+			gap = true
+			continue
+		}
+		var retained reviewPublicationSweepAttempt
+		if gap || readReviewEffect(path, &retained) != nil || retained.Schema != "zeo.review-publication-sweep-attempt/v1" || retained.EffectID != intent.key() || retained.IntentDigest != localci.Digest(intent) || retained.Sequence != i || retained.StartedAt.IsZero() || (!out.Latest.IsZero() && !retained.StartedAt.After(out.Latest)) {
+			return out, unknown
+		}
+		out.Count, out.Latest, out.Records[i-1] = i, retained.StartedAt, retained
+	}
+	return out, nil
+}
diff --git a/internal/delivery/review_publication_budget_inspect.go b/internal/delivery/review_publication_budget_inspect.go
new file mode 100644
index 00000000..75bb8a19
--- /dev/null
+++ b/internal/delivery/review_publication_budget_inspect.go
@@ -0,0 +1,73 @@
+package delivery
+
+import (
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+type ReviewPublicationBudgetInspection struct {
+	State         string     `json:"state"`
+	Reason        string     `json:"reason,omitempty"`
+	Attempts      *int       `json:"attempts,omitempty"`
+	Limit         *int       `json:"limit,omitempty"`
+	NextAttemptAt *time.Time `json:"next_attempt_at,omitempty"`
+}
+
+// InspectReviewPublicationBudget is a bounded disk observation, never a
+// reservation or permission to contact a provider. Unknown counts remain absent.
+func (s DeliveryAuthorityStore) InspectReviewPublicationBudget(policyID, organizationID string, intent ReviewPublicationIntent) ReviewPublicationBudgetInspection {
+	unknown := func(reason string) ReviewPublicationBudgetInspection {
+		return ReviewPublicationBudgetInspection{State: "UNKNOWN", Reason: reason}
+	}
+	if intent.validate() != nil {
+		return unknown("review.publication_identity_invalid")
+	}
+	check := func() (DeliveryPolicy, bool) {
+		p, err := s.Policy(policyID)
+		if err != nil || "sha256:"+localci.Digest(p) != intent.PublisherPolicyDigest {
+			return DeliveryPolicy{}, false
+		}
+		_, allowed := p.reviewPublisherFor(organizationID, intent.Input)
+		return p, allowed
+	}
+	p, allowed := check()
+	if !allowed {
+		return unknown("review.publisher_policy_unavailable")
+	}
+	if p.ReviewPublication.Sweep == nil {
+		return ReviewPublicationBudgetInspection{State: "NOT_AUTHORIZED"}
+	}
+	dir, err := (DeliveryEffectStore{Root: s.Root}).dir(intent.key())
+	if err != nil {
+		return unknown("review.publication_budget_unknown")
+	}
+	before, err := readReviewPublicationBudget(s.Root, dir, intent)
+	if err != nil {
+		return unknown("review.publication_budget_unknown")
+	}
+	after, err := readReviewPublicationBudget(s.Root, dir, intent)
+	if err != nil || before != after {
+		return unknown("review.publication_budget_changed")
+	}
+	if _, allowed := check(); !allowed {
+		return unknown("review.publisher_policy_changed")
+	}
+	limit := p.ReviewPublication.Sweep.MaxAttempts
+	out := ReviewPublicationBudgetInspection{State: "AVAILABLE", Attempts: &after.Count, Limit: &limit}
+	if after.Count >= limit {
+		out.State = "EXHAUSTED"
+		return out
+	}
+	now := s.now()
+	if !after.Latest.IsZero() {
+		if now.Before(after.Latest) {
+			return unknown("review.publication_budget_clock_regressed")
+		}
+		next := after.Latest.Add(time.Duration(p.ReviewPublication.Sweep.IntervalSeconds) * time.Second)
+		if now.Before(next) {
+			out.State, out.NextAttemptAt = "COOLDOWN", &next
+		}
+	}
+	return out
+}
diff --git a/internal/delivery/review_publication_budget_test.go b/internal/delivery/review_publication_budget_test.go
index 228315e3..701ad3ef 100644
--- a/internal/delivery/review_publication_budget_test.go
+++ b/internal/delivery/review_publication_budget_test.go
@@ -27,6 +27,22 @@ func TestReviewSweepBudgetSurvivesRestartAndCannotChangeIdentity(t *testing.T) {
 	}
 	now := s.now()
 	s.Now = func() time.Time { return now }
+	inspect := func(store DeliveryAuthorityStore, state string, count int) {
+		t.Helper()
+		for i := 0; i < 2; i++ {
+			out := store.InspectReviewPublicationBudget(p.ID, "org", intent)
+			if out.State != state || out.Attempts == nil || *out.Attempts != count || out.Limit == nil || *out.Limit != 2 {
+				t.Fatalf("inspection: %+v, wanted %s/%d", out, state, count)
+			}
+			if state == "COOLDOWN" && (out.NextAttemptAt == nil || !out.NextAttemptAt.Equal(now.Add(time.Minute))) {
+				t.Fatalf("missing cooldown deadline: %+v", out)
+			}
+		}
+	}
+	inspect(s, "AVAILABLE", 0)
+	if _, err := os.Lstat(filepath.Join(s.Root, "delivery-effects")); !os.IsNotExist(err) {
+		t.Fatal("budget observation created effect directory", err)
+	}
 	reserve := func(store DeliveryAuthorityStore, expected string) {
 		t.Helper()
 		state, err := store.ReserveReviewPublicationAttempt(context.Background(), p.ID, "org", seed.AttemptID, intent)
@@ -35,10 +51,13 @@ func TestReviewSweepBudgetSurvivesRestartAndCannotChangeIdentity(t *testing.T) {
 		}
 	}
 	reserve(s, "READY")
+	inspect(s, "COOLDOWN", 1)
 	restarted := DeliveryAuthorityStore{Root: s.Root, Now: s.Now}
 	reserve(restarted, "COOLDOWN")
 	now = now.Add(time.Minute)
+	inspect(restarted, "AVAILABLE", 1)
 	reserve(restarted, "READY")
+	inspect(restarted, "EXHAUSTED", 2)
 	now = now.Add(time.Minute)
 	reserve(DeliveryAuthorityStore{Root: s.Root, Now: s.Now}, "EXHAUSTED")
 	changed := p
@@ -53,6 +72,9 @@ func TestReviewSweepBudgetSurvivesRestartAndCannotChangeIdentity(t *testing.T) {
 	if state, err := s.ReserveReviewPublicationAttempt(context.Background(), changed.ID, "org", seed.AttemptID, changedIntent); err == nil || state != "HELD" {
 		t.Fatal("replacement reset budget", state, err)
 	}
+	if out := s.InspectReviewPublicationBudget(changed.ID, "org", changedIntent); out.State != "UNKNOWN" || out.Attempts != nil {
+		t.Fatal("replacement presented old budget as unused", out)
+	}
 	dir, err := (DeliveryEffectStore{Root: s.Root}).dir(intent.key())
 	if err != nil {
 		t.Fatal(err)
@@ -63,4 +85,10 @@ func TestReviewSweepBudgetSurvivesRestartAndCannotChangeIdentity(t *testing.T) {
 	if state, err := s.ReserveReviewPublicationAttempt(context.Background(), p.ID, "org", seed.AttemptID, intent); err == nil || state != "HELD" {
 		t.Fatal("partial record reset budget", state, err)
 	}
+	if out := s.InspectReviewPublicationBudget(p.ID, "org", intent); out.State != "UNKNOWN" || out.Attempts != nil || out.Limit != nil {
+		t.Fatal("damaged budget reported known count", out)
+	}
+	if raw, err := os.ReadFile(filepath.Join(dir, "review-sweep-attempt-01.json")); err != nil || string(raw) != "{" {
+		t.Fatal("inspection repaired damaged evidence", err)
+	}
 }
diff --git a/internal/delivery/review_publication_execution.go b/internal/delivery/review_publication_execution.go
index 5635d959..117f080c 100644
--- a/internal/delivery/review_publication_execution.go
+++ b/internal/delivery/review_publication_execution.go
@@ -11,6 +11,16 @@ import (
 // the effect journal before the first provider method can acquire credentials.
 // This method does not accept a caller-rendered body or caller publisher IDs.
 func (s DeliveryAuthorityStore) PublishReviewWithPolicy(ctx context.Context, policyID, organizationID, attemptID string, findings reviewartifact.Findings, provider ReviewCommentProvider) (ReviewPublicationResult, error) {
+	return s.observeReviewWithPolicy(ctx, policyID, organizationID, attemptID, findings, provider, false)
+}
+
+// ReconcileReviewWithPolicy uses current publisher authority for provider reads
+// and local acknowledgements only. It does not reset holds or authorize POST.
+func (s DeliveryAuthorityStore) ReconcileReviewWithPolicy(ctx context.Context, policyID, organizationID, attemptID string, findings reviewartifact.Findings, provider ReviewCommentProvider) (ReviewPublicationResult, error) {
+	return s.observeReviewWithPolicy(ctx, policyID, organizationID, attemptID, findings, provider, true)
+}
+
+func (s DeliveryAuthorityStore) observeReviewWithPolicy(ctx context.Context, policyID, organizationID, attemptID string, findings reviewartifact.Findings, provider ReviewCommentProvider, reconcileOnly bool) (ReviewPublicationResult, error) {
 	intent, err := s.PrepareReviewPublication(policyID, organizationID, attemptID, findings)
 	if err != nil {
 		return ReviewPublicationResult{State: "HELD"}, err
@@ -29,6 +39,9 @@ func (s DeliveryAuthorityStore) PublishReviewWithPolicy(ctx context.Context, pol
 		return nil
 	}
 	fenced := reviewPolicyProvider{provider: provider, intent: intent, check: check}
+	if reconcileOnly {
+		return (DeliveryEffectStore{Root: s.Root}).ReconcileReview(ctx, intent, fenced)
+	}
 	return (DeliveryEffectStore{Root: s.Root}).PublishOrReconcileReview(ctx, intent, fenced)
 }
 
diff --git a/internal/delivery/review_publication_reconcile_test.go b/internal/delivery/review_publication_reconcile_test.go
new file mode 100644
index 00000000..6713747a
--- /dev/null
+++ b/internal/delivery/review_publication_reconcile_test.go
@@ -0,0 +1,70 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"testing"
+)
+
+func TestReviewReconciliationCannotCreateMissingIntent(t *testing.T) {
+	s, intent := reviewPublicationFixture(t)
+	p := &reviewProviderFixture{current: true}
+	out, err := s.ReconcileReview(context.Background(), intent, p)
+	if err == nil || out.State != "HELD" || p.calls != 0 || p.creates != 0 {
+		t.Fatal("missing intent reached provider", out, err, p.calls, p.creates)
+	}
+	dir, err := s.dir(intent.key())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := os.Lstat(filepath.Join(dir, "review-intent.json")); !os.IsNotExist(err) {
+		t.Fatal("reconciliation reconstructed intent", err)
+	}
+}
+
+func TestReviewReconciliationPreservesUnknownAndAuthHold(t *testing.T) {
+	for _, mode := range []string{"lost-reply", "absent", "auth-held", "superseded"} {
+		t.Run(mode, func(t *testing.T) {
+			s, intent := reviewPublicationFixture(t)
+			p := &reviewProviderFixture{current: true, lostResponse: true, absentResponse: mode == "absent"}
+			if _, err := s.PublishOrReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublicationUnknown) || p.creates != 1 {
+				t.Fatal("fixture did not lose one write reply", err, p.creates)
+			}
+			if mode == "auth-held" {
+				p.auth = true
+				if _, err := s.ReconcileReview(context.Background(), intent, p); !errors.Is(err, ErrReviewPublisherAuth) {
+					t.Fatal("auth observation did not hold", err)
+				}
+				p.auth = false
+			}
+			if mode == "superseded" {
+				p.current = false
+			}
+			calls := p.calls
+			out, err := s.ReconcileReview(context.Background(), intent, p)
+			if p.creates != 1 {
+				t.Fatal("reconciliation created another comment", p.creates)
+			}
+			switch mode {
+			case "absent":
+				if !errors.Is(err, ErrReviewPublicationUnknown) || out.Receipt != nil {
+					t.Fatal("absent comment became acknowledged", out, err)
+				}
+			case "auth-held":
+				if err == nil || out.State != "HELD" || p.calls != calls {
+					t.Fatal("retained hold retried provider", out, err, p.calls, calls)
+				}
+			default:
+				want := "OBSERVED"
+				if mode == "superseded" {
+					want = "SUPERSEDED"
+				}
+				if err != nil || out.State != want || out.Receipt == nil || out.Receipt.CommentID != 41 || out.SourceCurrent != (mode != "superseded") {
+					t.Fatal("lost reply not independently reconciled", out, err)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/operator/review_reconcile_test.go b/internal/operator/review_reconcile_test.go
new file mode 100644
index 00000000..007c0418
--- /dev/null
+++ b/internal/operator/review_reconcile_test.go
@@ -0,0 +1,40 @@
+package operator
+
+import "testing"
+
+func TestReviewReconcileRequiresDedicatedCapabilityAndReplaysReceipt(t *testing.T) {
+	s := setup(t)
+	calls := 0
+	backend := func(Device, Request, bool, func(string) (Operation, bool)) (any, error) {
+		calls++
+		return map[string]string{"state": "OBSERVED"}, nil
+	}
+	r := request("review.reconcile", "reconcile", map[string]string{"job_id": "job"})
+	if reply := s.Handle("mac", r, instant, backend); reply.Error == "" || calls != 0 {
+		t.Fatal("ordinary capabilities authorized reconciliation", reply, calls)
+	}
+	d := device()
+	d.ID, d.Capabilities = "operator", []string{"operate", "read"}
+	if err := s.Enroll(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	if reply := s.Handle(d.ID, r, instant, backend); reply.Error == "" || calls != 0 {
+		t.Fatal("operate implicitly authorized reconciliation", reply, calls)
+	}
+	d.ID, d.Capabilities = "reconciler", []string{"review-reconcile"}
+	if err := s.Enroll(d, instant); err != nil {
+		t.Fatal(err)
+	}
+	first := s.Handle(d.ID, r, instant, backend)
+	if first.Error != "" || calls != 1 {
+		t.Fatal("explicit capability refused", first, calls)
+	}
+	second := s.Handle(d.ID, r, instant, backend)
+	if second.Error != "" || string(second.Result) != string(first.Result) || calls != 1 {
+		t.Fatal("completed operation repeated backend", second, calls)
+	}
+	changed := request("review.reconcile", "reconcile", map[string]string{"job_id": "other"})
+	if reply := s.Handle(d.ID, changed, instant, backend); reply.Error == "" || calls != 1 {
+		t.Fatal("operation identity changed", reply, calls)
+	}
+}
diff --git a/internal/operator/store.go b/internal/operator/store.go
index ea6d390b..ea7dd86a 100644
--- a/internal/operator/store.go
+++ b/internal/operator/store.go
@@ -47,7 +47,7 @@ func (d Device) Validate() error {
 			return ErrInvalid
 		}
 		seenCapabilities[c] = true
-		if !contains([]string{"read", "plan", "intake", "decide", "submit", "operate"}, c) {
+		if !contains([]string{"read", "plan", "intake", "decide", "submit", "operate", "review-reconcile"}, c) {
 			return ErrInvalid
 		}
 	}
@@ -442,7 +442,7 @@ func (s Store) Handle(deviceID string, r Request, now time.Time, backend Backend
 		}
 		var value any
 		var e error
-		if r.Method == "recovery.approve" || r.Method == "meeting.import" || r.Method == "meeting.decide" || r.Method == "change.authorize" || r.Method == "change.submit" || r.Method == "project.start" || r.Method == "project.provision" || strings.HasPrefix(r.Method, "money.") {
+		if r.Method == "review.reconcile" || r.Method == "recovery.approve" || r.Method == "meeting.import" || r.Method == "meeting.decide" || r.Method == "change.authorize" || r.Method == "change.submit" || r.Method == "project.start" || r.Method == "project.provision" || strings.HasPrefix(r.Method, "money.") {
 			if backend == nil {
 				return ErrDenied
 			}
@@ -510,6 +510,8 @@ func (s Store) Handle(deviceID string, r Request, now time.Time, backend Backend
 }
 func methodCapability(m string) (string, bool) {
 	switch m {
+	case "review.reconcile":
+		return "review-reconcile", true
 	case "hello", "operation.get", "work.list", "events.list", "recovery.get":
 		return "read", false
 	case "meeting.get", "change.get", "project.list", "project.status":
diff --git a/internal/service/architect_visibility.go b/internal/service/architect_visibility.go
index 2e8aa60f..eb715600 100644
--- a/internal/service/architect_visibility.go
+++ b/internal/service/architect_visibility.go
@@ -8,6 +8,7 @@ import (
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/boundedtool"
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
 	"github.com/zeroemployeeorg/zero-employee/internal/operator"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
@@ -211,6 +212,7 @@ func (c *Coordinator) reviewDeliveryFacts(r *lifecycle.OperatorObservation, endp
 		return
 	}
 	sort.Strings(ids)
+	publicationPolicies, publicationPolicyErr := (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).ReviewPublicationPolicies()
 	for _, id := range ids {
 		job := jobs[id]
 		status, err := c.lifecycle.Store.InspectReviewDelivery(id)
@@ -230,5 +232,8 @@ func (c *Coordinator) reviewDeliveryFacts(r *lifecycle.OperatorObservation, endp
 			evidence = append(evidence, status.Reason)
 		}
 		r.Facts = append(r.Facts, lifecycle.OperatorFact{Kind: "REVIEW_DELIVERY", Source: "runtime-review-outbox-readback", Project: byEndpoint[job.EndpointID].ProjectID, Reference: id, Owner: job.EndpointID, State: status.State, Evidence: evidence})
+		if status.State == "RECORDED" {
+			r.Facts = append(r.Facts, c.reviewPublicationFact(id, byEndpoint[job.EndpointID].ProjectID, job.EndpointID, publicationPolicies, publicationPolicyErr))
+		}
 	}
 }
diff --git a/internal/service/operator.go b/internal/service/operator.go
index dc12198a..1415b3df 100644
--- a/internal/service/operator.go
+++ b/internal/service/operator.go
@@ -24,6 +24,9 @@ func (c *Coordinator) handleOperator(ctx context.Context, request RequestEnvelop
 	// Disconnecting stdio or the local forwarding socket does not cancel an
 	// authorized submission. Its own bounded provider call and journal own it.
 	backend := func(d operator.Device, r operator.Request, recovering bool, lookup func(string) (operator.Operation, bool)) (any, error) {
+		if r.Method == "review.reconcile" {
+			return c.operatorReviewReconcile(ctx, d, r, recovering)
+		}
 		if r.Method == "recovery.approve" {
 			return c.operatorRecovery(d, r)
 		}
diff --git a/internal/service/operator_review_reconcile.go b/internal/service/operator_review_reconcile.go
new file mode 100644
index 00000000..b3fd4f1f
--- /dev/null
+++ b/internal/service/operator_review_reconcile.go
@@ -0,0 +1,109 @@
+package service
+
+import (
+	"context"
+	"errors"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+)
+
+type reviewReconcileRequest struct {
+	Scope        operator.Scope `json:"scope"`
+	JobID        string         `json:"job_id"`
+	PolicyID     string         `json:"policy_id"`
+	IntentDigest string         `json:"intent_digest"`
+}
+
+// The gateway holds its operation/device transaction lock during this bounded
+// readback. Revocation serializes with that lock; device expiry bounds this call.
+// No existing enrolled capability implicitly grants review-reconcile.
+func (c *Coordinator) operatorReviewReconcile(ctx context.Context, device operator.Device, request operator.Request, recovering bool) (any, error) {
+	var p reviewReconcileRequest
+	if request.Method != "review.reconcile" || operator.Decode(request.Params, &p) != nil || !p.Scope.Valid() || !operator.ID(p.JobID) || !operator.ID(p.PolicyID) {
+		return nil, operator.ErrInvalid
+	}
+	if !operator.AllowedScope(device.Scopes, p.Scope) || c.stopping.Load() || c.lifecycle == nil || c.lifecycle.Store == nil {
+		return nil, operator.ErrDenied
+	}
+	if recovering {
+		// An interrupted operation does not silently consume another attempt.
+		// A fresh explicit operation may reconcile within the retained budget.
+		return nil, errors.New("operator.review_reconciliation_interrupted")
+	}
+	material, err := c.lifecycle.Store.ReadReviewPublicationMaterial(p.JobID)
+	if err != nil || material.OrganizationID != p.Scope.Organization {
+		return nil, operator.ErrDenied
+	}
+	jobs, err := c.lifecycle.Store.EvidenceJobs()
+	if err != nil {
+		return nil, operator.ErrDenied
+	}
+	job, exists := jobs[p.JobID]
+	endpoints, err := c.lifecycle.Store.Endpoints()
+	if err != nil || !exists {
+		return nil, operator.ErrDenied
+	}
+	matched := false
+	for _, endpoint := range endpoints {
+		if endpoint.EndpointID == job.EndpointID && endpoint.Generation == job.Generation && endpoint.OrganizationID == p.Scope.Organization && endpoint.ProjectID == p.Scope.Project {
+			matched = true
+		}
+	}
+	if !matched {
+		return nil, operator.ErrDenied
+	}
+	authority := delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}
+	intent, err := authority.PrepareReviewPublication(p.PolicyID, material.OrganizationID, material.AttemptID, material.Findings)
+	if err != nil || p.IntentDigest != "sha256:"+localci.Digest(intent) {
+		return nil, operator.ErrDenied
+	}
+	inspection, err := (delivery.DeliveryEffectStore{Root: c.RuntimeRoot}).InspectReviewPublication(intent)
+	if err != nil || (inspection.State != "INTENT_RECORDED" && inspection.State != "OBSERVED_HISTORICAL") {
+		return nil, errors.New("operator.review_reconciliation_evidence_unavailable")
+	}
+	policy, err := authority.Policy(p.PolicyID)
+	if err != nil || policy.ReviewPublication == nil || policy.ReviewPublication.Sweep == nil {
+		return nil, operator.ErrDenied
+	}
+	timeout := time.Duration(policy.ReviewPublication.Sweep.TimeoutSeconds) * time.Second
+	if timeout > 30*time.Second {
+		timeout = 30 * time.Second
+	}
+	deadline := time.Now().Add(timeout)
+	if device.ExpiresAt.Before(deadline) {
+		deadline = device.ExpiresAt
+	}
+	bounded, cancel := context.WithDeadline(ctx, deadline)
+	defer cancel()
+	state, err := authority.ReserveReviewPublicationAttempt(bounded, p.PolicyID, material.OrganizationID, material.AttemptID, intent)
+	if err != nil || state != "READY" {
+		return nil, errors.New("operator.review_reconciliation_budget_unavailable")
+	}
+	result, err := c.reconcileRecordedReviewWithPolicy(bounded, p.JobID, p.PolicyID, intent)
+	if err != nil {
+		return nil, operatorReviewReconciliationError(err)
+	}
+	return result, nil
+}
+
+// Only fixed operator codes cross the gateway; raw provider and filesystem
+// errors cannot become remote diagnostics merely by sharing a prefix.
+func operatorReviewReconciliationError(err error) error {
+	code := "operator.review_reconciliation_unavailable"
+	switch {
+	case errors.Is(err, delivery.ErrReviewPublisherAuth):
+		code = "operator.review_publisher_auth_held"
+	case errors.Is(err, delivery.ErrReviewPublisherScope):
+		code = "operator.review_publisher_scope_held"
+	case errors.Is(err, delivery.ErrReviewPublisherRate):
+		code = "operator.review_publisher_rate_held"
+	case errors.Is(err, delivery.ErrReviewPublicationUnknown):
+		code = "operator.review_publication_unknown"
+	case errors.Is(err, context.Canceled), errors.Is(err, context.DeadlineExceeded):
+		code = "operator.review_reconciliation_interrupted"
+	}
+	return errors.New(code)
+}
diff --git a/internal/service/operator_review_reconcile_test.go b/internal/service/operator_review_reconcile_test.go
new file mode 100644
index 00000000..c059524f
--- /dev/null
+++ b/internal/service/operator_review_reconcile_test.go
@@ -0,0 +1,29 @@
+package service
+
+import (
+	"context"
+	"errors"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+)
+
+func TestOperatorReviewReconciliationErrorsDoNotExposeProviderDetails(t *testing.T) {
+	for _, tc := range []struct {
+		err  error
+		want string
+	}{
+		{delivery.ErrReviewPublisherAuth, "operator.review_publisher_auth_held"},
+		{delivery.ErrReviewPublisherScope, "operator.review_publisher_scope_held"},
+		{delivery.ErrReviewPublisherRate, "operator.review_publisher_rate_held"},
+		{delivery.ErrReviewPublicationUnknown, "operator.review_publication_unknown"},
+		{context.DeadlineExceeded, "operator.review_reconciliation_interrupted"},
+		{context.Canceled, "operator.review_reconciliation_interrupted"},
+		{errors.New("provider private diagnostic /secret/path"), "operator.review_reconciliation_unavailable"},
+		{errors.New("operator.provider_secret"), "operator.review_reconciliation_unavailable"},
+	} {
+		if got := operatorReviewReconciliationError(tc.err).Error(); got != tc.want {
+			t.Fatalf("got %q, want %q", got, tc.want)
+		}
+	}
+}
diff --git a/internal/service/operator_review_socket_test.go b/internal/service/operator_review_socket_test.go
new file mode 100644
index 00000000..eb73ec63
--- /dev/null
+++ b/internal/service/operator_review_socket_test.go
@@ -0,0 +1,100 @@
+package service
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+)
+
+func TestOperatorReviewSocketAdmissionAndInterruptedReservation(t *testing.T) {
+	root, err := os.MkdirTemp("/tmp", "zeo-review-gateway-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() { _ = os.RemoveAll(root) })
+	ls, err := lifecycle.NewStore(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	c := &Coordinator{RuntimeRoot: root, lifecycle: &lifecycle.Controller{Store: ls}}
+	server := NewAPIServer(root, c.handle)
+	if err := server.Listen(); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	done := make(chan error, 1)
+	go func() { done <- server.Serve(ctx) }()
+	defer func() {
+		cancel()
+		if err := <-done; err != nil {
+			t.Error(err)
+		}
+	}()
+	now := time.Now().UTC()
+	scope := operator.Scope{Organization: "org", Project: "project"}
+	s := operator.Store{Root: root}
+	settings := operator.Settings{OperatorID: "owner", ShiftID: "shift", Revision: 1, Timezone: "UTC", AvailabilitySource: "DECLARED", ValidUntil: now.Add(time.Hour), Projects: []operator.Scope{scope}, Windows: []operator.Window{{ID: "window", Start: now.Add(time.Minute), End: now.Add(30 * time.Minute)}}, Policy: operator.Policy{MaxPrepared: 10}}
+	if err := s.Configure(settings, now); err != nil {
+		t.Fatal(err)
+	}
+	for _, device := range []operator.Device{
+		{ID: "reader", OperatorID: "owner", Revision: 1, ExpiresAt: now.Add(time.Hour), Scopes: []operator.Scope{scope}, Capabilities: []string{"read", "operate"}},
+		{ID: "reconciler", OperatorID: "owner", Revision: 1, ExpiresAt: now.Add(time.Hour), Scopes: []operator.Scope{scope}, Capabilities: []string{"read", "review-reconcile"}},
+	} {
+		if err := s.Enroll(device, now); err != nil {
+			t.Fatal(err)
+		}
+	}
+	params, _ := json.Marshal(reviewReconcileRequest{Scope: scope, JobID: "job", PolicyID: "policy", IntentDigest: "sha256:fixture"})
+	request := operator.Request{Version: 1, RequestID: "request", OperationID: "readback", Method: "review.reconcile", Params: params}
+	invoke := func(device string, request operator.Request) operator.Reply {
+		t.Helper()
+		var reply operator.Reply
+		callMeetingAPI(t, ctx, server.SocketPath(), "operator.request", operator.GatewayRequest{DeviceID: device, Request: request}, &reply)
+		return reply
+	}
+	if reply := invoke("reader", request); reply.Error != operator.ErrDenied.Error() {
+		t.Fatal("ordinary device admitted", reply)
+	}
+	if reply := invoke("reconciler", request); reply.Error != operator.ErrDenied.Error() {
+		t.Fatal("missing canonical material admitted", reply)
+	}
+	// Inject an unwind after the real durable reservation, before its backend
+	// completes. This tests recovery of reserved state, not process-death proof.
+	request.OperationID = "interrupted"
+	sentinel := &struct{}{}
+	func() {
+		defer func() {
+			if recovered := recover(); recovered != sentinel {
+				t.Fatalf("unexpected interruption: %v", recovered)
+			}
+		}()
+		s.Handle("reconciler", request, now, func(operator.Device, operator.Request, bool, func(string) (operator.Operation, bool)) (any, error) {
+			panic(sentinel)
+		})
+	}()
+	if reply := invoke("reconciler", request); reply.Error != "operator.review_reconciliation_interrupted" {
+		t.Fatal("reserved operation retried", reply)
+	}
+	lookup, _ := json.Marshal(map[string]string{"id": request.OperationID})
+	reply := invoke("reconciler", operator.Request{Version: 1, RequestID: "lookup", Method: "operation.get", Params: lookup})
+	var operation operator.Operation
+	if reply.Error != "" || json.Unmarshal(reply.Result, &operation) != nil || operation.State != "COMPLETED" || operation.Error != "operator.review_reconciliation_interrupted" {
+		t.Fatal("interruption receipt unavailable", reply, operation)
+	}
+	if err := s.Revoke("reconciler", now); err != nil {
+		t.Fatal(err)
+	}
+	if reply := invoke("reconciler", request); reply.Error != operator.ErrDenied.Error() {
+		t.Fatal("revoked device replay admitted", reply)
+	}
+	if _, err := os.Lstat(filepath.Join(root, "delivery-effects")); !os.IsNotExist(err) {
+		t.Fatal("denied/interrupted request created publication effects", err)
+	}
+}
diff --git a/internal/service/review_publication.go b/internal/service/review_publication.go
index b6896a5f..77d42df5 100644
--- a/internal/service/review_publication.go
+++ b/internal/service/review_publication.go
@@ -11,6 +11,16 @@ import (
 // publishRecordedReviewWithPolicy constructs the production lazy provider for
 // one selected job. Scheduling/budgets remain the caller's responsibility.
 func (c *Coordinator) publishRecordedReviewWithPolicy(ctx context.Context, jobID, policyID string, reserved delivery.ReviewPublicationIntent) (delivery.ReviewPublicationResult, error) {
+	return c.observeRecordedReviewWithPolicy(ctx, jobID, policyID, reserved, false)
+}
+
+// Reconciliation is separately selected by the trusted coordinator. Its caller
+// must reserve a bounded attempt; it never enters the automatic publication loop.
+func (c *Coordinator) reconcileRecordedReviewWithPolicy(ctx context.Context, jobID, policyID string, reserved delivery.ReviewPublicationIntent) (delivery.ReviewPublicationResult, error) {
+	return c.observeRecordedReviewWithPolicy(ctx, jobID, policyID, reserved, true)
+}
+
+func (c *Coordinator) observeRecordedReviewWithPolicy(ctx context.Context, jobID, policyID string, reserved delivery.ReviewPublicationIntent, reconcileOnly bool) (delivery.ReviewPublicationResult, error) {
 	held := delivery.ReviewPublicationResult{State: "HELD"}
 	if c.lifecycle == nil || c.lifecycle.Store == nil || c.stopping.Load() {
 		return held, delivery.ErrReviewPublisherScope
@@ -67,7 +77,7 @@ func (c *Coordinator) publishRecordedReviewWithPolicy(ctx context.Context, jobID
 		return held, err
 	}
 	defer provider.Close()
-	return c.publishRecordedReview(ctx, jobID, policyID, reviewMaterialProvider{provider: provider, check: checkReserved})
+	return c.observeRecordedReview(ctx, jobID, policyID, reviewMaterialProvider{provider: provider, check: checkReserved}, reconcileOnly)
 }
 
 func reviewPublicationSourceMatches(source delivery.ReviewPullRequestSource, input reviewartifact.Input, targetBranch string) bool {
@@ -81,6 +91,10 @@ func reviewPublicationSourceMatches(source delivery.ReviewPullRequestSource, inp
 // cannot generate findings or create a missing destination. The provider must
 // be inert until called, so a retained auth hold also fences credential access.
 func (c *Coordinator) publishRecordedReview(ctx context.Context, jobID, policyID string, provider delivery.ReviewCommentProvider) (delivery.ReviewPublicationResult, error) {
+	return c.observeRecordedReview(ctx, jobID, policyID, provider, false)
+}
+
+func (c *Coordinator) observeRecordedReview(ctx context.Context, jobID, policyID string, provider delivery.ReviewCommentProvider, reconcileOnly bool) (delivery.ReviewPublicationResult, error) {
 	held := delivery.ReviewPublicationResult{State: "HELD"}
 	if c.lifecycle == nil || c.lifecycle.Store == nil || c.stopping.Load() || provider == nil {
 		return held, delivery.ErrReviewPublisherScope
@@ -103,6 +117,9 @@ func (c *Coordinator) publishRecordedReview(ctx context.Context, jobID, policyID
 		return nil
 	}
 	fenced := reviewMaterialProvider{provider: provider, check: check}
+	if reconcileOnly {
+		return (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).ReconcileReviewWithPolicy(ctx, policyID, material.OrganizationID, material.AttemptID, material.Findings, fenced)
+	}
 	return (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).PublishReviewWithPolicy(ctx, policyID, material.OrganizationID, material.AttemptID, material.Findings, fenced)
 }
 
diff --git a/internal/service/review_publication_test.go b/internal/service/review_publication_test.go
index 5a355ede..9b40d632 100644
--- a/internal/service/review_publication_test.go
+++ b/internal/service/review_publication_test.go
@@ -98,10 +98,12 @@ func TestReviewMaterialChangeFencesEveryProviderOperation(t *testing.T) {
 }
 
 func TestReviewPublicationWithoutLifecycleCannotReachProvider(t *testing.T) {
-	c := &Coordinator{}
-	p := &materialProviderProbe{}
-	out, err := c.publishRecordedReview(context.Background(), "job", "policy", p)
-	if err == nil || out.State != "HELD" || p.calls != 0 {
-		t.Fatal(out, err, p.calls)
+	for _, reconcileOnly := range []bool{false, true} {
+		c := &Coordinator{}
+		p := &materialProviderProbe{}
+		out, err := c.observeRecordedReview(context.Background(), "job", "policy", p, reconcileOnly)
+		if err == nil || out.State != "HELD" || p.calls != 0 {
+			t.Fatal(reconcileOnly, out, err, p.calls)
+		}
 	}
 }
diff --git a/internal/service/review_publication_visibility.go b/internal/service/review_publication_visibility.go
new file mode 100644
index 00000000..b5b413cc
--- /dev/null
+++ b/internal/service/review_publication_visibility.go
@@ -0,0 +1,74 @@
+package service
+
+import (
+	"strconv"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+// This projection never constructs a provider or reserves an attempt. In
+// particular an old receipt is not promoted to fresh source/provider evidence.
+func (c *Coordinator) reviewPublicationFact(jobID, project, owner string, policies []delivery.DeliveryPolicy, inventoryErr error) lifecycle.OperatorFact {
+	fact := lifecycle.OperatorFact{
+		Kind: "REVIEW_PUBLICATION", Source: "runtime-review-publication-readback",
+		Project: project, Reference: jobID, Owner: owner, State: "UNKNOWN",
+		Evidence: []string{"provider_freshness=not_observed"},
+	}
+	material, err := c.lifecycle.Store.ReadReviewPublicationMaterial(jobID)
+	if err != nil {
+		fact.Evidence = append(fact.Evidence, "review.publication_material_unavailable")
+		return fact
+	}
+	fact.Dependencies = []string{material.WorkRecordID, material.AttemptID}
+	fact.Evidence = append(fact.Evidence,
+		"repository="+material.Findings.Input.Repository,
+		"pull_request="+strconv.Itoa(material.Findings.Input.PullRequest),
+		"head_sha="+material.Findings.Input.HeadSHA,
+		"comparison_base_sha="+material.Findings.Input.ComparisonBaseSHA,
+		"result_sha256="+material.ResultSHA256)
+	if inventoryErr != nil {
+		fact.Evidence = append(fact.Evidence, "review.publisher_inventory_unavailable")
+		return fact
+	}
+	policy, err := delivery.SelectReviewPublisher(policies, material.OrganizationID, material.Findings.Input)
+	if err != nil {
+		// No current scope is not proof that a historical comment never existed.
+		fact.Evidence = append(fact.Evidence, "review.publisher_selection_unavailable")
+		return fact
+	}
+	intent, err := (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).PrepareReviewPublication(policy.ID, material.OrganizationID, material.AttemptID, material.Findings)
+	if err != nil {
+		fact.Evidence = append(fact.Evidence, "review.publisher_policy_unavailable")
+		return fact
+	}
+	fact.Evidence = append(fact.Evidence, "publisher_policy="+policy.ID, "publisher_policy_digest="+intent.PublisherPolicyDigest, "artifact_digest="+intent.ArtifactDigest)
+	fact.Evidence = append(fact.Evidence, "publication_intent_digest=sha256:"+localci.Digest(intent))
+	budget := (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).InspectReviewPublicationBudget(policy.ID, material.OrganizationID, intent)
+	fact.Evidence = append(fact.Evidence, "publication_budget="+budget.State)
+	if budget.Reason != "" {
+		fact.Evidence = append(fact.Evidence, budget.Reason)
+	}
+	if budget.Attempts != nil && budget.Limit != nil {
+		fact.Evidence = append(fact.Evidence, "publication_attempts="+strconv.Itoa(*budget.Attempts), "publication_attempt_limit="+strconv.Itoa(*budget.Limit))
+	}
+	if budget.NextAttemptAt != nil {
+		fact.Evidence = append(fact.Evidence, "publication_next_attempt_at="+budget.NextAttemptAt.Format(time.RFC3339Nano))
+	}
+	inspection, err := (delivery.DeliveryEffectStore{Root: c.RuntimeRoot}).InspectReviewPublication(intent)
+	if err != nil {
+		fact.Evidence = append(fact.Evidence, "review.publication_evidence_unavailable")
+		return fact
+	}
+	fact.State = inspection.State
+	fact.Evidence = append(fact.Evidence, "effect_id="+inspection.EffectID)
+	if inspection.Reason != "" {
+		fact.Evidence = append(fact.Evidence, inspection.Reason)
+	}
+	if inspection.Receipt != nil {
+		fact.Evidence = append(fact.Evidence, "historical_comment_id="+strconv.FormatInt(inspection.Receipt.CommentID, 10))
+	}
+	return fact
+}
```
