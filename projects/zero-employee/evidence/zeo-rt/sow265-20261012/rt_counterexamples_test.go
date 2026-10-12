package lane
import (
 "context"
 "errors"
 "strings"
 "testing"
 "github.com/rodriveracom/zeocouncil/internal/verdict"
)
func TestRTCounterexampleInterruptedVetoRetryCompletesWithdrawal(t *testing.T) {
 f := newFixture(t, PhaseInterim)
 ctx := context.Background()
 if _, err := f.decide(f.verdict(f.delegate, verdict.Approve, head)); err != nil { t.Fatal(err) }
 env := f.verdict(f.delegate, verdict.RequestChanges, head)
 f.gh.FailPost = errors.New("synthetic transient post failure")
 if _, err := f.decide(env); err == nil { t.Fatal("injected first failure was not observed") }
 r, err := f.decide(env)
 st, _, readErr := f.gh.Latest(ctx, repo, head, Context)
 last, has, regErr := f.lane.Register.LastFor(repo, 2)
 if readErr != nil || regErr != nil { t.Fatal(readErr, regErr) }
 if err != nil || r.Disposition != Held || st.State != "failure" || !has || last.Event != "withdrawn" {
  t.Fatalf("veto retry cannot finish pending effects: result=%+v error=%v status=%s register=%s",r,err,st.State,last.Event)
 }
}
func TestRTCounterexampleSingleCaseAliasedPolicyFieldMustRefuse(t *testing.T) {
 raw := `{"v":1,"max_verdict_age":"1h","fork_owner":"matorclawson","architect_seat":"architect","Sensitive":["policy/"]}`
 if p, err := LoadPolicy(strings.NewReader(raw)); err == nil { t.Fatalf("single case-aliased Sensitive accepted: %v",p.Sensitive) }
}
