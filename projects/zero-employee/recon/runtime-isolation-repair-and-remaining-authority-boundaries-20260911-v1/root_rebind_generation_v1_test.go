// PROVES: generation-only authority changes invalidate provisioning evidence.
// PAID-FAILURE: fresh CAS generation must not legitimize an older receipt.
// proven-at: source f71a0be172a22066d02c79992749429d5bbdb6a5; CI pending.
package unattendedbridge
import ("context"; "testing")
func TestRootGenerationChangeDuringDiscoveryRejectsOldReceipt(t *testing.T) {
 reader:=&sequencedReader{states:[]PrincipalAuthorityState{
  {DeciderInstanceID:"p1",AuthorityGeneration:1},
  {DeciderInstanceID:"p1",AuthorityGeneration:2},
 }}
 receipts:=&fakeReceiptSource{found:true,receipt:ProvisioningReceipt{InstanceID:"p1",ExpectedAuthorityGeneration:1,NativeSessionKey:"terminal-old"}}
 verifier:=&fakeNativeVerifier{target:NativeTarget{Reference:"terminal-old [abc]"}}
 rebinder:=&fakeRebindCaller{}
 r:=&PrincipalRebindReconciler{Reader:reader,Receipts:receipts,Verifier:verifier,Rebinder:rebinder,Budget:&fakeBudgetGuard{}}
 result:=r.ReconcileOnce(context.Background())
 if len(rebinder.calls)!=0 {t.Fatalf("old generation-one receipt reached rebind using generation-two CAS: %+v result=%+v",rebinder.calls,result)}
 if result.Outcome!=ReconcileOutcomeCASRace && result.Outcome!=ReconcileOutcomeReceiptStale {t.Fatalf("generation change not exposed for reconciliation: %+v",result)}
}
