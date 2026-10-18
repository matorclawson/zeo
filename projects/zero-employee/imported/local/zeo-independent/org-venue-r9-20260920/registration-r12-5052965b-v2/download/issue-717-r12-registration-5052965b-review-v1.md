# Issue717 R12 registration implementation and R13 unresolved topology — review v1

R12 is implemented locally and has passed isolated qualification at5052965b0572f5f42ec6d89f7dc4a04ce404f154. The PR137 published head is still approved da801d1116b5d978dd66c15383ceda0bf6362443. This is intermediate review evidence, not the final combined R14 head, not App attestation, and not a source publication claim.

The exactly empty, paused, never-connected provider tuple defers metadata only. Every other venue check remains. Both the pre-transport and per-connection proxy checks use this logic. Enable still requires a newer paused heartbeat and a fresh venue check before unpause. No public flag, plist option, persisted mode or database heartbeat seed was added.

Fixtures cover empty paused admission, unpaused refusal, each individually populated field, nonzero last_contact, wrong agent identity, retained host-file checking, and full Serve through the production proxy with provider metadata populated by the first forwarded byte. Correct labels reach ENABLED only after repeated strict checks. Wrong populated labels never enable. The full existing suite and20 cutover race repetitions also ran in the isolated full gate; no candidate test/build executed on the host.

The first candidate d1e49bad failed because its test adapter changed a pinned ControlPort after Claim. Production correctly refused the changed ownership digest. Commit5052965b selects the fixture port before Serve; the guard was not weakened. Failed and passing receipts/logs are retained below. Additional fixture-correction commits are preserved without rewriting published history, rather than disguising the failure to meet the ruling's anticipated three-commit count.

R13 still requires a correction: the existing wp-control singleton is located inside DuckTyper's owned Colima home, while the literal requested refusal rejects another worker's home. See https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749655994 and its downloadable flat evidence. R13 is not implemented. The final combined head, fifth bootstrap, merge, fresh merged-main binary and R15 PR132 merge descendant remain pending. Issue719 stays after SOW01 SHIPPED and SOW02 opening.

Both PR descriptions were updated to the actual approvals and ordered dependencies. The route revision below carries the fifth bootstrap deadline and30day standing-publisher expiry. No source push, App check, authority install, provisioning, activation, revocation or DuckTyper guest operation was performed for this work.

## Source delta over published PR137

```diff
diff --git a/.release/org-pool-r9-20260920.md b/.release/org-pool-r9-20260920.md
index 80fd897a..532e5cef 100644
--- a/.release/org-pool-r9-20260920.md
+++ b/.release/org-pool-r9-20260920.md
@@ -2,3 +2,5 @@
 kind: patch
 ---
 Route runtime CI to the dedicated org and runtime pool, preserving the separate DuckTyper venue.
+
+Allow only the exactly empty, paused, never-connected provider record to defer metadata until authentication; every venue check and the strict pre-enable check remain required.
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 0b70762a..3843f24b 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -604,18 +604,22 @@ func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageC
 		}
 	}
 	var agent struct {
-		ID       int64             `json:"id"`
-		Version  string            `json:"version"`
-		Platform string            `json:"platform"`
-		Backend  string            `json:"backend"`
-		Capacity int               `json:"capacity"`
-		Labels   map[string]string `json:"custom_labels"`
-		Paused   bool              `json:"no_schedule"`
+		ID          int64             `json:"id"`
+		Version     string            `json:"version"`
+		Platform    string            `json:"platform"`
+		Backend     string            `json:"backend"`
+		Capacity    int               `json:"capacity"`
+		Labels      map[string]string `json:"custom_labels"`
+		Paused      bool              `json:"no_schedule"`
+		LastContact int64             `json:"last_contact"`
 	}
 	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
 		return err
 	}
-	if agent.ID != b.p.AgentID || agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3) {
+	// Only a paused, never-connected provider record may defer metadata.
+	// No remembered mode: every connection re-reads this complete tuple.
+	fresh := agent.Paused && agent.Version == "" && agent.Platform == "" && agent.Backend == "" && agent.Capacity == 0 && len(agent.Labels) == 0 && agent.LastContact == 0
+	if agent.ID != b.p.AgentID || (!fresh && (agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3))) {
 		return errors.New("ci.worker_agent_mismatch")
 	}
 	if (registration || b.next != nil) && !agent.Paused {
@@ -623,7 +627,7 @@ func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageC
 	}
 	for _, label := range strings.Split(b.p.Labels, ",") {
 		kv := strings.SplitN(label, "=", 2)
-		if !registration && agent.Labels[kv[0]] != kv[1] {
+		if !fresh && !registration && agent.Labels[kv[0]] != kv[1] {
 			return errors.New("ci.worker_repository_filter_mismatch")
 		}
 	}
@@ -798,11 +802,17 @@ func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.C
 	<-done
 }
 func (b *hostWorker) Enable(ctx context.Context) error {
+	return b.enable(ctx, b.Check)
+}
+
+// The check argument isolates storage hardware in fixtures; production always
+// supplies Check, including the provider metadata and complete venue checks.
+func (b *hostWorker) enable(ctx context.Context, check func(context.Context) error) error {
 	if err := b.awaitAuthentication(ctx); err != nil {
 		return err
 	}
 	// The bounded authentication wait must not make earlier admission checks stale.
-	if err := b.Check(ctx); err != nil {
+	if err := check(ctx); err != nil {
 		return err
 	}
 	return b.pause(ctx, false)
diff --git a/internal/localci/worker_live_preconditions_test.go b/internal/localci/worker_live_preconditions_test.go
index 3fa0f596..4bd44055 100644
--- a/internal/localci/worker_live_preconditions_test.go
+++ b/internal/localci/worker_live_preconditions_test.go
@@ -2,11 +2,15 @@ package localci
 
 import (
 	"context"
+	"encoding/json"
 	"errors"
+	"fmt"
 	"io"
+	"net"
 	"net/http"
 	"os"
 	"strings"
+	"sync"
 	"testing"
 	"time"
 )
@@ -56,30 +60,220 @@ func TestWorkerCleanServeStopReleasesPersistedClaim(t *testing.T) {
 	}
 }
 
-type unregisteredAgentTransport struct{ delegate http.RoundTripper }
+// Intercept only provider agent reads; repositories still use the private TLS provider.
+type unregisteredAgentTransport struct {
+	delegate http.RoundTripper
+	record   map[string]any
+}
 
 func (r unregisteredAgentTransport) RoundTrip(req *http.Request) (*http.Response, error) {
 	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
+		raw, _ := json.Marshal(r.record)
 		return &http.Response{StatusCode: http.StatusOK, Header: make(http.Header), Request: req,
-			Body: io.NopCloser(strings.NewReader(`{"id":1,"no_schedule":true,"version":"","platform":"","backend":"","capacity":0,"custom_labels":null,"last_contact":0}`))}, nil
+			Body: io.NopCloser(strings.NewReader(string(raw)))}, nil
 	}
 	return r.delegate.RoundTrip(req)
 }
-
-// Woodpecker PostAgent initially stores only name/owner/org/pause/token.
-// Characterize the first Check, which precedes OpenTransport in Serve.
-// Do not loosen the metadata guard as part of a venue/pool change.
-func TestWorkerFirstCheckRefusesNeverConnectedAgent(t *testing.T) {
+func freshAgentRecord() map[string]any {
+	return map[string]any{"id": 1, "no_schedule": true, "version": "", "platform": "", "backend": "", "capacity": 0, "custom_labels": nil, "last_contact": 0}
+}
+func TestWorkerFirstCheckAcceptsNeverConnectedAgent(t *testing.T) {
 	b := newMigrationHostFixture(t)
-	b.next = nil
-	b.previous = nil
-	b.reserved = true
-	b.paused = true
-	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport}
-	if err := b.checkVenue(context.Background(), false, func() error { return nil }); err == nil || err.Error() != "ci.worker_agent_mismatch" {
-		t.Fatalf("new agent pre-transport check: %v", err)
+	b.next, b.previous = nil, nil
+	b.reserved, b.paused = true, true
+	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport, record: freshAgentRecord()}
+	if err := b.Prepare(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.Check(context.Background()); err != nil {
+		t.Fatal(err)
 	}
 	if b.registered || !b.paused {
-		t.Fatal("refused check changed registration or scheduling")
+		t.Fatal("check changed registration or scheduling")
+	}
+	// Metadata deferral must still execute the guest running-identity check.
+	if err := os.WriteFile(b.p.SSH.Path, []byte("tampered"), 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.Check(context.Background()); err == nil {
+		t.Fatal("fresh metadata bypassed host pin")
+	}
+}
+func TestWorkerFirstCheckRefusesPartialAgent(t *testing.T) {
+	for _, tc := range []struct {
+		name, key string
+		value     any
+	}{
+		{"unpaused", "no_schedule", false}, {"version", "version", "3.18.1"},
+		{"platform", "platform", "linux/arm64"}, {"backend", "backend", "docker"},
+		{"capacity", "capacity", 1}, {"labels", "custom_labels", map[string]string{"repo": "owner/repo"}},
+		{"contact", "last_contact", 1}, {"identity", "id", 2},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			b := newMigrationHostFixture(t)
+			b.next, b.previous = nil, nil
+			b.reserved, b.paused = true, true
+			record := freshAgentRecord()
+			record[tc.key] = tc.value
+			b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport, record: record}
+			if err := b.Check(context.Background()); err == nil || err.Error() != "ci.worker_agent_mismatch" {
+				t.Fatalf("partial agent: %v", err)
+			}
+		})
+	}
+}
+
+// Hardware adapters retain production Serve, checkVenue, proxy and Enable.
+// Provider metadata changes only when bytes reach the upstream side of proxy.
+type freshServeProbe struct {
+	*migrationHostFixture
+	provider *freshServeTransport
+	cancel   context.CancelFunc
+	states   []WorkerAdmissionState
+	control  net.Listener
+}
+type freshServeTransport struct {
+	delegate                 http.RoundTripper
+	mu                       sync.Mutex
+	populated, paused, wrong bool
+	labels                   map[string]string
+	strictChecks             int
+	enabled                  bool
+}
+
+func (r *freshServeTransport) RoundTrip(req *http.Request) (*http.Response, error) {
+	if req.URL.Path != "/api/agents/1" {
+		return r.delegate.RoundTrip(req)
+	}
+	r.mu.Lock()
+	defer r.mu.Unlock()
+	if req.Method == http.MethodPatch {
+		var patch map[string]bool
+		if err := json.NewDecoder(req.Body).Decode(&patch); err != nil {
+			return nil, err
+		}
+		if !patch["no_schedule"] {
+			if !r.populated || r.wrong || r.strictChecks == 0 {
+				return nil, fmt.Errorf("enabled before strict check")
+			}
+			r.enabled = true
+		}
+		r.paused = patch["no_schedule"]
+	}
+	record := freshAgentRecord()
+	record["no_schedule"] = r.paused
+	if r.populated {
+		record["version"], record["platform"], record["backend"], record["capacity"] = "3.18.1", "linux/arm64", "docker", 1
+		record["custom_labels"], record["last_contact"] = r.labels, time.Now().Unix()
+	}
+	raw, _ := json.Marshal(record)
+	return &http.Response{StatusCode: 200, Header: make(http.Header), Request: req, Body: io.NopCloser(strings.NewReader(string(raw)))}, nil
+}
+func (p *freshServeProbe) Check(ctx context.Context) error {
+	err := p.migrationHostFixture.Check(ctx)
+	p.provider.mu.Lock()
+	defer p.provider.mu.Unlock()
+	if err == nil && p.provider.populated {
+		p.provider.strictChecks++
+	}
+	return err
+}
+func (p *freshServeProbe) Enable(ctx context.Context) error { return p.hostWorker.enable(ctx, p.Check) }
+func (p *freshServeProbe) Record(ctx context.Context, state WorkerAdmissionState) error {
+	p.states = append(p.states, state)
+	if state.State == "ENABLED" {
+		p.cancel()
+	}
+	return p.hostWorker.Record(ctx, state)
+}
+func (p *freshServeProbe) OpenTransport(ctx context.Context, check func(context.Context) error) error {
+	ln := p.control
+	var err error
+	defer ln.Close()
+	p.transportOpened = time.Now().Add(-2 * time.Second)
+	p.hostWorker.mu.Lock()
+	p.listener = ln
+	p.connections = map[net.Conn]bool{}
+	p.hostWorker.mu.Unlock()
+	defer func() { p.hostWorker.mu.Lock(); p.listener = nil; p.hostWorker.mu.Unlock() }()
+	done := make(chan error, 1)
+	go func() {
+		c, e := ln.Accept()
+		if e != nil {
+			done <- e
+			return
+		}
+		defer c.Close()
+		c.SetDeadline(time.Now().Add(10 * time.Second))
+		var one [1]byte
+		if _, e = io.ReadFull(c, one[:]); e == nil {
+			p.provider.mu.Lock()
+			p.provider.populated = true
+			p.provider.mu.Unlock()
+			_, e = c.Write(one[:])
+		}
+		done <- e
+	}()
+	client, server := net.Pipe()
+	defer client.Close()
+	client.SetDeadline(time.Now().Add(10 * time.Second))
+	proxyDone := make(chan struct{})
+	go func() { p.proxy(ctx, server, check); close(proxyDone) }()
+	_, err = client.Write([]byte{1})
+	if err == nil {
+		var one [1]byte
+		_, err = io.ReadFull(client, one[:])
+	}
+	client.Close()
+	ln.Close()
+	upstreamErr := <-done
+	<-proxyDone
+	if err != nil {
+		return err
+	}
+	return upstreamErr
+}
+func TestWorkerFreshServeRegistersThroughProxy(t *testing.T) {
+	for _, wrong := range []bool{false, true} {
+		t.Run(fmt.Sprintf("wrong_labels_%t", wrong), func(t *testing.T) {
+			b := newMigrationHostFixture(t)
+			b.next, b.previous = nil, nil
+			if err := b.ReleaseOwnership(context.Background()); err != nil {
+				t.Fatal(err)
+			}
+			labels := map[string]string{}
+			for _, part := range strings.Split(b.p.Labels, ",") {
+				kv := strings.SplitN(part, "=", 2)
+				labels[kv[0]] = kv[1]
+			}
+			if wrong {
+				labels["repo"] = "unadmitted/repository"
+			}
+			provider := &freshServeTransport{delegate: b.client.Transport, paused: true, wrong: wrong, labels: labels}
+			b.client.Transport = provider
+			ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+			defer cancel()
+			ln, err := net.Listen("tcp", "127.0.0.1:0")
+			if err != nil {
+				t.Fatal(err)
+			}
+			defer ln.Close()
+			b.p.ControlPort = ln.Addr().(*net.TCPAddr).Port
+			p := &freshServeProbe{migrationHostFixture: b, provider: provider, cancel: cancel, control: ln}
+			err = (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx)
+			enabled := false
+			for _, state := range p.states {
+				if state.State == "ENABLED" {
+					enabled = true
+				}
+			}
+			if wrong {
+				if err == nil || err.Error() != "ci.worker_repository_filter_mismatch" || enabled || provider.enabled {
+					t.Fatalf("wrong labels admitted: %v %+v", err, p.states)
+				}
+			} else if err != nil || !enabled || !provider.enabled || provider.strictChecks < 2 {
+				t.Fatalf("fresh Serve: %v %+v checks=%d", err, p.states, provider.strictChecks)
+			}
+		})
 	}
 }
```

## worker_admission_host.go

SHA256 fe31866f646d3cfacbb1bde9798c5bf2da04b0fefa0116b04cc6812739fdd7df; bytes 35709. Line references below refer to this exact retained file.

