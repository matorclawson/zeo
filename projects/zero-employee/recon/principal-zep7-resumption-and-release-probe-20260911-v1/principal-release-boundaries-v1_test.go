package meetings

import (
    "errors"
    "os"
    "path/filepath"
    "testing"
    "time"
    "github.com/zeroemployeeorg/zero-employee/internal/domain"
    "github.com/zeroemployeeorg/zero-employee/internal/organization"
    "github.com/zeroemployeeorg/zero-employee/internal/outcomes"
)

func principalCI63ReleaseFixture(t *testing.T) (*Store, ReleaseActionRequest) {
    t.Helper()
	store := newTestStore(t)
	artifact := admit(t, store)
	interpretation := interpretationFor(artifact)
	interpretation.Actions[0].State = ActionProposed
	if _, err := store.AdmitInterpretation(interpretation); err != nil {
		t.Fatal(err)
	}
	project := organization.Project{SchemaVersion: 1, OrganizationID: artifact.OrganizationID, ProjectID: artifact.ProjectID, Seats: []string{"operator", "principal", "master", "sparring"}}
	request := ReleaseActionRequest{Project: project, ActionID: interpretation.Actions[0].ActionID, PacketID: "packet-outreach", OwnershipKey: "rasa/outreach", CapsuleID: "capsule-master", GitHubSubjectID: 101, AcceptanceRefs: []string{"meeting-probe-16"}, Baselines: []string{artifact.SHA256}}
	if _, _, err := store.ReleaseAction(request); !errors.Is(err, ErrAuthorityRequired) {
		t.Fatalf("unconfirmed release err=%v", err)
	}
	operatorBinding := organization.BindingEvent{SchemaVersion: 1, EventID: "evt_operator", OrganizationID: artifact.OrganizationID, ProjectID: artifact.ProjectID, Seat: "operator", LeaseEpoch: 1, RuntimeID: "runtime-operator", ProviderSessionID: "provider-operator", CapsuleID: "capsule-operator", GitHubSubjectID: 100, GitHubLogin: "operator", RecordedAt: fixedNow.Format(time.RFC3339)}
	if receipt, err := store.Organization.Bind(project, operatorBinding); err != nil || receipt.Decision != "AUTHORIZED" {
		t.Fatalf("operator bind=%+v err=%v", receipt, err)
	}
	decision := ActionDecision{SchemaVersion: SchemaVersion, DecisionID: "decision_0123456789abcdef", MeetingID: artifact.MeetingID, InterpretationID: interpretation.InterpretationID, ActionID: interpretation.Actions[0].ActionID, State: ActionConfirmed, AuthorityRef: "operator-confirmation:fixture", DecidedAt: fixedNow}
	decisionResult, err := store.Decide(DecideActionRequest{Decision: decision, Project: project, CapsuleID: operatorBinding.CapsuleID, GitHubSubjectID: operatorBinding.GitHubSubjectID})
	if err != nil || decisionResult.Decision.BindingReceiptID == "" {
		t.Fatal(err)
	}
	decisionIndex := filepath.Join(store.Root, "action-decisions", "by-action", decision.ActionID+".json")
	if err := os.Remove(decisionIndex); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Decide(DecideActionRequest{Decision: decision, Project: project, CapsuleID: operatorBinding.CapsuleID, GitHubSubjectID: operatorBinding.GitHubSubjectID}); err != nil {
		t.Fatalf("decision crash repair: %v", err)
	}
	binding := organization.BindingEvent{SchemaVersion: 1, EventID: "evt_master", OrganizationID: artifact.OrganizationID, ProjectID: artifact.ProjectID, Seat: "master", LeaseEpoch: 1, RuntimeID: "runtime-master", ProviderSessionID: "provider-master", CapsuleID: request.CapsuleID, GitHubSubjectID: request.GitHubSubjectID, GitHubLogin: "master", RecordedAt: fixedNow.Format(time.RFC3339)}
	if receipt, err := store.Organization.Bind(project, binding); err != nil || receipt.Decision != "AUTHORIZED" {
		t.Fatalf("bind=%+v err=%v", receipt, err)
	}
    return store, request
}

