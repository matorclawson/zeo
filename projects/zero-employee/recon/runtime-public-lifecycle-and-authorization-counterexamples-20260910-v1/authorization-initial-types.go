// Package authorization implements the trusted operator-to-effect
// authorization contract commissioned by runtime-bridge-supervisor SOW-35
// (design accepted across SOW-29 through SOW-33; Boundary 1 and Boundary 2
// commissioned for source in the message recorded at SOW-35 section 1).
//
// Package placement (concrete, per Master's instruction not to delay on
// nomenclature): this is a new leaf package importing internal/operator and
// internal/organization directly, reusing their real exported types and
// functions rather than abstracting behind new interfaces for the two cases
// where a direct call is possible (operator.Store.Snapshot,
// organization.Store.ValidateEffect). It does not live inside either of
// those packages because it composes both plus a third, wholly new state
// machine (AttemptClaim / OwnershipRecord) that belongs to neither.
//
// Four layers, one immutable grant type, one atomic controller:
//
//	Operator Authorization -> Runtime Permission -> Master Sequencing -> Seat Execution
//
// EffectAuthorization is minted once and never mutated; revocation is a
// separate, append-only RevocationRecord keyed by AuthorizationID (SOW-33's
// own fix: revocation fields living inside the same struct whose bytes form
// AuthorizationID would change the very identity an AttemptClaim is fenced
// to). AttemptClaim and the OwnershipRecord chain implement the bounded
// controller protocol required by Boundary 2, modeled directly on
// organization.Store.Cutover's own already-proven mechanism
// (internal/organization/organization.go:204-263): a real flock-based mutex
// held for the whole read-check-write sequence, a fencing check against the
// prior head, an exclusive append, and a post-write readback that PROVES
// exclusivity rather than trusting the write's own success.
package authorization

import (
	"errors"
	"time"
)

// SchemaVersion is bumped whenever a persisted record's shape changes.
const SchemaVersion = 1

// Sentinel errors. Named distinctly per failure class so a caller (and a
// test) can distinguish "no authority was ever available" from "a fence was
// lost to a legitimate race" from "the storage primitive itself refused" --
// collapsing these into one generic error was named this session as a
// disqualifying trait in an unrelated read (guard.go's fail-open exit 1).
var (
	// ErrUnavailableAuthority is returned whenever a citation cannot be
	// resolved through a validated trust path. Per Boundary 1: "absent proof
	// is unavailable authority, never guessed consent." This is the ONLY
	// outcome for an unresolvable OperatorEventRef or StandingMandateRef --
	// there is no fallback, no default-allow, no "trust the string."
	ErrUnavailableAuthority = errors.New("authorization.unavailable_authority")

	// ErrExpired is distinct from ErrUnavailableAuthority: the grant WAS
	// real and resolvable, but its own ExpiresAt has passed. Checked at BOTH
	// claim and execution-authorization (Master's semantic correction:
	// SOW-33's "new claims only" wording must not narrow this).
	ErrExpired = errors.New("authorization.expired")

	// ErrRevoked is distinct from ErrExpired: an explicit RevocationRecord
	// exists for this AuthorizationID. Revocation prevents FUTURE
	// unauthorized effects; it does not, and this package never lets it,
	// rewrite past effect history (Master's second semantic correction) --
	// there is deliberately no API in this package that deletes or
	// invalidates an already-recorded OwnershipRecord or Outcome.
	ErrRevoked = errors.New("authorization.revoked")

	// ErrFenceLost is the Boundary 2 race-loser outcome: a caller's
	// AttemptID/ExecutorGeneration/CurrentState triple did not match the
	// live head at the moment of the atomic compare. Never silently
	// retried -- the caller must reconcile.
	ErrFenceLost = errors.New("authorization.fence_lost")

	// ErrOwnershipNotClaimed guards TransferOwnership: transfer is
	// permitted ONLY while the attempt is still CLAIMED, under the same
	// atomic serialization. Once EXECUTION_STARTED, ownership is fixed.
	ErrOwnershipNotClaimed = errors.New("authorization.ownership_not_claimed")

	// ErrAlreadyStarted signals a duplicate StartExecution call from the
	// SAME generation that already holds EXECUTION_STARTED -- idempotent
	// detection, not a race (the caller may safely treat this as a no-op
	// resume rather than a new attempt).
	ErrAlreadyStarted = errors.New("authorization.already_started")

	// ErrReconciliationRequired is returned by any read that finds the
	// attempt parked in UNKNOWN_RECONCILIATION -- the crash-after-START,
	// before-the-call case. Master: "once start intent exists, never
	// auto-transfer the right to perform that effect on timeout or presumed
	// death. It may have happened." There is no automatic resolution path
	// out of this state in this package; only an explicit, evidenced
	// ReconcileKnownOutcome call (see controller.go) can close it.
	ErrReconciliationRequired = errors.New("authorization.reconciliation_required")
)

