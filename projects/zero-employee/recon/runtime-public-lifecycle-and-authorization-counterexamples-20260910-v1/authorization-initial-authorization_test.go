package authorization

import (
	"sync"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/operator"
)

// This file is AUTHORED ONLY. Per the standing constraint on this stream,
// `go test` is never run by this seat -- root's isolated CI executes these
// (RULING-435). Every test below is written to compile and to fail loudly
// with t.Fatalf/t.Errorf on any deviation; none silently passes on a
// mismatch. Table below maps each function to the nine cases Master
// commissioned (the original five plus the four added this round):
//
//	TestClaim_RevokedParentRefused                  -- revoked parent
//	TestClaim_ConcurrentClaimRecovery                -- concurrent claim recovery
//	TestResolveOperatorEvent_WrongThenValidRequest   -- wrong-request-then-valid-request
//	TestRecordResult_AmbiguousThenSupersedingGrant   -- ambiguous-effect-then-superseding-grant
//	TestClaim_RoutineReseatUnderStandingMandate      -- routine reseat under valid standing delegation
//	TestStartExecution_SimultaneousOldOwnerVsSuccessor -- simultaneous old-owner START vs successor takeover
//	TestReconciliation_CrashAfterStartBeforeCall     -- crash after START before the call
//	TestStartExecution_ParentGrantRevokedBetweenClaimAndStart -- parent grant revoked between claim and start
//	TestResolveStandingMandate_ForgedButReachableCitation -- forged-but-reachable ruling citation

// --- test doubles -----------------------------------------------------

// fakeReceiptResolver implements ReceiptResolver (resolve.go) with an
// explicit map -- a ref present and true resolves AUTHORIZED, present and
// false resolves "resolved but refused," and absent simulates a ref that
// cannot be found at all (both must return ok=false, never an error, per
// ReceiptResolver's own doc comment distinguishing "could not check" from
// "checked and refused" -- but a genuinely absent ref legitimately reads as
// "checked, does not exist, therefore not authorized").
type fakeReceiptResolver struct {
	authorized map[string]bool
}

func (f fakeReceiptResolver) ResolveAuthorized(ref string, _ time.Time) (bool, error) {
	return f.authorized[ref], nil
}

// fakeMandateLoader implements MandateLoader (resolve.go).
type fakeMandateLoader struct {
	mandates map[string]StandingMandate
}

func (f fakeMandateLoader) LoadMandate(id string) (StandingMandate, bool, error) {
	m, ok := f.mandates[id]
	return m, ok, nil
}

// newOperatorStore builds a real operator.Store rooted in a fresh temp dir
// and enrolls one currently-valid Device through the package's own real
// Configure/Enroll APIs -- not hand-crafted JSON -- so ResolveOperatorEvent
// is exercised against the actual persisted shape operator.Store produces.
func newOperatorStore(t *testing.T, now time.Time) (operator.Store, operator.Device) {
	t.Helper()
	store := operator.Store{Root: t.TempDir()}
	settings := operator.Settings{
		OperatorID:         "op-1",
		ShiftID:            "shift-1",
		Revision:           1,
		Timezone:           "UTC",
		AvailabilitySource: "DECLARED",
		ValidUntil:         now.Add(30 * 24 * time.Hour),
		Projects:           []operator.Scope{{Organization: "org-1", Project: "proj-1"}},
		Policy:             operator.Policy{MaxPrepared: 10},
	}
	if err := store.Configure(settings, now); err != nil {
		t.Fatalf("operator.Configure: %v", err)
	}
	device := operator.Device{
		ID:         "device-1",
		OperatorID: "op-1",
		Revision:   1,
		ExpiresAt:  now.Add(24 * time.Hour),
		Scopes:     []operator.Scope{{Organization: "org-1", Project: "proj-1"}},
	}
	if err := store.Enroll(device, now); err != nil {
		t.Fatalf("operator.Enroll: %v", err)
	}
	return store, device
}