````text
worker_admission_host.go:1: package localci
worker_admission_host.go:2: 
worker_admission_host.go:3: import (
worker_admission_host.go:4: 	"bytes"
worker_admission_host.go:5: 	"context"
worker_admission_host.go:6: 	"encoding/json"
worker_admission_host.go:7: 	"errors"
worker_admission_host.go:8: 	"fmt"
worker_admission_host.go:9: 	"io"
worker_admission_host.go:10: 	"net"
worker_admission_host.go:11: 	"net/http"
worker_admission_host.go:12: 	"net/url"
worker_admission_host.go:13: 	"os"
worker_admission_host.go:14: 	"os/exec"
worker_admission_host.go:15: 	"path/filepath"
worker_admission_host.go:16: 	"strconv"
worker_admission_host.go:17: 	"strings"
worker_admission_host.go:18: 	"sync"
worker_admission_host.go:19: 	"time"
worker_admission_host.go:20: 
worker_admission_host.go:21: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
worker_admission_host.go:22: )
worker_admission_host.go:23: 
worker_admission_host.go:24: // WorkerPolicy is installed outside candidate workspaces. The fingerprints
worker_admission_host.go:25: // bind the venue's executable, complete service/environment and firewall. The
worker_admission_host.go:26: // explicit limits below are also checked semantically, not inferred from hashes.
worker_admission_host.go:27: type WorkerPolicy struct {
worker_admission_host.go:28: 	Schema            string                    `json:"schema"`
worker_admission_host.go:29: 	ID                string                    `json:"id"`
worker_admission_host.go:30: 	Repository        string                    `json:"repository"`
worker_admission_host.go:31: 	RepositoryID      int64                     `json:"repository_id"`
worker_admission_host.go:32: 	AgentID           int64                     `json:"agent_id"`
worker_admission_host.go:33: 	URL               string                    `json:"url"`
worker_admission_host.go:34: 	TokenFile         string                    `json:"token_file"`
worker_admission_host.go:35: 	Storage           ExternalStorage           `json:"storage"`
worker_admission_host.go:36: 	SSH               seatprofile.FileReference `json:"ssh"`
worker_admission_host.go:37: 	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
worker_admission_host.go:38: 	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
worker_admission_host.go:39: 	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
worker_admission_host.go:40: 	ControlSSHHost    string                    `json:"control_ssh_host"`
worker_admission_host.go:41: 	WorkerPortFile    string                    `json:"worker_port_file"`
worker_admission_host.go:42: 	ControlPortFile   string                    `json:"control_port_file"`
worker_admission_host.go:43: 	SocketDirectory   string                    `json:"socket_directory"`
worker_admission_host.go:44: 	SSHHost           string                    `json:"ssh_host"`
worker_admission_host.go:45: 	GuestRoot         string                    `json:"guest_root"`
worker_admission_host.go:46: 	AgentSHA256       string                    `json:"agent_sha256"`
worker_admission_host.go:47: 	EnvironmentSHA256 string                    `json:"environment_sha256"`
worker_admission_host.go:48: 	ServiceSHA256     string                    `json:"service_sha256"`
worker_admission_host.go:49: 	FirewallSHA256    string                    `json:"firewall_sha256"`
worker_admission_host.go:50: 	Firewall          []WorkerFirewallChain     `json:"firewall"`
worker_admission_host.go:51: 	Labels            string                    `json:"labels"`
worker_admission_host.go:52: 	MemoryBytes       int64                     `json:"memory_bytes"`
worker_admission_host.go:53: 	CPUQuota          int64                     `json:"cpu_quota"`
worker_admission_host.go:54: 	ProxyPort         int                       `json:"proxy_port"`
worker_admission_host.go:55: 	ControlPort       int                       `json:"control_port"`
worker_admission_host.go:56: 	ControlRemotePort int                       `json:"control_remote_port"`
worker_admission_host.go:57: 	WorkerPort        int                       `json:"worker_port"`
worker_admission_host.go:58: 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
worker_admission_host.go:59: 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
worker_admission_host.go:60: 	// repo2). v1 policies leave it empty and keep the single Repository/
worker_admission_host.go:61: 	// RepositoryID pair; v2 policies use ONLY this list and leave the single
worker_admission_host.go:62: 	// pair zero. The plan stays immutable: changing the set is a NEW policy.
worker_admission_host.go:63: 	Repositories []WorkerRepository `json:"repositories,omitempty"`
worker_admission_host.go:64: }
worker_admission_host.go:65: 
worker_admission_host.go:66: // WorkerRepository is one admitted repository of a v2 bounded-admission plan.
worker_admission_host.go:67: type WorkerRepository struct {
worker_admission_host.go:68: 	Repository   string `json:"repository"`
worker_admission_host.go:69: 	RepositoryID int64  `json:"repository_id"`
worker_admission_host.go:70: }
worker_admission_host.go:71: 
worker_admission_host.go:72: // admittedRepositories returns the admission set in policy order regardless
worker_admission_host.go:73: // of schema generation: v1 normalizes its single pair to a one-element list.
worker_admission_host.go:74: // All verification and inventory paths iterate this list so v1 behavior is
worker_admission_host.go:75: // byte-identical and v2 admits each listed repository exactly.
worker_admission_host.go:76: func (p WorkerPolicy) admittedRepositories() []WorkerRepository {
worker_admission_host.go:77: 	if p.Schema == workerPolicySchemaV1 {
worker_admission_host.go:78: 		return []WorkerRepository{{Repository: p.Repository, RepositoryID: p.RepositoryID}}
worker_admission_host.go:79: 	}
worker_admission_host.go:80: 	return p.Repositories
worker_admission_host.go:81: }
worker_admission_host.go:82: 
worker_admission_host.go:83: const (
worker_admission_host.go:84: 	workerPolicySchemaV1      = "zeo.worker-admission-policy/v1"
worker_admission_host.go:85: 	workerPolicySchemaV2      = "zeo.worker-admission-policy/v2"
worker_admission_host.go:86: 	workerPolicyMaxRepository = 2
worker_admission_host.go:87: )
worker_admission_host.go:88: 
worker_admission_host.go:89: func (p WorkerPolicy) validate() error {
worker_admission_host.go:90: 	u, e := url.Parse(p.URL)
worker_admission_host.go:91: 	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
worker_admission_host.go:92: 		return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:93: 	}
worker_admission_host.go:94: 	if p.Schema == workerPolicySchemaV1 {
worker_admission_host.go:95: 		// v1 keeps its exact original shape: one repository in the single
worker_admission_host.go:96: 		// pair, no list. A v1 policy carrying a list is rejected rather than
worker_admission_host.go:97: 		// silently reinterpreted.
worker_admission_host.go:98: 		if !repoPattern.MatchString(p.Repository) || p.RepositoryID < 1 || len(p.Repositories) != 0 {
worker_admission_host.go:99: 			return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:100: 		}
worker_admission_host.go:101: 	} else {
worker_admission_host.go:102: 		// v2 is the bounded set: 1..2 unique repositories, and the legacy
worker_admission_host.go:103: 		// single pair must be zero so there is exactly ONE source of truth.
worker_admission_host.go:104: 		if p.Repository != "" || p.RepositoryID != 0 || len(p.Repositories) < 1 || len(p.Repositories) > workerPolicyMaxRepository {
worker_admission_host.go:105: 			return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:106: 		}
worker_admission_host.go:107: 		seenName, seenID := map[string]bool{}, map[int64]bool{}
worker_admission_host.go:108: 		for _, r := range p.Repositories {
worker_admission_host.go:109: 			if !repoPattern.MatchString(r.Repository) || r.RepositoryID < 1 || seenName[r.Repository] || seenID[r.RepositoryID] {
worker_admission_host.go:110: 				return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:111: 			}
worker_admission_host.go:112: 			seenName[r.Repository] = true
worker_admission_host.go:113: 			seenID[r.RepositoryID] = true
worker_admission_host.go:114: 		}
worker_admission_host.go:115: 	}
worker_admission_host.go:116: 	if err := p.Storage.validate(); err != nil {
worker_admission_host.go:117: 		return err
worker_admission_host.go:118: 	}
worker_admission_host.go:119: 	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
worker_admission_host.go:120: 		return errors.New("ci.worker_socket_directory_invalid")
worker_admission_host.go:121: 	}
worker_admission_host.go:122: 	for _, path := range []string{p.WorkerPortFile, p.ControlPortFile} {
worker_admission_host.go:123: 		if !filepath.IsAbs(path) || filepath.Clean(path) != path || !strings.HasPrefix(path, p.Storage.ColimaHome+"/_lima/") || filepath.Base(path) != "ssh.config" {
worker_admission_host.go:124: 			return errors.New("ci.worker_port_source_invalid")
worker_admission_host.go:125: 		}
worker_admission_host.go:126: 	}
worker_admission_host.go:127: 	if _, err := workerFirewallScript(p.Firewall); err != nil {
worker_admission_host.go:128: 		return err
worker_admission_host.go:129: 	}
worker_admission_host.go:130: 	for _, s := range []string{p.AgentSHA256, p.EnvironmentSHA256, p.ServiceSHA256, p.FirewallSHA256, p.SSH.SHA256, p.SSHConfig.SHA256, p.KnownHosts.SHA256, p.ControlSSHConfig.SHA256} {
worker_admission_host.go:131: 		if !digestPattern.MatchString(s) {
worker_admission_host.go:132: 			return errors.New("ci.worker_pin_invalid")
worker_admission_host.go:133: 		}
worker_admission_host.go:134: 	}
worker_admission_host.go:135: 	for _, s := range []string{p.TokenFile, p.GuestRoot, p.SSH.Path, p.SSHConfig.Path, p.KnownHosts.Path, p.ControlSSHConfig.Path} {
worker_admission_host.go:136: 		if !filepath.IsAbs(s) || filepath.Clean(s) != s || strings.ContainsAny(s, "\x00\r\n") {
worker_admission_host.go:137: 			return errors.New("ci.worker_path_invalid")
worker_admission_host.go:138: 		}
worker_admission_host.go:139: 	}
worker_admission_host.go:140: 	if !namePattern.MatchString(p.SSHHost) || !namePattern.MatchString(p.ControlSSHHost) || p.SSHHost == p.ControlSSHHost || !strings.HasPrefix(p.GuestRoot, "/home/") || p.MemoryBytes < 256<<20 || p.MemoryBytes > 8<<30 || p.CPUQuota < 10000 || p.CPUQuota > 400000 {
worker_admission_host.go:141: 		return errors.New("ci.worker_limits_invalid")
worker_admission_host.go:142: 	}
worker_admission_host.go:143: 	seen := map[string]string{}
worker_admission_host.go:144: 	for _, s := range strings.Split(p.Labels, ",") {
worker_admission_host.go:145: 		pair := strings.SplitN(s, "=", 2)
worker_admission_host.go:146: 		if len(pair) != 2 || pair[1] == "" || seen[pair[0]] != "" {
worker_admission_host.go:147: 			return errors.New("ci.worker_labels_invalid")
worker_admission_host.go:148: 		}
worker_admission_host.go:149: 		seen[pair[0]] = pair[1]
worker_admission_host.go:150: 	}
worker_admission_host.go:151: 	if len(seen) != 3 || seen["platform"] != "linux/arm64" {
worker_admission_host.go:152: 		return errors.New("ci.worker_repository_filter_invalid")
worker_admission_host.go:153: 	}
worker_admission_host.go:154: 	if p.Schema == workerPolicySchemaV1 {
worker_admission_host.go:155: 		if seen["repo"] != p.Repository || seen["pool"] == "" {
worker_admission_host.go:156: 			return errors.New("ci.worker_repository_filter_invalid")
worker_admission_host.go:157: 		}
worker_admission_host.go:158: 	} else {
worker_admission_host.go:159: 		// VERIFIED against Woodpecker 3.18.1's actual scheduler
worker_admission_host.go:160: 		// (server/scheduler/filter.go createFilterFunc, run under test
worker_admission_host.go:161: 		// 2026-09-16): agent labels match EXACT-OR-WILDCARD only, so a
worker_admission_host.go:162: 		// comma-joined repo value matches NOTHING. The bounded multi-repo
worker_admission_host.go:163: 		// shape is repo=* plus a REQUIRED !pool binding — the scheduler
worker_admission_host.go:164: 		// only assigns tasks whose pipeline config carries that exact pool
worker_admission_host.go:165: 		// label. Exact repository admission is enforced by the per-repo
worker_admission_host.go:166: 		// host revalidation loop and the bounded server repository set;
worker_admission_host.go:167: 		// the filter provides a pool scheduling boundary, not a repository fence.
worker_admission_host.go:168: 		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
worker_admission_host.go:169: 			return errors.New("ci.worker_repository_filter_invalid")
worker_admission_host.go:170: 		}
worker_admission_host.go:171: 	}
worker_admission_host.go:172: 	if p.ProxyPort < 1024 || p.ProxyPort > 65535 || p.ControlPort < 1024 || p.ControlPort > 65535 || p.ControlRemotePort < 1024 || p.ControlRemotePort > 65535 || p.WorkerPort < 1024 || p.WorkerPort > 65535 || p.ProxyPort == p.ControlPort {
worker_admission_host.go:173: 		return errors.New("ci.worker_transport_policy_invalid")
worker_admission_host.go:174: 	}
worker_admission_host.go:175: 	return nil
worker_admission_host.go:176: }
worker_admission_host.go:177: 
worker_admission_host.go:178: func (s Store) InstallWorker(p WorkerPolicy) error {
worker_admission_host.go:179: 	if err := s.init(); err != nil {
worker_admission_host.go:180: 		return err
worker_admission_host.go:181: 	}
worker_admission_host.go:182: 	if err := p.validate(); err != nil {
worker_admission_host.go:183: 		return err
worker_admission_host.go:184: 	}
worker_admission_host.go:185: 	return write(s.dir("workers", p.ID, "policy.json"), p)
worker_admission_host.go:186: }
worker_admission_host.go:187: 
worker_admission_host.go:188: func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
worker_admission_host.go:189: 	var p WorkerPolicy
worker_admission_host.go:190: 	if !namePattern.MatchString(id) {
worker_admission_host.go:191: 		return p, errors.New("ci.worker_id_invalid")
worker_admission_host.go:192: 	}
worker_admission_host.go:193: 	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
worker_admission_host.go:194: 		return p, err
worker_admission_host.go:195: 	}
worker_admission_host.go:196: 	if p.ID != id {
worker_admission_host.go:197: 		return p, errors.New("ci.worker_policy_identity_mismatch")
worker_admission_host.go:198: 	}
worker_admission_host.go:199: 	return p, p.validate()
worker_admission_host.go:200: }
worker_admission_host.go:201: 
worker_admission_host.go:202: type workerOwner struct {
worker_admission_host.go:203: 	Schema       string `json:"schema"`
worker_admission_host.go:204: 	Root         string `json:"root"`
worker_admission_host.go:205: 	PolicyDigest string `json:"policy_digest"`
worker_admission_host.go:206: }
worker_admission_host.go:207: 
worker_admission_host.go:208: const workerOwnerName = ".zeo-worker-admission-owner.json"
worker_admission_host.go:209: 
worker_admission_host.go:210: type hostWorker struct {
worker_admission_host.go:211: 	s               Store
worker_admission_host.go:212: 	p               WorkerPolicy
worker_admission_host.go:213: 	client          *http.Client
worker_admission_host.go:214: 	token           string
worker_admission_host.go:215: 	mu              sync.Mutex
worker_admission_host.go:216: 	listener        net.Listener
worker_admission_host.go:217: 	connections     map[net.Conn]bool
worker_admission_host.go:218: 	tunnel          *exec.Cmd
worker_admission_host.go:219: 	tunnelDone      chan error
worker_admission_host.go:220: 	controlTunnel   *exec.Cmd
worker_admission_host.go:221: 	controlDone     chan error
worker_admission_host.go:222: 	reserved        bool
worker_admission_host.go:223: 	transportOpened time.Time
worker_admission_host.go:224: 	// next is set ONLY by Store.TransitionWorker: the already-installed
worker_admission_host.go:225: 	// incoming policy a bounded profile transition replaces p with.
worker_admission_host.go:226: 	next             *WorkerPolicy
worker_admission_host.go:227: 	previous         *WorkerPolicy
worker_admission_host.go:228: 	transitionInputs *WorkerPolicy
worker_admission_host.go:229: 	migrateLabels    bool
worker_admission_host.go:230: }
worker_admission_host.go:231: 
worker_admission_host.go:232: func (s Store) workerBackend(id string) (*hostWorker, error) {
worker_admission_host.go:233: 	p, err := s.WorkerPolicy(id)
worker_admission_host.go:234: 	if err != nil {
worker_admission_host.go:235: 		return nil, err
worker_admission_host.go:236: 	}
worker_admission_host.go:237: 	b, err := seatprofile.ReadPrivateDocument(p.TokenFile)
worker_admission_host.go:238: 	if err != nil {
worker_admission_host.go:239: 		return nil, errors.New("ci.worker_credential_unavailable")
worker_admission_host.go:240: 	}
worker_admission_host.go:241: 	token := strings.TrimSpace(string(b))
worker_admission_host.go:242: 	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
worker_admission_host.go:243: 		return nil, errors.New("ci.worker_credential_invalid")
worker_admission_host.go:244: 	}
worker_admission_host.go:245: 	return &hostWorker{s: s, p: p, token: token, connections: map[net.Conn]bool{}, client: &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.worker_redirect_refused") }}}, nil
worker_admission_host.go:246: }
worker_admission_host.go:247: 
worker_admission_host.go:248: func (s Store) ServeWorker(ctx context.Context, id string) error {
worker_admission_host.go:249: 	b, err := s.workerBackend(id)
worker_admission_host.go:250: 	if err != nil {
worker_admission_host.go:251: 		return err
worker_admission_host.go:252: 	}
worker_admission_host.go:253: 	defer func() { b.token = "" }()
worker_admission_host.go:254: 	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
worker_admission_host.go:255: }
worker_admission_host.go:256: func (s Store) ReconcileWorker(ctx context.Context, id string) error {
worker_admission_host.go:257: 	b, err := s.workerBackend(id)
worker_admission_host.go:258: 	if err != nil {
worker_admission_host.go:259: 		return err
worker_admission_host.go:260: 	}
worker_admission_host.go:261: 	defer func() { b.token = "" }()
worker_admission_host.go:262: 	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
worker_admission_host.go:263: }
worker_admission_host.go:264: 
worker_admission_host.go:265: func (b *hostWorker) api(ctx context.Context, method, path string, body any, target any) error {
worker_admission_host.go:266: 	var input io.Reader
worker_admission_host.go:267: 	if body != nil {
worker_admission_host.go:268: 		raw, err := json.Marshal(body)
worker_admission_host.go:269: 		if err != nil {
worker_admission_host.go:270: 			return err
worker_admission_host.go:271: 		}
worker_admission_host.go:272: 		input = bytes.NewReader(raw)
worker_admission_host.go:273: 	}
worker_admission_host.go:274: 	req, err := http.NewRequestWithContext(ctx, method, b.p.URL+path, input)
worker_admission_host.go:275: 	if err != nil {
worker_admission_host.go:276: 		return err
worker_admission_host.go:277: 	}
worker_admission_host.go:278: 	req.Header.Set("Authorization", "Bearer "+b.token)
worker_admission_host.go:279: 	req.Header.Set("Content-Type", "application/json")
worker_admission_host.go:280: 	r, err := b.client.Do(req)
worker_admission_host.go:281: 	if err != nil {
worker_admission_host.go:282: 		if ctx.Err() != nil {
worker_admission_host.go:283: 			return ctx.Err()
worker_admission_host.go:284: 		}
worker_admission_host.go:285: 		return errors.New("ci.worker_provider_unavailable")
worker_admission_host.go:286: 	}
worker_admission_host.go:287: 	defer r.Body.Close()
worker_admission_host.go:288: 	if r.StatusCode != http.StatusOK {
worker_admission_host.go:289: 		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
worker_admission_host.go:290: 	}
worker_admission_host.go:291: 	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
worker_admission_host.go:292: 	if err != nil || len(raw) >= 1<<20 {
worker_admission_host.go:293: 		if ctx.Err() != nil {
worker_admission_host.go:294: 			return ctx.Err()
worker_admission_host.go:295: 		}
worker_admission_host.go:296: 		return errors.New("ci.worker_provider_response_invalid")
worker_admission_host.go:297: 	}
worker_admission_host.go:298: 	if target != nil && json.Unmarshal(raw, target) != nil {
worker_admission_host.go:299: 		return errors.New("ci.worker_provider_response_invalid")
worker_admission_host.go:300: 	}
worker_admission_host.go:301: 	return nil
worker_admission_host.go:302: }
worker_admission_host.go:303: 
worker_admission_host.go:304: func (b *hostWorker) pause(ctx context.Context, value bool) error {
worker_admission_host.go:305: 	path := fmt.Sprintf("/api/agents/%d", b.p.AgentID)
worker_admission_host.go:306: 	if err := b.api(ctx, http.MethodPatch, path, map[string]bool{"no_schedule": value}, nil); err != nil {
worker_admission_host.go:307: 		return err
worker_admission_host.go:308: 	}
worker_admission_host.go:309: 	var actual struct {
worker_admission_host.go:310: 		ID     int64 `json:"id"`
worker_admission_host.go:311: 		Paused bool  `json:"no_schedule"`
worker_admission_host.go:312: 	}
worker_admission_host.go:313: 	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
worker_admission_host.go:314: 		return err
worker_admission_host.go:315: 	}
worker_admission_host.go:316: 	if actual.ID != b.p.AgentID || actual.Paused != value {
worker_admission_host.go:317: 		return errors.New("ci.worker_pause_not_converged")
worker_admission_host.go:318: 	}
worker_admission_host.go:319: 	return nil
worker_admission_host.go:320: }
worker_admission_host.go:321: 
worker_admission_host.go:322: func (b *hostWorker) Fence(ctx context.Context) error {
worker_admission_host.go:323: 	b.mu.Lock()
worker_admission_host.go:324: 	if b.listener != nil {
worker_admission_host.go:325: 		_ = b.listener.Close()
worker_admission_host.go:326: 		b.listener = nil
worker_admission_host.go:327: 	}
worker_admission_host.go:328: 	for c := range b.connections {
worker_admission_host.go:329: 		_ = c.Close()
worker_admission_host.go:330: 	}
worker_admission_host.go:331: 	worker, control := b.tunnel, b.controlTunnel
worker_admission_host.go:332: 	b.mu.Unlock()
worker_admission_host.go:333: 	stopErr := b.stopTunnels(ctx)
worker_admission_host.go:334: 	// Also cover interruption before SSH has created its control socket.
worker_admission_host.go:335: 	for _, cmd := range []*exec.Cmd{worker, control} {
worker_admission_host.go:336: 		if cmd != nil && cmd.Process != nil {
worker_admission_host.go:337: 			_ = cmd.Process.Kill()
worker_admission_host.go:338: 		}
worker_admission_host.go:339: 	}
worker_admission_host.go:340: 	pauseErr := b.pause(ctx, true)
worker_admission_host.go:341: 	// Closing transport prevents new delivery, but a live agent may already
worker_admission_host.go:342: 	// hold a workflow that has not created its first container. Fence that
worker_admission_host.go:343: 	// executor before treating an empty Docker inventory as quiescence.
worker_admission_host.go:344: 	workerErr := b.verifyWorkerInputs(ctx)
worker_admission_host.go:345: 	if workerErr == nil {
worker_admission_host.go:346: 		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
worker_admission_host.go:347: 	}
worker_admission_host.go:348: 	return errors.Join(stopErr, pauseErr, workerErr)
worker_admission_host.go:349: }
worker_admission_host.go:350: 
worker_admission_host.go:351: func (b *hostWorker) socketPath(kind string) string {
worker_admission_host.go:352: 	return filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + b.p.ID))[:32]+"-"+kind+".sock")
worker_admission_host.go:353: }
worker_admission_host.go:354: 
worker_admission_host.go:355: // OpenSSH's private control socket is the supported owner handle for an
worker_admission_host.go:356: // orphaned tunnel. Reconciliation does not guess PIDs or kill matching names.
worker_admission_host.go:357: func (b *hostWorker) stopTunnels(ctx context.Context) error {
worker_admission_host.go:358: 	if seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
worker_admission_host.go:359: 		return errors.New("ci.worker_socket_directory_unsafe")
worker_admission_host.go:360: 	}
worker_admission_host.go:361: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
worker_admission_host.go:362: 		return err
worker_admission_host.go:363: 	}
worker_admission_host.go:364: 	for _, kind := range []string{"worker", "control"} {
worker_admission_host.go:365: 		path := b.socketPath(kind)
worker_admission_host.go:366: 		info, err := os.Lstat(path)
worker_admission_host.go:367: 		if os.IsNotExist(err) {
worker_admission_host.go:368: 			continue
worker_admission_host.go:369: 		}
worker_admission_host.go:370: 		if err != nil || info.Mode()&os.ModeSocket == 0 {
worker_admission_host.go:371: 			return errors.New("ci.worker_tunnel_handle_unsafe")
worker_admission_host.go:372: 		}
worker_admission_host.go:373: 		c, cancel := context.WithTimeout(ctx, 5*time.Second)
worker_admission_host.go:374: 		cmd := exec.CommandContext(c, b.p.SSH.Path, "-F", "/dev/null", "-S", path, "-O", "exit", b.p.SSHHost)
worker_admission_host.go:375: 		cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
worker_admission_host.go:376: 		err = cmd.Run()
worker_admission_host.go:377: 		cancel()
worker_admission_host.go:378: 		if err != nil {
worker_admission_host.go:379: 			// An interrupted master can leave its filesystem socket behind.
worker_admission_host.go:380: 			// Remove only this unchanged, proved-unlistened owner handle.
worker_admission_host.go:381: 			if err := removeDeadWorkerSocket(ctx, path, info); err != nil {
worker_admission_host.go:382: 				return err
worker_admission_host.go:383: 			}
worker_admission_host.go:384: 		}
worker_admission_host.go:385: 	}
worker_admission_host.go:386: 	return nil
worker_admission_host.go:387: }
worker_admission_host.go:388: 
worker_admission_host.go:389: func (b *hostWorker) owner() workerOwner {
worker_admission_host.go:390: 	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
worker_admission_host.go:391: }
worker_admission_host.go:392: func (b *hostWorker) ownerPath() string {
worker_admission_host.go:393: 	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
worker_admission_host.go:394: }
worker_admission_host.go:395: func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
worker_admission_host.go:396: 	_, err := os.Lstat(b.ownerPath())
worker_admission_host.go:397: 	if os.IsNotExist(err) {
worker_admission_host.go:398: 		return false, nil
worker_admission_host.go:399: 	}
worker_admission_host.go:400: 	if err != nil {
worker_admission_host.go:401: 		return true, err
worker_admission_host.go:402: 	}
worker_admission_host.go:403: 	var old workerOwner
worker_admission_host.go:404: 	if err = read(b.ownerPath(), &old); err != nil {
worker_admission_host.go:405: 		return true, errors.New("ci.worker_owner_unreadable")
worker_admission_host.go:406: 	}
worker_admission_host.go:407: 	if old != b.owner() {
worker_admission_host.go:408: 		return true, errors.New("ci.worker_foreign_ownership")
worker_admission_host.go:409: 	}
worker_admission_host.go:410: 	return true, nil
worker_admission_host.go:411: }
worker_admission_host.go:412: func (b *hostWorker) Reserve(context.Context) (func(), error) {
worker_admission_host.go:413: 	release, err := reserveExternalStorageForOwner(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)})
worker_admission_host.go:414: 	if err != nil {
worker_admission_host.go:415: 		return nil, err
worker_admission_host.go:416: 	}
worker_admission_host.go:417: 	b.mu.Lock()
worker_admission_host.go:418: 	b.reserved = true
worker_admission_host.go:419: 	b.mu.Unlock()
worker_admission_host.go:420: 	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
worker_admission_host.go:421: }
worker_admission_host.go:422: func (b *hostWorker) Claim(context.Context) error {
worker_admission_host.go:423: 	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
worker_admission_host.go:424: }
worker_admission_host.go:425: 
worker_admission_host.go:426: // Runtime owns repair logic; independently installed policy supplies only
worker_admission_host.go:427: // desired rules. The complete firewall fingerprint must still match afterward.
worker_admission_host.go:428: func (b *hostWorker) Prepare(ctx context.Context) error {
worker_admission_host.go:429: 	script, err := workerFirewallScript(b.p.Firewall)
worker_admission_host.go:430: 	if err != nil {
worker_admission_host.go:431: 		return err
worker_admission_host.go:432: 	}
worker_admission_host.go:433: 	if _, err = b.ssh(ctx, script); err != nil {
worker_admission_host.go:434: 		return errors.New("ci.worker_firewall_repair_failed")
worker_admission_host.go:435: 	}
worker_admission_host.go:436: 	// A disconnected agent can exit successfully, so Restart=on-failure is
worker_admission_host.go:437: 	// insufficient. Start it once under this admission claim after checking
worker_admission_host.go:438: 	// all executable inputs. Scheduling and the owned transport remain closed.
worker_admission_host.go:439: 	if err := b.verifyWorkerInputs(ctx); err != nil {
worker_admission_host.go:440: 		return err
worker_admission_host.go:441: 	}
worker_admission_host.go:442: 	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
worker_admission_host.go:443: 		return errors.New("ci.worker_service_start_failed")
worker_admission_host.go:444: 	}
worker_admission_host.go:445: 	return nil
worker_admission_host.go:446: }
worker_admission_host.go:447: 
worker_admission_host.go:448: func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
worker_admission_host.go:449: 	inputs := b.p
worker_admission_host.go:450: 	if b.transitionInputs != nil {
worker_admission_host.go:451: 		inputs = *b.transitionInputs
worker_admission_host.go:452: 	}
worker_admission_host.go:453: 	root := inputs.GuestRoot
worker_admission_host.go:454: 	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
worker_admission_host.go:455: 	if err != nil {
worker_admission_host.go:456: 		return err
worker_admission_host.go:457: 	}
worker_admission_host.go:458: 	lines := strings.Split(files, "\n")
worker_admission_host.go:459: 	if len(lines) != 3 {
worker_admission_host.go:460: 		return errors.New("ci.worker_guest_configuration_incomplete")
worker_admission_host.go:461: 	}
worker_admission_host.go:462: 	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
worker_admission_host.go:463: 		if !strings.HasPrefix(lines[i], pin+" ") {
worker_admission_host.go:464: 			return errors.New("ci.worker_guest_pin_mismatch")
worker_admission_host.go:465: 		}
worker_admission_host.go:466: 	}
worker_admission_host.go:467: 	return nil
worker_admission_host.go:468: }
worker_admission_host.go:469: func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
worker_admission_host.go:470: func (b *hostWorker) ReleaseOwnership(context.Context) error {
worker_admission_host.go:471: 	var old workerOwner
worker_admission_host.go:472: 	if err := read(b.ownerPath(), &old); err != nil {
worker_admission_host.go:473: 		return err
worker_admission_host.go:474: 	}
worker_admission_host.go:475: 	if old != b.owner() {
worker_admission_host.go:476: 		return errors.New("ci.worker_foreign_ownership")
worker_admission_host.go:477: 	}
worker_admission_host.go:478: 	if err := os.Remove(b.ownerPath()); err != nil {
worker_admission_host.go:479: 		return err
worker_admission_host.go:480: 	}
worker_admission_host.go:481: 	d, err := os.Open(filepath.Dir(b.ownerPath()))
worker_admission_host.go:482: 	if err != nil {
worker_admission_host.go:483: 		return err
worker_admission_host.go:484: 	}
worker_admission_host.go:485: 	defer d.Close()
worker_admission_host.go:486: 	return d.Sync()
worker_admission_host.go:487: }
worker_admission_host.go:488: func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
worker_admission_host.go:489: 	dir := b.s.dir("workers", b.p.ID, "observations")
worker_admission_host.go:490: 	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
worker_admission_host.go:491: 		return err
worker_admission_host.go:492: 	}
worker_admission_host.go:493: 	return b.recordSuperseded(state)
worker_admission_host.go:494: }
worker_admission_host.go:495: 
worker_admission_host.go:496: func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
worker_admission_host.go:497: func checkWorkerFile(ref seatprofile.FileReference) error {
worker_admission_host.go:498: 	info, err := os.Lstat(ref.Path)
worker_admission_host.go:499: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 {
worker_admission_host.go:500: 		return errors.New("ci.worker_host_file_unsafe")
worker_admission_host.go:501: 	}
worker_admission_host.go:502: 	raw, err := os.ReadFile(ref.Path)
worker_admission_host.go:503: 	if err != nil || len(raw) > 1<<20 || BytesDigest(raw) != ref.SHA256 {
worker_admission_host.go:504: 		return errors.New("ci.worker_host_file_changed")
worker_admission_host.go:505: 	}
worker_admission_host.go:506: 	return nil
worker_admission_host.go:507: }
worker_admission_host.go:508: func workerSSHPort(raw []byte) (string, error) {
worker_admission_host.go:509: 	port := ""
worker_admission_host.go:510: 	for _, line := range strings.Split(string(raw), "\n") {
worker_admission_host.go:511: 		fields := strings.Fields(line)
worker_admission_host.go:512: 		if len(fields) > 0 && strings.EqualFold(fields[0], "Port") {
worker_admission_host.go:513: 			if len(fields) != 2 || port != "" {
worker_admission_host.go:514: 				return "", errors.New("ci.worker_port_ambiguous")
worker_admission_host.go:515: 			}
worker_admission_host.go:516: 			v, err := strconv.Atoi(fields[1])
worker_admission_host.go:517: 			if err != nil || v < 1024 || v > 65535 {
worker_admission_host.go:518: 				return "", errors.New("ci.worker_port_invalid")
worker_admission_host.go:519: 			}
worker_admission_host.go:520: 			port = strconv.Itoa(v)
worker_admission_host.go:521: 		}
worker_admission_host.go:522: 	}
worker_admission_host.go:523: 	if port == "" {
worker_admission_host.go:524: 		return "", errors.New("ci.worker_port_unavailable")
worker_admission_host.go:525: 	}
worker_admission_host.go:526: 	return port, nil
worker_admission_host.go:527: }
worker_admission_host.go:528: 
worker_admission_host.go:529: // Lima may choose a new localhost port on boot. Only that integer is consumed
worker_admission_host.go:530: // as data; identity, commands and host authentication come from pinned policy.
worker_admission_host.go:531: func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
worker_admission_host.go:532: 	info, err := os.Lstat(portFile)
worker_admission_host.go:533: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
worker_admission_host.go:534: 		return nil, errors.New("ci.worker_port_source_unsafe")
worker_admission_host.go:535: 	}
worker_admission_host.go:536: 	raw, err := os.ReadFile(portFile)
worker_admission_host.go:537: 	if err != nil {
worker_admission_host.go:538: 		return nil, errors.New("ci.worker_port_unavailable")
worker_admission_host.go:539: 	}
worker_admission_host.go:540: 	port, err := workerSSHPort(raw)
worker_admission_host.go:541: 	if err != nil {
worker_admission_host.go:542: 		return nil, err
worker_admission_host.go:543: 	}
worker_admission_host.go:544: 	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
worker_admission_host.go:545: }
worker_admission_host.go:546: func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
worker_admission_host.go:547: 	if err := b.checkHostFiles(); err != nil {
worker_admission_host.go:548: 		return "", err
worker_admission_host.go:549: 	}
worker_admission_host.go:550: 	c, cancel := context.WithTimeout(ctx, 15*time.Second)
worker_admission_host.go:551: 	defer cancel()
worker_admission_host.go:552: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
worker_admission_host.go:553: 	if err != nil {
worker_admission_host.go:554: 		return "", err
worker_admission_host.go:555: 	}
worker_admission_host.go:556: 	args = append(args, "-o", "ControlMaster=no", "-o", "ControlPath=none", b.p.SSHHost, "sh -eu -c "+workerQuote(script))
worker_admission_host.go:557: 	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
worker_admission_host.go:558: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
worker_admission_host.go:559: 	var out workerBuffer
worker_admission_host.go:560: 	cmd.Stdout = &out
worker_admission_host.go:561: 	if err := cmd.Run(); err != nil {
worker_admission_host.go:562: 		if ctx.Err() != nil {
worker_admission_host.go:563: 			return "", ctx.Err()
worker_admission_host.go:564: 		}
worker_admission_host.go:565: 		return "", errors.New("ci.worker_guest_observation_failed")
worker_admission_host.go:566: 	}
worker_admission_host.go:567: 	return strings.TrimSpace(out.String()), nil
worker_admission_host.go:568: }
worker_admission_host.go:569: 
worker_admission_host.go:570: func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
worker_admission_host.go:571: func (b *hostWorker) check(ctx context.Context, registration bool) error {
worker_admission_host.go:572: 	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
worker_admission_host.go:573: }
worker_admission_host.go:574: func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
worker_admission_host.go:575: 	b.mu.Lock()
worker_admission_host.go:576: 	reserved := b.reserved
worker_admission_host.go:577: 	b.mu.Unlock()
worker_admission_host.go:578: 	if !reserved {
worker_admission_host.go:579: 		return errors.New("ci.worker_reservation_not_held")
worker_admission_host.go:580: 	}
worker_admission_host.go:581: 	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
worker_admission_host.go:582: 		return errors.New("ci.worker_ownership_lost")
worker_admission_host.go:583: 	}
worker_admission_host.go:584: 	if err := storageCheck(); err != nil {
worker_admission_host.go:585: 		return err
worker_admission_host.go:586: 	}
worker_admission_host.go:587: 	if err := b.checkHostFiles(); err != nil {
worker_admission_host.go:588: 		return err
worker_admission_host.go:589: 	}
worker_admission_host.go:590: 	// EVERY admitted repository is revalidated exactly, in policy order —
worker_admission_host.go:591: 	// a v2 plan is only as admitted as its weakest member.
worker_admission_host.go:592: 	for _, admitted := range b.p.admittedRepositories() {
worker_admission_host.go:593: 		var repo struct {
worker_admission_host.go:594: 			ID       int64           `json:"id"`
worker_admission_host.go:595: 			FullName string          `json:"full_name"`
worker_admission_host.go:596: 			Active   bool            `json:"active"`
worker_admission_host.go:597: 			Trusted  map[string]bool `json:"trusted"`
worker_admission_host.go:598: 		}
worker_admission_host.go:599: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d", admitted.RepositoryID), nil, &repo); err != nil {
worker_admission_host.go:600: 			return err
worker_admission_host.go:601: 		}
worker_admission_host.go:602: 		if repo.ID != admitted.RepositoryID || repo.FullName != admitted.Repository || !repo.Active || repo.Trusted["network"] || repo.Trusted["volumes"] || repo.Trusted["security"] {
worker_admission_host.go:603: 			return errors.New("ci.worker_repository_mismatch")
worker_admission_host.go:604: 		}
worker_admission_host.go:605: 	}
worker_admission_host.go:606: 	var agent struct {
worker_admission_host.go:607: 		ID          int64             `json:"id"`
worker_admission_host.go:608: 		Version     string            `json:"version"`
worker_admission_host.go:609: 		Platform    string            `json:"platform"`
worker_admission_host.go:610: 		Backend     string            `json:"backend"`
worker_admission_host.go:611: 		Capacity    int               `json:"capacity"`
worker_admission_host.go:612: 		Labels      map[string]string `json:"custom_labels"`
worker_admission_host.go:613: 		Paused      bool              `json:"no_schedule"`
worker_admission_host.go:614: 		LastContact int64             `json:"last_contact"`
worker_admission_host.go:615: 	}
worker_admission_host.go:616: 	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
worker_admission_host.go:617: 		return err
worker_admission_host.go:618: 	}
worker_admission_host.go:619: 	// Only a paused, never-connected provider record may defer metadata.
worker_admission_host.go:620: 	// No remembered mode: every connection re-reads this complete tuple.
worker_admission_host.go:621: 	fresh := agent.Paused && agent.Version == "" && agent.Platform == "" && agent.Backend == "" && agent.Capacity == 0 && len(agent.Labels) == 0 && agent.LastContact == 0
worker_admission_host.go:622: 	if agent.ID != b.p.AgentID || (!fresh && (agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3))) {
worker_admission_host.go:623: 		return errors.New("ci.worker_agent_mismatch")
worker_admission_host.go:624: 	}
worker_admission_host.go:625: 	if (registration || b.next != nil) && !agent.Paused {
worker_admission_host.go:626: 		return errors.New("ci.worker_authentication_pause_mismatch")
worker_admission_host.go:627: 	}
worker_admission_host.go:628: 	for _, label := range strings.Split(b.p.Labels, ",") {
worker_admission_host.go:629: 		kv := strings.SplitN(label, "=", 2)
worker_admission_host.go:630: 		if !fresh && !registration && agent.Labels[kv[0]] != kv[1] {
worker_admission_host.go:631: 			return errors.New("ci.worker_repository_filter_mismatch")
worker_admission_host.go:632: 		}
worker_admission_host.go:633: 	}
worker_admission_host.go:634: 	root := b.p.GuestRoot
worker_admission_host.go:635: 	// A pinned unit file is insufficient if a drop-in or an already-running
worker_admission_host.go:636: 	// different executable actually owns the service.
worker_admission_host.go:637: 	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
worker_admission_host.go:638: 	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
worker_admission_host.go:639: 		return errors.New("ci.worker_running_identity_mismatch")
worker_admission_host.go:640: 	}
worker_admission_host.go:641: 	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
worker_admission_host.go:642: 		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
worker_admission_host.go:643: 		"sed -n '/^WOODPECKER_MAX_WORKFLOWS=/p; /^WOODPECKER_AGENT_LABELS=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=/p; /^WOODPECKER_SERVER=/p' " + workerQuote(root+"/agent.env")
worker_admission_host.go:644: 	out, err := b.ssh(ctx, script)
worker_admission_host.go:645: 	if err != nil {
worker_admission_host.go:646: 		return err
worker_admission_host.go:647: 	}
worker_admission_host.go:648: 	lines := strings.Split(out, "\n")
worker_admission_host.go:649: 	if len(lines) != 12 {
worker_admission_host.go:650: 		return errors.New("ci.worker_guest_configuration_incomplete")
worker_admission_host.go:651: 	}
worker_admission_host.go:652: 	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
worker_admission_host.go:653: 		if !strings.HasPrefix(lines[i], pin+" ") {
worker_admission_host.go:654: 			return errors.New("ci.worker_guest_pin_mismatch")
worker_admission_host.go:655: 		}
worker_admission_host.go:656: 	}
worker_admission_host.go:657: 	want := map[string]string{"MemoryMax": "536870912", "CPUQuotaPerSecUSec": "500ms", "TasksMax": "128", "WOODPECKER_MAX_WORKFLOWS": "1", "WOODPECKER_AGENT_LABELS": b.p.Labels, "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA": fmt.Sprint(b.p.CPUQuota), "WOODPECKER_SERVER": fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)}
worker_admission_host.go:658: 	for _, line := range lines[3:] {
worker_admission_host.go:659: 		kv := strings.SplitN(line, "=", 2)
worker_admission_host.go:660: 		if len(kv) != 2 || want[kv[0]] != kv[1] {
worker_admission_host.go:661: 			return errors.New("ci.worker_guest_limit_mismatch")
worker_admission_host.go:662: 		}
worker_admission_host.go:663: 		delete(want, kv[0])
worker_admission_host.go:664: 	}
worker_admission_host.go:665: 	if len(want) != 0 {
worker_admission_host.go:666: 		return errors.New("ci.worker_guest_configuration_incomplete")
worker_admission_host.go:667: 	}
worker_admission_host.go:668: 	firewall, err := b.ssh(ctx, "sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD")
worker_admission_host.go:669: 	if err != nil {
worker_admission_host.go:670: 		return err
worker_admission_host.go:671: 	}
worker_admission_host.go:672: 	if BytesDigest([]byte(firewall+"\n")) != b.p.FirewallSHA256 {
worker_admission_host.go:673: 		return errors.New("ci.worker_firewall_mismatch")
worker_admission_host.go:674: 	}
worker_admission_host.go:675: 	b.mu.Lock()
worker_admission_host.go:676: 	done := b.tunnelDone
worker_admission_host.go:677: 	controlDone := b.controlDone
worker_admission_host.go:678: 	b.mu.Unlock()
worker_admission_host.go:679: 	if done != nil {
worker_admission_host.go:680: 		select {
worker_admission_host.go:681: 		case <-done:
worker_admission_host.go:682: 			return errors.New("ci.worker_transport_lost")
worker_admission_host.go:683: 		default:
worker_admission_host.go:684: 		}
worker_admission_host.go:685: 	}
worker_admission_host.go:686: 	if controlDone != nil {
worker_admission_host.go:687: 		select {
worker_admission_host.go:688: 		case <-controlDone:
worker_admission_host.go:689: 			return errors.New("ci.worker_control_transport_lost")
worker_admission_host.go:690: 		default:
worker_admission_host.go:691: 		}
worker_admission_host.go:692: 	}
worker_admission_host.go:693: 	return nil
worker_admission_host.go:694: }
worker_admission_host.go:695: 
worker_admission_host.go:696: func (b *hostWorker) checkHostFiles() error {
worker_admission_host.go:697: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
worker_admission_host.go:698: 		return err
worker_admission_host.go:699: 	}
worker_admission_host.go:700: 	for _, r := range []seatprofile.FileReference{b.p.SSHConfig, b.p.ControlSSHConfig, b.p.KnownHosts} {
worker_admission_host.go:701: 		if err := checkWorkerFile(r); err != nil {
worker_admission_host.go:702: 			return err
worker_admission_host.go:703: 		}
worker_admission_host.go:704: 	}
worker_admission_host.go:705: 	return nil
worker_admission_host.go:706: }
worker_admission_host.go:707: 
worker_admission_host.go:708: func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
worker_admission_host.go:709: 	b.transportOpened = time.Now()
worker_admission_host.go:710: 	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
worker_admission_host.go:711: 	if err != nil {
worker_admission_host.go:712: 		return err
worker_admission_host.go:713: 	}
worker_admission_host.go:714: 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
worker_admission_host.go:715: 	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
worker_admission_host.go:716: 	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
worker_admission_host.go:717: 	if err := control.Start(); err != nil {
worker_admission_host.go:718: 		return errors.New("ci.worker_control_tunnel_start_failed")
worker_admission_host.go:719: 	}
worker_admission_host.go:720: 	controlDone := make(chan error, 1)
worker_admission_host.go:721: 	b.mu.Lock()
worker_admission_host.go:722: 	b.controlTunnel = control
worker_admission_host.go:723: 	b.controlDone = controlDone
worker_admission_host.go:724: 	b.mu.Unlock()
worker_admission_host.go:725: 	go func() { controlDone <- control.Wait(); close(controlDone) }()
worker_admission_host.go:726: 	select {
worker_admission_host.go:727: 	case <-ctx.Done():
worker_admission_host.go:728: 		return ctx.Err()
worker_admission_host.go:729: 	case <-controlDone:
worker_admission_host.go:730: 		return errors.New("ci.worker_control_tunnel_failed")
worker_admission_host.go:731: 	case <-time.After(time.Second):
worker_admission_host.go:732: 	}
worker_admission_host.go:733: 	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ProxyPort))
worker_admission_host.go:734: 	if err != nil {
worker_admission_host.go:735: 		return errors.New("ci.worker_transport_bind_failed")
worker_admission_host.go:736: 	}
worker_admission_host.go:737: 	b.mu.Lock()
worker_admission_host.go:738: 	b.listener = ln
worker_admission_host.go:739: 	b.mu.Unlock()
worker_admission_host.go:740: 	go func() {
worker_admission_host.go:741: 		for {
worker_admission_host.go:742: 			c, err := ln.Accept()
worker_admission_host.go:743: 			if err != nil {
worker_admission_host.go:744: 				return
worker_admission_host.go:745: 			}
worker_admission_host.go:746: 			go b.proxy(ctx, c, check)
worker_admission_host.go:747: 		}
worker_admission_host.go:748: 	}()
worker_admission_host.go:749: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
worker_admission_host.go:750: 	if err != nil {
worker_admission_host.go:751: 		return err
worker_admission_host.go:752: 	}
worker_admission_host.go:753: 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
worker_admission_host.go:754: 	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
worker_admission_host.go:755: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
worker_admission_host.go:756: 	if err := cmd.Start(); err != nil {
worker_admission_host.go:757: 		return errors.New("ci.worker_tunnel_start_failed")
worker_admission_host.go:758: 	}
worker_admission_host.go:759: 	done := make(chan error, 1)
worker_admission_host.go:760: 	b.mu.Lock()
worker_admission_host.go:761: 	b.tunnel = cmd
worker_admission_host.go:762: 	b.tunnelDone = done
worker_admission_host.go:763: 	b.mu.Unlock()
worker_admission_host.go:764: 	go func() { done <- cmd.Wait(); close(done) }()
worker_admission_host.go:765: 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
worker_admission_host.go:766: 	select {
worker_admission_host.go:767: 	case <-ctx.Done():
worker_admission_host.go:768: 		return ctx.Err()
worker_admission_host.go:769: 	case <-done:
worker_admission_host.go:770: 		return errors.New("ci.worker_tunnel_failed")
worker_admission_host.go:771: 	case <-time.After(time.Second):
worker_admission_host.go:772: 	}
worker_admission_host.go:773: 	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
worker_admission_host.go:774: 	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
worker_admission_host.go:775: 		return errors.New("ci.worker_tunnel_unavailable")
worker_admission_host.go:776: 	}
worker_admission_host.go:777: 	return nil
worker_admission_host.go:778: }
worker_admission_host.go:779: func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.Context) error) {
worker_admission_host.go:780: 	defer c.Close()
worker_admission_host.go:781: 	if err := check(ctx); err != nil {
worker_admission_host.go:782: 		return
worker_admission_host.go:783: 	}
worker_admission_host.go:784: 	up, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ControlPort), 5*time.Second)
worker_admission_host.go:785: 	if err != nil {
worker_admission_host.go:786: 		return
worker_admission_host.go:787: 	}
worker_admission_host.go:788: 	defer up.Close()
worker_admission_host.go:789: 	b.mu.Lock()
worker_admission_host.go:790: 	if b.listener == nil {
worker_admission_host.go:791: 		b.mu.Unlock()
worker_admission_host.go:792: 		return
worker_admission_host.go:793: 	}
worker_admission_host.go:794: 	b.connections[c] = true
worker_admission_host.go:795: 	b.connections[up] = true
worker_admission_host.go:796: 	b.mu.Unlock()
worker_admission_host.go:797: 	defer func() { b.mu.Lock(); delete(b.connections, c); delete(b.connections, up); b.mu.Unlock() }()
worker_admission_host.go:798: 	done := make(chan struct{})
worker_admission_host.go:799: 	go func() { _, _ = io.Copy(up, c); _ = up.Close(); close(done) }()
worker_admission_host.go:800: 	_, _ = io.Copy(c, up)
worker_admission_host.go:801: 	_ = c.Close()
worker_admission_host.go:802: 	<-done
worker_admission_host.go:803: }
worker_admission_host.go:804: func (b *hostWorker) Enable(ctx context.Context) error {
worker_admission_host.go:805: 	return b.enable(ctx, b.Check)
worker_admission_host.go:806: }
worker_admission_host.go:807: 
worker_admission_host.go:808: // The check argument isolates storage hardware in fixtures; production always
worker_admission_host.go:809: // supplies Check, including the provider metadata and complete venue checks.
worker_admission_host.go:810: func (b *hostWorker) enable(ctx context.Context, check func(context.Context) error) error {
worker_admission_host.go:811: 	if err := b.awaitAuthentication(ctx); err != nil {
worker_admission_host.go:812: 		return err
worker_admission_host.go:813: 	}
worker_admission_host.go:814: 	// The bounded authentication wait must not make earlier admission checks stale.
worker_admission_host.go:815: 	if err := check(ctx); err != nil {
worker_admission_host.go:816: 		return err
worker_admission_host.go:817: 	}
worker_admission_host.go:818: 	return b.pause(ctx, false)
worker_admission_host.go:819: }
worker_admission_host.go:820: 
worker_admission_host.go:821: func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
worker_admission_host.go:822: 	if b.transportOpened.IsZero() {
worker_admission_host.go:823: 		return errors.New("ci.worker_transport_not_opened")
worker_admission_host.go:824: 	}
worker_admission_host.go:825: 	// Woodpecker 3.18.1 updates last_contact only after authenticated
worker_admission_host.go:826: 	// ReportHealth, normally every ten seconds. Require a newer heartbeat,
worker_admission_host.go:827: 	// while paused, rather than accepting historical registration metadata.
worker_admission_host.go:828: 	bounded, cancel := context.WithTimeout(ctx, 45*time.Second)
worker_admission_host.go:829: 	defer cancel()
worker_admission_host.go:830: 	for {
worker_admission_host.go:831: 		var actual struct {
worker_admission_host.go:832: 			ID          int64 `json:"id"`
worker_admission_host.go:833: 			Paused      bool  `json:"no_schedule"`
worker_admission_host.go:834: 			LastContact int64 `json:"last_contact"`
worker_admission_host.go:835: 		}
worker_admission_host.go:836: 		if err := b.api(bounded, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &actual); err != nil {
worker_admission_host.go:837: 			return err
worker_admission_host.go:838: 		}
worker_admission_host.go:839: 		if actual.ID != b.p.AgentID || !actual.Paused {
worker_admission_host.go:840: 			return errors.New("ci.worker_authentication_pause_mismatch")
worker_admission_host.go:841: 		}
worker_admission_host.go:842: 		now := time.Now().Unix()
worker_admission_host.go:843: 		if actual.LastContact > b.transportOpened.Unix() && actual.LastContact <= now && now-actual.LastContact <= 15 {
worker_admission_host.go:844: 			return nil
worker_admission_host.go:845: 		}
worker_admission_host.go:846: 		select {
worker_admission_host.go:847: 		case <-bounded.Done():
worker_admission_host.go:848: 			if ctx.Err() != nil {
worker_admission_host.go:849: 				return ctx.Err()
worker_admission_host.go:850: 			}
worker_admission_host.go:851: 			return errors.New("ci.worker_authenticated_heartbeat_unavailable")
worker_admission_host.go:852: 		case <-time.After(time.Second):
worker_admission_host.go:853: 		}
worker_admission_host.go:854: 	}
worker_admission_host.go:855: }
worker_admission_host.go:856: func (b *hostWorker) Quiescent(ctx context.Context) error {
worker_admission_host.go:857: 	// Repository-filtered venue: no running container can be discarded merely
worker_admission_host.go:858: 	// because the provider lost its matching execution record.
worker_admission_host.go:859: 	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
worker_admission_host.go:860: 	if err != nil {
worker_admission_host.go:861: 		return err
worker_admission_host.go:862: 	}
worker_admission_host.go:863: 	if out != "" {
worker_admission_host.go:864: 		return errors.New("ci.worker_guest_execution_unresolved")
worker_admission_host.go:865: 	}
worker_admission_host.go:866: 	// Inventory covers EVERY admitted repository: quiescence of one member
worker_admission_host.go:867: 	// never proves quiescence of the set.
worker_admission_host.go:868: 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
worker_admission_host.go:869: 	if b.next != nil {
worker_admission_host.go:870: 		repositories = append(repositories, b.next.admittedRepositories()...)
worker_admission_host.go:871: 	}
worker_admission_host.go:872: 	if b.previous != nil {
worker_admission_host.go:873: 		repositories = append(repositories, b.previous.admittedRepositories()...)
worker_admission_host.go:874: 	}
worker_admission_host.go:875: 	seen := map[WorkerRepository]bool{}
worker_admission_host.go:876: 	for _, admitted := range repositories {
worker_admission_host.go:877: 		if seen[admitted] {
worker_admission_host.go:878: 			continue
worker_admission_host.go:879: 		}
worker_admission_host.go:880: 		seen[admitted] = true
worker_admission_host.go:881: 		if err := b.repositoryInventory(ctx, admitted); err != nil {
worker_admission_host.go:882: 			return err
worker_admission_host.go:883: 		}
worker_admission_host.go:884: 	}
worker_admission_host.go:885: 	return nil
worker_admission_host.go:886: }
worker_admission_host.go:887: 
worker_admission_host.go:888: func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
worker_admission_host.go:889: 	for page := 1; page <= 20; page++ {
worker_admission_host.go:890: 		var runs []ServerPipeline
worker_admission_host.go:891: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
worker_admission_host.go:892: 			return err
worker_admission_host.go:893: 		}
worker_admission_host.go:894: 		for _, r := range runs {
worker_admission_host.go:895: 			switch r.Status {
worker_admission_host.go:896: 			case "success", "failure", "error", "canceled", "killed":
worker_admission_host.go:897: 			case "pending":
worker_admission_host.go:898: 				var detail ServerPipeline
worker_admission_host.go:899: 				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
worker_admission_host.go:900: 					return err
worker_admission_host.go:901: 				}
worker_admission_host.go:902: 				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
worker_admission_host.go:903: 					return errors.New("ci.worker_pending_execution_unresolved")
worker_admission_host.go:904: 				}
worker_admission_host.go:905: 			default:
worker_admission_host.go:906: 				return errors.New("ci.worker_provider_execution_unresolved")
worker_admission_host.go:907: 			}
worker_admission_host.go:908: 		}
worker_admission_host.go:909: 		if len(runs) < 50 {
worker_admission_host.go:910: 			return nil
worker_admission_host.go:911: 		}
worker_admission_host.go:912: 	}
worker_admission_host.go:913: 	return errors.New("ci.worker_inventory_requires_reconciliation")
worker_admission_host.go:914: }
worker_admission_host.go:915: 
worker_admission_host.go:916: func workerPipelineUnassigned(p ServerPipeline) bool {
worker_admission_host.go:917: 	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
worker_admission_host.go:918: 		return false
worker_admission_host.go:919: 	}
worker_admission_host.go:920: 	for _, w := range p.Workflows {
worker_admission_host.go:921: 		if w.AgentID != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
worker_admission_host.go:922: 			return false
worker_admission_host.go:923: 		}
worker_admission_host.go:924: 	}
worker_admission_host.go:925: 	return true
worker_admission_host.go:926: }
worker_admission_host.go:927: 
worker_admission_host.go:928: type workerBuffer struct{ bytes.Buffer }
worker_admission_host.go:929: 
worker_admission_host.go:930: func (b *workerBuffer) Write(p []byte) (int, error) {
worker_admission_host.go:931: 	if b.Len()+len(p) > 1<<20 {
worker_admission_host.go:932: 		return 0, errors.New("ci.worker_observation_limit")
worker_admission_host.go:933: 	}
worker_admission_host.go:934: 	return b.Buffer.Write(p)
worker_admission_host.go:935: }
````