// TrustRoot names which of the two Boundary-1 trust paths an
// EffectAuthorization's issuance is grounded in. Exactly one of
// OperatorEventRef / StandingMandateRef is populated, matching the chosen
// root -- never both, never neither.
type TrustRoot string

const (
	// TrustRootOperatorEvent grounds issuance in a live, currently-valid
	// operator.Device authentication (see resolve.go: ResolveOperatorEvent).
	TrustRootOperatorEvent TrustRoot = "OPERATOR_DEVICE_EVENT"

	// TrustRootStandingMandate grounds issuance in a pre-existing
	// StandingMandate whose own AuthorizingReceiptRef must independently
	// resolve to a real, currently-valid receipt (see resolve.go:
	// ResolveStandingMandate). This is the path Boundary 1's closing
	// sentence is about: "a source author must not gain issuance by writing
	// a ruling."
	TrustRootStandingMandate TrustRoot = "STANDING_MANDATE"
)

// EffectClass is a coarse category used both for scoping StandingMandates
// and for routing to the correct effect adapter downstream. Kept narrow and
// closed (not a free string) so a new class is a visible, reviewed change.
type EffectClass string

const (
	EffectClassPersistence EffectClass = "PERSISTENCE"
	EffectClassLaunch      EffectClass = "LAUNCH"
	EffectClassInstall     EffectClass = "INSTALL"
	EffectClassPublication EffectClass = "PUBLICATION"
	EffectClassSpend       EffectClass = "SPEND"
)

// EffectAuthorization is the immutable, versioned grant. Its own bytes
// (canonical JSON encoding, see store.go) are never mutated after minting;
// a revision is a NEW EffectAuthorization whose SupersedesAuthorizationID
// points back at this one -- the document_change.go ReviseDocumentChange
// precedent (mint new identity from new content, link back, never mutate in
// place), not a versioned-in-place record.
//
// Deliberately absent: Revoked / RevokedAt / RevokedBy. SOW-33's own fix:
// those fields lived on this struct until it was noticed that mutating them
// to revoke would change the very AuthorizationID an AttemptClaim is fenced
// to. Revocation lives in the separate, append-only RevocationRecord below.
type EffectAuthorization struct {
	SchemaVersion   int    `json:"schema_version"`
	AuthorizationID string `json:"authorization_id"`

	// SupersedesAuthorizationID is non-empty only when this grant revises a
	// prior one. The prior grant's own bytes are untouched; this is a new,
	// independently-identified object.
	SupersedesAuthorizationID string `json:"supersedes_authorization_id,omitempty"`

	TrustRoot TrustRoot `json:"trust_root"`

	// Exactly one of these two is populated, matching TrustRoot.
	OperatorEventRef   string `json:"operator_event_ref,omitempty"`
	StandingMandateRef string `json:"standing_mandate_ref,omitempty"`

	// IssuerSeat is the seat that minted this grant. Under
	// TrustRootStandingMandate this may be "master" -- but ONLY when
	// exercising an already-resolved standing mandate, never a fresh
	// operator-direct grant (SOW-33's "bounded delegated issuance"
	// resolution of the Sec.3/Sec.7 self-contradiction). ResolveAuthority
	// (resolve.go) is what actually enforces this distinction; IssuerSeat
	// alone is descriptive, not authoritative.
	IssuerSeat string `json:"issuer_seat"`

	OrganizationID string `json:"organization_id"`
	ProjectID      string `json:"project_id"`

	// MandateRefs is schema-legal multi-source today (SOW-34's own
	// withdrawal of the "multi-source absent" assumption): zero or more
	// supporting citations, validated only for presence by this package,
	// never a single hardcoded five-ref shape.
	MandateRefs []string `json:"mandate_refs,omitempty"`

	ExpiresAt time.Time `json:"expires_at"`

	EffectClass EffectClass `json:"effect_class"`
	Operation   string      `json:"operation"`
	Resource    string      `json:"resource"`
	Destination string      `json:"destination"`

	// ArtifactDigest/ArtifactVersion, when set, are re-verified at use by
	// the caller against the actual artifact -- this package only carries
	// the pin, it does not itself have the artifact to check (mirrors
	// seatprofile.checkReference/ValidateExecutable's digest-pin-and-
	// reverify shape, but the reverify call belongs to the effect adapter,
	// not to this package).
	ArtifactDigest  string `json:"artifact_digest,omitempty"`
	ArtifactVersion string `json:"artifact_version,omitempty"`

	// ApprovedActorSeat is the ONLY seat permitted to claim an attempt
	// against this grant. AssignmentRestriction, if set, further narrows
	// (e.g. to one named runtime/capsule); both are enforced by the caller
	// wiring AttemptClaim.Claim, not silently ignored.
	ApprovedActorSeat     string `json:"approved_actor_seat"`
	AssignmentRestriction string `json:"assignment_restriction,omitempty"`

	MintedAt time.Time `json:"minted_at"`
}

