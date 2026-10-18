package localci

import (
	"context"
	"errors"
	"io"
	"net/http"
	"os"
	"strings"
	"testing"
	"time"
)

// Use production claim persistence and cleanup, with all live boundaries
// replaced by the admission probe. This characterizes F-14 without a venue.
type persistedAdmissionProbe struct {
	*admissionProbe
	host *hostWorker
	t    *testing.T
}

func (p *persistedAdmissionProbe) Claim(ctx context.Context) error {
	if err := p.host.Claim(ctx); err != nil {
		return err
	}
	if _, err := os.Stat(p.host.ownerPath()); err != nil {
		p.t.Fatal(err)
	}
	return p.admissionProbe.Claim(ctx)
}

func (p *persistedAdmissionProbe) ReleaseOwnership(ctx context.Context) error {
	if err := p.host.ReleaseOwnership(ctx); err != nil {
		return err
	}
	return p.admissionProbe.ReleaseOwnership(ctx)
}

func TestWorkerCleanServeStopReleasesPersistedClaim(t *testing.T) {
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	store, policy, _ := transitionFixture(t, t.TempDir())
	p := &persistedAdmissionProbe{
		admissionProbe: &admissionProbe{cancel: cancel},
		host:           &hostWorker{s: store, p: policy},
		t:              t,
	}
	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(p.host.ownerPath()); !errors.Is(err, os.ErrNotExist) {
		t.Fatalf("clean stop retained owner: %v", err)
	}
	if p.claimed || len(p.states) == 0 || p.states[len(p.states)-1].State != "STOPPED" {
		t.Fatalf("clean stop state: %+v", p.states)
	}
}

type unregisteredAgentTransport struct{ delegate http.RoundTripper }

func (r unregisteredAgentTransport) RoundTrip(req *http.Request) (*http.Response, error) {
	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
		return &http.Response{StatusCode: http.StatusOK, Header: make(http.Header), Request: req,
			Body: io.NopCloser(strings.NewReader(`{"id":1,"no_schedule":true,"version":"","platform":"","backend":"","capacity":0,"custom_labels":null,"last_contact":0}`))}, nil
	}
	return r.delegate.RoundTrip(req)
}

// Woodpecker PostAgent initially stores only name/owner/org/pause/token.
// Characterize the first Check, which precedes OpenTransport in Serve.
// Do not loosen the metadata guard as part of a venue/pool change.
func TestWorkerFirstCheckRefusesNeverConnectedAgent(t *testing.T) {
	b := newMigrationHostFixture(t)
	b.next = nil
	b.previous = nil
	b.reserved = true
	b.paused = true
	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport}
	if err := b.checkVenue(context.Background(), false, func() error { return nil }); err == nil || err.Error() != "ci.worker_agent_mismatch" {
		t.Fatalf("new agent pre-transport check: %v", err)
	}
	if b.registered || !b.paused {
		t.Fatal("refused check changed registration or scheduling")
	}
}