func baseGrant(now time.Time) EffectAuthorization {
	return EffectAuthorization{
		SchemaVersion:     SchemaVersion,
		AuthorizationID:   "auth-1",
		TrustRoot:         TrustRootOperatorEvent,
		OperatorEventRef:  "device-1",
		IssuerSeat:        "master",
		OrganizationID:    "org-1",
		ProjectID:         "proj-1",
		ExpiresAt:         now.Add(time.Hour),
		EffectClass:       EffectClassLaunch,
		Operation:         "restart",
		Resource:          "bridge-watch",
		ApprovedActorSeat: "master",
		MintedAt:          now,
	}
}

func depsFor(store operator.Store, s Store) AuthorityDeps {
	return AuthorityDeps{Operator: &store, Revocations: s}
}

// --- case 1: revoked parent --------------------------------------------

func TestClaim_RevokedParentRefused(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	s := Store{Root: t.TempDir()}
	grant := baseGrant(now)
	if err := s.Mint(grant); err != nil {
		t.Fatalf("Mint: %v", err)
	}
	if err := s.Revoke(RevocationRecord{AuthorizationID: grant.AuthorizationID, RevokedAt: now, RevokedBy: "master", Reason: "test"}); err != nil {
		t.Fatalf("Revoke: %v", err)
	}
	_, err := s.Claim(grant, depsFor(opStore, s), "attempt-1", 1, now.Add(time.Minute))
	if err != ErrRevoked {
		t.Fatalf("Claim on revoked parent: got %v, want ErrRevoked", err)
	}
}

// --- case 2: concurrent claim recovery ---------------------------------

func TestClaim_ConcurrentClaimRecovery(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	s := Store{Root: t.TempDir()}
	grant := baseGrant(now)
	if err := s.Mint(grant); err != nil {
		t.Fatalf("Mint: %v", err)
	}
	deps := depsFor(opStore, s)
	const n = 8
	var wg sync.WaitGroup
	results := make([]error, n)
	for i := 0; i < n; i++ {
		wg.Add(1)
		go func(gen uint64) {
			defer wg.Done()
			_, err := s.Claim(grant, deps, "attempt-race", gen, now)
			results[gen] = err
		}(uint64(i))
	}
	wg.Wait()
	wins, losses := 0, 0
	for _, err := range results {
		switch err {
		case nil:
			wins++
		case ErrFenceLost:
			losses++
		default:
			t.Fatalf("unexpected error in concurrent claim: %v", err)
		}
	}
	if wins != 1 {
		t.Fatalf("winner-takes-all violated: got %d winners, want exactly 1 (losses=%d)", wins, losses)
	}
	if losses != n-1 {
		t.Fatalf("got %d losses, want %d", losses, n-1)
	}
	head, ok, err := s.Head("attempt-race")
	if err != nil || !ok {
		t.Fatalf("Head after race: ok=%v err=%v", ok, err)
	}
	if head.State != StateClaimed {
		t.Fatalf("head state after race = %s, want CLAIMED", head.State)
	}
}

// --- case 3: wrong-request-then-valid-request --------------------------

func TestResolveOperatorEvent_WrongThenValidRequest(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	if _, err := ResolveOperatorEvent(opStore, "device-does-not-exist", now); err != ErrUnavailableAuthority {
		t.Fatalf("wrong request: got %v, want ErrUnavailableAuthority", err)
	}
	if _, err := ResolveOperatorEvent(opStore, "device-1", now); err != nil {
		t.Fatalf("valid request after a wrong one: got %v, want nil", err)
	}
}

// --- case 4: ambiguous-effect-then-superseding-grant --------------------

