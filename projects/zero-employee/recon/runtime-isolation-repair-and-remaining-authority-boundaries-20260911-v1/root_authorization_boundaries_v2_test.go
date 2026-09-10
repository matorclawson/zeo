// PROVES: claim ownership and delegation stay bounded after reassignment.
// PAID-FAILURE: START fencing alone does not fence TRANSFER or preserve assignment.
// proven-at: reviewed source 5c83e9f8215e3d629a2d8d77d76036e59969a409; isolated proof pending.
package authorization

import (
	"testing"
	"time"
)

func rootClaimV2(t *testing.T, restricted bool) (Store, mandateFixture, AuthorityDeps, time.Time) {
	t.Helper()
	now := time.Date(2026, 9, 11, 0, 0, 0, 0, time.UTC)
	s := Store{Root: t.TempDir()}
	fx := newMandateGrant(now, "root-boundary", func(a *EffectAuthorization) {
		if restricted {
			a.AssignmentRestriction = "runtime-a"
		}
	})
	if err := s.Mint(fx.grant); err != nil {
		t.Fatal(err)
	}
	deps := fx.deps(s)
	if _, err := s.Claim(fx.grant, deps, "root-attempt", "master", "runtime-a", now); err != nil {
		t.Fatalf("valid initial claim: %v", err)
	}
	return s, fx, deps, now
}

func TestRootV2StaleTransferCannotActAfterABA(t *testing.T) {
	s, _, _, now := rootClaimV2(t, false)
	if _, err := s.TransferOwnership("root-attempt", "runtime-a", "runtime-b", now); err != nil {
		t.Fatal(err)
	}
	third, err := s.TransferOwnership("root-attempt", "runtime-b", "runtime-a", now)
	if err != nil || third.SuccessorGeneration != 3 {
		t.Fatalf("valid third epoch: %+v %v", third, err)
	}
	// Original runtime-a actor's queued transfer contains only these same fields.
	// The API must require an epoch handle before allowing it to transfer epoch 3.
	if _, err := s.TransferOwnership("root-attempt", "runtime-a", "runtime-c", now); err == nil {
		t.Fatal("stale generation-one transfer can steal generation-three assignment: transfer accepts no expected epoch")
	}
}

func TestRootV2AssignmentRestrictionSurvivesTransferAndStart(t *testing.T) {
	s, fx, deps, now := rootClaimV2(t, true)
	next, err := s.TransferOwnership("root-attempt", "runtime-a", "runtime-b", now)
	if err != nil {
		return
	}
	if _, err := s.StartExecution("root-attempt", next.SuccessorGeneration, "runtime-b", deps, baseIntent(fx.grant), "root-effect", now); err == nil {
		t.Fatal("runtime-b started a grant restricted to runtime-a after transfer")
	}
}

func TestRootV2DelegationCannotWidenOperationOrAssignment(t *testing.T) {
	for _, dimension := range []string{"operation", "assignment"} {
		t.Run(dimension, func(t *testing.T) {
			now := time.Date(2026, 9, 11, 0, 0, 0, 0, time.UTC)
			s := Store{Root: t.TempDir()}
			parent := newMandateGrant(now, "parent", func(a *EffectAuthorization) { a.AssignmentRestriction = "runtime-a" })
			if err := s.Mint(parent.grant); err != nil {
				t.Fatal(err)
			}
			child := newMandateGrant(now, "child", func(a *EffectAuthorization) {
				a.DelegatedFromAuthorizationID = parent.grant.AuthorizationID
				a.Operation = parent.grant.Operation
				a.AssignmentRestriction = parent.grant.AssignmentRestriction
			})
			deps := AuthorityDeps{Mandates: fakeMandateLoader{mandates: mergeMandates(parent, child)}, Receipts: fakeReceiptResolver{scopes: mergeReceipts(parent, child)}, Revocations: s, Grants: s}
			if err := ResolveAuthority(parent.grant, deps, now); err != nil {
				t.Fatalf("valid parent: %v", err)
			}
			if err := ResolveAuthority(child.grant, deps, now); err != nil {
				t.Fatalf("valid bounded child: %v", err)
			}
			if dimension == "operation" {
				child.grant.Operation = "different-operation"
				m := deps.Mandates.(fakeMandateLoader)
				v := m.mandates[child.grant.StandingMandateRef]
				v.Scope[0].Operation = child.grant.Operation
				m.mandates[child.grant.StandingMandateRef] = v
				r := deps.Receipts.(fakeReceiptResolver)
				scope := r.scopes[v.AuthorizingReceiptRef]
				scope.Operation = child.grant.Operation
				r.scopes[v.AuthorizingReceiptRef] = scope
			} else {
				child.grant.AssignmentRestriction = ""
			}
			child.grant.AuthorizationID, _ = AuthorizationIdentityDigest(child.grant)
			if err := ResolveAuthority(child.grant, deps, now); err == nil {
				t.Fatalf("child widened parent %s", dimension)
			}
		})
	}
}
