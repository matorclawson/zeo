package outcomes

import (
    "testing"
    "github.com/zeroemployeeorg/zero-employee/internal/domain"
)

func principalCI62Revision(t *testing.T) OutcomeRevision {
    t.Helper()
    r := newClaimRevision(BasisCommitted)
    id, err := domain.NewID("outcomerev")
    if err != nil { t.Fatal(err) }
    r.RevisionID = id
    return r
}

func TestPrincipalCI62AdmissionScopeBoundary(t *testing.T) {
    for _, tc := range []struct{name, org, project string; allowed bool}{
        {"same_scope", "org-test", "project-test", true},
        {"other_organization", "other-org", "project-test", false},
        {"other_project", "org-test", "other-project", false},
    } {
        t.Run(tc.name, func(t *testing.T) {
            s := &Store{Root:t.TempDir()}
            opened, err := AdmitInterpretationClaim(s, fixedNow(), AdmissionClaim{
                OrganizationID:"org-test", ProjectID:"project-test", Revision:principalCI62Revision(t),
            })
            if err != nil { t.Fatalf("valid opening failed: %v", err) }
            id := opened.OutcomeID
            revised, err := AdmitInterpretationClaim(s, fixedNow(), AdmissionClaim{
                OrganizationID:tc.org, ProjectID:tc.project, ClaimedOutcomeID:&id,
                ExpectedPredecessorRevisionID:opened.RevisionID, Revision:principalCI62Revision(t),
            })
            if tc.allowed {
                if err != nil || revised.OutcomeID != id || revised.Head.RevisionCount != 2 {
                    t.Fatalf("legitimate same-scope revision refused or misdirected: result=%+v err=%v", revised, err)
                }
                return
            }
            if err == nil { t.Errorf("cross-scope revision accepted: claimed org=%s project=%s for org-test/project-test outcome", tc.org, tc.project) }
            head, headErr := s.RebuildHead(id)
            if headErr != nil { t.Fatal(headErr) }
            if head.CommittedRevisionID != opened.RevisionID || head.RevisionCount != 1 {
                t.Errorf("refused claim must leave original chain unchanged: revision_count=%d tip=%s", head.RevisionCount, head.CommittedRevisionID)
            }
        })
    }
}