func TestRecordResult_AmbiguousThenSupersedingGrant(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	s := Store{Root: t.TempDir()}
	deps := depsFor(opStore, s)

	first := baseGrant(now)
	if err := s.Mint(first); err != nil {
		t.Fatalf("Mint first: %v", err)
	}
	if _, err := s.Claim(first, deps, "attempt-amb", 1, now); err != nil {
		t.Fatalf("Claim: %v", err)
	}
	if _, err := s.StartExecution("attempt-amb", 1, deps, "evidence-1", now); err != nil {
		t.Fatalf("StartExecution: %v", err)
	}
	if _, err := s.RecordResult("attempt-amb", 1, OutcomeAmbiguous, "evidence-1-result", now); err != nil {
		t.Fatalf("RecordResult ambiguous: %v", err)
	}
	head, _, err := s.Head("attempt-amb")
	if err != nil {
		t.Fatalf("Head: %v", err)
	}
	if head.State != StateResultKnown || head.Outcome != OutcomeAmbiguous {
		t.Fatalf("head after ambiguous result = %+v, want RESULT_KNOWN/AMBIGUOUS", head)
	}

	// The ambiguous outcome does NOT get rewritten. A superseding grant
	// starts an entirely new AttemptID -- never reopens attempt-amb.
	second := first
	second.AuthorizationID = "auth-2"
	second.SupersedesAuthorizationID = first.AuthorizationID
	second.MintedAt = now
	if err := s.Mint(second); err != nil {
		t.Fatalf("Mint second: %v", err)
	}
	if _, err := s.Claim(second, deps, "attempt-amb-retry", 1, now); err != nil {
		t.Fatalf("Claim under superseding grant: %v", err)
	}
	if _, err := s.StartExecution("attempt-amb-retry", 1, deps, "evidence-2", now); err != nil {
		t.Fatalf("StartExecution under superseding grant: %v", err)
	}
	if _, err := s.RecordResult("attempt-amb-retry", 1, OutcomeSuccess, "evidence-2-result", now); err != nil {
		t.Fatalf("RecordResult success under superseding grant: %v", err)
	}

	staleHead, _, err := s.Head("attempt-amb")
	if err != nil {
		t.Fatalf("Head (re-check original): %v", err)
	}
	if staleHead.Outcome != OutcomeAmbiguous {
		t.Fatalf("original ambiguous outcome was rewritten: %+v", staleHead)
	}
}

// --- case 5: routine reseat under valid standing delegation -------------

func TestClaim_RoutineReseatUnderStandingMandate(t *testing.T) {
	now := time.Now().UTC()
	s := Store{Root: t.TempDir()}
	receipts := fakeReceiptResolver{authorized: map[string]bool{"receipt-ref-1": true}}
	mandates := fakeMandateLoader{mandates: map[string]StandingMandate{
		"mandate-1": {
			SchemaVersion:         SchemaVersion,
			MandateID:             "mandate-1",
			Scope:                 []MandateScopeEntry{{EffectClass: EffectClassLaunch, Operation: "reseat", Resource: "bridge-watch"}},
			AuthorizingReceiptRef: "receipt-ref-1",
		},
	}}
	grant := EffectAuthorization{
		SchemaVersion:      SchemaVersion,
		AuthorizationID:    "auth-mandate-1",
		TrustRoot:          TrustRootStandingMandate,
		StandingMandateRef: "mandate-1",
		IssuerSeat:         "master",
		OrganizationID:     "org-1",
		ProjectID:          "proj-1",
		ExpiresAt:          now.Add(time.Hour),
		EffectClass:        EffectClassLaunch,
		Operation:          "reseat",
		Resource:           "bridge-watch",
		ApprovedActorSeat:  "master",
		MintedAt:           now,
	}
	if err := s.Mint(grant); err != nil {
		t.Fatalf("Mint: %v", err)
	}
	deps := AuthorityDeps{Mandates: mandates, Receipts: receipts, Revocations: s}
	if _, err := s.Claim(grant, deps, "attempt-reseat", 1, now); err != nil {
		t.Fatalf("Claim under standing mandate: %v", err)
	}
	if _, err := s.StartExecution("attempt-reseat", 1, deps, "evidence-reseat", now); err != nil {
		t.Fatalf("StartExecution under standing mandate: %v", err)
	}
}

