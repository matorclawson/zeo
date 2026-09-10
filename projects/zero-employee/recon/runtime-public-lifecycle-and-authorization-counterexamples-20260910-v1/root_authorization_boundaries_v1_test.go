// PROVES: identity alone is not consent, source revocation gates START, and generations cannot recur.
// PAID-FAILURE: superficially successful fixtures can omit the exact trust boundary they name.
// proven-at: PENDING isolated execution at de76a0e878e3e3b0bbf5104d68a97dd632475f20.
package authorization

import (
 "testing"
 "time"
)

func TestRootAuthorizationRequiresAnApprovedEvent(t *testing.T) {
 now := time.Date(2026,9,10,22,0,0,0,time.UTC)
 op, _ := newOperatorStore(t,now)
 s := Store{Root:t.TempDir()}
 grant := baseGrant(now)
 grant.ProjectID = "project-never-in-device-scope"
 grant.Operation = "operator-never-approved-this-operation"
 grant.Destination = "unapproved-destination"
 if err := ResolveAuthority(grant,depsFor(op,s),now); err == nil {
  t.Fatal("enrolled device authorized fabricated effect with no approval event")
 }
}

func TestRootSourceRevocationBetweenClaimAndStart(t *testing.T) {
 now := time.Date(2026,9,10,22,0,0,0,time.UTC)
 op, _ := newOperatorStore(t,now)
 s := Store{Root:t.TempDir()}
 grant := baseGrant(now)
 deps := depsFor(op,s)
 if err:=s.Mint(grant);err!=nil {t.Fatal(err)}
 if _,err:=s.Claim(grant,deps,"root-revocation",1,now);err!=nil {t.Fatal(err)}
 if err:=op.Revoke("device-1",now);err!=nil {t.Fatal(err)}
 if _,err:=s.StartExecution("root-revocation",1,deps,"root-evidence",now);err==nil {
  t.Fatal("START succeeded after source authority was revoked")
 }
}

func TestRootExecutorGenerationCannotReturn(t *testing.T) {
 now := time.Date(2026,9,10,22,0,0,0,time.UTC)
 op, _ := newOperatorStore(t,now)
 s:=Store{Root:t.TempDir()}
 grant:=baseGrant(now)
 deps:=depsFor(op,s)
 if err:=s.Mint(grant);err!=nil {t.Fatal(err)}
 if _,err:=s.Claim(grant,deps,"root-generation",1,now);err!=nil {t.Fatal(err)}
 if _,err:=s.TransferOwnership("root-generation",1,2,now);err!=nil {t.Fatal(err)}
 _,_ = s.TransferOwnership("root-generation",2,1,now)
 if _,err:=s.StartExecution("root-generation",1,deps,"old-executor",now);err==nil {
  t.Fatal("old executor became valid again after generation 1 to 2 to 1")
 }
}
