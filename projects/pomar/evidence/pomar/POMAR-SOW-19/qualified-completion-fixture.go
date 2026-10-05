package agentenv

import (
	"encoding/json"
	"io"
	"os"
	"path/filepath"
	"reflect"
	"testing"
	"time"
)

// Private evidence overlay: production sources remain exactly cb434e4.
// Inputs contain only already-exported journal state and machine receipts,
// never Codex home, authentication files or raw protocol stderr.
func TestQualifiedRetainedProviderEventAtActualIngestion(t *testing.T) {
	dir := os.Getenv("POMAR_QUALIFIED_EVIDENCE_DIR")
	if dir == "" { t.Fatal("explicit private evidence directory required") }
	read := func(name string) []byte { b,e:=os.ReadFile(filepath.Join(dir,name));if e!=nil{t.Fatal(e)};return b }
	var result struct { Session State }
	if err:=json.Unmarshal(read("profile-result-v1.json"),&result);err!=nil{t.Fatal(err)}
	var fence struct { Action struct { State string; Fence Fence; Reconciliation Reconciliation } }
	if err:=json.Unmarshal(read("reconcile-after-profile-response-v1.json"),&fence);err!=nil{t.Fatal(err)}
	if fence.Action.State!="completed" || !fence.Action.Reconciliation.ReplacementEligible || fence.Action.Reconciliation.CurrentScope!="fenced_now" || fence.Action.Fence.Incarnation!=result.Session.Incarnation || !fence.Action.Fence.TerminationConfirmed || !fence.Action.Fence.WorkspaceWriteRevoked {t.Fatal("actual latest scope not confirmed fenced")}
	var historical struct { Action struct { Fence Fence; Reconciliation Reconciliation } }
	if err:=json.Unmarshal(read("../continuation-20261005/revalidate-completed-response-v1.json"),&historical);err!=nil{t.Fatal(err)}
	if !historical.Action.Reconciliation.ReplacementEligible || !historical.Action.Fence.TerminationConfirmed {t.Fatal("actual source scope not fenced")}
	var event Event
	for _,e:=range result.Session.Events { if e.Incarnation==historical.Action.Fence.Incarnation && e.Method=="turn/completed" {event=e;break} }
	if event.Method=="" {t.Fatal("actual source notification missing")}
	if event.Incarnation==result.Session.Incarnation {t.Fatal("scope was not actually replaced")}
	journal:=filepath.Join(dir,"private-qualified-completion-v1")
	if err:=os.Mkdir(journal,0700);err!=nil{t.Fatal(err)}
	b,err:=json.Marshal(result.Session);if err!=nil{t.Fatal(err)}
	if err=os.WriteFile(filepath.Join(journal,"session.json"),b,0600);err!=nil{t.Fatal(err)}
	// An isolated old-reader model retains the notification's real source scope.
	// This is not a real VM start or reuse of an incarnation in the owner service.
	old,err:=Open(journal,result.Session.EnvironmentID,result.Session.SessionID,event.Incarnation);if err!=nil{t.Fatal(err)}
	defer old.Close()
	oldReader:=NewBroker(old,t.TempDir())
	input,provider:=io.Pipe();defer input.Close();defer provider.Close()
	rpc:=NewRPC(input,io.Discard,oldReader.Observe)
	old.Close()
	next,err:=Open(journal,result.Session.EnvironmentID,result.Session.SessionID,"controlled-after-fa7-fence-v1");if err!=nil{t.Fatal(err)}
	defer next.Close()
	if _,dispatch,err:=next.Begin(Task{OperationID:"qualified-current-task-v1",Incarnation:"controlled-after-fa7-fence-v1",Text:"controlled current task; no actor dispatch"});err!=nil||!dispatch{t.Fatal(err,dispatch)}
	before:=next.Snapshot()
	oldReader.Store=next
	if err=json.NewEncoder(provider).Encode(Message{Method:event.Method,ID:event.RequestID,Params:event.Params});err!=nil{t.Fatal(err)}
	select{case <-rpc.Done():case <-time.After(2*time.Second):t.Fatal("old event was not refused")}
	rpc.mu.Lock();refusal:=rpc.err;rpc.mu.Unlock()
	if refusal!=ErrStale{t.Fatal("source scope not refused",refusal)}
	after:=next.Snapshot()
	if len(after.RejectedEvents)!=len(before.RejectedEvents)+1{t.Fatal("missing rejected provenance")}
	rejected:=after.RejectedEvents[len(after.RejectedEvents)-1]
	if rejected.Incarnation!=event.Incarnation || rejected.OperationID!="codex-listen-port-continuation-v2" || rejected.ThreadID!=before.ThreadID || rejected.ParamsSHA256!=digest(event.Params){t.Fatal("not the matching actual old event",rejected)}
	after.RejectedEvents=before.RejectedEvents
	if !reflect.DeepEqual(before,after)||len(oldReader.pending)!=0{t.Fatal("stale event changed current state or binding")}
	proof:=map[string]any{"source_head":"cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809","old_native_fence_sha256":historical.Action.Reconciliation.EvidenceSHA256,"latest_native_fence_sha256":fence.Action.Reconciliation.EvidenceSHA256,"actual_old_event":event,"rejected":rejected,"original_current_binding_and_accepted_events_unchanged":true,"same_retained_thread":true,"current_turn_unassigned":true,"inference_calls":0,"actual_vm_starts":0,"qualification":"controlled replay of actual retained provider notification through production RPC reader/Broker.Observe after recorded native fencing and actual replacement; isolated journal only"}
	b,err=json.MarshalIndent(proof,"","  ");if err!=nil{t.Fatal(err)}
	if err=os.WriteFile(filepath.Join(dir,"qualified-completion-receipt-v1.json"),b,0600);err!=nil{t.Fatal(err)}
	t.Logf("actual old operation=%s thread=%s turn=%s source=%s refused; current unassigned turn and binding unchanged",rejected.OperationID,rejected.ThreadID,rejected.TurnID,rejected.Incarnation)
}
