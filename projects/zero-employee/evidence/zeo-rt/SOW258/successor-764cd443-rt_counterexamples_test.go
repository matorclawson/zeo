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
	if _, err := f.lane.Decide(ctx, []verdict.Envelope{f.verdict(f.delegate, verdict.Approve, head)}); err != nil {
		t.Fatal(err)
	}
	r, err := f.lane.Decide(ctx, []verdict.Envelope{f.verdict(f.delegate, verdict.RequestChanges, head)})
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
	env := f.verdict(f.elderA, verdict.Approve, head)
	first, err := f.lane.Decide(ctx, []verdict.Envelope{env})
	if err != nil {
		t.Fatal(err)
	}
	if _, err := f.lane.J.Advance(journal.Event{Action: journal.Closed, Consultation: cid}); err != nil {
		t.Fatal(err)
	}
	if err := f.lane.J.Close(); err != nil {
		t.Fatal(err)
	}
	reopened, err := journal.Open(filepath.Join(filepath.Dir(f.lane.Register.Path), "journal.jsonl"))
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

type rtWrongNumberReader struct {
	*ghapi.Fake
	pr ghapi.PR
}

func (r rtWrongNumberReader) PR(context.Context, string, int) (ghapi.PR, error) { return r.pr, nil }

func TestRTCounterexampleReaderNumberMustMatchSignedVerdict(t *testing.T) {
	f := newFixture(t, PhaseInterim)
	p := livePR(head)
	p.Number = 3
	files, err := f.gh.Files(context.Background(), repo, 2, head)
	if err != nil {
		t.Fatal(err)
	}
	commits, err := f.gh.Commits(context.Background(), repo, 2, head)
	if err != nil {
		t.Fatal(err)
	}
	f.gh.PutFiles(repo, 3, files)
	f.gh.PutCommits(repo, 3, commits)
	f.lane.Reader = rtWrongNumberReader{Fake: f.gh, pr: p}
	r, err := f.lane.Decide(context.Background(), []verdict.Envelope{f.verdict(f.delegate, verdict.Approve, head)})
	if err == nil || r.RegisterWrote || r.StatusPosted {
		t.Fatalf("verdict for PR2 approved returned PR3: result=%+v error=%v", r, err)
	}
}

func TestRTCounterexampleEquivalentPublicKeyEncodingsAreOneSigner(t *testing.T) {
	f := newFixture(t, PhaseLive)
	f.lane.Cfg.AttestedAdvisers = true
	f.put(head, "docs/seat-charters/review.md")
	f.openConsultation(head)
	f.elderB.priv = f.elderA.priv
	pub := f.elderA.key.Public
	f.elderB.key.Public = pub[:32] + "\n" + pub[32:]
	f.lane.Cfg.Trusted = []verdict.Key{f.delegate.key, f.elderA.key, f.elderB.key}
	r, err := f.lane.Decide(context.Background(), []verdict.Envelope{
		f.verdict(f.elderA, verdict.Approve, head), f.verdict(f.elderB, verdict.Approve, head),
	})
	if err == nil || r.RegisterWrote || r.StatusPosted {
		t.Fatalf("one decoded public key supplied two identities: result=%+v error=%v", r, err)
	}
}