## worker_live_preconditions_test.go

SHA256 6fab608783898a701c9759d423aa097d2bb1a07843203c0388da455874abe32f; bytes 8997. Line references below refer to this exact retained file.

````text
worker_live_preconditions_test.go:1: package localci
worker_live_preconditions_test.go:2: 
worker_live_preconditions_test.go:3: import (
worker_live_preconditions_test.go:4: 	"context"
worker_live_preconditions_test.go:5: 	"encoding/json"
worker_live_preconditions_test.go:6: 	"errors"
worker_live_preconditions_test.go:7: 	"fmt"
worker_live_preconditions_test.go:8: 	"io"
worker_live_preconditions_test.go:9: 	"net"
worker_live_preconditions_test.go:10: 	"net/http"
worker_live_preconditions_test.go:11: 	"os"
worker_live_preconditions_test.go:12: 	"strings"
worker_live_preconditions_test.go:13: 	"sync"
worker_live_preconditions_test.go:14: 	"testing"
worker_live_preconditions_test.go:15: 	"time"
worker_live_preconditions_test.go:16: )
worker_live_preconditions_test.go:17: 
worker_live_preconditions_test.go:18: // Use production claim persistence and cleanup, with all live boundaries
worker_live_preconditions_test.go:19: // replaced by the admission probe. This characterizes F-14 without a venue.
worker_live_preconditions_test.go:20: type persistedAdmissionProbe struct {
worker_live_preconditions_test.go:21: 	*admissionProbe
worker_live_preconditions_test.go:22: 	host *hostWorker
worker_live_preconditions_test.go:23: 	t    *testing.T
worker_live_preconditions_test.go:24: }
worker_live_preconditions_test.go:25: 
worker_live_preconditions_test.go:26: func (p *persistedAdmissionProbe) Claim(ctx context.Context) error {
worker_live_preconditions_test.go:27: 	if err := p.host.Claim(ctx); err != nil {
worker_live_preconditions_test.go:28: 		return err
worker_live_preconditions_test.go:29: 	}
worker_live_preconditions_test.go:30: 	if _, err := os.Stat(p.host.ownerPath()); err != nil {
worker_live_preconditions_test.go:31: 		p.t.Fatal(err)
worker_live_preconditions_test.go:32: 	}
worker_live_preconditions_test.go:33: 	return p.admissionProbe.Claim(ctx)
worker_live_preconditions_test.go:34: }
worker_live_preconditions_test.go:35: 
worker_live_preconditions_test.go:36: func (p *persistedAdmissionProbe) ReleaseOwnership(ctx context.Context) error {
worker_live_preconditions_test.go:37: 	if err := p.host.ReleaseOwnership(ctx); err != nil {
worker_live_preconditions_test.go:38: 		return err
worker_live_preconditions_test.go:39: 	}
worker_live_preconditions_test.go:40: 	return p.admissionProbe.ReleaseOwnership(ctx)
worker_live_preconditions_test.go:41: }
worker_live_preconditions_test.go:42: 
worker_live_preconditions_test.go:43: func TestWorkerCleanServeStopReleasesPersistedClaim(t *testing.T) {
worker_live_preconditions_test.go:44: 	ctx, cancel := context.WithCancel(context.Background())
worker_live_preconditions_test.go:45: 	defer cancel()
worker_live_preconditions_test.go:46: 	store, policy, _ := transitionFixture(t, t.TempDir())
worker_live_preconditions_test.go:47: 	p := &persistedAdmissionProbe{
worker_live_preconditions_test.go:48: 		admissionProbe: &admissionProbe{cancel: cancel},
worker_live_preconditions_test.go:49: 		host:           &hostWorker{s: store, p: policy},
worker_live_preconditions_test.go:50: 		t:              t,
worker_live_preconditions_test.go:51: 	}
worker_live_preconditions_test.go:52: 	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
worker_live_preconditions_test.go:53: 		t.Fatal(err)
worker_live_preconditions_test.go:54: 	}
worker_live_preconditions_test.go:55: 	if _, err := os.Stat(p.host.ownerPath()); !errors.Is(err, os.ErrNotExist) {
worker_live_preconditions_test.go:56: 		t.Fatalf("clean stop retained owner: %v", err)
worker_live_preconditions_test.go:57: 	}
worker_live_preconditions_test.go:58: 	if p.claimed || len(p.states) == 0 || p.states[len(p.states)-1].State != "STOPPED" {
worker_live_preconditions_test.go:59: 		t.Fatalf("clean stop state: %+v", p.states)
worker_live_preconditions_test.go:60: 	}
worker_live_preconditions_test.go:61: }
worker_live_preconditions_test.go:62: 
worker_live_preconditions_test.go:63: // Intercept only provider agent reads; repositories still use the private TLS provider.
worker_live_preconditions_test.go:64: type unregisteredAgentTransport struct {
worker_live_preconditions_test.go:65: 	delegate http.RoundTripper
worker_live_preconditions_test.go:66: 	record   map[string]any
worker_live_preconditions_test.go:67: }
worker_live_preconditions_test.go:68: 
worker_live_preconditions_test.go:69: func (r unregisteredAgentTransport) RoundTrip(req *http.Request) (*http.Response, error) {
worker_live_preconditions_test.go:70: 	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
worker_live_preconditions_test.go:71: 		raw, _ := json.Marshal(r.record)
worker_live_preconditions_test.go:72: 		return &http.Response{StatusCode: http.StatusOK, Header: make(http.Header), Request: req,
worker_live_preconditions_test.go:73: 			Body: io.NopCloser(strings.NewReader(string(raw)))}, nil
worker_live_preconditions_test.go:74: 	}
worker_live_preconditions_test.go:75: 	return r.delegate.RoundTrip(req)
worker_live_preconditions_test.go:76: }
worker_live_preconditions_test.go:77: func freshAgentRecord() map[string]any {
worker_live_preconditions_test.go:78: 	return map[string]any{"id": 1, "no_schedule": true, "version": "", "platform": "", "backend": "", "capacity": 0, "custom_labels": nil, "last_contact": 0}
worker_live_preconditions_test.go:79: }
worker_live_preconditions_test.go:80: func TestWorkerFirstCheckAcceptsNeverConnectedAgent(t *testing.T) {
worker_live_preconditions_test.go:81: 	b := newMigrationHostFixture(t)
worker_live_preconditions_test.go:82: 	b.next, b.previous = nil, nil
worker_live_preconditions_test.go:83: 	b.reserved, b.paused = true, true
worker_live_preconditions_test.go:84: 	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport, record: freshAgentRecord()}
worker_live_preconditions_test.go:85: 	if err := b.Prepare(context.Background()); err != nil {
worker_live_preconditions_test.go:86: 		t.Fatal(err)
worker_live_preconditions_test.go:87: 	}
worker_live_preconditions_test.go:88: 	if err := b.Check(context.Background()); err != nil {
worker_live_preconditions_test.go:89: 		t.Fatal(err)
worker_live_preconditions_test.go:90: 	}
worker_live_preconditions_test.go:91: 	if b.registered || !b.paused {
worker_live_preconditions_test.go:92: 		t.Fatal("check changed registration or scheduling")
worker_live_preconditions_test.go:93: 	}
worker_live_preconditions_test.go:94: 	// Metadata deferral must still execute the guest running-identity check.
worker_live_preconditions_test.go:95: 	if err := os.WriteFile(b.p.SSH.Path, []byte("tampered"), 0700); err != nil {
worker_live_preconditions_test.go:96: 		t.Fatal(err)
worker_live_preconditions_test.go:97: 	}
worker_live_preconditions_test.go:98: 	if err := b.Check(context.Background()); err == nil {
worker_live_preconditions_test.go:99: 		t.Fatal("fresh metadata bypassed host pin")
worker_live_preconditions_test.go:100: 	}
worker_live_preconditions_test.go:101: }
worker_live_preconditions_test.go:102: func TestWorkerFirstCheckRefusesPartialAgent(t *testing.T) {
worker_live_preconditions_test.go:103: 	for _, tc := range []struct {
worker_live_preconditions_test.go:104: 		name, key string
worker_live_preconditions_test.go:105: 		value     any
worker_live_preconditions_test.go:106: 	}{
worker_live_preconditions_test.go:107: 		{"unpaused", "no_schedule", false}, {"version", "version", "3.18.1"},
worker_live_preconditions_test.go:108: 		{"platform", "platform", "linux/arm64"}, {"backend", "backend", "docker"},
worker_live_preconditions_test.go:109: 		{"capacity", "capacity", 1}, {"labels", "custom_labels", map[string]string{"repo": "owner/repo"}},
worker_live_preconditions_test.go:110: 		{"contact", "last_contact", 1}, {"identity", "id", 2},
worker_live_preconditions_test.go:111: 	} {
worker_live_preconditions_test.go:112: 		t.Run(tc.name, func(t *testing.T) {
worker_live_preconditions_test.go:113: 			b := newMigrationHostFixture(t)
worker_live_preconditions_test.go:114: 			b.next, b.previous = nil, nil
worker_live_preconditions_test.go:115: 			b.reserved, b.paused = true, true
worker_live_preconditions_test.go:116: 			record := freshAgentRecord()
worker_live_preconditions_test.go:117: 			record[tc.key] = tc.value
worker_live_preconditions_test.go:118: 			b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport, record: record}
worker_live_preconditions_test.go:119: 			if err := b.Check(context.Background()); err == nil || err.Error() != "ci.worker_agent_mismatch" {
worker_live_preconditions_test.go:120: 				t.Fatalf("partial agent: %v", err)
worker_live_preconditions_test.go:121: 			}
worker_live_preconditions_test.go:122: 		})
worker_live_preconditions_test.go:123: 	}
worker_live_preconditions_test.go:124: }
worker_live_preconditions_test.go:125: 
worker_live_preconditions_test.go:126: // Hardware adapters retain production Serve, checkVenue, proxy and Enable.
worker_live_preconditions_test.go:127: // Provider metadata changes only when bytes reach the upstream side of proxy.
worker_live_preconditions_test.go:128: type freshServeProbe struct {
worker_live_preconditions_test.go:129: 	*migrationHostFixture
worker_live_preconditions_test.go:130: 	provider *freshServeTransport
worker_live_preconditions_test.go:131: 	cancel   context.CancelFunc
worker_live_preconditions_test.go:132: 	states   []WorkerAdmissionState
worker_live_preconditions_test.go:133: 	control  net.Listener
worker_live_preconditions_test.go:134: }
worker_live_preconditions_test.go:135: type freshServeTransport struct {
worker_live_preconditions_test.go:136: 	delegate                 http.RoundTripper
worker_live_preconditions_test.go:137: 	mu                       sync.Mutex
worker_live_preconditions_test.go:138: 	populated, paused, wrong bool
worker_live_preconditions_test.go:139: 	labels                   map[string]string
worker_live_preconditions_test.go:140: 	strictChecks             int
worker_live_preconditions_test.go:141: 	enabled                  bool
worker_live_preconditions_test.go:142: }
worker_live_preconditions_test.go:143: 
worker_live_preconditions_test.go:144: func (r *freshServeTransport) RoundTrip(req *http.Request) (*http.Response, error) {
worker_live_preconditions_test.go:145: 	if req.URL.Path != "/api/agents/1" {
worker_live_preconditions_test.go:146: 		return r.delegate.RoundTrip(req)
worker_live_preconditions_test.go:147: 	}
worker_live_preconditions_test.go:148: 	r.mu.Lock()
worker_live_preconditions_test.go:149: 	defer r.mu.Unlock()
worker_live_preconditions_test.go:150: 	if req.Method == http.MethodPatch {
worker_live_preconditions_test.go:151: 		var patch map[string]bool
worker_live_preconditions_test.go:152: 		if err := json.NewDecoder(req.Body).Decode(&patch); err != nil {
worker_live_preconditions_test.go:153: 			return nil, err
worker_live_preconditions_test.go:154: 		}
worker_live_preconditions_test.go:155: 		if !patch["no_schedule"] {
worker_live_preconditions_test.go:156: 			if !r.populated || r.wrong || r.strictChecks == 0 {
worker_live_preconditions_test.go:157: 				return nil, fmt.Errorf("enabled before strict check")
worker_live_preconditions_test.go:158: 			}
worker_live_preconditions_test.go:159: 			r.enabled = true
worker_live_preconditions_test.go:160: 		}
worker_live_preconditions_test.go:161: 		r.paused = patch["no_schedule"]
worker_live_preconditions_test.go:162: 	}
worker_live_preconditions_test.go:163: 	record := freshAgentRecord()
worker_live_preconditions_test.go:164: 	record["no_schedule"] = r.paused
worker_live_preconditions_test.go:165: 	if r.populated {
worker_live_preconditions_test.go:166: 		record["version"], record["platform"], record["backend"], record["capacity"] = "3.18.1", "linux/arm64", "docker", 1
worker_live_preconditions_test.go:167: 		record["custom_labels"], record["last_contact"] = r.labels, time.Now().Unix()
worker_live_preconditions_test.go:168: 	}
worker_live_preconditions_test.go:169: 	raw, _ := json.Marshal(record)
worker_live_preconditions_test.go:170: 	return &http.Response{StatusCode: 200, Header: make(http.Header), Request: req, Body: io.NopCloser(strings.NewReader(string(raw)))}, nil
worker_live_preconditions_test.go:171: }
worker_live_preconditions_test.go:172: func (p *freshServeProbe) Check(ctx context.Context) error {
worker_live_preconditions_test.go:173: 	err := p.migrationHostFixture.Check(ctx)
worker_live_preconditions_test.go:174: 	p.provider.mu.Lock()
worker_live_preconditions_test.go:175: 	defer p.provider.mu.Unlock()
worker_live_preconditions_test.go:176: 	if err == nil && p.provider.populated {
worker_live_preconditions_test.go:177: 		p.provider.strictChecks++
worker_live_preconditions_test.go:178: 	}
worker_live_preconditions_test.go:179: 	return err
worker_live_preconditions_test.go:180: }
worker_live_preconditions_test.go:181: func (p *freshServeProbe) Enable(ctx context.Context) error { return p.hostWorker.enable(ctx, p.Check) }
worker_live_preconditions_test.go:182: func (p *freshServeProbe) Record(ctx context.Context, state WorkerAdmissionState) error {
worker_live_preconditions_test.go:183: 	p.states = append(p.states, state)
worker_live_preconditions_test.go:184: 	if state.State == "ENABLED" {
worker_live_preconditions_test.go:185: 		p.cancel()
worker_live_preconditions_test.go:186: 	}
worker_live_preconditions_test.go:187: 	return p.hostWorker.Record(ctx, state)
worker_live_preconditions_test.go:188: }
worker_live_preconditions_test.go:189: func (p *freshServeProbe) OpenTransport(ctx context.Context, check func(context.Context) error) error {
worker_live_preconditions_test.go:190: 	ln := p.control
worker_live_preconditions_test.go:191: 	var err error
worker_live_preconditions_test.go:192: 	defer ln.Close()
worker_live_preconditions_test.go:193: 	p.transportOpened = time.Now().Add(-2 * time.Second)
worker_live_preconditions_test.go:194: 	p.hostWorker.mu.Lock()
worker_live_preconditions_test.go:195: 	p.listener = ln
worker_live_preconditions_test.go:196: 	p.connections = map[net.Conn]bool{}
worker_live_preconditions_test.go:197: 	p.hostWorker.mu.Unlock()
worker_live_preconditions_test.go:198: 	defer func() { p.hostWorker.mu.Lock(); p.listener = nil; p.hostWorker.mu.Unlock() }()
worker_live_preconditions_test.go:199: 	done := make(chan error, 1)
worker_live_preconditions_test.go:200: 	go func() {
worker_live_preconditions_test.go:201: 		c, e := ln.Accept()
worker_live_preconditions_test.go:202: 		if e != nil {
worker_live_preconditions_test.go:203: 			done <- e
worker_live_preconditions_test.go:204: 			return
worker_live_preconditions_test.go:205: 		}
worker_live_preconditions_test.go:206: 		defer c.Close()
worker_live_preconditions_test.go:207: 		c.SetDeadline(time.Now().Add(10 * time.Second))
worker_live_preconditions_test.go:208: 		var one [1]byte
worker_live_preconditions_test.go:209: 		if _, e = io.ReadFull(c, one[:]); e == nil {
worker_live_preconditions_test.go:210: 			p.provider.mu.Lock()
worker_live_preconditions_test.go:211: 			p.provider.populated = true
worker_live_preconditions_test.go:212: 			p.provider.mu.Unlock()
worker_live_preconditions_test.go:213: 			_, e = c.Write(one[:])
worker_live_preconditions_test.go:214: 		}
worker_live_preconditions_test.go:215: 		done <- e
worker_live_preconditions_test.go:216: 	}()
worker_live_preconditions_test.go:217: 	client, server := net.Pipe()
worker_live_preconditions_test.go:218: 	defer client.Close()
worker_live_preconditions_test.go:219: 	client.SetDeadline(time.Now().Add(10 * time.Second))
worker_live_preconditions_test.go:220: 	proxyDone := make(chan struct{})
worker_live_preconditions_test.go:221: 	go func() { p.proxy(ctx, server, check); close(proxyDone) }()
worker_live_preconditions_test.go:222: 	_, err = client.Write([]byte{1})
worker_live_preconditions_test.go:223: 	if err == nil {
worker_live_preconditions_test.go:224: 		var one [1]byte
worker_live_preconditions_test.go:225: 		_, err = io.ReadFull(client, one[:])
worker_live_preconditions_test.go:226: 	}
worker_live_preconditions_test.go:227: 	client.Close()
worker_live_preconditions_test.go:228: 	ln.Close()
worker_live_preconditions_test.go:229: 	upstreamErr := <-done
worker_live_preconditions_test.go:230: 	<-proxyDone
worker_live_preconditions_test.go:231: 	if err != nil {
worker_live_preconditions_test.go:232: 		return err
worker_live_preconditions_test.go:233: 	}
worker_live_preconditions_test.go:234: 	return upstreamErr
worker_live_preconditions_test.go:235: }
worker_live_preconditions_test.go:236: func TestWorkerFreshServeRegistersThroughProxy(t *testing.T) {
worker_live_preconditions_test.go:237: 	for _, wrong := range []bool{false, true} {
worker_live_preconditions_test.go:238: 		t.Run(fmt.Sprintf("wrong_labels_%t", wrong), func(t *testing.T) {
worker_live_preconditions_test.go:239: 			b := newMigrationHostFixture(t)
worker_live_preconditions_test.go:240: 			b.next, b.previous = nil, nil
worker_live_preconditions_test.go:241: 			if err := b.ReleaseOwnership(context.Background()); err != nil {
worker_live_preconditions_test.go:242: 				t.Fatal(err)
worker_live_preconditions_test.go:243: 			}
worker_live_preconditions_test.go:244: 			labels := map[string]string{}
worker_live_preconditions_test.go:245: 			for _, part := range strings.Split(b.p.Labels, ",") {
worker_live_preconditions_test.go:246: 				kv := strings.SplitN(part, "=", 2)
worker_live_preconditions_test.go:247: 				labels[kv[0]] = kv[1]
worker_live_preconditions_test.go:248: 			}
worker_live_preconditions_test.go:249: 			if wrong {
worker_live_preconditions_test.go:250: 				labels["repo"] = "unadmitted/repository"
worker_live_preconditions_test.go:251: 			}
worker_live_preconditions_test.go:252: 			provider := &freshServeTransport{delegate: b.client.Transport, paused: true, wrong: wrong, labels: labels}
worker_live_preconditions_test.go:253: 			b.client.Transport = provider
worker_live_preconditions_test.go:254: 			ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
worker_live_preconditions_test.go:255: 			defer cancel()
worker_live_preconditions_test.go:256: 			ln, err := net.Listen("tcp", "127.0.0.1:0")
worker_live_preconditions_test.go:257: 			if err != nil {
worker_live_preconditions_test.go:258: 				t.Fatal(err)
worker_live_preconditions_test.go:259: 			}
worker_live_preconditions_test.go:260: 			defer ln.Close()
worker_live_preconditions_test.go:261: 			b.p.ControlPort = ln.Addr().(*net.TCPAddr).Port
worker_live_preconditions_test.go:262: 			p := &freshServeProbe{migrationHostFixture: b, provider: provider, cancel: cancel, control: ln}
worker_live_preconditions_test.go:263: 			err = (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx)
worker_live_preconditions_test.go:264: 			enabled := false
worker_live_preconditions_test.go:265: 			for _, state := range p.states {
worker_live_preconditions_test.go:266: 				if state.State == "ENABLED" {
worker_live_preconditions_test.go:267: 					enabled = true
worker_live_preconditions_test.go:268: 				}
worker_live_preconditions_test.go:269: 			}
worker_live_preconditions_test.go:270: 			if wrong {
worker_live_preconditions_test.go:271: 				if err == nil || err.Error() != "ci.worker_repository_filter_mismatch" || enabled || provider.enabled {
worker_live_preconditions_test.go:272: 					t.Fatalf("wrong labels admitted: %v %+v", err, p.states)
worker_live_preconditions_test.go:273: 				}
worker_live_preconditions_test.go:274: 			} else if err != nil || !enabled || !provider.enabled || provider.strictChecks < 2 {
worker_live_preconditions_test.go:275: 				t.Fatalf("fresh Serve: %v %+v checks=%d", err, p.states, provider.strictChecks)
worker_live_preconditions_test.go:276: 			}
worker_live_preconditions_test.go:277: 		})
worker_live_preconditions_test.go:278: 	}
worker_live_preconditions_test.go:279: }
````

