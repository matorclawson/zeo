
## qualification-summary.md

````text
# #717/#719 qualification and publication: b70a495d

Exact head b70a495d69e3c862cf4088e56012558323437ca5, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci gate PASSED, 2026-09-22T05:10:02.187687Z–05:25:28.916201Z. Request 5bdac62f3450b810a9c660f1a2b8fca0f9abc3cb9031ca0de93ae82ba92a4e80; plan ci-review-b70a495d-v1 / digest ddafd98756330bc4f56adda41d87993926a3c54a053746b80d24ef846d9bc35c. Source SHA256 8d4f36e0a28facf9745e0f72c939c8a90726f6c05b1b6f780151518210fe8b9f. Qualified CLI verified the receipt; retained source and output were independently hashed. Log 27029 bytes / SHA256 d70b4f723c74cb5facfcd412860378391ff9305a481ced22847505ec125a1d4c.

Focused new coalescing/observation/queue/expiry tests, five actual-socket automatic ruling-completion repetitions, existing ledger/provider/socket suites, 13 race packages, six Darwin cross-compilations and full make verify all passed. Candidate execution ran as nobody in the existing admitted zeoci image without host Docker socket or SSH agent. Cross-compilation is not native macOS execution qualification.

Archive retained externally as retained-5bdac62f/guest.tar.gz, SHA256 49c5019bff7382a821edf3a4f7b64e79a41908c0a72771ac40958fdc6f8e0072. Archived source matched; outcome 0; archived worker log 26449 bytes exactly matched the signed output suffix. Post-run 05:26:05Z NTP synchronized, lima-guestagent lacked CAP_SYS_TIME, no containers. Qualified retirement at 05:26:33.385409Z preserved host evidence. Guest root free space returned to 1315236 KiB after terminal retirement; Docker free 23680780 KiB; host free 14328072 KiB.

Receipt-bound publication returned PUBLISHED with digest sha256:9926d5e06d15da87edd04638fdcf6e051a09c6b9ac47a9c10571dd2081dc3449. Independent GitHub ref readback matched this exact head. Woodpecker 82 is RUNNING on this head: pipeline 987, workflow 201, agent 4; clone 989 SUCCESS, full-gate step 990 running. GitHub status independently pending at https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/82/1. No current-head App check exists. This provider status is a snapshot, not terminal success.

The first coalescing qualification (ffe875d1, request 8a9e8379...) correctly refused a mismatched test source revision. The fixture was fixed without weakening production checks. Its failed receipt/output/archive were retained and terminal job retired before this new request. Included failed receipt makes the correction traceable.

User explicitly delegated existing-zeoci qualification and receipt-bound publication, including fixes. No merge, production activation, controller retry, credential/ruleset change, owner operation or reserved venue/DuckTyper act occurred. Both issues remain incomplete; coalescing API still needs production observer/queue orchestration, project budgets and retries. Worker production custody/capacity, costs, panels, author-fix loops, broader ledger queries/distillation/retention and #717 native/recovery/operator acceptance remain in scope. Source references and limitations are in coalescing-notes.md; predecessor implementation and terminal provider evidence are retained in v44/v45.

````

## coalescing-notes.md

````text
# Queued review coalescing

Head b70a495d69e3c862cf4088e56012558323437ca5 adds immutable supersession of untouched queued admissions in the same policy and ownership lane. Current replacement observation, exact source, packet, session, binding and ownership are validated under the canonical locks. Historical evidence for the previous admission confers no new authority.

Fresh supersession requires both attempts to be absent, including execution, call-intent and occupancy evidence. Active, terminal, partial and unknown work remain reconciliation obligations. Concurrent identical decisions replay the original timestamp; no attempt, job, resource charge, provider call or cancellation is created. Queue-to-attempt claims reject any supersession marker, including partial evidence. Surviving supersession evidence prevents observation sequence reset after storage loss.

The bounded occupancy inventory refuses corruption and over-capacity rather than skipping records. Its 4096-record cap is not long-term archival. Tests cover eight concurrent stores, unchanged prior admission bytes, replacement claim and decision replay, and active/partial/orphan/stale/corrupt evidence refusal.

The first qualification of ffe875d1 failed because the test fixture changed Input.HeadSHA without changing Sources[0].RevisionSHA. Exact source validation correctly refused it. b70a495d deep-copies that source view and sets the matching revision; no production guard was weakened. The failed receipt, output and full guest archive were retained and the terminal job retired before this fresh full qualification.

The complete isolated qualification PASSED and its signed receipt, source and output were independently verified. The focused coalescing tests, full race gate and make verify passed. This API still needs a production observer and queue service caller. Project budgets, explicit retry generations, worker custody/capacity, panels, costs, author-fix loops and the wider #717/#719 implementation and operational acceptance remain open.

Budget integration research: existing lifecycle staffing-resource transactions provide atomic job admission and logical accounting. Existing review effect and slot limits are per grant, not shared project budgets. Token/time budgets need canonical project scope and explicit settlement. Unknown calls cannot return budget merely because a worker disappears; existing memory/context/device reclamation must not silently reclaim irreversible usage. No budget code or defaults were added during this qualification.

Source references at this exact head: internal/organization/review_queue_supersession.go:40 (bounded absence proof), :93 (supersession); internal/organization/review_queue_claim.go:101 and review_queue.go:101 (shared absence checks); internal/organization/review_observation.go:136 (retained-history loss fence); review_queue_supersession_test.go:50, :94, :161 (concurrency/refusal/history fixtures).