// --- case 6: simultaneous old-owner START vs successor takeover --------

func TestStartExecution_SimultaneousOldOwnerVsSuccessor(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	s := Store{Root: t.TempDir()}
	deps := depsFor(opStore, s)
	grant := baseGrant(now)
	if err := s.Mint(grant); err != nil {
		t.Fatalf("Mint: %v", err)
	}
	if _, err := s.Claim(grant, deps, "attempt-transfer", 1, now); err != nil {
		t.Fatalf("Claim: %v", err)
	}

	// Successor wins ownership first (TransferOwnership while still
	// CLAIMED) -- then the OLD generation's StartExecution must fail.
	if _, err := s.TransferOwnership("attempt-transfer", 1, 2, now); err != nil {
		t.Fatalf("TransferOwnership: %v", err)
	}
	if _, err := s.StartExecution("attempt-transfer", 1, deps, "evidence-old", now); err != ErrFenceLost {
		t.Fatalf("old generation StartExecution after transfer: got %v, want ErrFenceLost", err)
	}
	if _, err := s.StartExecution("attempt-transfer", 2, deps, "evidence-new", now); err != nil {
		t.Fatalf("successor StartExecution: %v", err)
	}

	// Mirror case: old executor wins START first -- a later transfer
	// attempt is refused because the head is no longer CLAIMED.
	if _, err := s.Claim(grant, deps, "attempt-transfer-2", 10, now); err != nil {
		t.Fatalf("Claim (second attempt): %v", err)
	}
	if _, err := s.StartExecution("attempt-transfer-2", 10, deps, "evidence-first", now); err != nil {
		t.Fatalf("StartExecution (old wins first): %v", err)
	}
	if _, err := s.TransferOwnership("attempt-transfer-2", 10, 11, now); err != ErrOwnershipNotClaimed {
		t.Fatalf("TransferOwnership after START: got %v, want ErrOwnershipNotClaimed", err)
	}
}

// --- case 7: crash after START before the call --------------------------

func TestReconciliation_CrashAfterStartBeforeCall(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	s := Store{Root: t.TempDir()}
	deps := depsFor(opStore, s)
	grant := baseGrant(now)
	if err := s.Mint(grant); err != nil {
		t.Fatalf("Mint: %v", err)
	}
	if _, err := s.Claim(grant, deps, "attempt-crash", 1, now); err != nil {
		t.Fatalf("Claim: %v", err)
	}
	if _, err := s.StartExecution("attempt-crash", 1, deps, "evidence-pre-call", now); err != nil {
		t.Fatalf("StartExecution: %v", err)
	}
	// Simulate the crash: nothing decides success or failure; the
	// supervisor parks the attempt instead of guessing.
	if _, err := s.MarkUnknownReconciliation("attempt-crash", now); err != nil {
		t.Fatalf("MarkUnknownReconciliation: %v", err)
	}
	// No automatic exit exists: a further StartExecution or RecordResult
	// must both be refused while parked.
	if _, err := s.StartExecution("attempt-crash", 1, deps, "evidence-retry", now); err != ErrFenceLost {
		t.Fatalf("StartExecution while parked: got %v, want ErrFenceLost", err)
	}
	if _, err := s.RecordResult("attempt-crash", 1, OutcomeSuccess, "evidence-guess", now); err != ErrFenceLost {
		t.Fatalf("RecordResult while parked: got %v, want ErrFenceLost", err)
	}
	// Only an explicit, evidenced reconciliation closes it.
	if _, err := s.ReconcileKnownOutcome("attempt-crash", OutcomeSuccess, "evidence-reconciled", now); err != nil {
		t.Fatalf("ReconcileKnownOutcome: %v", err)
	}
	head, _, err := s.Head("attempt-crash")
	if err != nil {
		t.Fatalf("Head: %v", err)
	}
	if head.State != StateResultKnown || head.Outcome != OutcomeSuccess {
		t.Fatalf("head after reconciliation = %+v, want RESULT_KNOWN/SUCCESS", head)
	}
}