## passing-receipt.json

SHA256 8309015de0bd44bc9ad29c7180696042cc8f39da91f0b6cd9fad6fc0beba8395; bytes 1186. Line references below refer to this exact retained file.

````text
passing-receipt.json:1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"6ccad1a5c4c688bad2d44964dfd8804fba83b797ff6074851d5394f419f5df84","plan_id":"ci-registration-r12-5052965b-v2","plan_digest":"2364c2655823c4dfd00ef9d18f0538f5f31a54f5b8c56c4d49cb9142cca3b49f","repository":"rodriveracom/zero-employee","head_sha":"5052965b0572f5f42ec6d89f7dc4a04ce404f154","base_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","source_digest":"fded19a8861f95d837c6257e9731cc7d6605a737d7a0393fc48bb8801826fef8","generation":"registrationr12v2","created_at":"2026-09-20T12:00:32.399152Z"},"plan_digest":"2364c2655823c4dfd00ef9d18f0538f5f31a54f5b8c56c4d49cb9142cca3b49f","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-20T12:00:32.644118Z","completed_at":"2026-09-20T12:06:35.07305Z","log_digest":"92baef444809d717196bf1e7e1d50c6d2bb1e3783abc9d05a95e71027b36ba94","log_bytes":23620,"signature":"aVyRHAFVUcvp9lc2ILZkh8+Bh8b+LWWXo3eR23u2qteBh+5imZUm/U22G/Q+4lnxSJc6dRAq9JhHJRlLO1KEDA=="}
````