// Validate checks the struct-level invariants that must hold for ANY
// EffectAuthorization regardless of trust root or effect class. It does NOT
// perform Boundary-1 resolution (that requires live state -- see
// resolve.go) -- this is the cheap, always-available shape check.
func (a EffectAuthorization) Validate() error {
	switch {
	case a.AuthorizationID == "":
		return errors.New("authorization.missing_authorization_id")
	case a.TrustRoot != TrustRootOperatorEvent && a.TrustRoot != TrustRootStandingMandate:
		return errors.New("authorization.unknown_trust_root")
	case a.TrustRoot == TrustRootOperatorEvent && a.OperatorEventRef == "":
		return errors.New("authorization.missing_operator_event_ref")
	case a.TrustRoot == TrustRootOperatorEvent && a.StandingMandateRef != "":
		return errors.New("authorization.dual_trust_root")
	case a.TrustRoot == TrustRootStandingMandate && a.StandingMandateRef == "":
		return errors.New("authorization.missing_standing_mandate_ref")
	case a.TrustRoot == TrustRootStandingMandate && a.OperatorEventRef != "":
		return errors.New("authorization.dual_trust_root")
	case a.IssuerSeat == "":
		return errors.New("authorization.missing_issuer_seat")
	case a.OrganizationID == "" || a.ProjectID == "":
		return errors.New("authorization.missing_scope")
	case a.ExpiresAt.IsZero():
		return errors.New("authorization.missing_expiry")
	case a.EffectClass == "":
		return errors.New("authorization.missing_effect_class")
	case a.Operation == "" || a.Resource == "":
		return errors.New("authorization.missing_operation_or_resource")
	case a.ApprovedActorSeat == "":
		return errors.New("authorization.missing_approved_actor_seat")
	case a.MintedAt.IsZero():
		return errors.New("authorization.missing_minted_at")
	default:
		return nil
	}
}

// RevocationRecord is the separate, append-only object SOW-33 introduced in
// place of in-struct revocation fields. Keyed by the stable AuthorizationID
// it revokes; a second RevocationRecord for the same AuthorizationID is
// refused by the store (first-recorded-wins, never overwritten), matching
// the append-only doctrine this whole org runs on (CLAUDE.md SS5).
//
// A RevocationRecord governs FUTURE resolution only. It is never consulted
// to alter an OwnershipRecord or Outcome already appended before it existed
// -- Master's second semantic correction, enforced structurally by this
// package having no mutate-or-delete path for either.
type RevocationRecord struct {
	SchemaVersion   int       `json:"schema_version"`
	AuthorizationID string    `json:"authorization_id"`
	RevokedAt       time.Time `json:"revoked_at"`
	RevokedBy       string    `json:"revoked_by"`
	Reason          string    `json:"reason"`
}