````

## source-delta.patch

````text
diff --git a/internal/organization/review_attempt_test.go b/internal/organization/review_attempt_test.go
index d0fa59a2..195727e1 100644
--- a/internal/organization/review_attempt_test.go
+++ b/internal/organization/review_attempt_test.go
@@ -26,6 +26,10 @@ func reviewWorkFixtureWithExpiry(t *testing.T, expiry time.Time) (Store, Project
 }
 
 func reviewWorkFixtureWithSource(t *testing.T, expiry time.Time, source *reviewartifact.Request, admitSource bool) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
+	return reviewWorkFixtureWithSources(t, expiry, source, admitSource, nil)
+}
+
+func reviewWorkFixtureWithSources(t *testing.T, expiry time.Time, source *reviewartifact.Request, admitSource bool, additional []reviewartifact.Request) (Store, Project, BindingEvent, DeliverySession, reviewartifact.Input) {
 	t.Helper()
 	s := Store{Root: t.TempDir()}
 	if err := os.Chmod(s.Root, 0700); err != nil {
@@ -53,6 +57,14 @@ func reviewWorkFixtureWithSource(t *testing.T, expiry time.Time, source *reviewa
 		packet.Targets = []string{"review-request:" + digest}
 		packet.Baselines = []string{input.HeadSHA, input.ComparisonBaseSHA}
 	}
+	for _, extra := range additional {
+		digest, err := extra.Digest()
+		if err != nil {
+			t.Fatal(err)
+		}
+		packet.Targets = append(packet.Targets, "review-request:"+digest)
+		packet.Baselines = append(packet.Baselines, extra.Input.HeadSHA, extra.Input.ComparisonBaseSHA)
+	}
 	if r, err := s.AdmitPacket(p, packet, b.CapsuleID, 102); err != nil || r.Decision != "AUTHORIZED" {
 		t.Fatal(r, err)
 	}
diff --git a/internal/organization/review_observation.go b/internal/organization/review_observation.go
index d3cff865..a51d7b54 100644
--- a/internal/organization/review_observation.go
+++ b/internal/organization/review_observation.go
@@ -133,29 +133,34 @@ func (s Store) reviewObservationAbsence(lane string) error {
 	if _, err := os.Lstat(filepath.Join(results, lane)); !errors.Is(err, os.ErrNotExist) {
 		return ErrReviewObservation
 	}
-	queue, err := s.reviewQueueDirectory("review-queue-admissions")
-	if err != nil {
-		return err
-	}
-	f, err := os.OpenFile(queue, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_DIRECTORY, 0)
-	if errors.Is(err, os.ErrNotExist) {
-		return nil
-	}
-	if err != nil {
-		return err
-	}
-	defer f.Close()
-	entries, err := f.ReadDir(4097)
-	if err != nil && !errors.Is(err, io.EOF) {
-		return err
-	}
-	if len(entries) > 4096 {
-		return ErrReviewObservation
-	}
-	for _, entry := range entries {
-		if strings.Contains(entry.Name(), "-o"+lane+"-") {
+	for _, kind := range []string{"review-queue-admissions", "review-queue-supersessions"} {
+		queue, err := s.reviewQueueDirectory(kind)
+		if err != nil {
+			return err
+		}
+		f, err := os.OpenFile(queue, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_DIRECTORY, 0)
+		if errors.Is(err, os.ErrNotExist) {
+			continue
+		}
+		if err != nil {
+			return err
+		}
+		entries, readErr := f.ReadDir(4097)
+		closeErr := f.Close()
+		if readErr != nil && !errors.Is(readErr, io.EOF) {
+			return readErr
+		}
+		if closeErr != nil {
+			return closeErr
+		}
+		if len(entries) > 4096 {
 			return ErrReviewObservation
 		}
+		for _, entry := range entries {
+			if strings.Contains(entry.Name(), "-o"+lane+"-") {
+				return ErrReviewObservation
+			}
+		}
 	}
 	return nil
 }
diff --git a/internal/organization/review_queue.go b/internal/organization/review_queue.go
index 28a3be6d..6889ae87 100644
--- a/internal/organization/review_queue.go
+++ b/internal/organization/review_queue.go
@@ -98,14 +98,8 @@ func (s Store) QueueObservedReview(project Project, observation ReviewSourceObse
 		if !reflect.DeepEqual(retained, observation) || reservationErr != nil || observationErr != nil || observedAt.Before(reservedAt) {
 			return ErrReviewQueue
 		}
-		for _, kind := range []string{"attempts", "review-executions", "review-call-intents"} {
-			dir, err := s.reviewQueueDirectory(kind)
-			if err != nil {
-				return err
-			}
-			if _, err := os.Lstat(filepath.Join(dir, id+".json")); !errors.Is(err, os.ErrNotExist) {
-				return ErrReviewQueue
-			}
+		if err := s.reviewQueueAttemptAbsent(id); err != nil {
+			return err
 		}
 		queueDir, err := s.reviewQueueDirectory("review-queue-admissions")
 		if err != nil {
diff --git a/internal/organization/review_queue_claim.go b/internal/organization/review_queue_claim.go
index f185eda7..05dc46bb 100644
--- a/internal/organization/review_queue_claim.go
+++ b/internal/organization/review_queue_claim.go
@@ -25,6 +25,15 @@ func (s Store) BeginQueuedReviewAttempt(project Project, queue ReviewQueueAdmiss
 // The caller holds canonical binding -> ownership locks until the attempt is
 // written. Do not expose this check as an unlocked dispatch predicate.
 func (s Store) validateReviewQueueClaim(project Project, packet WorkPacket, session DeliverySession, request ReviewAttemptRequest, queue ReviewQueueAdmission) error {
+	if err := s.validateReviewQueueEvidence(project, packet, session, request, queue, true); err != nil {
+		return err
+	}
+	return s.reviewQueueNotSuperseded(queue.AdmissionID)
+}
+
+// Historical queue evidence is usable for coalescing only after the caller
+// independently establishes current ownership of the same work lane.
+func (s Store) validateReviewQueueEvidence(project Project, packet WorkPacket, session DeliverySession, request ReviewAttemptRequest, queue ReviewQueueAdmission, requireLatest bool) error {
 	o := queue.Observation
 	id, err := reviewAttemptID(request.Input, 1)
 	if err != nil || queue.SchemaVersion != 1 || request.Generation != 1 || request.Supersedes != "" || request.SourceRequest == nil || queue.AttemptID != id || queue.PacketID != packet.PacketID || queue.ProviderSessionID != session.ProviderSessionID || o.Reservation.SessionID != session.SessionID || o.Reservation.BindingEventID != session.BindingEventID || o.SchemaVersion != 1 || o.SourceState != "OPEN" || o.Input != request.Input || !reviewRequestDigestPattern.MatchString(o.ProviderEvidenceDigest) {
@@ -42,7 +51,8 @@ func (s Store) validateReviewQueueClaim(project Project, packet WorkPacket, sess
 	if err != nil {
 		return err
 	}
-	if len(history) == 0 || !reflect.DeepEqual(history[len(history)-1], o.Reservation) {
+	sequence := o.Reservation.Sequence
+	if sequence == 0 || sequence > uint64(len(history)) || !reflect.DeepEqual(history[sequence-1], o.Reservation) || (requireLatest && sequence != uint64(len(history))) {
 		return ErrReviewQueue
 	}
 	reservedAt, err := parseRecordedTime(o.Reservation.RecordedAt)
@@ -88,15 +98,7 @@ func (s Store) validateReviewQueueClaim(project Project, packet WorkPacket, sess
 		return err
 	}
 	if _, err := os.Lstat(filepath.Join(attemptDir, id+".json")); errors.Is(err, os.ErrNotExist) {
-		for _, kind := range []string{"review-executions", "review-call-intents"} {
-			dir, err := s.reviewQueueDirectory(kind)
-			if err != nil {
-				return err
-			}
-			if _, err := os.Lstat(filepath.Join(dir, id+".json")); !errors.Is(err, os.ErrNotExist) {
-				return ErrReviewQueue
-			}
-		}
+		return s.reviewQueueAttemptAbsent(id)
 	} else if err != nil {
 		return err
 	}
diff --git a/internal/organization/review_queue_supersession.go b/internal/organization/review_queue_supersession.go
new file mode 100644
index 00000000..0164559e
--- /dev/null
+++ b/internal/organization/review_queue_supersession.go
@@ -0,0 +1,193 @@
+package organization
+
+import (
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"golang.org/x/sys/unix"
+)
+
+// ReviewQueueSupersession records an immutable pre-dispatch decision. It never
+// cancels an attempt or erases source, observation or execution evidence.
+type ReviewQueueSupersession struct {
+	SchemaVersion int                  `json:"schema_version"`
+	Previous      ReviewQueueAdmission `json:"previous"`
+	Replacement   ReviewQueueAdmission `json:"replacement"`
+	RecordedAt    string               `json:"recorded_at"`
+}
+
+// Caller has validated the admission ID from its exact retained queue record.
+// Any entry, including partial evidence, prevents claim or fresh supersession.
+func (s Store) reviewQueueNotSuperseded(admissionID string) error {
+	dir, err := s.reviewQueueDirectory("review-queue-supersessions")
+	if err != nil {
+		return err
+	}
+	if _, err := os.Lstat(filepath.Join(dir, admissionID+".json")); !errors.Is(err, os.ErrNotExist) {
+		return ErrReviewQueue
+	}
+	return nil
+}
+
+// Under canonical binding/ownership locks, prove the queue has never become
+// an attempt. Even terminal or partial work remains a reconciliation obligation.
+func (s Store) reviewQueueAttemptAbsent(attemptID string) error {
+	if !reviewAttemptIDPattern.MatchString(attemptID) {
+		return ErrReviewQueue
+	}
+	for _, kind := range []string{"attempts", "review-executions", "review-call-intents"} {
+		dir, err := s.reviewQueueDirectory(kind)
+		if err != nil {
+			return err
+		}
+		if _, err := os.Lstat(filepath.Join(dir, attemptID+".json")); !errors.Is(err, os.ErrNotExist) {
+			return ErrReviewQueue
+		}
+	}
+	// Occupancy names are event IDs, so absence requires a bounded inventory.
+	// Corruption cannot be skipped when proving no orphaned work survives.
+	dir, err := s.reviewQueueDirectory("occupancy")
+	if err != nil {
+		return err
+	}
+	f, err := os.OpenFile(dir, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_DIRECTORY, 0)
+	if errors.Is(err, os.ErrNotExist) {
+		return nil
+	}
+	if err != nil {
+		return err
+	}
+	defer f.Close()
+	entries, err := f.ReadDir(4097)
+	if err != nil && !errors.Is(err, io.EOF) {
+		return err
+	}
+	if len(entries) > 4096 {
+		return ErrReviewQueue
+	}
+	for _, entry := range entries {
+		var event OccupancyEvent
+		if err := readPrivateWorkRecord(filepath.Join(dir, entry.Name()), &event); err != nil {
+			return err
+		}
+		if event.SchemaVersion != SchemaVersion || validateRecordID(event.EventID) != nil || validateRecordID(event.AttemptID) != nil || entry.Name() != event.EventID+".json" || event.AttemptID == attemptID {
+			return ErrReviewQueue
+		}
+		if _, err := parseRecordedTime(event.RecordedAt); err != nil {
+			return err
+		}
+	}
+	return nil
+}
+
+// SupersedeQueuedReview coalesces only untouched queued work into a newer,
+// currently eligible admission in the same policy and ownership lane. Current
+// ownership is checked for the replacement session; the older packet/session
+// remain historical evidence and cannot confer new authority.
+func (s Store) SupersedeQueuedReview(project Project, previous, replacement ReviewQueueAdmission, source reviewartifact.Request, capsule string, subject int64) (ReviewQueueSupersession, error) {
+	var result ReviewQueueSupersession
+	if previous.Observation.Reservation.LaneKey != replacement.Observation.Reservation.LaneKey || previous.Observation.Reservation.Sequence >= replacement.Observation.Reservation.Sequence || !reviewRequestDigestPattern.MatchString(previous.SourceDigest) {
+		return result, ErrReviewQueue
+	}
+	permission, err := s.withGuardedCanonicalWorkSession(project, replacement.Observation.Reservation.SessionID, capsule, subject, "review_queue_supersession", func(packet WorkPacket, session DeliverySession, guard func() error) error {
+		request := ReviewAttemptRequest{SourceRequest: &source, SessionID: session.SessionID, Input: source.Input, Generation: 1}
+		if err := s.validateReviewQueueClaim(project, packet, session, request, replacement); err != nil {
+			return err
+		}
+		var oldPacket WorkPacket
+		var oldSession DeliverySession
+		if err := s.readAnalysisWork("packets", previous.PacketID, &oldPacket); err != nil {
+			return err
+		}
+		if err := s.readAnalysisWork("sessions", previous.Observation.Reservation.SessionID, &oldSession); err != nil {
+			return err
+		}
+		if oldPacket.Validate(project) != nil || oldPacket.OwnershipKey != packet.OwnershipKey || oldPacket.OwnerSeat != packet.OwnerSeat || oldSession.SchemaVersion != 1 || oldSession.PacketID != oldPacket.PacketID || oldSession.Seat != oldPacket.OwnerSeat {
+			return ErrReviewQueue
+		}
+		var oldSource reviewartifact.Request
+		if err := s.readAnalysisWork("review-requests", "request-"+strings.TrimPrefix(previous.SourceDigest, "sha256:"), &oldSource); err != nil {
+			return err
+		}
+		oldRequest := ReviewAttemptRequest{SourceRequest: &oldSource, SessionID: oldSession.SessionID, Input: oldSource.Input, Generation: 1}
+		if err := s.validateReviewQueueEvidence(project, oldPacket, oldSession, oldRequest, previous, false); err != nil {
+			return err
+		}
+		dir, err := s.reviewQueueDirectory("review-queue-supersessions")
+		if err != nil {
+			return err
+		}
+		path := filepath.Join(dir, previous.AdmissionID+".json")
+		proposed := ReviewQueueSupersession{SchemaVersion: 1, Previous: previous, Replacement: replacement}
+		oldTime, err := parseRecordedTime(previous.RecordedAt)
+		if err != nil {
+			return err
+		}
+		newTime, err := parseRecordedTime(replacement.RecordedAt)
+		if err != nil {
+			return err
+		}
+		var prior ReviewQueueSupersession
+		if err := readPrivateWorkRecord(path, &prior); err == nil {
+			at, err := parseRecordedTime(prior.RecordedAt)
+			proposed.RecordedAt = prior.RecordedAt
+			if err != nil || at.Before(oldTime) || at.Before(newTime) || !reflect.DeepEqual(proposed, prior) {
+				return ErrReviewQueue
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			raw, err := canonical(prior)
+			if err != nil {
+				return err
+			}
+			if err := verifyRulingRecord(path, raw); err != nil {
+				return err
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			result = prior
+			return nil
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return err
+		}
+		for _, id := range []string{previous.AttemptID, replacement.AttemptID} {
+			if err := s.reviewQueueAttemptAbsent(id); err != nil {
+				return err
+			}
+		}
+		now := time.Now().UTC()
+		if now.Before(oldTime) || now.Before(newTime) {
+			return ErrReviewQueue
+		}
+		proposed.RecordedAt = now.Format(time.RFC3339Nano)
+		if err := guard(); err != nil {
+			return err
+		}
+		if err := ensureRulingDirectory(dir); err != nil {
+			return err
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		if err := persistRulingRecord(path, proposed); err != nil {
+			return err
+		}
+		result = proposed
+		return nil
+	})
+	if err != nil {
+		return ReviewQueueSupersession{}, err
+	}
+	if permission.Decision != "AUTHORIZED" {
+		return ReviewQueueSupersession{}, ErrReviewQueue
+	}
+	return result, nil
+}
diff --git a/internal/organization/review_queue_supersession_test.go b/internal/organization/review_queue_supersession_test.go
new file mode 100644
index 00000000..4b92f993
--- /dev/null
+++ b/internal/organization/review_queue_supersession_test.go
@@ -0,0 +1,186 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func reviewQueuePair(t *testing.T, claimFirst bool) (Store, Project, BindingEvent, ReviewQueueAdmission, ReviewQueueAdmission, reviewartifact.Request) {
+	t.Helper()
+	first := reviewSourceFixture()
+	next := first
+	next.Input.HeadSHA = strings.Repeat("e", 40)
+	// Preserve independent source views and bind each fixture to its exact
+	// revision. Changing Input alone is correctly refused by source admission.
+	next.Sources = append([]reviewartifact.SourceView(nil), first.Sources...)
+	next.Sources[0].RevisionSHA = next.Input.HeadSHA
+	s, p, b, session, _ := reviewWorkFixtureWithSources(t, time.Now().Add(time.Hour), &first, true, []reviewartifact.Request{next})
+	queue := func(operation string, source reviewartifact.Request) ReviewQueueAdmission {
+		r, err := s.ReserveReviewObservation(p, session.SessionID, operation, source.Input, b.CapsuleID, b.GitHubSubjectID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		o, err := s.CompleteReviewObservation(p, r, source.Input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		q, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		return q
+	}
+	old := queue("first", first)
+	if claimFirst {
+		if claim, err := s.BeginQueuedReviewAttempt(p, old, first, b.CapsuleID, b.GitHubSubjectID); err != nil || claim.State != "CLAIMED" {
+			t.Fatal(claim, err)
+		}
+	}
+	newer := queue("next", next)
+	return s, p, b, old, newer, next
+}
+
+func TestReviewQueueSupersessionConcurrentReplayAndReplacementClaim(t *testing.T) {
+	s, p, b, old, newer, source := reviewQueuePair(t, false)
+	queuePath := filepath.Join(s.Root, "work", "review-queue-admissions", old.AdmissionID+".json")
+	before, err := os.ReadFile(queuePath)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var wg sync.WaitGroup
+	results := make([]ReviewQueueSupersession, 8)
+	errs := make([]error, len(results))
+	for i := range results {
+		wg.Add(1)
+		go func(i int) {
+			defer wg.Done()
+			results[i], errs[i] = (Store{Root: s.Root}).SupersedeQueuedReview(p, old, newer, source, b.CapsuleID, b.GitHubSubjectID)
+		}(i)
+	}
+	wg.Wait()
+	for i := range results {
+		if errs[i] != nil || !reflect.DeepEqual(results[i], results[0]) || results[i].Previous.AdmissionID != old.AdmissionID || results[i].Replacement.AdmissionID != newer.AdmissionID {
+			t.Fatal(i, results[i], errs[i])
+		}
+	}
+	entries, err := os.ReadDir(filepath.Join(s.Root, "work", "review-queue-supersessions"))
+	if err != nil || len(entries) != 1 {
+		t.Fatal("duplicate supersession", entries, err)
+	}
+	after, err := os.ReadFile(queuePath)
+	if err != nil || string(before) != string(after) {
+		t.Fatal("old queue was erased or rewritten", err)
+	}
+	if _, err := os.Lstat(filepath.Join(s.Root, "work", "attempts")); !os.IsNotExist(err) {
+		t.Fatal("supersession created an attempt", err)
+	}
+	claim, err := s.BeginQueuedReviewAttempt(p, newer, source, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || claim.State != "CLAIMED" || claim.Attempt.AttemptID != newer.AttemptID {
+		t.Fatal("replacement claim", claim, err)
+	}
+	replay, err := s.SupersedeQueuedReview(p, old, newer, source, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || !reflect.DeepEqual(replay, results[0]) {
+		t.Fatal("retained decision replay changed", replay, err)
+	}
+}
+
+func TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork(t *testing.T) {
+	for _, mode := range []string{"active", "attempts", "review-executions", "review-call-intents", "occupancy", "orphan-occupancy", "stale-replacement", "partial-supersession", "different-lane"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, old, newer, source := reviewQueuePair(t, mode == "active")
+			var retainedPath string
+			switch mode {
+			case "active":
+				retainedPath = filepath.Join(s.Root, "work", "attempts", old.AttemptID+".json")
+			case "attempts", "review-executions", "review-call-intents", "occupancy", "orphan-occupancy", "partial-supersession":
+				kind, name := mode, old.AttemptID
+				if mode == "occupancy" {
+					name = "orphan-occupancy"
+				}
+				if mode == "orphan-occupancy" {
+					kind, name = "occupancy", "orphan-event"
+				}
+				if mode == "partial-supersession" {
+					kind, name = "review-queue-supersessions", old.AdmissionID
+				}
+				dir := filepath.Join(s.Root, "work", kind)
+				if err := os.MkdirAll(dir, 0700); err != nil {
+					t.Fatal(err)
+				}
+				retainedPath = filepath.Join(dir, name+".json")
+				if mode == "orphan-occupancy" {
+					at := time.Now().UTC().Format(time.RFC3339Nano)
+					event := OccupancyEvent{SchemaVersion: SchemaVersion, EventID: name, AttemptID: old.AttemptID, State: "ENDED", CreatedAt: at, RecordedAt: at}
+					if err := persistRulingRecord(retainedPath, event); err != nil {
+						t.Fatal(err)
+					}
+				} else if err := os.WriteFile(retainedPath, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "stale-replacement":
+				if _, err := s.ReserveReviewObservation(p, newer.Observation.Reservation.SessionID, "third", source.Input, b.CapsuleID, b.GitHubSubjectID); err != nil {
+					t.Fatal(err)
+				}
+			case "different-lane":
+				old.Observation.Reservation.LaneKey = strings.Repeat("f", 64)
+			}
+			var before []byte
+			if retainedPath != "" {
+				var err error
+				before, err = os.ReadFile(retainedPath)
+				if err != nil {
+					t.Fatal(err)
+				}
+			}
+			result, err := s.SupersedeQueuedReview(p, old, newer, source, b.CapsuleID, b.GitHubSubjectID)
+			if err == nil || !reflect.DeepEqual(result, ReviewQueueSupersession{}) {
+				t.Fatal("unsafe supersession", result, err)
+			}
+			if retainedPath != "" {
+				after, err := os.ReadFile(retainedPath)
+				if err != nil || string(before) != string(after) {
+					t.Fatal("refusal changed retained work", err)
+				}
+			}
+			if mode != "partial-supersession" {
+				if _, err := os.Lstat(filepath.Join(s.Root, "work", "review-queue-supersessions")); !os.IsNotExist(err) {
+					t.Fatal("refusal wrote supersession", err)
+				}
+			}
+		})
+	}
+}
+
+func TestReviewQueueSupersessionMarkerFencesClaimAndHistoryLoss(t *testing.T) {
+	s, p, b, old, newer, source := reviewQueuePair(t, false)
+	if _, err := s.SupersedeQueuedReview(p, old, newer, source, b.CapsuleID, b.GitHubSubjectID); err != nil {
+		t.Fatal(err)
+	}
+	dir := filepath.Join(s.Root, "work", "review-queue-supersessions")
+	// An interrupted decision for the latest queue also refuses promotion.
+	path := filepath.Join(dir, newer.AdmissionID+".json")
+	if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if claim, err := s.BeginQueuedReviewAttempt(p, newer, source, b.CapsuleID, b.GitHubSubjectID); err == nil || claim.State != "REFUSED" {
+		t.Fatal("partial decision authorized claim", claim, err)
+	}
+	for _, kind := range []string{"review-observations", "review-observation-results", "review-queue-admissions"} {
+		if err := os.RemoveAll(filepath.Join(s.Root, "work", kind)); err != nil {
+			t.Fatal(err)
+		}
+	}
+	if _, err := s.ReserveReviewObservation(p, newer.Observation.Reservation.SessionID, "reset", source.Input, b.CapsuleID, b.GitHubSubjectID); err == nil {
+		t.Fatal("surviving supersession ignored after history loss")
+	}
+	if raw, err := os.ReadFile(path); err != nil || string(raw) != "{" {
+		t.Fatal("partial decision repaired", err)
+	}
+}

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-b70a495d-v1",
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
{"schema":"zeo.ci-request/v1","id":"5bdac62f3450b810a9c660f1a2b8fca0f9abc3cb9031ca0de93ae82ba92a4e80","plan_id":"ci-review-b70a495d-v1","plan_digest":"ddafd98756330bc4f56adda41d87993926a3c54a053746b80d24ef846d9bc35c","repository":"rodriveracom/zero-employee","head_sha":"b70a495d69e3c862cf4088e56012558323437ca5","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8d4f36e0a28facf9745e0f72c939c8a90726f6c05b1b6f780151518210fe8b9f","generation":"reviewqueuecoalescing2","created_at":"2026-09-22T05:09:54.090846Z"}
````

## preflight.txt

````text
Tue Sep 22 05:09:22 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889640   1315224      94% /
/dev/vdb1         40971488 15177264  23680792      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````text
Filesystem   1024-blocks      Used Available Capacity iused     ifree %iused  Mounted on
/dev/disk3s5   482797652 442632240  16546000    97% 4000756 165460000    2%   /System/Volumes/Data

````

## receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"5bdac62f3450b810a9c660f1a2b8fca0f9abc3cb9031ca0de93ae82ba92a4e80","plan_id":"ci-review-b70a495d-v1","plan_digest":"ddafd98756330bc4f56adda41d87993926a3c54a053746b80d24ef846d9bc35c","repository":"rodriveracom/zero-employee","head_sha":"b70a495d69e3c862cf4088e56012558323437ca5","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8d4f36e0a28facf9745e0f72c939c8a90726f6c05b1b6f780151518210fe8b9f","generation":"reviewqueuecoalescing2","created_at":"2026-09-22T05:09:54.090846Z"},"plan_digest":"ddafd98756330bc4f56adda41d87993926a3c54a053746b80d24ef846d9bc35c","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T05:10:02.187687Z","completed_at":"2026-09-22T05:25:28.916201Z","log_digest":"d70b4f723c74cb5facfcd412860378391ff9305a481ced22847505ec125a1d4c","log_bytes":27029,"signature":"foyjh8yUF5ilGyc3exLkQrmq21GqJfGF4mfTSBtF02EjcYh/0urT7WE05Bc4T2T8QtpzjcXb7NwWd0ZdIze+Bg=="}

````

## output.log

````text
Note: switching to 'b70a495d69e3c862cf4088e56012558323437ca5'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "b70a495d69e3c862cf4088e56012558323437ca5"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:9s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.018s
[verification:L10:9s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:9s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:9s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:10s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:24s] go: downloading modernc.org/libc v1.74.4
[verification:L15:32s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:32s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:33s] go: downloading modernc.org/memory v1.11.0
[verification:L18:33s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.298s
[verification:L20:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.569s
[verification:L21:64s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.174s
[verification:L22:68s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.282s
[verification:L23:75s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.386s
[verification:L24:138s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	62.862s
[verification:L25:183s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.564s
[verification:L26:183s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L27:184s] go: downloading golang.org/x/text v0.14.0
[verification:L28:195s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.333s
[verification:L29:214s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.726s
[verification:L30:257s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.576s
[verification:L31:259s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.248s
[verification:L32:260s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.336s
[verification:L33:310s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	49.632s
[verification:L34:313s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.019s
[verification:L35:313s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.354s
[verification:L36:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.763s
[verification:L37:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.120s
[verification:L38:390s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.353s
[verification:L39:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.044s
[verification:L40:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.117s
[verification:L41:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.693s
[verification:L42:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L43:391s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.809s
[verification:L44:462s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.584s
[verification:L45:462s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.093s
[verification:L46:487s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	94.069s
[verification:L47:497s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L48:512s] project registry valid
[verification:L49:512s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L50:512s]   zeo-app: PLANNED (verify-app)
[verification:L51:512s] [34mRunning Go Unit 1 gate...(B[m
[verification:L52:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.156s
[verification:L53:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.014s
[verification:L54:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.032s
[verification:L55:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.018s
[verification:L56:557s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L57:557s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L58:557s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L59:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.058s
[verification:L60:557s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L61:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.015s
[verification:L62:557s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L63:557s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.016s
[verification:L64:557s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L65:557s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.361s
[verification:L66:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.328s
[verification:L67:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.134s
[verification:L68:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.563s
[verification:L69:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.032s
[verification:L70:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.116s
[verification:L71:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
[verification:L72:559s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.343s
[verification:L73:564s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.773s
[verification:L74:564s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L75:564s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L76:564s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.625s
[verification:L77:564s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L78:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.302s
[verification:L79:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.026s
[verification:L80:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.038s
[verification:L81:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.012s
[verification:L82:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.040s
[verification:L83:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.109s
[verification:L84:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.645s
[verification:L85:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.170s
[verification:L86:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.903s
[verification:L87:603s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.631s
[verification:L88:603s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.037s
[verification:L89:604s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.013s
[verification:L90:604s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L91:607s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.904s
[verification:L92:607s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L93:607s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.130s
[verification:L94:608s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.011s
[verification:L95:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.690s
[verification:L96:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.621s
[verification:L97:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L98:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.283s
[verification:L99:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L100:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.796s
[verification:L101:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.261s
[verification:L102:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.943s
[verification:L103:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.644s
[verification:L104:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.244s
[verification:L105:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.928s
[verification:L106:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.103s
[verification:L107:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.781s
[verification:L108:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L109:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.383s
[verification:L110:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
[verification:L111:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
[verification:L112:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.085s
[verification:L113:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.073s
[verification:L114:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L115:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L116:793s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L117:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L118:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.462s
[verification:L119:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L120:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.667s
[verification:L121:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.073s
[verification:L122:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.222s
[verification:L123:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.042s
[verification:L124:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.414s
[verification:L125:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.358s
[verification:L126:793s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.149s
[verification:L127:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	71.190s
[verification:L128:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L129:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.719s
[verification:L130:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L131:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.864s
[verification:L132:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.078s
[verification:L133:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.088s
[verification:L134:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.339s
[verification:L135:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.488s
[verification:L136:853s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.214s
[verification:L137:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.305s
[verification:L138:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.186s
[verification:L139:924s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.932s
[verification:L140:924s] [32m=== make verify-go GREEN ===(B[m
[verification:L141:924s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L142:924s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L143:924s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L144:924s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L145:924s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L146:924s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L147:924s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L148:924s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L149:924s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L150:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L151:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L152:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L153:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L154:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L155:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L156:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L157:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L158:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L159:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L160:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L161:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L162:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L163:924s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L164:924s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L165:924s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L166:924s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L167:924s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L168:924s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L169:924s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L170:924s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L171:924s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L172:924s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L173:924s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L174:924s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L175:924s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L176:924s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L177:924s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L178:924s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L179:924s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L180:924s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L181:924s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L182:924s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L183:924s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L184:924s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L185:924s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L186:924s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L187:924s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L188:924s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L189:924s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L190:924s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L191:924s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L192:924s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L193:924s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L194:924s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L195:924s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L196:924s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L197:924s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L198:924s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L199:924s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L200:924s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L201:924s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L202:924s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L203:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L204:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L205:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L206:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L207:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L208:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L209:924s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L210:924s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L211:924s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L212:925s] 
[verification:L213:925s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````text
49c5019bff7382a821edf3a4f7b64e79a41908c0a72771ac40958fdc6f8e0072  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-5bdac62f/guest.tar.gz

````

## post-clock.txt

````text
Tue Sep 22 05:26:05 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971744   1233120      94% /
/dev/vdb1         40971488 15177276  23680780      40% /var/lib/docker

````

## retirement.json

````text
{"request_id":"5bdac62f3450b810a9c660f1a2b8fca0f9abc3cb9031ca0de93ae82ba92a4e80","receipt_digest":"9926d5e06d15da87edd04638fdcf6e051a09c6b9ac47a9c10571dd2081dc3449","retired_at":"2026-09-22T05:26:33.385409Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````text
{"receipt_digest":"sha256:9926d5e06d15da87edd04638fdcf6e051a09c6b9ac47a9c10571dd2081dc3449","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"5bdac62f3450b810a9c660f1a2b8fca0f9abc3cb9031ca0de93ae82ba92a4e80","sha":"b70a495d69e3c862cf4088e56012558323437ca5","state":"PUBLISHED"}

````

## remote-ref.json

````text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"b70a495d69e3c862cf4088e56012558323437ca5","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/b70a495d69e3c862cf4088e56012558323437ca5"}}
````

## github-status.json

````text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/b70a495d69e3c862cf4088e56012558323437ca5","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54640100937,"node_id":"SC_kwDOTyiKvc8AAAAMuM3GSQ","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/82/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T05:27:03Z","updated_at":"2026-09-22T05:27:03Z"}],"sha":"b70a495d69e3c862cf4088e56012558323437ca5","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/b70a495d69e3c862cf4088e56012558323437ca5","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/b70a495d69e3c862cf4088e56012558323437ca5/status"}
````

## github-check-runs.json

````text
{"total_count":0,"check_runs":[]}
````

## woodpecker-82-running.json

````text
{"id":987,"number":82,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790054820,"updated":1790054822,"started":1790054823,"finished":0,"deploy_to":"","deploy_task":"","commit":"b70a495d69e3c862cf4088e56012558323437ca5","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":201,"pipeline_id":987,"pid":1,"name":"runtime-go-v1","state":"running","started":1790054823,"agent_id":4,"children":[{"id":989,"uuid":"01M33S9VNP2DE1W657K7HNVB9V","pipeline_id":987,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790054824,"finished":1790054829,"type":"clone"},{"id":990,"uuid":"01M33S9VNP2DE1W657K9XRQGJ4","pipeline_id":987,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790054829,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## failed-fixture-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8a9e83797abc73c5d84afb237f658cc3184f9c17a3bfd028ca107141ad592657","plan_id":"ci-review-ffe875d1-v1","plan_digest":"664fbecb1c1c253402c154b83cac8faaf21daec0051e03d3b284174cd0b4b58c","repository":"rodriveracom/zero-employee","head_sha":"ffe875d1386ce4b9dada8ec77f6cf1e661860db6","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"caccfbfa56b04a51d76c071ed6a28eb4aab6fac7ada6f1af76a4632998bcd32e","generation":"reviewqueuecoalescing1","created_at":"2026-09-22T05:04:26.080698Z"},"plan_digest":"664fbecb1c1c253402c154b83cac8faaf21daec0051e03d3b284174cd0b4b58c","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-22T05:04:35.214949Z","completed_at":"2026-09-22T05:06:55.873304Z","log_digest":"2817ee5bb6c0a33740643996c43ac4280b50b2f10b886a1980472a773533665a","log_bytes":7287,"signature":"2KQcsLSl60RbJAEbRq8d+idJKVJIjIJ2EzG0v2JOFhIBWyv+cPXYNCHVrHJ6Xmw6ZzNgJpHDQrnklGHIhmj1BA=="}

````

## failed-fixture-output.log

````text
Note: switching to 'ffe875d1386ce4b9dada8ec77f6cf1e661860db6'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "ffe875d1386ce4b9dada8ec77f6cf1e661860db6"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:33s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.013s
[verification:L10:33s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:33s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:35s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:47s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:109s] go: downloading modernc.org/libc v1.74.4
[verification:L15:115s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:115s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:116s] go: downloading modernc.org/memory v1.11.0
[verification:L18:116s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:139s] --- FAIL: TestReviewQueueSupersessionConcurrentReplayAndReplacementClaim (0.00s)
[verification:L20:139s]     review_queue_supersession_test.go:47: review.source_view_invalid
[verification:L21:139s] --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork (0.04s)
[verification:L22:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/active (0.00s)
[verification:L23:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L24:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/attempts (0.00s)
[verification:L25:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L26:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/review-executions (0.00s)
[verification:L27:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L28:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/review-call-intents (0.00s)
[verification:L29:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L30:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/occupancy (0.00s)
[verification:L31:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L32:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/orphan-occupancy (0.00s)
[verification:L33:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L34:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/stale-replacement (0.00s)
[verification:L35:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L36:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/partial-supersession (0.00s)
[verification:L37:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L38:139s]     --- FAIL: TestReviewQueueSupersessionRefusesActiveUnknownOrStaleWork/different-lane (0.00s)
[verification:L39:139s]         review_queue_supersession_test.go:93: review.source_view_invalid
[verification:L40:139s] --- FAIL: TestReviewQueueSupersessionMarkerFencesClaimAndHistoryLoss (0.00s)
[verification:L41:139s]     review_queue_supersession_test.go:158: review.source_view_invalid
[verification:L42:139s] FAIL
[verification:L43:139s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/organization	6.934s
[verification:L44:139s] FAIL
uuid=01M33R0SQD0KH4R68YP5J97FH8: exit code 1

{"level":"fatal","error":"uuid=01M33R0SQD0KH4R68YP5J97FH8: exit code 1","time":"2026-09-22T06:06:55+01:00","message":"error running cli"}

````
