package authorization

import (
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
)

// ResolveOperatorEvent independently re-verifies that the device an
// OperatorEventRef cites is, right now, genuinely authenticated -- it never
// trusts the citation string alone. This is Boundary 1's closing sentence
// applied to the operator-device trust root: "a current device plus a
// fabricated historical operation string is NOT operator approval of that
// effect." A citation is only a pointer; this function is what resolves it.
//
// The check mirrors, but deliberately does not call, operator.Store.Handle's
// own refusal condition (internal/operator/store.go:348):
//
//	d, ok := st.Devices[deviceID]
//	if !ok || d.Revoked || !now.Before(d.ExpiresAt) || st.Settings == nil || d.OperatorID != st.Settings.OperatorID {
//		return ErrDenied
//	}
//
// Handle is built to drive a live RPC backend against a specific Request; it
// is not a read-only authorization check and this package must not go
// through it just to borrow its condition. operator.Store.Snapshot is the
// read-only surface that exposes the same Devices/Settings state, so the
// identical condition is re-applied here directly against a live snapshot.
func ResolveOperatorEvent(store operator.Store, deviceID string, now time.Time) (operator.Device, error) {
	snap, err := store.Snapshot()
	if err != nil {
		return operator.Device{}, err
	}
	d, ok := snap.Devices[deviceID]
	if !ok {
		return operator.Device{}, ErrUnavailableAuthority
	}
	if d.Revoked {
		return operator.Device{}, ErrRevoked
	}
	if !now.Before(d.ExpiresAt) {
		return operator.Device{}, ErrExpired
	}
	if snap.Settings == nil || d.OperatorID != snap.Settings.OperatorID {
		return operator.Device{}, ErrUnavailableAuthority
	}
	return d, nil
}

// ResolveOrganizationBinding resolves an authority receipt through
// organization.Store.ValidateEffect directly -- that function's own doc
// comment already states the property Boundary 1 requires ("intentionally
// read-only: a failed identity check cannot create authority"), so this is
// a direct call, not a reimplementation.
func ResolveOrganizationBinding(store organization.Store, p organization.Project, seat, capsuleID string, observedSubject int64) (organization.Receipt, error) {
	receipt, err := store.ValidateEffect(p, seat, capsuleID, observedSubject, "")
	if err != nil {
		return organization.Receipt{}, err
	}
	if receipt.Decision != "AUTHORIZED" {
		return receipt, ErrUnavailableAuthority
	}
	return receipt, nil
}

// StandingMandate is a narrowly-scoped, pre-granted authorization for a
// repeated class of effect, citable by EffectAuthorization.StandingMandateRef.
// This type is wholly new to this contract (no existing package defines a
// mandate concept) -- introduced here, not borrowed, and scoped as tightly
// as Boundary 1 requires.
//
// Per Boundary 1's closing sentence: resolving that a mandate DOCUMENT
// exists and is reachable proves its bytes exist, never that an authorized
// issuer granted its scope. A mandate is only ever treated as live
// authority when its own AuthorizingReceiptRef independently resolves to a
// real, currently-valid receipt produced by an actual authenticated flow --
// the ability to author a mandate document is never, by itself, the ability
// to authorize an effect. This is the exact error Master named as its own:
// "I treated a verified comment author as consent for a persistence
// change."
type StandingMandate struct {
	SchemaVersion int    `json:"schema_version"`
	MandateID     string `json:"mandate_id"`

	// Scope lists the exact (EffectClass, Operation, Resource) triples this
	// mandate covers. No wildcard beyond what is explicitly listed --
	// matched by scopeCovers below, string-exact only.
	Scope []MandateScopeEntry `json:"scope"`

	// AuthorizingReceiptRef must name a real, independently resolvable
	// receipt -- an organization.Receipt.ReceiptID or an operator
	// Operation's identity -- produced by the actual authenticated flow
	// that granted this mandate. Required; a mandate with this field empty
	// is refused outright by ResolveStandingMandate, never treated as
	// "implicitly trusted because it was written down."
	AuthorizingReceiptRef string `json:"authorizing_receipt_ref"`

	// SupersededByMandateID marks this mandate retired without deleting it
	// (append-don't-revert, CLAUDE.md SS5). A superseded mandate is refused
	// by ResolveStandingMandate exactly like a revoked one.
	SupersededByMandateID string `json:"superseded_by_mandate_id,omitempty"`
}

// MandateScopeEntry is one exact-match scope line in a StandingMandate.
type MandateScopeEntry struct {
	EffectClass EffectClass `json:"effect_class"`
	Operation   string      `json:"operation"`
	Resource    string      `json:"resource"`
}

// ReceiptResolver is the boundary this package depends on to confirm an
// AuthorizingReceiptRef is real and currently AUTHORIZED. It is an
// interface, not a direct call, because a mandate's citation format is not
// yet finalized (open_questions#q26 in the design chain remains open) and
// because the underlying receipt may live in organization.Receipt,
// operator's Operation ledger, or a future authority-receipt store -- this
// package names the REQUIREMENT (must independently resolve; absent proof
// is unavailable authority) without hardcoding which concrete store answers
// it. Wiring a concrete resolver (e.g. one backed directly by
// organization.Store.ValidateEffect's own receipt trail) is the caller's
// job, done once the citation format is settled.
type ReceiptResolver interface {
	// ResolveAuthorized returns true only if ref names a receipt that is
	// itself real, independently verifiable, and currently AUTHORIZED as of
	// now. It returns (false, nil) for "resolved but not authorized" and
	// returns a non-nil error only for a genuine resolution failure (I/O,
	// corruption) -- the two must not be conflated, or a caller could
	// mistake "could not check" for "checked and refused."
	ResolveAuthorized(ref string, now time.Time) (bool, error)
}