// --- case 8: parent grant revoked between claim and start ---------------

func TestStartExecution_ParentGrantRevokedBetweenClaimAndStart(t *testing.T) {
	now := time.Now().UTC()
	opStore, _ := newOperatorStore(t, now)
	s := Store{Root: t.TempDir()}
	deps := depsFor(opStore, s)
	grant := baseGrant(now)
	if err := s.Mint(grant); err != nil {
		t.Fatalf("Mint: %v", err)
	}
	if _, err := s.Claim(grant, deps, "attempt-revoke-window", 1, now); err != nil {
		t.Fatalf("Claim: %v", err)
	}
	if err := s.Revoke(RevocationRecord{AuthorizationID: grant.AuthorizationID, RevokedAt: now, RevokedBy: "master", Reason: "test-window"}); err != nil {
		t.Fatalf("Revoke: %v", err)
	}
	// The semantic correction: expiry/revocation is re-checked at
	// execution-authorization too, not only at claim.
	if _, err := s.StartExecution("attempt-revoke-window", 1, deps, "evidence-after-revoke", now); err != ErrRevoked {
		t.Fatalf("StartExecution after mid-window revoke: got %v, want ErrRevoked", err)
	}
	// The claim itself, already recorded, is not rewritten by the
	// revocation (Master's second semantic correction).
	head, _, err := s.Head("attempt-revoke-window")
	if err != nil {
		t.Fatalf("Head: %v", err)
	}
	if head.State != StateClaimed {
		t.Fatalf("claim record was rewritten by revocation: %+v", head)
	}
}

// --- case 9: forged-but-reachable ruling citation ------------------------

func TestResolveStandingMandate_ForgedButReachableCitation(t *testing.T) {
	now := time.Now().UTC()
	// The mandate DOCUMENT is reachable -- LoadMandate finds it, its bytes
	// are well-formed -- but it carries no AuthorizingReceiptRef at all,
	// exactly the forged-but-reachable shape Boundary 1 names: an author
	// wrote a document that reads like authority without ever passing
	// through a real authenticated grant. This must be refused, not
	// accepted because the document exists and parses.
	forged := StandingMandate{
		SchemaVersion: SchemaVersion,
		MandateID:     "mandate-forged",
		Scope:         []MandateScopeEntry{{EffectClass: EffectClassInstall, Operation: "install", Resource: "bridge-watch-plist"}},
		// AuthorizingReceiptRef deliberately left empty.
	}
	err := ResolveStandingMandate(forged, fakeReceiptResolver{}, EffectClassInstall, "install", "bridge-watch-plist", now)
	if err != ErrUnavailableAuthority {
		t.Fatalf("forged mandate with no receipt ref: got %v, want ErrUnavailableAuthority", err)
	}

	// A second, sharper variant: the mandate NAMES a receipt ref, and the
	// ref string is reachable/well-formed, but the resolver -- standing in
	// for the actual receipt store -- reports it was never actually
	// authorized. A citation resolving to REAL BYTES that are themselves
	// not an authorization must still be refused.
	citesUnauthorizedReceipt := forged
	citesUnauthorizedReceipt.MandateID = "mandate-forged-2"
	citesUnauthorizedReceipt.AuthorizingReceiptRef = "receipt-exists-but-refused"
	resolver := fakeReceiptResolver{authorized: map[string]bool{"receipt-exists-but-refused": false}}
	err = ResolveStandingMandate(citesUnauthorizedReceipt, resolver, EffectClassInstall, "install", "bridge-watch-plist", now)
	if err != ErrUnavailableAuthority {
		t.Fatalf("mandate citing an unauthorized receipt: got %v, want ErrUnavailableAuthority", err)
	}
}
