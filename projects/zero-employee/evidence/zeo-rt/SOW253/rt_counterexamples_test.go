package lane

import (
	"context"
	"path/filepath"
	"testing"

	"github.com/rodriveracom/zeocouncil/internal/ghapi"
	"github.com/rodriveracom/zeocouncil/internal/journal"
	"github.com/rodriveracom/zeocouncil/internal/verdict"
)

func TestRTCounterexampleChangesRequestedWithdrawsPreviousApproval(t *testing.T) {
	f := newFixture(t, PhaseInterim)
	ctx := context.Background()
	if _, err := f.lane.Decide(ctx, []verdict.Envelope{f.verdict(f.delegate, "architect", verdict.Approve, head)}); err != nil {
		t.Fatal(err)
	}
	r, err := f.lane.Decide(ctx, []verdict.Envelope{f.verdict(f.delegate, "architect", verdict.RequestChanges, head)})
	if err != nil || r.Disposition != Held {
		t.Fatal(r, err)
	}
	status, exists, err := f.gh.Latest(ctx, repo, head, Context)
	last, has, regErr := f.lane.Register.LastFor(repo, 2)
	if err != nil || regErr != nil {
		t.Fatal(err, regErr)
	}
	if exists && status.State == "success" || has && last.Event == "ready" {
		t.Fatalf("signed changes_requested returned held but old approval remains: status=%s register=%s", status.State, last.Event)
	}
}

func TestRTCounterexampleDisposedReplayRestoresOriginalOutcome(t *testing.T) {
	f := newFixture(t, PhaseLive)
	ctx := context.Background()
	cid := f.openConsultation(head)
	env := f.verdict(f.elderA, "elder-a", verdict.Approve, head)
	first, err := f.lane.Decide(ctx, []verdict.Envelope{env})
	if err != nil {
		t.Fatal(err)
	}
	if _, err := f.lane.J.Advance(ctx, journal.Event{Action: journal.Closed, Consultation: cid}); err != nil {
		t.Fatal(err)
	}
	if err := f.lane.J.Close(); err != nil {
		t.Fatal(err)
	}
	reopened, err := journal.Open(filepath.Join(filepath.Dir(f.lane.Register.Path), "journal.db"))
	if err != nil {
		t.Fatal(err)
	}
	defer reopened.Close()
	f.lane.J = reopened
	again, err := f.lane.Decide(ctx, []verdict.Envelope{env})
	if err != nil || again.Disposition != Approved || again.Receipt != first.Receipt || again.RegisterWrote || again.StatusPosted {
		t.Fatalf("exact completed envelope cannot reconcile after reopen: result=%+v error=%v", again, err)
	}
}

type rtWrongNumberReader struct{ pr ghapi.PR }

func (r rtWrongNumberReader) PR(context.Context, string, int) (ghapi.PR, error) { return r.pr, nil }

func TestRTCounterexampleReaderNumberMustMatchSignedVerdict(t *testing.T) {
	f := newFixture(t, PhaseInterim)
	p := livePR(head)
	p.Number = 3
	f.lane.Reader = rtWrongNumberReader{pr: p}
	r, err := f.lane.Decide(context.Background(), []verdict.Envelope{f.verdict(f.delegate, "architect", verdict.Approve, head)})
	if err == nil || r.RegisterWrote || r.StatusPosted {
		t.Fatalf("verdict for PR2 approved returned PR3: result=%+v error=%v", r, err)
	}
}