// ResolveStandingMandate requires an explicitly established trust path.
// Absent proof is unavailable authority, never guessed consent (Boundary 1,
// verbatim). A mandate with no AuthorizingReceiptRef, or one whose cited
// receipt cannot itself be resolved and confirmed authorized, is refused
// outright -- an imported historical mandate with no recorded authenticating
// event is UNAVAILABLE, not assumed valid because its own document reads
// convincingly.
func ResolveStandingMandate(m StandingMandate, receipts ReceiptResolver, effectClass EffectClass, operation, resource string, now time.Time) error {
	if m.SupersededByMandateID != "" {
		return ErrUnavailableAuthority
	}
	if m.AuthorizingReceiptRef == "" {
		return ErrUnavailableAuthority
	}
	if receipts == nil {
		return ErrUnavailableAuthority
	}
	ok, err := receipts.ResolveAuthorized(m.AuthorizingReceiptRef, now)
	if err != nil {
		return err
	}
	if !ok {
		return ErrUnavailableAuthority
	}
	if !scopeCovers(m.Scope, effectClass, operation, resource) {
		return ErrUnavailableAuthority
	}
	return nil
}

func scopeCovers(scope []MandateScopeEntry, effectClass EffectClass, operation, resource string) bool {
	for _, entry := range scope {
		if entry.EffectClass == effectClass && entry.Operation == operation && entry.Resource == resource {
			return true
		}
	}
	return false
}

// RevocationLister is the small read surface Boundary-1 resolution and the
// Boundary-2 controller both depend on to check for a RevocationRecord.
// Backed by Store.LoadRevocation in the normal wiring; named as an
// interface here so resolve.go and controller.go do not need to import
// store.go's concrete type to state the requirement.
type RevocationLister interface {
	LoadRevocation(authorizationID string) (RevocationRecord, bool, error)
}

// CheckLive re-verifies, at the moment of use, that an EffectAuthorization
// is both unexpired and unrevoked. Called at BOTH claim time and
// execution-authorization time (Master's semantic correction: SOW-33's "new
// claims only" wording must not narrow the expiry check to claim alone) --
// callers must invoke this at every boundary that grants a new right to
// act, not only the first.
func CheckLive(auth EffectAuthorization, revocations RevocationLister, now time.Time) error {
	if !now.Before(auth.ExpiresAt) {
		return ErrExpired
	}
	rec, revoked, err := revocations.LoadRevocation(auth.AuthorizationID)
	if err != nil {
		return err
	}
	if revoked && !rec.RevokedAt.After(now) {
		return ErrRevoked
	}
	return nil
}

// ResolveAuthority is the single entry point that dispatches on TrustRoot
// and enforces CheckLive, so a caller cannot accidentally skip either the
// trust-path resolution or the expiry/revocation check by calling a
// lower-level function directly. It intentionally does NOT accept a
// "skip resolution" mode; internal admission never overrides an independent
// provider or OS refusal, and there is no override parameter here either.
func ResolveAuthority(auth EffectAuthorization, deps AuthorityDeps, now time.Time) error {
	if err := auth.Validate(); err != nil {
		return err
	}
	if err := CheckLive(auth, deps.Revocations, now); err != nil {
		return err
	}
	switch auth.TrustRoot {
	case TrustRootOperatorEvent:
		if deps.Operator == nil {
			return ErrUnavailableAuthority
		}
		_, err := ResolveOperatorEvent(*deps.Operator, auth.OperatorEventRef, now)
		return err
	case TrustRootStandingMandate:
		if deps.Mandates == nil {
			return ErrUnavailableAuthority
		}
		mandate, ok, err := deps.Mandates.LoadMandate(auth.StandingMandateRef)
		if err != nil {
			return err
		}
		if !ok {
			return ErrUnavailableAuthority
		}
		return ResolveStandingMandate(mandate, deps.Receipts, auth.EffectClass, auth.Operation, auth.Resource, now)
	default:
		return ErrUnavailableAuthority
	}
}

// MandateLoader is the read surface for resolving a StandingMandateRef to
// its StandingMandate document. Separate from ReceiptResolver: loading the
// mandate DOCUMENT (an existence question) is distinct from resolving its
// AuthorizingReceiptRef (the authority question) -- conflating the two is
// exactly Boundary 1's named failure.
type MandateLoader interface {
	LoadMandate(mandateID string) (StandingMandate, bool, error)
}

// AuthorityDeps bundles the read-only dependencies ResolveAuthority needs.
// Operator is a *operator.Store because operator.Store's zero value is not
// meaningful as "absent"; a nil pointer makes "this trust root is not wired
// in this deployment" explicit rather than silently attempting a call
// against an unconfigured store.
type AuthorityDeps struct {
	Operator    *operator.Store
	Mandates    MandateLoader
	Receipts    ReceiptResolver
	Revocations RevocationLister
}