// AttemptState is the closed set of states an AttemptClaim's ownership
// chain can occupy. PREPARING exists only transiently in a caller's own
// resolution flow (before any OwnershipRecord is appended) -- the first
// persisted record is always CLAIMED.
type AttemptState string

const (
	StateClaimed               AttemptState = "CLAIMED"
	StateExecutionStarted      AttemptState = "EXECUTION_STARTED"
	StateResultKnown           AttemptState = "RESULT_KNOWN"
	StateUnknownReconciliation AttemptState = "UNKNOWN_RECONCILIATION"
)

// Outcome is recorded only once RESULT_KNOWN is reached through independent
// evidence -- never inferred from elapsed time or presumed death.
type Outcome string

const (
	OutcomeSuccess   Outcome = "SUCCESS"
	OutcomeFailure   Outcome = "FAILURE"
	OutcomeAmbiguous Outcome = "AMBIGUOUS"
)

// AttemptClaim is the caller-facing handle returned by Claim. It is a
// convenience projection of the current OwnershipRecord head for the
// AttemptID -- the durable, fenced truth lives in the OwnershipRecord
// chain (store.go), never in this struct alone.
type AttemptClaim struct {
	AttemptID          string       `json:"attempt_id"`
	AuthorizationID    string       `json:"authorization_id"`
	ExecutorGeneration uint64       `json:"executor_generation"`
	State              AttemptState `json:"state"`
	ClaimedAt          time.Time    `json:"claimed_at"`
}

// OwnershipRecord is one append-only link in the durable ownership/state
// chain for a single AttemptID -- modeled directly on
// organization.BindingEvent's own Supersedes+LeaseEpoch fencing shape
// (organization.go:32-48) and appended under the exact same
// lock+fence+writeExclusive+readback discipline as organization.Cutover
// (organization.go:204-263). RecordID is content-addressed (see store.go)
// so two independently-computed records can never collide by accident.
type OwnershipRecord struct {
	SchemaVersion      int          `json:"schema_version"`
	RecordID           string       `json:"record_id"`
	AttemptID          string       `json:"attempt_id"`
	AuthorizationID    string       `json:"authorization_id"`
	ExecutorGeneration uint64       `json:"executor_generation"`
	State              AttemptState `json:"state"`

	// SupersedesRecordID is empty only for the first (CLAIMED) record of an
	// AttemptID's chain. Every later record names its immediate
	// predecessor -- the fence organization.Cutover checks via
	// SupersedesEventID, reused here unchanged in shape.
	SupersedesRecordID string `json:"supersedes_record_id,omitempty"`

	// ExecutionEvidenceRef, when set, is the durable pre-attempt log entry
	// (RULING-440 Amendment 2's note()-style fsync'd record) proving intent
	// was persisted before the risky call -- never the call's own claimed
	// success.
	ExecutionEvidenceRef string `json:"execution_evidence_ref,omitempty"`

	Outcome    Outcome   `json:"outcome,omitempty"`
	RecordedAt time.Time `json:"recorded_at"`
}

// TransitionReceipt proves a single atomic transition the same way
// organization.CutoverReceipt proves a single binding replacement: it names
// the exact predecessor and successor record ids and asserts, from a
// post-write readback (never from the write's own reported success), that
// exactly one record reflects the successor as head.
type TransitionReceipt struct {
	SchemaVersion        int          `json:"schema_version"`
	AttemptID            string       `json:"attempt_id"`
	PredecessorRecordID  string       `json:"predecessor_record_id,omitempty"`
	SuccessorRecordID    string       `json:"successor_record_id"`
	SuccessorState       AttemptState `json:"successor_state"`
	ExclusivityConfirmed bool         `json:"exclusivity_confirmed"`
}