## passing-full-gate.log

SHA256 92baef444809d717196bf1e7e1d50c6d2bb1e3783abc9d05a95e71027b36ba94; bytes 23620. Line references below refer to this exact retained file.

````text
passing-full-gate.log:1: Note: switching to '5052965b0572f5f42ec6d89f7dc4a04ce404f154'.
passing-full-gate.log:2: 
passing-full-gate.log:3: You are in 'detached HEAD' state. You can look around, make experimental
passing-full-gate.log:4: changes and commit them, and you can discard any commits you make in this
passing-full-gate.log:5: state without impacting any branches by switching back to a branch.
passing-full-gate.log:6: 
passing-full-gate.log:7: If you want to create a new branch to retain commits you create, you may
passing-full-gate.log:8: do so (now or later) by using -c with the switch command. Example:
passing-full-gate.log:9: 
passing-full-gate.log:10:   git switch -c <new-branch-name>
passing-full-gate.log:11: 
passing-full-gate.log:12: Or undo this operation with:
passing-full-gate.log:13: 
passing-full-gate.log:14:   git switch -
passing-full-gate.log:15: 
passing-full-gate.log:16: Turn off this advice by setting config variable advice.detachedHead to false
passing-full-gate.log:17: 
passing-full-gate.log:18: # workflow
passing-full-gate.log:19: [verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
passing-full-gate.log:20: [verification:L1:0s] + test ! -e /var/run/docker.sock
passing-full-gate.log:21: [verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
passing-full-gate.log:22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "5052965b0572f5f42ec6d89f7dc4a04ce404f154"
passing-full-gate.log:23: [verification:L4:0s] + git update-ref refs/remotes/origin/main aa59e0440963e09e66784baf53d285c1fe13b36d
passing-full-gate.log:24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
passing-full-gate.log:25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
passing-full-gate.log:26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=1 -v ./internal/localci -run "^TestWorker(CleanServeStopReleasesPersistedClaim|FirstCheckAcceptsNeverConnectedAgent|FirstCheckRefusesPartialAgent|FreshServeRegistersThroughProxy)$"; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; test -z "$(git status --porcelain)"'
passing-full-gate.log:27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
passing-full-gate.log:28: [verification:L9:12s] === RUN   TestWorkerCleanServeStopReleasesPersistedClaim
passing-full-gate.log:29: [verification:L10:12s] --- PASS: TestWorkerCleanServeStopReleasesPersistedClaim (0.01s)
passing-full-gate.log:30: [verification:L11:12s] === RUN   TestWorkerFirstCheckAcceptsNeverConnectedAgent
passing-full-gate.log:31: [verification:L12:12s] --- PASS: TestWorkerFirstCheckAcceptsNeverConnectedAgent (0.05s)
passing-full-gate.log:32: [verification:L13:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent
passing-full-gate.log:33: [verification:L14:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/unpaused
passing-full-gate.log:34: [verification:L15:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/version
passing-full-gate.log:35: [verification:L16:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/platform
passing-full-gate.log:36: [verification:L17:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/backend
passing-full-gate.log:37: [verification:L18:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/capacity
passing-full-gate.log:38: [verification:L19:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/labels
passing-full-gate.log:39: [verification:L20:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/contact
passing-full-gate.log:40: [verification:L21:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/identity
passing-full-gate.log:41: [verification:L22:12s] --- PASS: TestWorkerFirstCheckRefusesPartialAgent (0.07s)
passing-full-gate.log:42: [verification:L23:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/unpaused (0.01s)
passing-full-gate.log:43: [verification:L24:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/version (0.01s)
passing-full-gate.log:44: [verification:L25:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/platform (0.01s)
passing-full-gate.log:45: [verification:L26:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/backend (0.01s)
passing-full-gate.log:46: [verification:L27:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/capacity (0.01s)
passing-full-gate.log:47: [verification:L28:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/labels (0.01s)
passing-full-gate.log:48: [verification:L29:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/contact (0.01s)
passing-full-gate.log:49: [verification:L30:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/identity (0.01s)
passing-full-gate.log:50: [verification:L31:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy
passing-full-gate.log:51: [verification:L32:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy/wrong_labels_false
passing-full-gate.log:52: [verification:L33:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy/wrong_labels_true
passing-full-gate.log:53: [verification:L34:13s] --- PASS: TestWorkerFreshServeRegistersThroughProxy (0.29s)
passing-full-gate.log:54: [verification:L35:13s]     --- PASS: TestWorkerFreshServeRegistersThroughProxy/wrong_labels_false (0.17s)
passing-full-gate.log:55: [verification:L36:13s]     --- PASS: TestWorkerFreshServeRegistersThroughProxy/wrong_labels_true (0.12s)
passing-full-gate.log:56: [verification:L37:13s] PASS
passing-full-gate.log:57: [verification:L38:14s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	1.434s
passing-full-gate.log:58: [verification:L39:14s] go: downloading gopkg.in/yaml.v3 v3.0.1
passing-full-gate.log:59: [verification:L40:17s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	1.845s
passing-full-gate.log:60: [verification:L41:17s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
passing-full-gate.log:61: [verification:L42:18s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
passing-full-gate.log:62: [verification:L43:18s] go: downloading modernc.org/sqlite v1.57.0
passing-full-gate.log:63: [verification:L44:18s] go: downloading github.com/mattn/go-isatty v0.0.24
passing-full-gate.log:64: [verification:L45:18s] go: downloading github.com/google/uuid v1.6.0
passing-full-gate.log:65: [verification:L46:18s] go: downloading golang.org/x/text v0.14.0
passing-full-gate.log:66: [verification:L47:23s] go: downloading modernc.org/libc v1.74.4
passing-full-gate.log:67: [verification:L48:25s] go: downloading github.com/dustin/go-humanize v1.0.1
passing-full-gate.log:68: [verification:L49:25s] go: downloading modernc.org/mathutil v1.7.1
passing-full-gate.log:69: [verification:L50:25s] go: downloading modernc.org/memory v1.11.0
passing-full-gate.log:70: [verification:L51:25s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
passing-full-gate.log:71: [verification:L52:44s] project registry valid
passing-full-gate.log:72: [verification:L53:44s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
passing-full-gate.log:73: [verification:L54:44s]   zeo-app: PLANNED (verify-app)
passing-full-gate.log:74: [verification:L55:44s] [34mRunning Go Unit 1 gate...(B[m
passing-full-gate.log:75: [verification:L56:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	37.361s
passing-full-gate.log:76: [verification:L57:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
passing-full-gate.log:77: [verification:L58:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.032s
passing-full-gate.log:78: [verification:L59:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.027s
passing-full-gate.log:79: [verification:L60:105s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
passing-full-gate.log:80: [verification:L61:105s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
passing-full-gate.log:81: [verification:L62:105s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
passing-full-gate.log:82: [verification:L63:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.070s
passing-full-gate.log:83: [verification:L64:105s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
passing-full-gate.log:84: [verification:L65:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.027s
passing-full-gate.log:85: [verification:L66:105s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
passing-full-gate.log:86: [verification:L67:105s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.023s
passing-full-gate.log:87: [verification:L68:105s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
passing-full-gate.log:88: [verification:L69:105s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.254s
passing-full-gate.log:89: [verification:L70:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.357s
passing-full-gate.log:90: [verification:L71:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.173s
passing-full-gate.log:91: [verification:L72:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.547s
passing-full-gate.log:92: [verification:L73:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.138s
passing-full-gate.log:93: [verification:L74:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.036s
passing-full-gate.log:94: [verification:L75:105s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	12.266s
passing-full-gate.log:95: [verification:L76:110s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.793s
passing-full-gate.log:96: [verification:L77:110s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.012s
passing-full-gate.log:97: [verification:L78:110s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
passing-full-gate.log:98: [verification:L79:110s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.750s
passing-full-gate.log:99: [verification:L80:110s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
passing-full-gate.log:100: [verification:L81:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	43.535s
passing-full-gate.log:101: [verification:L82:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.054s
passing-full-gate.log:102: [verification:L83:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.018s
passing-full-gate.log:103: [verification:L84:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.014s
passing-full-gate.log:104: [verification:L85:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.975s
passing-full-gate.log:105: [verification:L86:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.008s
passing-full-gate.log:106: [verification:L87:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.485s
passing-full-gate.log:107: [verification:L88:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.167s
passing-full-gate.log:108: [verification:L89:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	14.071s
passing-full-gate.log:109: [verification:L90:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.880s
passing-full-gate.log:110: [verification:L91:155s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
passing-full-gate.log:111: [verification:L92:155s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.020s
passing-full-gate.log:112: [verification:L93:156s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.015s
passing-full-gate.log:113: [verification:L94:159s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.269s
passing-full-gate.log:114: [verification:L95:159s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.025s
passing-full-gate.log:115: [verification:L96:159s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.096s
passing-full-gate.log:116: [verification:L97:160s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.008s
passing-full-gate.log:117: [verification:L98:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	59.616s
passing-full-gate.log:118: [verification:L99:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	4.277s
passing-full-gate.log:119: [verification:L100:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.041s
passing-full-gate.log:120: [verification:L101:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.417s
passing-full-gate.log:121: [verification:L102:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
passing-full-gate.log:122: [verification:L103:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	47.633s
passing-full-gate.log:123: [verification:L104:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	129.907s
passing-full-gate.log:124: [verification:L105:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.017s
passing-full-gate.log:125: [verification:L106:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.674s
passing-full-gate.log:126: [verification:L107:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.284s
passing-full-gate.log:127: [verification:L108:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.962s
passing-full-gate.log:128: [verification:L109:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.090s
passing-full-gate.log:129: [verification:L110:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.319s
passing-full-gate.log:130: [verification:L111:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
passing-full-gate.log:131: [verification:L112:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.442s
passing-full-gate.log:132: [verification:L113:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.024s
passing-full-gate.log:133: [verification:L114:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.036s
passing-full-gate.log:134: [verification:L115:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.099s
passing-full-gate.log:135: [verification:L116:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.085s
passing-full-gate.log:136: [verification:L117:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.012s
passing-full-gate.log:137: [verification:L118:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.017s
passing-full-gate.log:138: [verification:L119:348s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
passing-full-gate.log:139: [verification:L120:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
passing-full-gate.log:140: [verification:L121:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.550s
passing-full-gate.log:141: [verification:L122:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
passing-full-gate.log:142: [verification:L123:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.716s
passing-full-gate.log:143: [verification:L124:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.078s
passing-full-gate.log:144: [verification:L125:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.183s
passing-full-gate.log:145: [verification:L126:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	7.249s
passing-full-gate.log:146: [verification:L127:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.420s
passing-full-gate.log:147: [verification:L128:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.150s
passing-full-gate.log:148: [verification:L129:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.270s
passing-full-gate.log:149: [verification:L130:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.123s
passing-full-gate.log:150: [verification:L131:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.742s
passing-full-gate.log:151: [verification:L132:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.024s
passing-full-gate.log:152: [verification:L133:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.608s
passing-full-gate.log:153: [verification:L134:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.062s
passing-full-gate.log:154: [verification:L135:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.097s
passing-full-gate.log:155: [verification:L136:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.318s
passing-full-gate.log:156: [verification:L137:348s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.525s
passing-full-gate.log:157: [verification:L138:360s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.449s
passing-full-gate.log:158: [verification:L139:360s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.170s
passing-full-gate.log:159: [verification:L140:360s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.922s
passing-full-gate.log:160: [verification:L141:360s] [32m=== make verify-go GREEN ===(B[m
passing-full-gate.log:161: [verification:L142:360s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
passing-full-gate.log:162: [verification:L143:360s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
passing-full-gate.log:163: [verification:L144:360s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
passing-full-gate.log:164: [verification:L145:360s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
passing-full-gate.log:165: [verification:L146:360s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
passing-full-gate.log:166: [verification:L147:360s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
passing-full-gate.log:167: [verification:L148:360s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
passing-full-gate.log:168: [verification:L149:360s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
passing-full-gate.log:169: [verification:L150:360s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
passing-full-gate.log:170: [verification:L151:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
passing-full-gate.log:171: [verification:L152:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
passing-full-gate.log:172: [verification:L153:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
passing-full-gate.log:173: [verification:L154:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
passing-full-gate.log:174: [verification:L155:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
passing-full-gate.log:175: [verification:L156:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
passing-full-gate.log:176: [verification:L157:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
passing-full-gate.log:177: [verification:L158:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
passing-full-gate.log:178: [verification:L159:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
passing-full-gate.log:179: [verification:L160:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
passing-full-gate.log:180: [verification:L161:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
passing-full-gate.log:181: [verification:L162:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
passing-full-gate.log:182: [verification:L163:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
passing-full-gate.log:183: [verification:L164:360s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
passing-full-gate.log:184: [verification:L165:360s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
passing-full-gate.log:185: [verification:L166:360s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
passing-full-gate.log:186: [verification:L167:360s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
passing-full-gate.log:187: [verification:L168:360s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
passing-full-gate.log:188: [verification:L169:360s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
passing-full-gate.log:189: [verification:L170:360s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
passing-full-gate.log:190: [verification:L171:360s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
passing-full-gate.log:191: [verification:L172:360s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
passing-full-gate.log:192: [verification:L173:360s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
passing-full-gate.log:193: [verification:L174:360s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
passing-full-gate.log:194: [verification:L175:360s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
passing-full-gate.log:195: [verification:L176:360s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
passing-full-gate.log:196: [verification:L177:360s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
passing-full-gate.log:197: [verification:L178:360s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
passing-full-gate.log:198: [verification:L179:360s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
passing-full-gate.log:199: [verification:L180:360s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
passing-full-gate.log:200: [verification:L181:360s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
passing-full-gate.log:201: [verification:L182:360s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
passing-full-gate.log:202: [verification:L183:360s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
passing-full-gate.log:203: [verification:L184:360s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
passing-full-gate.log:204: [verification:L185:360s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
passing-full-gate.log:205: [verification:L186:360s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
passing-full-gate.log:206: [verification:L187:360s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
passing-full-gate.log:207: [verification:L188:360s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
passing-full-gate.log:208: [verification:L189:360s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
passing-full-gate.log:209: [verification:L190:360s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
passing-full-gate.log:210: [verification:L191:360s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
passing-full-gate.log:211: [verification:L192:360s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
passing-full-gate.log:212: [verification:L193:360s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
passing-full-gate.log:213: [verification:L194:360s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
passing-full-gate.log:214: [verification:L195:360s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
passing-full-gate.log:215: [verification:L196:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
passing-full-gate.log:216: [verification:L197:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
passing-full-gate.log:217: [verification:L198:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
passing-full-gate.log:218: [verification:L199:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
passing-full-gate.log:219: [verification:L200:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
passing-full-gate.log:220: [verification:L201:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
passing-full-gate.log:221: [verification:L202:360s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
passing-full-gate.log:222: [verification:L203:360s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
passing-full-gate.log:223: [verification:L204:360s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
passing-full-gate.log:224: [verification:L205:361s] 
passing-full-gate.log:225: [verification:L206:361s] [32m=== make verify GREEN (registry + active projects) ===(B[m
passing-full-gate.log:226: 
````

## failed-receipt.json

SHA256 900182c62042ce2169ce90ce48d7ab91b34153842cd8fe04618e2aa11b95d531; bytes 1187. Line references below refer to this exact retained file.

````text
failed-receipt.json:1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"62bd9306ab579ee7385197d3c1b2a10bff8b40d2d6f8adf1da6f9d0cc97d9604","plan_id":"ci-registration-r12-d1e49bad-v1","plan_digest":"5fcc136fd7fdf9197f565e2951a557eeebd6fd082adc2cbc8f5941a589da6d11","repository":"rodriveracom/zero-employee","head_sha":"d1e49badec52383ef35d374eb1a6aa081c979b44","base_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","source_digest":"0c1bf5f7d001d6dfacceb32de54f3bca8040c7b5ee2a9d438e533dab2a4e8ce4","generation":"registrationr12v1","created_at":"2026-09-20T11:58:10.425679Z"},"plan_digest":"5fcc136fd7fdf9197f565e2951a557eeebd6fd082adc2cbc8f5941a589da6d11","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-20T11:58:10.682844Z","completed_at":"2026-09-20T11:58:24.043232Z","log_digest":"d54620da44d822c60693673a9567f965b7f7eaa37a3623037d5b0fe207defe41","log_bytes":10095,"signature":"w2tJ4HRRQqvItcOrjIHN+dHIwq2GBEqPoVlJMioa+FcP1FmjUHiLWg0A/i/kvOuzI4+t5426GiQl4kKueTZ3Ag=="}
````

## failed-full-gate.log

SHA256 d54620da44d822c60693673a9567f965b7f7eaa37a3623037d5b0fe207defe41; bytes 10095. Line references below refer to this exact retained file.

````text
failed-full-gate.log:1: Note: switching to 'd1e49badec52383ef35d374eb1a6aa081c979b44'.
failed-full-gate.log:2: 
failed-full-gate.log:3: You are in 'detached HEAD' state. You can look around, make experimental
failed-full-gate.log:4: changes and commit them, and you can discard any commits you make in this
failed-full-gate.log:5: state without impacting any branches by switching back to a branch.
failed-full-gate.log:6: 
failed-full-gate.log:7: If you want to create a new branch to retain commits you create, you may
failed-full-gate.log:8: do so (now or later) by using -c with the switch command. Example:
failed-full-gate.log:9: 
failed-full-gate.log:10:   git switch -c <new-branch-name>
failed-full-gate.log:11: 
failed-full-gate.log:12: Or undo this operation with:
failed-full-gate.log:13: 
failed-full-gate.log:14:   git switch -
failed-full-gate.log:15: 
failed-full-gate.log:16: Turn off this advice by setting config variable advice.detachedHead to false
failed-full-gate.log:17: 
failed-full-gate.log:18: # workflow
failed-full-gate.log:19: [verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
failed-full-gate.log:20: [verification:L1:0s] + test ! -e /var/run/docker.sock
failed-full-gate.log:21: [verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
failed-full-gate.log:22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "d1e49badec52383ef35d374eb1a6aa081c979b44"
failed-full-gate.log:23: [verification:L4:0s] + git update-ref refs/remotes/origin/main aa59e0440963e09e66784baf53d285c1fe13b36d
failed-full-gate.log:24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
failed-full-gate.log:25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
failed-full-gate.log:26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=1 -v ./internal/localci -run "^TestWorker(CleanServeStopReleasesPersistedClaim|FirstCheckAcceptsNeverConnectedAgent|FirstCheckRefusesPartialAgent|FreshServeRegistersThroughProxy)$"; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; test -z "$(git status --porcelain)"'
failed-full-gate.log:27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
failed-full-gate.log:28: [verification:L9:11s] === RUN   TestWorkerCleanServeStopReleasesPersistedClaim
failed-full-gate.log:29: [verification:L10:11s] --- PASS: TestWorkerCleanServeStopReleasesPersistedClaim (0.00s)
failed-full-gate.log:30: [verification:L11:11s] === RUN   TestWorkerFirstCheckAcceptsNeverConnectedAgent
failed-full-gate.log:31: [verification:L12:11s] --- PASS: TestWorkerFirstCheckAcceptsNeverConnectedAgent (0.05s)
failed-full-gate.log:32: [verification:L13:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent
failed-full-gate.log:33: [verification:L14:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/unpaused
failed-full-gate.log:34: [verification:L15:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/version
failed-full-gate.log:35: [verification:L16:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/platform
failed-full-gate.log:36: [verification:L17:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/backend
failed-full-gate.log:37: [verification:L18:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/capacity
failed-full-gate.log:38: [verification:L19:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/labels
failed-full-gate.log:39: [verification:L20:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/contact
failed-full-gate.log:40: [verification:L21:11s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/identity
failed-full-gate.log:41: [verification:L22:11s] --- PASS: TestWorkerFirstCheckRefusesPartialAgent (0.06s)
failed-full-gate.log:42: [verification:L23:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/unpaused (0.01s)
failed-full-gate.log:43: [verification:L24:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/version (0.01s)
failed-full-gate.log:44: [verification:L25:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/platform (0.01s)
failed-full-gate.log:45: [verification:L26:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/backend (0.01s)
failed-full-gate.log:46: [verification:L27:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/capacity (0.01s)
failed-full-gate.log:47: [verification:L28:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/labels (0.01s)
failed-full-gate.log:48: [verification:L29:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/contact (0.01s)
failed-full-gate.log:49: [verification:L30:11s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/identity (0.01s)
failed-full-gate.log:50: [verification:L31:11s] === RUN   TestWorkerFreshServeRegistersThroughProxy
failed-full-gate.log:51: [verification:L32:11s] === RUN   TestWorkerFreshServeRegistersThroughProxy/wrong_labels_false
failed-full-gate.log:52: [verification:L33:12s]     worker_live_preconditions_test.go:271: fresh Serve: io: read/write on closed pipe
failed-full-gate.log:53: [verification:L34:12s]         ci.worker_foreign_ownership [{State:PREPARING Reason: At:2026-09-20 11:58:23.386740548 +0000 UTC} {State:BLOCKED Reason:io: read/write on closed pipe
failed-full-gate.log:54: [verification:L35:12s]         ci.worker_foreign_ownership At:2026-09-20 11:58:23.439415614 +0000 UTC}] checks=0
failed-full-gate.log:55: [verification:L36:12s]     worker_migration_host_test.go:182: calls sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:56: [verification:L37:12s]         sudo systemctl daemon-reload; test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl stop zeo-woodpecker-agent.service; test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0
failed-full-gate.log:57: [verification:L38:12s]         test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; docker ps -q
failed-full-gate.log:58: [verification:L39:12s]         set -eu
failed-full-gate.log:59: [verification:L40:12s]         sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:60: [verification:L41:12s]         sudo systemctl daemon-reload; test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl start zeo-woodpecker-agent.service
failed-full-gate.log:61: [verification:L42:12s]         test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test "$worker_pid" -gt 1; sha256sum "/proc/$worker_pid/exe"
failed-full-gate.log:62: [verification:L43:12s]         sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:63: [verification:L44:12s]         sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD
failed-full-gate.log:64: [verification:L45:12s]         sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:65: [verification:L46:12s]         sudo systemctl daemon-reload; test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl stop zeo-woodpecker-agent.service; test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0
failed-full-gate.log:66: [verification:L47:12s]         test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; docker ps -q
failed-full-gate.log:67: [verification:L48:12s]         
failed-full-gate.log:68: [verification:L49:12s]     worker_migration_host_test.go:182: errors 
failed-full-gate.log:69: [verification:L50:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy/wrong_labels_true
failed-full-gate.log:70: [verification:L51:12s]     worker_live_preconditions_test.go:268: wrong labels admitted: io: read/write on closed pipe
failed-full-gate.log:71: [verification:L52:12s]         ci.worker_foreign_ownership [{State:PREPARING Reason: At:2026-09-20 11:58:23.466476419 +0000 UTC} {State:BLOCKED Reason:io: read/write on closed pipe
failed-full-gate.log:72: [verification:L53:12s]         ci.worker_foreign_ownership At:2026-09-20 11:58:23.519527735 +0000 UTC}]
failed-full-gate.log:73: [verification:L54:12s]     worker_migration_host_test.go:182: calls sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:74: [verification:L55:12s]         sudo systemctl daemon-reload; test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl stop zeo-woodpecker-agent.service; test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0
failed-full-gate.log:75: [verification:L56:12s]         test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; docker ps -q
failed-full-gate.log:76: [verification:L57:12s]         set -eu
failed-full-gate.log:77: [verification:L58:12s]         sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:78: [verification:L59:12s]         sudo systemctl daemon-reload; test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl start zeo-woodpecker-agent.service
failed-full-gate.log:79: [verification:L60:12s]         test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test "$worker_pid" -gt 1; sha256sum "/proc/$worker_pid/exe"
failed-full-gate.log:80: [verification:L61:12s]         sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:81: [verification:L62:12s]         sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD
failed-full-gate.log:82: [verification:L63:12s]         sha256sum '/home/worker/agent/bin/woodpecker-agent' '/home/worker/agent/agent.env' /etc/systemd/system/zeo-woodpecker-agent.service
failed-full-gate.log:83: [verification:L64:12s]         sudo systemctl daemon-reload; test -z "$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)"; sudo systemctl stop zeo-woodpecker-agent.service; test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0
failed-full-gate.log:84: [verification:L65:12s]         test "$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; docker ps -q
failed-full-gate.log:85: [verification:L66:12s]         
failed-full-gate.log:86: [verification:L67:12s]     worker_migration_host_test.go:182: errors 
failed-full-gate.log:87: [verification:L68:12s] --- FAIL: TestWorkerFreshServeRegistersThroughProxy (0.16s)
failed-full-gate.log:88: [verification:L69:12s]     --- FAIL: TestWorkerFreshServeRegistersThroughProxy/wrong_labels_false (0.08s)
failed-full-gate.log:89: [verification:L70:12s]     --- FAIL: TestWorkerFreshServeRegistersThroughProxy/wrong_labels_true (0.08s)
failed-full-gate.log:90: [verification:L71:12s] FAIL
failed-full-gate.log:91: [verification:L72:12s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/localci	0.280s
failed-full-gate.log:92: [verification:L73:12s] FAIL
failed-full-gate.log:93: uuid=01M2ZAWN9SR1RK5WESP5ERCX0Q: exit code 1
failed-full-gate.log:94: 
failed-full-gate.log:95: {"level":"fatal","error":"uuid=01M2ZAWN9SR1RK5WESP5ERCX0Q: exit code 1","time":"2026-09-20T12:58:23+01:00","message":"error running cli"}
````

## PROCEDURE-v2.md

SHA256 55ccf796b13db363fd7c9a0a831c80d868ff3828e310a42043c354f5a595f4c5; bytes 13354. Line references below refer to this exact retained file.

````text
PROCEDURE-v2.md:1: # CI-R9 — new org/runtime venue procedure, revision 2
PROCEDURE-v2.md:2: 
PROCEDURE-v2.md:3: **Created:** 2026-09-20 · **Status:** BLOCKED on the literal foreign-control-home refusal in R-13. R-12 candidate5052965b passed the isolated full gate; no operator block is ready for execution. This document revises the route only; it does not replace or silently modify consumed revision-1 scripts.
PROCEDURE-v2.md:4: 
PROCEDURE-v2.md:5: Rulings: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010 (R-9/R-10/R-11) and https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148 (R-12–R-15). The latter controls conflicts. R-13 clarification is requested at https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749655994. This revision voids the old v4→v5 transition and reconcile steps. No operator block has been executed. No action targets DuckTyper, its agent2, its service or its claim. Agent1 remains paused. The previously scratch-only v5 is superseded by the new lineage `org-runtime-worker-20260920-v1`, recorded in `supersession-v1.json`; no v5 installed.
PROCEDURE-v2.md:6: 
PROCEDURE-v2.md:7: ## Ground and chosen venue
PROCEDURE-v2.md:8: 
PROCEDURE-v2.md:9: - New volume: `/Volumes/ZeoOrg20260920`, new128GiB sparsebundle under `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`.
PROCEDURE-v2.md:10: - New Colima home: `/Volumes/ZeoOrg20260920/runtime-ci/colima`; profile `wp-linux-org`; VM hostname `colima-wp-linux-org`. Four CPUs,8GiB RAM,64GiB Docker data disk,20GiB root, no host mounts, no SSH-agent forwarding, no host Docker-context activation. Proposed reservation96GiB on volume and160GiB on parent. Actual UUID is an operator-block output, never guessed.
PROCEDURE-v2.md:11: - New private runtime root: `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. New guest root: `/home/rodbot.guest/org-worker-20260920`. New worker policy ID above; new agent ID is a credential-block output, never borrowed from agent1 or2.
PROCEDURE-v2.md:12: - Host public preflight:64GiB RAM,12logical CPUs, external parent ~608GiB available at read. Proposal requires at least288GiB free on parent, preserving128GiB existing reservation plus160GiB proposed. This is a proposed capacity envelope; the operator decides admission under R-9. No current claim or existing reservation is moved.
PROCEDURE-v2.md:13: - New pool `zeo-org-20260920`, labels `platform=linux/arm64,!pool=zeo-org-20260920,repo=*`, admitted repositories exactly org3 and runtime2. Ports49101guest,49102host proxy,49103host control; existing control remote49000 retained only if the cross-home pin is resolved. Never substitute the old worker's credentials.
PROCEDURE-v2.md:14: 
PROCEDURE-v2.md:15: ## W-2 outcome b — overlap is real
PROCEDURE-v2.md:16: 
PROCEDURE-v2.md:17: Current DuckTyper workflow `.woodpecker/ducktyper.yml` and the selected org workflow `.woodpecker/owned-corpus-governance-v7.yml` both name pool `zeo-canary-20260914`; runtime does too. Provider repo3 explicitly selects v7 (`org-provider-config.jsonl:2`). Other historical org workflow files are not selected and are not silently activated.
PROCEDURE-v2.md:18: 
PROCEDURE-v2.md:19: In [Woodpecker3.18.1 filter.go](https://github.com/woodpecker-ci/woodpecker/blob/v3.18.1/server/scheduler/filter.go#L28), `!pool=X` requires the task to provide poolX; it is not negation. Task repo is accepted by the agent's wildcard. Therefore retaining the old pool would allow DuckTyper tasks onto the proposed org venue. A distinct pool makes the observed DuckTyper workflow ineligible. This is a scheduling boundary, not a repository ACL; future tasks naming the new pool still require governance.
PROCEDURE-v2.md:20: 
PROCEDURE-v2.md:21: The runtime pool change and precondition fixtures are committed and qualified at `da801d1116b5d978dd66c15383ceda0bf6362443`, published via the receipt-gated publisher. The org counterpart is committed locally at `30db0cc6cda74b3169d740c4605a556fa8d29367`; it is not published or qualified. The exact org production image195bad14… is absent from zeoci's current image store, so no org gate result is invented. Its qualification/image preparation remains agent work; no manual-CI handoff is requested. Loading/extracting images from DuckTyper's VM was not attempted.
PROCEDURE-v2.md:22: 
PROCEDURE-v2.md:23: **PR132 successor (R-15):** after the combined PR137 is qualified, App-attested and merged, merge main into PR132 without rewriting history. Its only delta beyond approved d5b9285c is that merge. Fresh isolated qualification and receipt-gated publication bind the descendant; it becomes the first unattended standing-controller attestation. Any extra source change reopens review. September27 fallback remains against the current head then.
PROCEDURE-v2.md:24: 
PROCEDURE-v2.md:25: **Fifth bootstrap (R-14):** ci-fresh-venue-bootstrap-20260920-v1, exact PR137 worktree and combined head, same App4796237/Keychain/R-3 seats, expiry no later than2026-10-03T00:00:00Z. Its reviewed authority installation is an operator row. No bootstrap authority is installed by this document. Revoke all five once the standing controller is live.
PROCEDURE-v2.md:26: 
PROCEDURE-v2.md:27: **Org counterpart:** local30db0cc6 is deferred until the venue is live. Its absent195bad14 image is no longer represented as a SOW01 blocker; preparation and qualification remain agent work without reading DuckTyper's VM.
PROCEDURE-v2.md:28: 
PROCEDURE-v2.md:29: ## F-14 behavioral result
PROCEDURE-v2.md:30: 
PROCEDURE-v2.md:31: `TestWorkerCleanServeStopReleasesPersistedClaim` uses production Claim/ReleaseOwnership against a canonical private temporary venue, a fake live-boundary backend, Serve cancellation and an assertion that the actual owner file is absent and final state is STOPPED. It PASSED in the isolated gate. F-14 stands: a clean shutdown does not leave the held claim Transition requires. No hold-exit implementation was added; it remains SOW02.
PROCEDURE-v2.md:32: 
PROCEDURE-v2.md:33: An initial fixture run FAILED `ci.blob_unsafe` because that new test did not create the private directory production Claim requires. The follow-up uses the existing transitionFixture, not a weakened production check. The failed receipt and log are retained. The corrected exact commit passed both named tests,20runtimecutover race repetitions and full make verify (`qualification-v2/attempt.b6BEYc/receipt.json:1`, full retained log).
PROCEDURE-v2.md:34: 
PROCEDURE-v2.md:35: ## R-12 implementation
PROCEDURE-v2.md:36: 
PROCEDURE-v2.md:37: The candidate at5052965b implements deferral only for the exact empty paused provider tuple with last_contact zero. It adds no option, persistent mode, or database seed. All other venue checks continue. Pre-transport and proxy use the same check; Enable waits for a fresh paused heartbeat and rechecks before unpausing. Required empty/partial/unpaused/contact fixtures and a full Serve with a real production proxy against a private provider are in the candidate. Candidate5052965b PASSED/0, request6ccad1a5c4c688bad2d44964dfd8804fba83b797ff6074851d5394f419f5df84; receipt and log retained under registration-r12-5052965b-v2/attempt.RqaDfm.
PROCEDURE-v2.md:38: 
PROCEDURE-v2.md:39: ## R-13 unresolved control-home refusal
PROCEDURE-v2.md:40: 
PROCEDURE-v2.md:41: One Woodpecker wp-control server is the org-wide singleton; per-worker VM venues reach it only through the runtime. The existing singleton resides under the same Colima home whose durable claim belongs to DuckTyper. A literal refusal of any other worker's home rejects this existing singleton. The evidence and requested VM-directory/identity interpretation are in r13-control-root-finding-v1. No control move, port-file alias or foreign-home exemption is implemented pending reconciliation. Worker reservation and ownership remain on its own new home.
PROCEDURE-v2.md:42: 
PROCEDURE-v2.md:43: ## Ordered blocks and expected readbacks
PROCEDURE-v2.md:44: 
PROCEDURE-v2.md:45: Every block is run from this packet directory and carries an ID. Stop on any mismatch; retain the attempt; no automatic replay after a mutation. R-11 assigns the operator rows to Rod, not Codex. This table records the complete sequence and identifies unavailable blocks rather than filling them with invented values.
PROCEDURE-v2.md:46: 
PROCEDURE-v2.md:47: | Block | Actor | Concrete act and output | Current state |
PROCEDURE-v2.md:48: |---|---|---|---|
PROCEDURE-v2.md:49: | CI-R9-REVIEW-00 | Agent / elders, operator authority row | Resolve R-13 conflict; add R-12/R-13 to PR137; full isolated gate, receipt publication, fifth bootstrap App check, exact-head review and merge | Approved da801d11 remains published; registration candidate local; final combined head absent |
PROCEDURE-v2.md:50: | CI-R9-PROVISION-01 | Operator | `bash operator-provision-v1.sh`: create only the new volume/home/VM; install independently pinned agent and unit without starting it; clock drop-in at provisioning;900s trace; restart persistence readback; public hashes/UUID/SSH host key | Script prepared, `bash -n` passed; not run |
PROCEDURE-v2.md:51: | CI-R9-CREDENTIAL-02 | Operator | `python3 operator-register-agent-v1.py`: create a fresh named PAUSED agent once; stream its token only to the new guest's private env; return public ID and environment SHA | Script parses, not run; no credentials created |
PROCEDURE-v2.md:52: | CI-R9-ARTIFACTS-03 | Agent then operator for guest placement | Prepare independently hashed clone/toolchain images; qualify org pool source in isolated executor; publish via receipt-gated publisher; install guest firewall/image prerequisites under reviewed provisioning block | Exact production image unavailable in zeoci; no donor access to DuckTyper; placement block not executable yet |
PROCEDURE-v2.md:53: | CI-R9-DOCUMENTS-04 | Agent | From public01/02 readbacks derive new immutable worker policy/pins, new plan revision/publisher/lifecycle cross-digests, plists; merged-main exact binary; scratch validate; install worker/local/server configuration only in new intended roots | Non-installable worker template prepared; dynamic pins and control-source decision absent |
PROCEDURE-v2.md:54: | CI-R9-AUTHORITY-05 | Operator | Install exact reviewed standing publisher policy, expiry exactly30days from actual installation; read back INSTALLED and document digest | Deferred until exact documents exist; no grant reused |
PROCEDURE-v2.md:55: | CI-R9-WORKER-06 | Operator | Bootstrap new worker plist / first supported Serve; no transition/reconcile on fresh venue; readback current claim, host/guest executable hashes, exact labels, no_schedule=false and fresh contact | Blocked on F16 and04/05 prerequisites |
PROCEDURE-v2.md:56: | CI-R9-READINESS-07 | Agent | Observe a real zero-employee pipeline running on new agent ID, and the distinct-pool proof; retain actual provider readback | Pending real venue |
PROCEDURE-v2.md:57: | CI-R9-CONTROLLER-08 | Operator | Bootstrap reviewed standing controller plist, pinned qualified merged-main binary and installed lifecycle | Pending04/05/07 |
PROCEDURE-v2.md:58: | CI-R9-ATTEST-09 | Agent | Trigger if necessary through supported ci server request --pull132 with unique retained generation; observe unattended App4796237 success on the reviewed pool-bearing PR132 head with source/receipt/log/check binding | R-15 merge descendant required; no fabricated check |
PROCEDURE-v2.md:59: | CI-R9-REVOKE-10 | Operator | `delivery policy revoke` for all five inventory IDs (the four retained IDs plus ci-fresh-venue-bootstrap-20260920-v1) under go-only-migration-20260911; no ruleset writes | Only after live attestation; beforeOct3midnight |
PROCEDURE-v2.md:60: | CI-R9-CLOSE-11 | Agent | Verify five revocations and refusal of use; SOW01 SHIPPED, SOW02 opened, then issue719 work-ledger sequence | Pending actual completion |
PROCEDURE-v2.md:61: 
PROCEDURE-v2.md:62: The already compiled qualified merged-main binary is SHA b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20, vcs.revisionaa59e044. Any production correction changes that revision and requires a newly qualified merged-main binary; do not claim this existing one contains a fresh-agent fix.
PROCEDURE-v2.md:63: 
PROCEDURE-v2.md:64: ## Clock remedy and failure behavior
PROCEDURE-v2.md:65: 
PROCEDURE-v2.md:66: The new VM's provision YAML installs only `/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf`, `[Service]` and `CapabilityBoundingSet=~CAP_SYS_TIME`, before the first trace. Existing file bytes must match. The running guestagent must lack CAP_SYS_TIME in effective/permitted/bounding sets; NTP must be synchronized and report bounded root distance. A900second trace must show zero realtime/monotonic regressions; the packet preserves the journal, then stops/restarts only the new VM and rechecks custody. A180second trace is not acceptance. No existing canary guest is read or mutated by these blocks.
PROCEDURE-v2.md:67: 
PROCEDURE-v2.md:68: On provisioning failure, preserve the sparsebundle/readbacks, leave the new worker stopped, and reconcile the failure; do not delete evidence or retry creation. If the clock override must be rolled back in the NEW guest while its worker is fenced, require its exact bytes, remove only that override, daemon-reload and restart lima-guestagent. That voids clock trust and prohibits Serve until requalified. No automatic volume removal or authority revocation is hidden in rollback.
PROCEDURE-v2.md:69: 
PROCEDURE-v2.md:70: Credential creation has a persistent dispatch marker. If POST or placement has an uncertain result, reconcile the exact new name/public ID; never blindly create another agent, rotate a token, print a response body, or read agent1's env. The new token travels only inside the operator-owned process and stdin into the new guest; no secret is retained in this review packet. The service is not started by this credential block.
PROCEDURE-v2.md:71: 
PROCEDURE-v2.md:72: ## SOW02 queue and issue719
PROCEDURE-v2.md:73: 
PROCEDURE-v2.md:74: Carry forward F11 nondeterminism, F13 DuckTyper clock custody as its own scheduled act, F14 HELD exit, F15 shared-venue lint (including zeoapp's future separate venue), M1–M3, mechanical clock admission, seated-actor operations, DuckTyper controller consolidation, zeoapp venue, and **standing publisher renewal scheduled at SOW02 opening, before its actual install timestamp plus30days; bootstrap expiry remains no later than2026-10-03T00:00:00Z**. Issue719 latest work-ledger DESIGN-MEMO opens only after SOW01SHIPPED and SOW02under way; it is not discarded or started prematurely.
PROCEDURE-v2.md:75: 
PROCEDURE-v2.md:76: ```text
PROCEDURE-v2.md:77: git rev-parse HEAD
PROCEDURE-v2.md:78: eab2b32b1b46989eee514de90f52275e72d21145
PROCEDURE-v2.md:79: git status --short
PROCEDURE-v2.md:80: (no output)
PROCEDURE-v2.md:81: ```
````

## pr132-readback-v2.json

SHA256 56fdbc7d99567e3b9aed38dd9f0d9271d10bdb0ceb3613678a62381334864e02; bytes 2822. Line references below refer to this exact retained file.

````text
pr132-readback-v2.json:1: {"body":"DuckTyper needs bounded source/evidence budgets, a separate worker service, and terminal GitHub check results for blocked or canceled qualifications. This PR adds those explicit policies while preserving historical defaults, receipt identities and verified-evidence requirements.\n\nReconciled with merged PR136/main `aa59e0440963e09e66784baf53d285c1fe13b36d` by merge commit `d5b9285caadd490269af2c8bd6b7fbbbfee8d72b`, now published. The merge preserves configurable service selection and worker-v2 migration/recovery checks. The migration stopped-service guard now targets the selected unit, with a full named-service host-transition regression. No history rewrite or production guard relaxation.\n\nValidation: 20 isolated race-enabled cutover regression repetitions and full `make verify` PASSED/0 at exact d5b9285c, request `e4321a7f4415f12b7171bf6f80fbace1b3883b5b7cdf775784162c6d45179ff0`, plan digest `786d2d85d357f71474460e4afcdb214c7458d7090cadd8ff2d26a03f993e547e`. Trusted receipt reader and actual source bundle/log independently verified; log20,926bytes SHA256 `ce4b07c2c78578789f078c4fe9fee7e5b14def687db6f53252e3862c47e253bc`. Source was fast-forward published through the receipt-gated trusted publisher. Clock checks passed before/after.\n\nGitHub source approval is independently verified on `d5b9285caadd490269af2c8bd6b7fbbbfee8d72b`. App attestation remains pending. [R-15](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148) requires merging main into this branch **after PR137 merges**, without rewriting history. That descendant must contain exactly the merge over the approved source; any additional edits reopen source review. It receives fresh isolated qualification, receipt-gated publication and the first unattended standing-controller App check. The September27 fallback remains against the head current then; no fallback authority has been installed for this PR.\n\n[PR137](https://github.com/rodriveracom/zero-employee/pull/137) now must combine the distinct scheduling pool, exact never-connected paused-agent admission bound, and a cross-home control-source pin. The current R-13 refusal conflicts with the singleton control VM's retained home; [the concrete finding and downloadable evidence](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749655994) request a bounded correction. This PR stays at its approved head until the prerequisite merges. No App success or approval of a future head is claimed.\n\nComplete downloadable flat source/reconciliation evidence is linked on https://github.com/rodriveracom/org-zeroemployeeorg/issues/717 .\n\n","headRefOid":"d5b9285caadd490269af2c8bd6b7fbbbfee8d72b","isDraft":false,"reviewDecision":"APPROVED","url":"https://github.com/rodriveracom/zero-employee/pull/132"}
````

## pr137-readback-v2.json

SHA256 56b4b777785d241923a4ba5919ab97c367c739ef0488422ca22574b76002e58e; bytes 2709. Line references below refer to this exact retained file.

````text
pr137-readback-v2.json:1: {"body":"The dedicated org/runtime worker required by [issue717 R-9](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010) must not share DuckTyper's scheduling pool. This changes the runtime workflow from `zeo-canary-20260914` to `zeo-org-20260920`.\n\nTwo characterization tests retain the current admission behavior: a clean Serve shutdown removes the actual persisted claim and records STOPPED (F-14); a never-connected Woodpecker agent is refused by the first metadata check before transport. No production admission guard changes.\n\nFull isolated qualification PASSED/0 at `da801d1116b5d978dd66c15383ceda0bf6362443`, request `bd57ddf6991dce0da92e11fbdf660f93da04b092e7c2323ee9878ea27f4e8648`, including both named tests,20 race repetitions and make verify. Signed log21,426bytes SHA256 `a414122ee5d793b7f517ef39b8cc17a312d9761d5bef6214893cfbb50e7617f2`. The initial test fixture failed its private-directory guard; the corrected fixture uses the existing canonical private venue helper. Production guards were not relaxed. Source published through the receipt-gated publisher.\n\nGitHub source approval is independently verified on the currently published `da801d11`. [R-12–R-14](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148) require adding both the exactly empty paused-agent registration rule and a separate control-source pin to this PR before final qualification and App attestation. Local registration candidate `5052965b0572f5f42ec6d89f7dc4a04ce404f154` PASSED the full isolated gate, request `6ccad1a5c4c688bad2d44964dfd8804fba83b797ff6074851d5394f419f5df84`; it is not yet published. Log23,620bytes SHA256 `92baef444809d717196bf1e7e1d50c6d2bb1e3783abc9d05a95e71027b36ba94`. The final combined head requires its own full gate, receipt-gated publication and exact-head review, followed by the fifth workspace-bound bootstrap `ci-fresh-venue-bootstrap-20260920-v1` (expiry no later than2026-10-03T00:00:00Z).\n\nDraft remains intentional: [R-13's foreign-home refusal conflicts with the existing singleton control topology](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749655994). No control relocation, alias or guard bypass has been made. There is no App success claim or activation authority. The org-repository counterpart is deferred until the new venue is live. PR132 will merge the resulting main without extra source edits, then receive fresh qualification and the first unattended standing App check under R-15.\n","headRefOid":"da801d1116b5d978dd66c15383ceda0bf6362443","isDraft":true,"reviewDecision":"APPROVED","url":"https://github.com/rodriveracom/zero-employee/pull/137"}
````

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