func principalCI63Outcome(t *testing.T, org, project string, cancelled bool) (*outcomes.Store, string) {
    t.Helper()
    s := &outcomes.Store{Root:t.TempDir()}
    id, err := domain.NewID("outcome")
    if err != nil { t.Fatal(err) }
    _, err = s.OpenOutcome(outcomes.Outcome{SchemaVersion:outcomes.SchemaVersion, OutcomeID:id, OrganizationID:org, ProjectID:project, OpenedAt:fixedNow})
    if err != nil { t.Fatal(err) }
    rid, err := domain.NewID("outcomerev")
    if err != nil { t.Fatal(err) }
    revision := outcomes.OutcomeRevision{SchemaVersion:outcomes.SchemaVersion,OutcomeID:id,RevisionID:rid,Basis:outcomes.BasisCommitted,State:outcomes.RevisionOpen,CreatedAt:fixedNow}
    if cancelled {
        revision.State = outcomes.RevisionCancelled
        revision.Cancellation = &outcomes.CancellationRecord{Reason:"cancelled for control",RetainsActualCharges:true,CancelledAt:fixedNow}
    }
    if _, err := s.Commit(revision); err != nil { t.Fatal(err) }
    head, err := s.RebuildHead(id)
    if err != nil || head.PermitsEffect() == cancelled { t.Fatalf("invalid outcome fixture head=%+v err=%v",head,err) }
    return s,id
}

func TestPrincipalCI63ReleaseBoundary(t *testing.T) {
    for _, name := range []string{"valid", "cancelled", "store_absent", "other_project", "other_organization"} {
        t.Run(name,func(t *testing.T){
            s, req := principalCI63ReleaseFixture(t)
            org,project := req.Project.OrganizationID,req.Project.ProjectID
            if name=="other_project" { project="unrelated-project" }
            if name=="other_organization" { org="unrelated-org" }
            outcomeStore,id := principalCI63Outcome(t,org,project,name=="cancelled")
            s.Outcomes=outcomeStore
            req.ClaimedOutcomeID=&id
            if name=="store_absent" { s.Outcomes=nil }
            packet,receipt,err := s.ReleaseAction(req)
            if name=="valid" {
                if err!=nil || receipt.Decision!="AUTHORIZED" || packet.PacketID!=req.PacketID { t.Fatalf("valid release failed: packet=%+v receipt=%+v err=%v",packet,receipt,err) }
                return
            }
            if err==nil || receipt.Decision=="AUTHORIZED" { t.Errorf("invalid outcome context released: case=%s receipt=%+v err=%v",name,receipt,err) }
            if _, err := os.Stat(filepath.Join(s.Root,"action-releases",req.ActionID+".json")); !errors.Is(err,os.ErrNotExist) { t.Errorf("refused release left action-release record: %v",err) }
        })
    }
}

func TestPrincipalCI63ReleaseReplayAfterClockAdvance(t *testing.T) {
    s,req := principalCI63ReleaseFixture(t)
    outcomeStore,id := principalCI63Outcome(t,req.Project.OrganizationID,req.Project.ProjectID,false)
    s.Outcomes=outcomeStore
    req.ClaimedOutcomeID=&id
    firstPacket,firstReceipt,err:=s.ReleaseAction(req)
    if err!=nil || firstReceipt.Decision!="AUTHORIZED" { t.Fatalf("valid first release failed: receipt=%+v err=%v",firstReceipt,err) }
    s.Now=func()time.Time{return fixedNow.Add(time.Minute)}
    nextPacket,nextReceipt,err:=s.ReleaseAction(req)
    if err!=nil || nextPacket.PacketID!=firstPacket.PacketID || nextReceipt.ReceiptID!=firstReceipt.ReceiptID { t.Fatalf("same release failed after clock advance: packet=%+v receipt=%+v err=%v",nextPacket,nextReceipt,err) }
}
