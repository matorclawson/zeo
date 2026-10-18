# Issue717 — combined PR137 fresh-venue candidate3ce22ae7

R12 accepted source at5052965b is preserved without rewriting. R13a is implemented at3ce22ae73ad5207f599b7a7284351188c9877416. The combined head passed the full isolated gate, was fast-forward published by the trusted receipt-gated publisher, and PR137 is ready for review. App attestation and independent approval of this new head remain separate requirements; prior approval is not claimed as review of these additions.

## R13a implementation and proof

Optional control_port_source_root is omitted from old policy JSON. When set, it must be canonical and absolute, different from Storage.ColimaHome; the control file must be canonical under its _lima directory, named ssh.config, and distinct from the worker file. WorkerPortFile remains in the worker home. Explicit cross-home reads resolve symlinks and refuse aliases; existing leaf/private-mode checks and port-only parse retain the pinned SSH identity and host-key options. Another worker's control-source home is permitted and never claimed.

The policy refusal matrix covers relative/unclean roots and paths, equal-home explicit pin, missing pin for an external file, out-of-root and prefix-collision paths, wrong basename and worker/control confusion. Serialized legacy policy bytes/digests are compared with a frozen pre-R13 struct layout for ordinary and DuckTyper-shaped single-home fixtures. The port-data fixture retains strict host-key options, ignores hostile SSH directives and refuses writable and symlinked inputs. Full Serve uses the production file lock and ownership persistence, populates agent metadata through the production proxy, verifies the worker claim and reservation while enabled, and leaves the complete control-home tree and preexisting foreign claim unchanged.

A private storage-validation seam permits that full reservation fixture to run on isolated Linux. Production Reserve still supplies Storage.validateLive, with both before/after volume probes, same lock path, flock and durable-owner check. This is analogous to the accepted checkVenue/Enable seams; no live guard was removed.

One Woodpecker wp-control server remains the org-wide singleton; per-worker VMs connect through runtime-owned transport. F17, separating the singleton's home from the currently worker-owned home, is recorded for SOW02. No relocation occurs now.

## Gate and publication

Request 56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e; PASSED/0; plan ci-fresh-venue-3ce22ae7-v1; plan digest 6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0; base aa59e0440963e09e66784baf53d285c1fe13b36d. Log 26270 bytes SHA256 50df24629b6066b7a02b98e2ee20c97d7e0e7d3bb80aef256a0bc6facf97cfa0. Named R12/R13a fixtures ran under race detection, followed by20 cutover repetitions and full make verify. Source and log digests were independently reconciled through the trusted receipt reader.

## Remaining actor boundary and sequence

The exact fifth-bootstrap policy and operator script are reproduced below and checksum-bound in bootstrap/prepared.sha256. They are prepared, statically checked, and NOT executed. Policy ci-fresh-venue-bootstrap-20260920-v1 is bound to this worktree, existing App4796237/Keychain/R3 seats, expiry2026-10-03T00:00:00Z. The script verifies this clean head, current main, published PR137, successful receipt/source/log, unused policy and valid expiry, then installs authority and posts/independently reads the App check. It performs no source push, PR creation, merge, ruleset write, activation or revocation. A persistent claim prevents blind rerun after an uncertain result.

R11 says: “Codex prepares the whole sequence as one reviewed procedure document with block-ids and expected readbacks, files it, and stops at each operator row.” delivery policy install is the authority row; R14 grants the fifth work item with those actor boundaries. The prepared script is therefore a reviewed operator act, not an agent action silently executed with existing terminal access.

After the new-head App check and independent approval, merge PR137, qualify a fresh merged-main binary, derive the new venue document, and merge main into PR132 without additional edits. PR132's descendant receives fresh qualification/publication and the first unattended standing App check. New venue/credential/activation acts remain in R11's actor table. All five bootstrap policies are revoked when standing authority is live, by Oct3. Standing publisher expiry is30days from its actual install, with renewal scheduled at SOW02 opening. Issue719 remains after SOW01 SHIPPED and SOW02 underway.

## Prepared operator invocation (after procedure review)

```sh
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-authorize-attest.sh"
'
```

## Combined delta against main

```diff
diff --git a/.release/org-pool-r9-20260920.md b/.release/org-pool-r9-20260920.md
new file mode 100644
index 00000000..17686b68
--- /dev/null
+++ b/.release/org-pool-r9-20260920.md
@@ -0,0 +1,8 @@
+---
+kind: patch
+---
+Route runtime CI to the dedicated org and runtime pool, preserving the separate DuckTyper venue.
+
+Allow only the exactly empty, paused, never-connected provider record to defer metadata until authentication; every venue check and the strict pre-enable check remain required.
+
+Allow a separately pinned, read-only control port-source root while keeping claims and reservations in the worker home. One org-wide Woodpecker server serves per-worker VM venues through the runtime.
diff --git a/.woodpecker/runtime-go-v1.yml b/.woodpecker/runtime-go-v1.yml
index 31b57fa8..71abc4a6 100644
--- a/.woodpecker/runtime-go-v1.yml
+++ b/.woodpecker/runtime-go-v1.yml
@@ -8,7 +8,7 @@ when:
   - event: manual
 labels:
   platform: linux/arm64
-  pool: zeo-canary-20260914
+  pool: zeo-org-20260920
 clone:
   git:
     image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
diff --git a/internal/localci/external_storage.go b/internal/localci/external_storage.go
index 59ceb770..a869b9e1 100644
--- a/internal/localci/external_storage.go
+++ b/internal/localci/external_storage.go
@@ -156,7 +156,17 @@ func reserveExternalStorageForOwner(s *ExternalStorage, owner *workerOwner) (fun
 	if s == nil {
 		return func() {}, nil
 	}
-	if err := s.validateLive(); err != nil {
+	return reserveExternalStorageChecked(s, owner, s.validateLive)
+}
+
+// Keep volume probing at the boundary so fixtures exercise the real lock and
+// durable ownership checks without pretending to have an APFS host volume.
+func reserveExternalStorageChecked(s *ExternalStorage, owner *workerOwner, validateStorage func() error) (func(), error) {
+
+	if s == nil {
+		return func() {}, nil
+	}
+	if err := validateStorage(); err != nil {
 		return nil, err
 	}
 	file, err := os.OpenFile(filepath.Join(s.ColimaHome, ".zeo-ci-capacity.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
@@ -179,7 +189,7 @@ func reserveExternalStorageForOwner(s *ExternalStorage, owner *workerOwner) (fun
 			return nil, errors.New("ci.storage_worker_ownership_unreconciled")
 		}
 	}
-	if err := s.validateLive(); err != nil {
+	if err := validateStorage(); err != nil {
 		release()
 		return nil, err
 	}
diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
index 0b70762a..160a59a7 100644
--- a/internal/localci/worker_admission_host.go
+++ b/internal/localci/worker_admission_host.go
@@ -25,36 +25,39 @@ import (
 // bind the venue's executable, complete service/environment and firewall. The
 // explicit limits below are also checked semantically, not inferred from hashes.
 type WorkerPolicy struct {
-	Schema            string                    `json:"schema"`
-	ID                string                    `json:"id"`
-	Repository        string                    `json:"repository"`
-	RepositoryID      int64                     `json:"repository_id"`
-	AgentID           int64                     `json:"agent_id"`
-	URL               string                    `json:"url"`
-	TokenFile         string                    `json:"token_file"`
-	Storage           ExternalStorage           `json:"storage"`
-	SSH               seatprofile.FileReference `json:"ssh"`
-	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
-	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
-	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
-	ControlSSHHost    string                    `json:"control_ssh_host"`
-	WorkerPortFile    string                    `json:"worker_port_file"`
-	ControlPortFile   string                    `json:"control_port_file"`
-	SocketDirectory   string                    `json:"socket_directory"`
-	SSHHost           string                    `json:"ssh_host"`
-	GuestRoot         string                    `json:"guest_root"`
-	AgentSHA256       string                    `json:"agent_sha256"`
-	EnvironmentSHA256 string                    `json:"environment_sha256"`
-	ServiceSHA256     string                    `json:"service_sha256"`
-	FirewallSHA256    string                    `json:"firewall_sha256"`
-	Firewall          []WorkerFirewallChain     `json:"firewall"`
-	Labels            string                    `json:"labels"`
-	MemoryBytes       int64                     `json:"memory_bytes"`
-	CPUQuota          int64                     `json:"cpu_quota"`
-	ProxyPort         int                       `json:"proxy_port"`
-	ControlPort       int                       `json:"control_port"`
-	ControlRemotePort int                       `json:"control_remote_port"`
-	WorkerPort        int                       `json:"worker_port"`
+	Schema           string                    `json:"schema"`
+	ID               string                    `json:"id"`
+	Repository       string                    `json:"repository"`
+	RepositoryID     int64                     `json:"repository_id"`
+	AgentID          int64                     `json:"agent_id"`
+	URL              string                    `json:"url"`
+	TokenFile        string                    `json:"token_file"`
+	Storage          ExternalStorage           `json:"storage"`
+	SSH              seatprofile.FileReference `json:"ssh"`
+	SSHConfig        seatprofile.FileReference `json:"ssh_config"`
+	KnownHosts       seatprofile.FileReference `json:"known_hosts"`
+	ControlSSHConfig seatprofile.FileReference `json:"control_ssh_config"`
+	ControlSSHHost   string                    `json:"control_ssh_host"`
+	WorkerPortFile   string                    `json:"worker_port_file"`
+	ControlPortFile  string                    `json:"control_port_file"`
+	// ControlPortSourceRoot is read-only port data, never worker-owned storage.
+	// Omission preserves the legacy single-home policy bytes and digest.
+	ControlPortSourceRoot string                `json:"control_port_source_root,omitempty"`
+	SocketDirectory       string                `json:"socket_directory"`
+	SSHHost               string                `json:"ssh_host"`
+	GuestRoot             string                `json:"guest_root"`
+	AgentSHA256           string                `json:"agent_sha256"`
+	EnvironmentSHA256     string                `json:"environment_sha256"`
+	ServiceSHA256         string                `json:"service_sha256"`
+	FirewallSHA256        string                `json:"firewall_sha256"`
+	Firewall              []WorkerFirewallChain `json:"firewall"`
+	Labels                string                `json:"labels"`
+	MemoryBytes           int64                 `json:"memory_bytes"`
+	CPUQuota              int64                 `json:"cpu_quota"`
+	ProxyPort             int                   `json:"proxy_port"`
+	ControlPort           int                   `json:"control_port"`
+	ControlRemotePort     int                   `json:"control_remote_port"`
+	WorkerPort            int                   `json:"worker_port"`
 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
 	// repo2). v1 policies leave it empty and keep the single Repository/
@@ -119,8 +122,15 @@ func (p WorkerPolicy) validate() error {
 	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
 		return errors.New("ci.worker_socket_directory_invalid")
 	}
-	for _, path := range []string{p.WorkerPortFile, p.ControlPortFile} {
-		if !filepath.IsAbs(path) || filepath.Clean(path) != path || !strings.HasPrefix(path, p.Storage.ColimaHome+"/_lima/") || filepath.Base(path) != "ssh.config" {
+	controlRoot := p.Storage.ColimaHome
+	if p.ControlPortSourceRoot != "" {
+		controlRoot = p.ControlPortSourceRoot
+		if !filepath.IsAbs(controlRoot) || filepath.Clean(controlRoot) != controlRoot || strings.ContainsAny(controlRoot, "\x00\r\n") || controlRoot == p.Storage.ColimaHome || p.ControlPortFile == p.WorkerPortFile {
+			return errors.New("ci.worker_port_source_invalid")
+		}
+	}
+	for _, source := range []struct{ path, root string }{{p.WorkerPortFile, p.Storage.ColimaHome}, {p.ControlPortFile, controlRoot}} {
+		if !filepath.IsAbs(source.path) || filepath.Clean(source.path) != source.path || strings.ContainsAny(source.path, "\x00\r\n") || !strings.HasPrefix(source.path, source.root+"/_lima/") || filepath.Base(source.path) != "ssh.config" {
 			return errors.New("ci.worker_port_source_invalid")
 		}
 	}
@@ -410,7 +420,11 @@ func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
 	return true, nil
 }
 func (b *hostWorker) Reserve(context.Context) (func(), error) {
-	release, err := reserveExternalStorageForOwner(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)})
+	return b.reserve(b.p.Storage.validateLive)
+}
+
+func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
+	release, err := reserveExternalStorageChecked(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)}, validateStorage)
 	if err != nil {
 		return nil, err
 	}
@@ -529,6 +543,15 @@ func workerSSHPort(raw []byte) (string, error) {
 // Lima may choose a new localhost port on boot. Only that integer is consumed
 // as data; identity, commands and host authentication come from pinned policy.
 func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
+	// A separate control root is a canonical read boundary, not an alias into
+	// another tree. Existing single-home inputs retain their historical checks.
+	if b.p.ControlPortSourceRoot != "" && portFile == b.p.ControlPortFile {
+		canonical, err := filepath.EvalSymlinks(portFile)
+		if err != nil || canonical != portFile {
+			return nil, errors.New("ci.worker_port_source_unsafe")
+		}
+	}
+
 	info, err := os.Lstat(portFile)
 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
 		return nil, errors.New("ci.worker_port_source_unsafe")
@@ -604,18 +627,22 @@ func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageC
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
@@ -623,7 +650,7 @@ func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageC
 	}
 	for _, label := range strings.Split(b.p.Labels, ",") {
 		kv := strings.SplitN(label, "=", 2)
-		if !registration && agent.Labels[kv[0]] != kv[1] {
+		if !fresh && !registration && agent.Labels[kv[0]] != kv[1] {
 			return errors.New("ci.worker_repository_filter_mismatch")
 		}
 	}
@@ -798,11 +825,17 @@ func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.C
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
diff --git a/internal/localci/worker_control_root_test.go b/internal/localci/worker_control_root_test.go
new file mode 100644
index 00000000..67f2d01c
--- /dev/null
+++ b/internal/localci/worker_control_root_test.go
@@ -0,0 +1,276 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"fmt"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"net"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestWorkerControlRootPolicyBoundaries(t *testing.T) {
+	cross := testWorkerPolicy()
+	cross.ControlPortSourceRoot = "/Volumes/OtherWorker/colima"
+	cross.ControlPortFile = cross.ControlPortSourceRoot + "/_lima/control/ssh.config"
+	if err := cross.validate(); err != nil {
+		t.Fatal(err)
+	}
+	for _, tc := range []struct {
+		name   string
+		mutate func(*WorkerPolicy)
+	}{
+		{"relative_root", func(p *WorkerPolicy) { p.ControlPortSourceRoot = "relative" }},
+		{"unclean_root", func(p *WorkerPolicy) { p.ControlPortSourceRoot += "/../colima" }},
+		{"same_home", func(p *WorkerPolicy) {
+			p.ControlPortSourceRoot = p.Storage.ColimaHome
+			p.ControlPortFile = p.Storage.ColimaHome + "/_lima/control/ssh.config"
+		}},
+		{"missing_root", func(p *WorkerPolicy) { p.ControlPortSourceRoot = "" }},
+		{"outside_root", func(p *WorkerPolicy) { p.ControlPortFile = "/Volumes/Foreign/_lima/control/ssh.config" }},
+		{"prefix_collision", func(p *WorkerPolicy) { p.ControlPortFile = p.ControlPortSourceRoot + "-other/_lima/control/ssh.config" }},
+		{"relative_file", func(p *WorkerPolicy) { p.ControlPortFile = "_lima/control/ssh.config" }},
+		{"unclean_file", func(p *WorkerPolicy) {
+			p.ControlPortFile = p.ControlPortSourceRoot + "/_lima/other/../control/ssh.config"
+		}},
+		{"basename", func(p *WorkerPolicy) { p.ControlPortFile = p.ControlPortSourceRoot + "/_lima/control/config" }},
+		{"worker_file", func(p *WorkerPolicy) { p.ControlPortFile = p.WorkerPortFile }},
+		{"foreign_worker_file", func(p *WorkerPolicy) { p.WorkerPortFile = p.ControlPortFile }},
+	} {
+		t.Run(tc.name, func(t *testing.T) {
+			p := cross
+			tc.mutate(&p)
+			if err := p.validate(); err == nil || err.Error() != "ci.worker_port_source_invalid" {
+				t.Fatalf("invalid boundary: %v", err)
+			}
+		})
+	}
+}
+
+func TestWorkerControlRootLegacyBytes(t *testing.T) {
+	// Historical single-home shape, including the DuckTyper repository/agent.
+	for _, repository := range []string{"owner/repo", "rodriveracom/ducktyper"} {
+		p := testWorkerPolicy()
+		p.Repository = repository
+		p.Labels = "platform=linux/arm64,pool=fixture,repo=" + repository
+		if repository == "rodriveracom/ducktyper" {
+			p.AgentID = 2
+		}
+		if err := p.validate(); err != nil {
+			t.Fatal(err)
+		}
+		raw := mustWorkerJSON(p)
+		var legacy workerPolicyBeforeControlRoot
+		if err := json.Unmarshal(raw, &legacy); err != nil {
+			t.Fatal(err)
+		}
+		old := mustWorkerJSON(legacy)
+		if string(old) != string(raw) || Digest(legacy) != Digest(p) {
+			t.Fatal("legacy policy bytes/digest changed")
+		}
+		if strings.Contains(string(raw), "control_port_source_root") {
+			t.Fatal("absent pin serialized")
+		}
+	}
+}
+
+func TestWorkerControlRootPortDataProtection(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	p := testWorkerPolicy()
+	p.ControlPortSourceRoot = root
+	p.ControlPortFile = filepath.Join(root, "_lima/control/ssh.config")
+	if err := os.MkdirAll(filepath.Dir(p.ControlPortFile), 0700); err != nil {
+		t.Fatal(err)
+	}
+	raw := []byte("Host malicious\nHostname attacker.example\nProxyCommand touch /tmp/not-run\nPort 59123\n")
+	if err := os.WriteFile(p.ControlPortFile, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	b := &hostWorker{p: p}
+	args, err := b.sshVenueArgs(p.ControlSSHConfig.Path, p.ControlSSHHost, p.ControlPortFile)
+	if err != nil {
+		t.Fatal(err)
+	}
+	joined := strings.Join(args, " ")
+	for _, pin := range []string{"-p 59123", "StrictHostKeyChecking=yes", "HostKeyAlias=" + p.ControlSSHHost, "UserKnownHostsFile=" + p.KnownHosts.Path, "ProxyCommand=none"} {
+		if !strings.Contains(joined, pin) {
+			t.Fatalf("missing identity pin %s", pin)
+		}
+	}
+	if strings.Contains(joined, "attacker") || strings.Contains(joined, "touch") {
+		t.Fatal("port data interpreted as commands")
+	}
+	if err := os.Chmod(p.ControlPortFile, 0666); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := b.sshVenueArgs(p.ControlSSHConfig.Path, p.ControlSSHHost, p.ControlPortFile); err == nil {
+		t.Fatal("writable source accepted")
+	}
+	if err := os.Chmod(p.ControlPortFile, 0600); err != nil {
+		t.Fatal(err)
+	}
+	alias := filepath.Join(root, "alias")
+	if err := os.Symlink(filepath.Join(root, "_lima"), alias); err != nil {
+		t.Fatal(err)
+	}
+	b.p.ControlPortFile = filepath.Join(alias, "control/ssh.config")
+	if _, err := b.sshVenueArgs(p.ControlSSHConfig.Path, p.ControlSSHHost, b.p.ControlPortFile); err == nil {
+		t.Fatal("noncanonical ancestor accepted")
+	}
+}
+
+type controlRootServeProbe struct {
+	*freshServeProbe
+	controlRoot string
+	owned       bool
+}
+
+func (p *controlRootServeProbe) Reserve(context.Context) (func(), error) {
+	return p.hostWorker.reserve(func() error { return nil })
+}
+func (p *controlRootServeProbe) Record(ctx context.Context, state WorkerAdmissionState) error {
+	if state.State == "ENABLED" {
+		if _, err := os.Stat(p.ownerPath()); err != nil {
+			return err
+		}
+		if _, err := os.Stat(filepath.Join(p.p.Storage.ColimaHome, ".zeo-ci-capacity.lock")); err != nil {
+			return err
+		}
+		p.owned = true
+	}
+	return p.freshServeProbe.Record(ctx, state)
+}
+func TestWorkerControlRootServeNeverClaimsControlHome(t *testing.T) {
+	b := newMigrationHostFixture(t)
+	b.next, b.previous = nil, nil
+	if err := b.ReleaseOwnership(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	controlRoot, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	b.p.ControlPortSourceRoot = controlRoot
+	b.p.ControlPortFile = filepath.Join(controlRoot, "_lima/control/ssh.config")
+	if err := os.MkdirAll(filepath.Dir(b.p.ControlPortFile), 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(b.p.ControlPortFile, []byte("Port 59223\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	// A foreign worker already owns this home. Its claim and all bytes must survive.
+	owner := filepath.Join(controlRoot, workerOwnerName)
+	if err := os.WriteFile(owner, []byte("foreign worker claim\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	snapshot := func() map[string]string {
+		out := map[string]string{}
+		if err := filepath.WalkDir(controlRoot, func(path string, d os.DirEntry, err error) error {
+			if err != nil {
+				return err
+			}
+			info, err := d.Info()
+			if err != nil {
+				return err
+			}
+			value := fmt.Sprint(info.Mode())
+			if !d.IsDir() {
+				raw, err := os.ReadFile(path)
+				if err != nil {
+					return err
+				}
+				value += ":" + BytesDigest(raw)
+			}
+			out[path] = value
+			return nil
+		}); err != nil {
+			t.Fatal(err)
+		}
+		return out
+	}
+	before := fmt.Sprint(snapshot())
+	labels := map[string]string{}
+	for _, part := range strings.Split(b.p.Labels, ",") {
+		kv := strings.SplitN(part, "=", 2)
+		labels[kv[0]] = kv[1]
+	}
+	provider := &freshServeTransport{delegate: b.client.Transport, paused: true, labels: labels}
+	b.client.Transport = provider
+	ln, err := net.Listen("tcp", "127.0.0.1:0")
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer ln.Close()
+	b.p.ControlPort = ln.Addr().(*net.TCPAddr).Port
+	if err := b.p.validate(); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+	defer cancel()
+	p := &controlRootServeProbe{freshServeProbe: &freshServeProbe{migrationHostFixture: b, provider: provider, cancel: cancel, control: ln}, controlRoot: controlRoot}
+	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if !p.owned || !provider.enabled {
+		t.Fatal("Serve never established worker ownership and reservation")
+	}
+	if fmt.Sprint(snapshot()) != before {
+		t.Fatal("Serve wrote under the control root")
+	}
+	if _, err := os.Stat(filepath.Join(controlRoot, ".zeo-ci-capacity.lock")); !os.IsNotExist(err) {
+		t.Fatalf("control reservation: %v", err)
+	}
+	if _, err := os.Stat(p.ownerPath()); !os.IsNotExist(err) {
+		t.Fatalf("worker claim not released: %v", err)
+	}
+}
+
+// Frozen pre-R13 policy layout guards serialized compatibility.
+type workerPolicyBeforeControlRoot struct {
+	Schema            string                    `json:"schema"`
+	ID                string                    `json:"id"`
+	Repository        string                    `json:"repository"`
+	RepositoryID      int64                     `json:"repository_id"`
+	AgentID           int64                     `json:"agent_id"`
+	URL               string                    `json:"url"`
+	TokenFile         string                    `json:"token_file"`
+	Storage           ExternalStorage           `json:"storage"`
+	SSH               seatprofile.FileReference `json:"ssh"`
+	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
+	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
+	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
+	ControlSSHHost    string                    `json:"control_ssh_host"`
+	WorkerPortFile    string                    `json:"worker_port_file"`
+	ControlPortFile   string                    `json:"control_port_file"`
+	SocketDirectory   string                    `json:"socket_directory"`
+	SSHHost           string                    `json:"ssh_host"`
+	GuestRoot         string                    `json:"guest_root"`
+	AgentSHA256       string                    `json:"agent_sha256"`
+	EnvironmentSHA256 string                    `json:"environment_sha256"`
+	ServiceSHA256     string                    `json:"service_sha256"`
+	FirewallSHA256    string                    `json:"firewall_sha256"`
+	Firewall          []WorkerFirewallChain     `json:"firewall"`
+	Labels            string                    `json:"labels"`
+	MemoryBytes       int64                     `json:"memory_bytes"`
+	CPUQuota          int64                     `json:"cpu_quota"`
+	ProxyPort         int                       `json:"proxy_port"`
+	ControlPort       int                       `json:"control_port"`
+	ControlRemotePort int                       `json:"control_remote_port"`
+	WorkerPort        int                       `json:"worker_port"`
+	// Repositories is the v2 bounded admission set: EXACTLY the repositories
+	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
+	// repo2). v1 policies leave it empty and keep the single Repository/
+	// RepositoryID pair; v2 policies use ONLY this list and leave the single
+	// pair zero. The plan stays immutable: changing the set is a NEW policy.
+	Repositories []WorkerRepository `json:"repositories,omitempty"`
+}
diff --git a/internal/localci/worker_live_preconditions_test.go b/internal/localci/worker_live_preconditions_test.go
new file mode 100644
index 00000000..4bd44055
--- /dev/null
+++ b/internal/localci/worker_live_preconditions_test.go
@@ -0,0 +1,279 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"io"
+	"net"
+	"net/http"
+	"os"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+)
+
+// Use production claim persistence and cleanup, with all live boundaries
+// replaced by the admission probe. This characterizes F-14 without a venue.
+type persistedAdmissionProbe struct {
+	*admissionProbe
+	host *hostWorker
+	t    *testing.T
+}
+
+func (p *persistedAdmissionProbe) Claim(ctx context.Context) error {
+	if err := p.host.Claim(ctx); err != nil {
+		return err
+	}
+	if _, err := os.Stat(p.host.ownerPath()); err != nil {
+		p.t.Fatal(err)
+	}
+	return p.admissionProbe.Claim(ctx)
+}
+
+func (p *persistedAdmissionProbe) ReleaseOwnership(ctx context.Context) error {
+	if err := p.host.ReleaseOwnership(ctx); err != nil {
+		return err
+	}
+	return p.admissionProbe.ReleaseOwnership(ctx)
+}
+
+func TestWorkerCleanServeStopReleasesPersistedClaim(t *testing.T) {
+	ctx, cancel := context.WithCancel(context.Background())
+	defer cancel()
+	store, policy, _ := transitionFixture(t, t.TempDir())
+	p := &persistedAdmissionProbe{
+		admissionProbe: &admissionProbe{cancel: cancel},
+		host:           &hostWorker{s: store, p: policy},
+		t:              t,
+	}
+	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := os.Stat(p.host.ownerPath()); !errors.Is(err, os.ErrNotExist) {
+		t.Fatalf("clean stop retained owner: %v", err)
+	}
+	if p.claimed || len(p.states) == 0 || p.states[len(p.states)-1].State != "STOPPED" {
+		t.Fatalf("clean stop state: %+v", p.states)
+	}
+}
+
+// Intercept only provider agent reads; repositories still use the private TLS provider.
+type unregisteredAgentTransport struct {
+	delegate http.RoundTripper
+	record   map[string]any
+}
+
+func (r unregisteredAgentTransport) RoundTrip(req *http.Request) (*http.Response, error) {
+	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
+		raw, _ := json.Marshal(r.record)
+		return &http.Response{StatusCode: http.StatusOK, Header: make(http.Header), Request: req,
+			Body: io.NopCloser(strings.NewReader(string(raw)))}, nil
+	}
+	return r.delegate.RoundTrip(req)
+}
+func freshAgentRecord() map[string]any {
+	return map[string]any{"id": 1, "no_schedule": true, "version": "", "platform": "", "backend": "", "capacity": 0, "custom_labels": nil, "last_contact": 0}
+}
+func TestWorkerFirstCheckAcceptsNeverConnectedAgent(t *testing.T) {
+	b := newMigrationHostFixture(t)
+	b.next, b.previous = nil, nil
+	b.reserved, b.paused = true, true
+	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport, record: freshAgentRecord()}
+	if err := b.Prepare(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	if err := b.Check(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	if b.registered || !b.paused {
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
+	}
+}
```

## worker_admission_host.go

SHA256 61af0cf80b7bba2c743104e148163fcbbef054baca773aa5282ac3f0c4579b7f; bytes 36980.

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
worker_admission_host.go:28: 	Schema           string                    `json:"schema"`
worker_admission_host.go:29: 	ID               string                    `json:"id"`
worker_admission_host.go:30: 	Repository       string                    `json:"repository"`
worker_admission_host.go:31: 	RepositoryID     int64                     `json:"repository_id"`
worker_admission_host.go:32: 	AgentID          int64                     `json:"agent_id"`
worker_admission_host.go:33: 	URL              string                    `json:"url"`
worker_admission_host.go:34: 	TokenFile        string                    `json:"token_file"`
worker_admission_host.go:35: 	Storage          ExternalStorage           `json:"storage"`
worker_admission_host.go:36: 	SSH              seatprofile.FileReference `json:"ssh"`
worker_admission_host.go:37: 	SSHConfig        seatprofile.FileReference `json:"ssh_config"`
worker_admission_host.go:38: 	KnownHosts       seatprofile.FileReference `json:"known_hosts"`
worker_admission_host.go:39: 	ControlSSHConfig seatprofile.FileReference `json:"control_ssh_config"`
worker_admission_host.go:40: 	ControlSSHHost   string                    `json:"control_ssh_host"`
worker_admission_host.go:41: 	WorkerPortFile   string                    `json:"worker_port_file"`
worker_admission_host.go:42: 	ControlPortFile  string                    `json:"control_port_file"`
worker_admission_host.go:43: 	// ControlPortSourceRoot is read-only port data, never worker-owned storage.
worker_admission_host.go:44: 	// Omission preserves the legacy single-home policy bytes and digest.
worker_admission_host.go:45: 	ControlPortSourceRoot string                `json:"control_port_source_root,omitempty"`
worker_admission_host.go:46: 	SocketDirectory       string                `json:"socket_directory"`
worker_admission_host.go:47: 	SSHHost               string                `json:"ssh_host"`
worker_admission_host.go:48: 	GuestRoot             string                `json:"guest_root"`
worker_admission_host.go:49: 	AgentSHA256           string                `json:"agent_sha256"`
worker_admission_host.go:50: 	EnvironmentSHA256     string                `json:"environment_sha256"`
worker_admission_host.go:51: 	ServiceSHA256         string                `json:"service_sha256"`
worker_admission_host.go:52: 	FirewallSHA256        string                `json:"firewall_sha256"`
worker_admission_host.go:53: 	Firewall              []WorkerFirewallChain `json:"firewall"`
worker_admission_host.go:54: 	Labels                string                `json:"labels"`
worker_admission_host.go:55: 	MemoryBytes           int64                 `json:"memory_bytes"`
worker_admission_host.go:56: 	CPUQuota              int64                 `json:"cpu_quota"`
worker_admission_host.go:57: 	ProxyPort             int                   `json:"proxy_port"`
worker_admission_host.go:58: 	ControlPort           int                   `json:"control_port"`
worker_admission_host.go:59: 	ControlRemotePort     int                   `json:"control_remote_port"`
worker_admission_host.go:60: 	WorkerPort            int                   `json:"worker_port"`
worker_admission_host.go:61: 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
worker_admission_host.go:62: 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
worker_admission_host.go:63: 	// repo2). v1 policies leave it empty and keep the single Repository/
worker_admission_host.go:64: 	// RepositoryID pair; v2 policies use ONLY this list and leave the single
worker_admission_host.go:65: 	// pair zero. The plan stays immutable: changing the set is a NEW policy.
worker_admission_host.go:66: 	Repositories []WorkerRepository `json:"repositories,omitempty"`
worker_admission_host.go:67: }
worker_admission_host.go:68: 
worker_admission_host.go:69: // WorkerRepository is one admitted repository of a v2 bounded-admission plan.
worker_admission_host.go:70: type WorkerRepository struct {
worker_admission_host.go:71: 	Repository   string `json:"repository"`
worker_admission_host.go:72: 	RepositoryID int64  `json:"repository_id"`
worker_admission_host.go:73: }
worker_admission_host.go:74: 
worker_admission_host.go:75: // admittedRepositories returns the admission set in policy order regardless
worker_admission_host.go:76: // of schema generation: v1 normalizes its single pair to a one-element list.
worker_admission_host.go:77: // All verification and inventory paths iterate this list so v1 behavior is
worker_admission_host.go:78: // byte-identical and v2 admits each listed repository exactly.
worker_admission_host.go:79: func (p WorkerPolicy) admittedRepositories() []WorkerRepository {
worker_admission_host.go:80: 	if p.Schema == workerPolicySchemaV1 {
worker_admission_host.go:81: 		return []WorkerRepository{{Repository: p.Repository, RepositoryID: p.RepositoryID}}
worker_admission_host.go:82: 	}
worker_admission_host.go:83: 	return p.Repositories
worker_admission_host.go:84: }
worker_admission_host.go:85: 
worker_admission_host.go:86: const (
worker_admission_host.go:87: 	workerPolicySchemaV1      = "zeo.worker-admission-policy/v1"
worker_admission_host.go:88: 	workerPolicySchemaV2      = "zeo.worker-admission-policy/v2"
worker_admission_host.go:89: 	workerPolicyMaxRepository = 2
worker_admission_host.go:90: )
worker_admission_host.go:91: 
worker_admission_host.go:92: func (p WorkerPolicy) validate() error {
worker_admission_host.go:93: 	u, e := url.Parse(p.URL)
worker_admission_host.go:94: 	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
worker_admission_host.go:95: 		return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:96: 	}
worker_admission_host.go:97: 	if p.Schema == workerPolicySchemaV1 {
worker_admission_host.go:98: 		// v1 keeps its exact original shape: one repository in the single
worker_admission_host.go:99: 		// pair, no list. A v1 policy carrying a list is rejected rather than
worker_admission_host.go:100: 		// silently reinterpreted.
worker_admission_host.go:101: 		if !repoPattern.MatchString(p.Repository) || p.RepositoryID < 1 || len(p.Repositories) != 0 {
worker_admission_host.go:102: 			return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:103: 		}
worker_admission_host.go:104: 	} else {
worker_admission_host.go:105: 		// v2 is the bounded set: 1..2 unique repositories, and the legacy
worker_admission_host.go:106: 		// single pair must be zero so there is exactly ONE source of truth.
worker_admission_host.go:107: 		if p.Repository != "" || p.RepositoryID != 0 || len(p.Repositories) < 1 || len(p.Repositories) > workerPolicyMaxRepository {
worker_admission_host.go:108: 			return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:109: 		}
worker_admission_host.go:110: 		seenName, seenID := map[string]bool{}, map[int64]bool{}
worker_admission_host.go:111: 		for _, r := range p.Repositories {
worker_admission_host.go:112: 			if !repoPattern.MatchString(r.Repository) || r.RepositoryID < 1 || seenName[r.Repository] || seenID[r.RepositoryID] {
worker_admission_host.go:113: 				return errors.New("ci.worker_policy_invalid")
worker_admission_host.go:114: 			}
worker_admission_host.go:115: 			seenName[r.Repository] = true
worker_admission_host.go:116: 			seenID[r.RepositoryID] = true
worker_admission_host.go:117: 		}
worker_admission_host.go:118: 	}
worker_admission_host.go:119: 	if err := p.Storage.validate(); err != nil {
worker_admission_host.go:120: 		return err
worker_admission_host.go:121: 	}
worker_admission_host.go:122: 	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
worker_admission_host.go:123: 		return errors.New("ci.worker_socket_directory_invalid")
worker_admission_host.go:124: 	}
worker_admission_host.go:125: 	controlRoot := p.Storage.ColimaHome
worker_admission_host.go:126: 	if p.ControlPortSourceRoot != "" {
worker_admission_host.go:127: 		controlRoot = p.ControlPortSourceRoot
worker_admission_host.go:128: 		if !filepath.IsAbs(controlRoot) || filepath.Clean(controlRoot) != controlRoot || strings.ContainsAny(controlRoot, "\x00\r\n") || controlRoot == p.Storage.ColimaHome || p.ControlPortFile == p.WorkerPortFile {
worker_admission_host.go:129: 			return errors.New("ci.worker_port_source_invalid")
worker_admission_host.go:130: 		}
worker_admission_host.go:131: 	}
worker_admission_host.go:132: 	for _, source := range []struct{ path, root string }{{p.WorkerPortFile, p.Storage.ColimaHome}, {p.ControlPortFile, controlRoot}} {
worker_admission_host.go:133: 		if !filepath.IsAbs(source.path) || filepath.Clean(source.path) != source.path || strings.ContainsAny(source.path, "\x00\r\n") || !strings.HasPrefix(source.path, source.root+"/_lima/") || filepath.Base(source.path) != "ssh.config" {
worker_admission_host.go:134: 			return errors.New("ci.worker_port_source_invalid")
worker_admission_host.go:135: 		}
worker_admission_host.go:136: 	}
worker_admission_host.go:137: 	if _, err := workerFirewallScript(p.Firewall); err != nil {
worker_admission_host.go:138: 		return err
worker_admission_host.go:139: 	}
worker_admission_host.go:140: 	for _, s := range []string{p.AgentSHA256, p.EnvironmentSHA256, p.ServiceSHA256, p.FirewallSHA256, p.SSH.SHA256, p.SSHConfig.SHA256, p.KnownHosts.SHA256, p.ControlSSHConfig.SHA256} {
worker_admission_host.go:141: 		if !digestPattern.MatchString(s) {
worker_admission_host.go:142: 			return errors.New("ci.worker_pin_invalid")
worker_admission_host.go:143: 		}
worker_admission_host.go:144: 	}
worker_admission_host.go:145: 	for _, s := range []string{p.TokenFile, p.GuestRoot, p.SSH.Path, p.SSHConfig.Path, p.KnownHosts.Path, p.ControlSSHConfig.Path} {
worker_admission_host.go:146: 		if !filepath.IsAbs(s) || filepath.Clean(s) != s || strings.ContainsAny(s, "\x00\r\n") {
worker_admission_host.go:147: 			return errors.New("ci.worker_path_invalid")
worker_admission_host.go:148: 		}
worker_admission_host.go:149: 	}
worker_admission_host.go:150: 	if !namePattern.MatchString(p.SSHHost) || !namePattern.MatchString(p.ControlSSHHost) || p.SSHHost == p.ControlSSHHost || !strings.HasPrefix(p.GuestRoot, "/home/") || p.MemoryBytes < 256<<20 || p.MemoryBytes > 8<<30 || p.CPUQuota < 10000 || p.CPUQuota > 400000 {
worker_admission_host.go:151: 		return errors.New("ci.worker_limits_invalid")
worker_admission_host.go:152: 	}
worker_admission_host.go:153: 	seen := map[string]string{}
worker_admission_host.go:154: 	for _, s := range strings.Split(p.Labels, ",") {
worker_admission_host.go:155: 		pair := strings.SplitN(s, "=", 2)
worker_admission_host.go:156: 		if len(pair) != 2 || pair[1] == "" || seen[pair[0]] != "" {
worker_admission_host.go:157: 			return errors.New("ci.worker_labels_invalid")
worker_admission_host.go:158: 		}
worker_admission_host.go:159: 		seen[pair[0]] = pair[1]
worker_admission_host.go:160: 	}
worker_admission_host.go:161: 	if len(seen) != 3 || seen["platform"] != "linux/arm64" {
worker_admission_host.go:162: 		return errors.New("ci.worker_repository_filter_invalid")
worker_admission_host.go:163: 	}
worker_admission_host.go:164: 	if p.Schema == workerPolicySchemaV1 {
worker_admission_host.go:165: 		if seen["repo"] != p.Repository || seen["pool"] == "" {
worker_admission_host.go:166: 			return errors.New("ci.worker_repository_filter_invalid")
worker_admission_host.go:167: 		}
worker_admission_host.go:168: 	} else {
worker_admission_host.go:169: 		// VERIFIED against Woodpecker 3.18.1's actual scheduler
worker_admission_host.go:170: 		// (server/scheduler/filter.go createFilterFunc, run under test
worker_admission_host.go:171: 		// 2026-09-16): agent labels match EXACT-OR-WILDCARD only, so a
worker_admission_host.go:172: 		// comma-joined repo value matches NOTHING. The bounded multi-repo
worker_admission_host.go:173: 		// shape is repo=* plus a REQUIRED !pool binding — the scheduler
worker_admission_host.go:174: 		// only assigns tasks whose pipeline config carries that exact pool
worker_admission_host.go:175: 		// label. Exact repository admission is enforced by the per-repo
worker_admission_host.go:176: 		// host revalidation loop and the bounded server repository set;
worker_admission_host.go:177: 		// the filter provides a pool scheduling boundary, not a repository fence.
worker_admission_host.go:178: 		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
worker_admission_host.go:179: 			return errors.New("ci.worker_repository_filter_invalid")
worker_admission_host.go:180: 		}
worker_admission_host.go:181: 	}
worker_admission_host.go:182: 	if p.ProxyPort < 1024 || p.ProxyPort > 65535 || p.ControlPort < 1024 || p.ControlPort > 65535 || p.ControlRemotePort < 1024 || p.ControlRemotePort > 65535 || p.WorkerPort < 1024 || p.WorkerPort > 65535 || p.ProxyPort == p.ControlPort {
worker_admission_host.go:183: 		return errors.New("ci.worker_transport_policy_invalid")
worker_admission_host.go:184: 	}
worker_admission_host.go:185: 	return nil
worker_admission_host.go:186: }
worker_admission_host.go:187: 
worker_admission_host.go:188: func (s Store) InstallWorker(p WorkerPolicy) error {
worker_admission_host.go:189: 	if err := s.init(); err != nil {
worker_admission_host.go:190: 		return err
worker_admission_host.go:191: 	}
worker_admission_host.go:192: 	if err := p.validate(); err != nil {
worker_admission_host.go:193: 		return err
worker_admission_host.go:194: 	}
worker_admission_host.go:195: 	return write(s.dir("workers", p.ID, "policy.json"), p)
worker_admission_host.go:196: }
worker_admission_host.go:197: 
worker_admission_host.go:198: func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
worker_admission_host.go:199: 	var p WorkerPolicy
worker_admission_host.go:200: 	if !namePattern.MatchString(id) {
worker_admission_host.go:201: 		return p, errors.New("ci.worker_id_invalid")
worker_admission_host.go:202: 	}
worker_admission_host.go:203: 	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
worker_admission_host.go:204: 		return p, err
worker_admission_host.go:205: 	}
worker_admission_host.go:206: 	if p.ID != id {
worker_admission_host.go:207: 		return p, errors.New("ci.worker_policy_identity_mismatch")
worker_admission_host.go:208: 	}
worker_admission_host.go:209: 	return p, p.validate()
worker_admission_host.go:210: }
worker_admission_host.go:211: 
worker_admission_host.go:212: type workerOwner struct {
worker_admission_host.go:213: 	Schema       string `json:"schema"`
worker_admission_host.go:214: 	Root         string `json:"root"`
worker_admission_host.go:215: 	PolicyDigest string `json:"policy_digest"`
worker_admission_host.go:216: }
worker_admission_host.go:217: 
worker_admission_host.go:218: const workerOwnerName = ".zeo-worker-admission-owner.json"
worker_admission_host.go:219: 
worker_admission_host.go:220: type hostWorker struct {
worker_admission_host.go:221: 	s               Store
worker_admission_host.go:222: 	p               WorkerPolicy
worker_admission_host.go:223: 	client          *http.Client
worker_admission_host.go:224: 	token           string
worker_admission_host.go:225: 	mu              sync.Mutex
worker_admission_host.go:226: 	listener        net.Listener
worker_admission_host.go:227: 	connections     map[net.Conn]bool
worker_admission_host.go:228: 	tunnel          *exec.Cmd
worker_admission_host.go:229: 	tunnelDone      chan error
worker_admission_host.go:230: 	controlTunnel   *exec.Cmd
worker_admission_host.go:231: 	controlDone     chan error
worker_admission_host.go:232: 	reserved        bool
worker_admission_host.go:233: 	transportOpened time.Time
worker_admission_host.go:234: 	// next is set ONLY by Store.TransitionWorker: the already-installed
worker_admission_host.go:235: 	// incoming policy a bounded profile transition replaces p with.
worker_admission_host.go:236: 	next             *WorkerPolicy
worker_admission_host.go:237: 	previous         *WorkerPolicy
worker_admission_host.go:238: 	transitionInputs *WorkerPolicy
worker_admission_host.go:239: 	migrateLabels    bool
worker_admission_host.go:240: }
worker_admission_host.go:241: 
worker_admission_host.go:242: func (s Store) workerBackend(id string) (*hostWorker, error) {
worker_admission_host.go:243: 	p, err := s.WorkerPolicy(id)
worker_admission_host.go:244: 	if err != nil {
worker_admission_host.go:245: 		return nil, err
worker_admission_host.go:246: 	}
worker_admission_host.go:247: 	b, err := seatprofile.ReadPrivateDocument(p.TokenFile)
worker_admission_host.go:248: 	if err != nil {
worker_admission_host.go:249: 		return nil, errors.New("ci.worker_credential_unavailable")
worker_admission_host.go:250: 	}
worker_admission_host.go:251: 	token := strings.TrimSpace(string(b))
worker_admission_host.go:252: 	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
worker_admission_host.go:253: 		return nil, errors.New("ci.worker_credential_invalid")
worker_admission_host.go:254: 	}
worker_admission_host.go:255: 	return &hostWorker{s: s, p: p, token: token, connections: map[net.Conn]bool{}, client: &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.worker_redirect_refused") }}}, nil
worker_admission_host.go:256: }
worker_admission_host.go:257: 
worker_admission_host.go:258: func (s Store) ServeWorker(ctx context.Context, id string) error {
worker_admission_host.go:259: 	b, err := s.workerBackend(id)
worker_admission_host.go:260: 	if err != nil {
worker_admission_host.go:261: 		return err
worker_admission_host.go:262: 	}
worker_admission_host.go:263: 	defer func() { b.token = "" }()
worker_admission_host.go:264: 	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
worker_admission_host.go:265: }
worker_admission_host.go:266: func (s Store) ReconcileWorker(ctx context.Context, id string) error {
worker_admission_host.go:267: 	b, err := s.workerBackend(id)
worker_admission_host.go:268: 	if err != nil {
worker_admission_host.go:269: 		return err
worker_admission_host.go:270: 	}
worker_admission_host.go:271: 	defer func() { b.token = "" }()
worker_admission_host.go:272: 	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
worker_admission_host.go:273: }
worker_admission_host.go:274: 
worker_admission_host.go:275: func (b *hostWorker) api(ctx context.Context, method, path string, body any, target any) error {
worker_admission_host.go:276: 	var input io.Reader
worker_admission_host.go:277: 	if body != nil {
worker_admission_host.go:278: 		raw, err := json.Marshal(body)
worker_admission_host.go:279: 		if err != nil {
worker_admission_host.go:280: 			return err
worker_admission_host.go:281: 		}
worker_admission_host.go:282: 		input = bytes.NewReader(raw)
worker_admission_host.go:283: 	}
worker_admission_host.go:284: 	req, err := http.NewRequestWithContext(ctx, method, b.p.URL+path, input)
worker_admission_host.go:285: 	if err != nil {
worker_admission_host.go:286: 		return err
worker_admission_host.go:287: 	}
worker_admission_host.go:288: 	req.Header.Set("Authorization", "Bearer "+b.token)
worker_admission_host.go:289: 	req.Header.Set("Content-Type", "application/json")
worker_admission_host.go:290: 	r, err := b.client.Do(req)
worker_admission_host.go:291: 	if err != nil {
worker_admission_host.go:292: 		if ctx.Err() != nil {
worker_admission_host.go:293: 			return ctx.Err()
worker_admission_host.go:294: 		}
worker_admission_host.go:295: 		return errors.New("ci.worker_provider_unavailable")
worker_admission_host.go:296: 	}
worker_admission_host.go:297: 	defer r.Body.Close()
worker_admission_host.go:298: 	if r.StatusCode != http.StatusOK {
worker_admission_host.go:299: 		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
worker_admission_host.go:300: 	}
worker_admission_host.go:301: 	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
worker_admission_host.go:302: 	if err != nil || len(raw) >= 1<<20 {
worker_admission_host.go:303: 		if ctx.Err() != nil {
worker_admission_host.go:304: 			return ctx.Err()
worker_admission_host.go:305: 		}
worker_admission_host.go:306: 		return errors.New("ci.worker_provider_response_invalid")
worker_admission_host.go:307: 	}
worker_admission_host.go:308: 	if target != nil && json.Unmarshal(raw, target) != nil {
worker_admission_host.go:309: 		return errors.New("ci.worker_provider_response_invalid")
worker_admission_host.go:310: 	}
worker_admission_host.go:311: 	return nil
worker_admission_host.go:312: }
worker_admission_host.go:313: 
worker_admission_host.go:314: func (b *hostWorker) pause(ctx context.Context, value bool) error {
worker_admission_host.go:315: 	path := fmt.Sprintf("/api/agents/%d", b.p.AgentID)
worker_admission_host.go:316: 	if err := b.api(ctx, http.MethodPatch, path, map[string]bool{"no_schedule": value}, nil); err != nil {
worker_admission_host.go:317: 		return err
worker_admission_host.go:318: 	}
worker_admission_host.go:319: 	var actual struct {
worker_admission_host.go:320: 		ID     int64 `json:"id"`
worker_admission_host.go:321: 		Paused bool  `json:"no_schedule"`
worker_admission_host.go:322: 	}
worker_admission_host.go:323: 	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
worker_admission_host.go:324: 		return err
worker_admission_host.go:325: 	}
worker_admission_host.go:326: 	if actual.ID != b.p.AgentID || actual.Paused != value {
worker_admission_host.go:327: 		return errors.New("ci.worker_pause_not_converged")
worker_admission_host.go:328: 	}
worker_admission_host.go:329: 	return nil
worker_admission_host.go:330: }
worker_admission_host.go:331: 
worker_admission_host.go:332: func (b *hostWorker) Fence(ctx context.Context) error {
worker_admission_host.go:333: 	b.mu.Lock()
worker_admission_host.go:334: 	if b.listener != nil {
worker_admission_host.go:335: 		_ = b.listener.Close()
worker_admission_host.go:336: 		b.listener = nil
worker_admission_host.go:337: 	}
worker_admission_host.go:338: 	for c := range b.connections {
worker_admission_host.go:339: 		_ = c.Close()
worker_admission_host.go:340: 	}
worker_admission_host.go:341: 	worker, control := b.tunnel, b.controlTunnel
worker_admission_host.go:342: 	b.mu.Unlock()
worker_admission_host.go:343: 	stopErr := b.stopTunnels(ctx)
worker_admission_host.go:344: 	// Also cover interruption before SSH has created its control socket.
worker_admission_host.go:345: 	for _, cmd := range []*exec.Cmd{worker, control} {
worker_admission_host.go:346: 		if cmd != nil && cmd.Process != nil {
worker_admission_host.go:347: 			_ = cmd.Process.Kill()
worker_admission_host.go:348: 		}
worker_admission_host.go:349: 	}
worker_admission_host.go:350: 	pauseErr := b.pause(ctx, true)
worker_admission_host.go:351: 	// Closing transport prevents new delivery, but a live agent may already
worker_admission_host.go:352: 	// hold a workflow that has not created its first container. Fence that
worker_admission_host.go:353: 	// executor before treating an empty Docker inventory as quiescence.
worker_admission_host.go:354: 	workerErr := b.verifyWorkerInputs(ctx)
worker_admission_host.go:355: 	if workerErr == nil {
worker_admission_host.go:356: 		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
worker_admission_host.go:357: 	}
worker_admission_host.go:358: 	return errors.Join(stopErr, pauseErr, workerErr)
worker_admission_host.go:359: }
worker_admission_host.go:360: 
worker_admission_host.go:361: func (b *hostWorker) socketPath(kind string) string {
worker_admission_host.go:362: 	return filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + b.p.ID))[:32]+"-"+kind+".sock")
worker_admission_host.go:363: }
worker_admission_host.go:364: 
worker_admission_host.go:365: // OpenSSH's private control socket is the supported owner handle for an
worker_admission_host.go:366: // orphaned tunnel. Reconciliation does not guess PIDs or kill matching names.
worker_admission_host.go:367: func (b *hostWorker) stopTunnels(ctx context.Context) error {
worker_admission_host.go:368: 	if seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
worker_admission_host.go:369: 		return errors.New("ci.worker_socket_directory_unsafe")
worker_admission_host.go:370: 	}
worker_admission_host.go:371: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
worker_admission_host.go:372: 		return err
worker_admission_host.go:373: 	}
worker_admission_host.go:374: 	for _, kind := range []string{"worker", "control"} {
worker_admission_host.go:375: 		path := b.socketPath(kind)
worker_admission_host.go:376: 		info, err := os.Lstat(path)
worker_admission_host.go:377: 		if os.IsNotExist(err) {
worker_admission_host.go:378: 			continue
worker_admission_host.go:379: 		}
worker_admission_host.go:380: 		if err != nil || info.Mode()&os.ModeSocket == 0 {
worker_admission_host.go:381: 			return errors.New("ci.worker_tunnel_handle_unsafe")
worker_admission_host.go:382: 		}
worker_admission_host.go:383: 		c, cancel := context.WithTimeout(ctx, 5*time.Second)
worker_admission_host.go:384: 		cmd := exec.CommandContext(c, b.p.SSH.Path, "-F", "/dev/null", "-S", path, "-O", "exit", b.p.SSHHost)
worker_admission_host.go:385: 		cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
worker_admission_host.go:386: 		err = cmd.Run()
worker_admission_host.go:387: 		cancel()
worker_admission_host.go:388: 		if err != nil {
worker_admission_host.go:389: 			// An interrupted master can leave its filesystem socket behind.
worker_admission_host.go:390: 			// Remove only this unchanged, proved-unlistened owner handle.
worker_admission_host.go:391: 			if err := removeDeadWorkerSocket(ctx, path, info); err != nil {
worker_admission_host.go:392: 				return err
worker_admission_host.go:393: 			}
worker_admission_host.go:394: 		}
worker_admission_host.go:395: 	}
worker_admission_host.go:396: 	return nil
worker_admission_host.go:397: }
worker_admission_host.go:398: 
worker_admission_host.go:399: func (b *hostWorker) owner() workerOwner {
worker_admission_host.go:400: 	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
worker_admission_host.go:401: }
worker_admission_host.go:402: func (b *hostWorker) ownerPath() string {
worker_admission_host.go:403: 	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
worker_admission_host.go:404: }
worker_admission_host.go:405: func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
worker_admission_host.go:406: 	_, err := os.Lstat(b.ownerPath())
worker_admission_host.go:407: 	if os.IsNotExist(err) {
worker_admission_host.go:408: 		return false, nil
worker_admission_host.go:409: 	}
worker_admission_host.go:410: 	if err != nil {
worker_admission_host.go:411: 		return true, err
worker_admission_host.go:412: 	}
worker_admission_host.go:413: 	var old workerOwner
worker_admission_host.go:414: 	if err = read(b.ownerPath(), &old); err != nil {
worker_admission_host.go:415: 		return true, errors.New("ci.worker_owner_unreadable")
worker_admission_host.go:416: 	}
worker_admission_host.go:417: 	if old != b.owner() {
worker_admission_host.go:418: 		return true, errors.New("ci.worker_foreign_ownership")
worker_admission_host.go:419: 	}
worker_admission_host.go:420: 	return true, nil
worker_admission_host.go:421: }
worker_admission_host.go:422: func (b *hostWorker) Reserve(context.Context) (func(), error) {
worker_admission_host.go:423: 	return b.reserve(b.p.Storage.validateLive)
worker_admission_host.go:424: }
worker_admission_host.go:425: 
worker_admission_host.go:426: func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
worker_admission_host.go:427: 	release, err := reserveExternalStorageChecked(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)}, validateStorage)
worker_admission_host.go:428: 	if err != nil {
worker_admission_host.go:429: 		return nil, err
worker_admission_host.go:430: 	}
worker_admission_host.go:431: 	b.mu.Lock()
worker_admission_host.go:432: 	b.reserved = true
worker_admission_host.go:433: 	b.mu.Unlock()
worker_admission_host.go:434: 	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
worker_admission_host.go:435: }
worker_admission_host.go:436: func (b *hostWorker) Claim(context.Context) error {
worker_admission_host.go:437: 	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
worker_admission_host.go:438: }
worker_admission_host.go:439: 
worker_admission_host.go:440: // Runtime owns repair logic; independently installed policy supplies only
worker_admission_host.go:441: // desired rules. The complete firewall fingerprint must still match afterward.
worker_admission_host.go:442: func (b *hostWorker) Prepare(ctx context.Context) error {
worker_admission_host.go:443: 	script, err := workerFirewallScript(b.p.Firewall)
worker_admission_host.go:444: 	if err != nil {
worker_admission_host.go:445: 		return err
worker_admission_host.go:446: 	}
worker_admission_host.go:447: 	if _, err = b.ssh(ctx, script); err != nil {
worker_admission_host.go:448: 		return errors.New("ci.worker_firewall_repair_failed")
worker_admission_host.go:449: 	}
worker_admission_host.go:450: 	// A disconnected agent can exit successfully, so Restart=on-failure is
worker_admission_host.go:451: 	// insufficient. Start it once under this admission claim after checking
worker_admission_host.go:452: 	// all executable inputs. Scheduling and the owned transport remain closed.
worker_admission_host.go:453: 	if err := b.verifyWorkerInputs(ctx); err != nil {
worker_admission_host.go:454: 		return err
worker_admission_host.go:455: 	}
worker_admission_host.go:456: 	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
worker_admission_host.go:457: 		return errors.New("ci.worker_service_start_failed")
worker_admission_host.go:458: 	}
worker_admission_host.go:459: 	return nil
worker_admission_host.go:460: }
worker_admission_host.go:461: 
worker_admission_host.go:462: func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
worker_admission_host.go:463: 	inputs := b.p
worker_admission_host.go:464: 	if b.transitionInputs != nil {
worker_admission_host.go:465: 		inputs = *b.transitionInputs
worker_admission_host.go:466: 	}
worker_admission_host.go:467: 	root := inputs.GuestRoot
worker_admission_host.go:468: 	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
worker_admission_host.go:469: 	if err != nil {
worker_admission_host.go:470: 		return err
worker_admission_host.go:471: 	}
worker_admission_host.go:472: 	lines := strings.Split(files, "\n")
worker_admission_host.go:473: 	if len(lines) != 3 {
worker_admission_host.go:474: 		return errors.New("ci.worker_guest_configuration_incomplete")
worker_admission_host.go:475: 	}
worker_admission_host.go:476: 	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
worker_admission_host.go:477: 		if !strings.HasPrefix(lines[i], pin+" ") {
worker_admission_host.go:478: 			return errors.New("ci.worker_guest_pin_mismatch")
worker_admission_host.go:479: 		}
worker_admission_host.go:480: 	}
worker_admission_host.go:481: 	return nil
worker_admission_host.go:482: }
worker_admission_host.go:483: func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
worker_admission_host.go:484: func (b *hostWorker) ReleaseOwnership(context.Context) error {
worker_admission_host.go:485: 	var old workerOwner
worker_admission_host.go:486: 	if err := read(b.ownerPath(), &old); err != nil {
worker_admission_host.go:487: 		return err
worker_admission_host.go:488: 	}
worker_admission_host.go:489: 	if old != b.owner() {
worker_admission_host.go:490: 		return errors.New("ci.worker_foreign_ownership")
worker_admission_host.go:491: 	}
worker_admission_host.go:492: 	if err := os.Remove(b.ownerPath()); err != nil {
worker_admission_host.go:493: 		return err
worker_admission_host.go:494: 	}
worker_admission_host.go:495: 	d, err := os.Open(filepath.Dir(b.ownerPath()))
worker_admission_host.go:496: 	if err != nil {
worker_admission_host.go:497: 		return err
worker_admission_host.go:498: 	}
worker_admission_host.go:499: 	defer d.Close()
worker_admission_host.go:500: 	return d.Sync()
worker_admission_host.go:501: }
worker_admission_host.go:502: func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
worker_admission_host.go:503: 	dir := b.s.dir("workers", b.p.ID, "observations")
worker_admission_host.go:504: 	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
worker_admission_host.go:505: 		return err
worker_admission_host.go:506: 	}
worker_admission_host.go:507: 	return b.recordSuperseded(state)
worker_admission_host.go:508: }
worker_admission_host.go:509: 
worker_admission_host.go:510: func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
worker_admission_host.go:511: func checkWorkerFile(ref seatprofile.FileReference) error {
worker_admission_host.go:512: 	info, err := os.Lstat(ref.Path)
worker_admission_host.go:513: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 {
worker_admission_host.go:514: 		return errors.New("ci.worker_host_file_unsafe")
worker_admission_host.go:515: 	}
worker_admission_host.go:516: 	raw, err := os.ReadFile(ref.Path)
worker_admission_host.go:517: 	if err != nil || len(raw) > 1<<20 || BytesDigest(raw) != ref.SHA256 {
worker_admission_host.go:518: 		return errors.New("ci.worker_host_file_changed")
worker_admission_host.go:519: 	}
worker_admission_host.go:520: 	return nil
worker_admission_host.go:521: }
worker_admission_host.go:522: func workerSSHPort(raw []byte) (string, error) {
worker_admission_host.go:523: 	port := ""
worker_admission_host.go:524: 	for _, line := range strings.Split(string(raw), "\n") {
worker_admission_host.go:525: 		fields := strings.Fields(line)
worker_admission_host.go:526: 		if len(fields) > 0 && strings.EqualFold(fields[0], "Port") {
worker_admission_host.go:527: 			if len(fields) != 2 || port != "" {
worker_admission_host.go:528: 				return "", errors.New("ci.worker_port_ambiguous")
worker_admission_host.go:529: 			}
worker_admission_host.go:530: 			v, err := strconv.Atoi(fields[1])
worker_admission_host.go:531: 			if err != nil || v < 1024 || v > 65535 {
worker_admission_host.go:532: 				return "", errors.New("ci.worker_port_invalid")
worker_admission_host.go:533: 			}
worker_admission_host.go:534: 			port = strconv.Itoa(v)
worker_admission_host.go:535: 		}
worker_admission_host.go:536: 	}
worker_admission_host.go:537: 	if port == "" {
worker_admission_host.go:538: 		return "", errors.New("ci.worker_port_unavailable")
worker_admission_host.go:539: 	}
worker_admission_host.go:540: 	return port, nil
worker_admission_host.go:541: }
worker_admission_host.go:542: 
worker_admission_host.go:543: // Lima may choose a new localhost port on boot. Only that integer is consumed
worker_admission_host.go:544: // as data; identity, commands and host authentication come from pinned policy.
worker_admission_host.go:545: func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
worker_admission_host.go:546: 	// A separate control root is a canonical read boundary, not an alias into
worker_admission_host.go:547: 	// another tree. Existing single-home inputs retain their historical checks.
worker_admission_host.go:548: 	if b.p.ControlPortSourceRoot != "" && portFile == b.p.ControlPortFile {
worker_admission_host.go:549: 		canonical, err := filepath.EvalSymlinks(portFile)
worker_admission_host.go:550: 		if err != nil || canonical != portFile {
worker_admission_host.go:551: 			return nil, errors.New("ci.worker_port_source_unsafe")
worker_admission_host.go:552: 		}
worker_admission_host.go:553: 	}
worker_admission_host.go:554: 
worker_admission_host.go:555: 	info, err := os.Lstat(portFile)
worker_admission_host.go:556: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
worker_admission_host.go:557: 		return nil, errors.New("ci.worker_port_source_unsafe")
worker_admission_host.go:558: 	}
worker_admission_host.go:559: 	raw, err := os.ReadFile(portFile)
worker_admission_host.go:560: 	if err != nil {
worker_admission_host.go:561: 		return nil, errors.New("ci.worker_port_unavailable")
worker_admission_host.go:562: 	}
worker_admission_host.go:563: 	port, err := workerSSHPort(raw)
worker_admission_host.go:564: 	if err != nil {
worker_admission_host.go:565: 		return nil, err
worker_admission_host.go:566: 	}
worker_admission_host.go:567: 	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
worker_admission_host.go:568: }
worker_admission_host.go:569: func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
worker_admission_host.go:570: 	if err := b.checkHostFiles(); err != nil {
worker_admission_host.go:571: 		return "", err
worker_admission_host.go:572: 	}
worker_admission_host.go:573: 	c, cancel := context.WithTimeout(ctx, 15*time.Second)
worker_admission_host.go:574: 	defer cancel()
worker_admission_host.go:575: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
worker_admission_host.go:576: 	if err != nil {
worker_admission_host.go:577: 		return "", err
worker_admission_host.go:578: 	}
worker_admission_host.go:579: 	args = append(args, "-o", "ControlMaster=no", "-o", "ControlPath=none", b.p.SSHHost, "sh -eu -c "+workerQuote(script))
worker_admission_host.go:580: 	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
worker_admission_host.go:581: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
worker_admission_host.go:582: 	var out workerBuffer
worker_admission_host.go:583: 	cmd.Stdout = &out
worker_admission_host.go:584: 	if err := cmd.Run(); err != nil {
worker_admission_host.go:585: 		if ctx.Err() != nil {
worker_admission_host.go:586: 			return "", ctx.Err()
worker_admission_host.go:587: 		}
worker_admission_host.go:588: 		return "", errors.New("ci.worker_guest_observation_failed")
worker_admission_host.go:589: 	}
worker_admission_host.go:590: 	return strings.TrimSpace(out.String()), nil
worker_admission_host.go:591: }
worker_admission_host.go:592: 
worker_admission_host.go:593: func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
worker_admission_host.go:594: func (b *hostWorker) check(ctx context.Context, registration bool) error {
worker_admission_host.go:595: 	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
worker_admission_host.go:596: }
worker_admission_host.go:597: func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
worker_admission_host.go:598: 	b.mu.Lock()
worker_admission_host.go:599: 	reserved := b.reserved
worker_admission_host.go:600: 	b.mu.Unlock()
worker_admission_host.go:601: 	if !reserved {
worker_admission_host.go:602: 		return errors.New("ci.worker_reservation_not_held")
worker_admission_host.go:603: 	}
worker_admission_host.go:604: 	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
worker_admission_host.go:605: 		return errors.New("ci.worker_ownership_lost")
worker_admission_host.go:606: 	}
worker_admission_host.go:607: 	if err := storageCheck(); err != nil {
worker_admission_host.go:608: 		return err
worker_admission_host.go:609: 	}
worker_admission_host.go:610: 	if err := b.checkHostFiles(); err != nil {
worker_admission_host.go:611: 		return err
worker_admission_host.go:612: 	}
worker_admission_host.go:613: 	// EVERY admitted repository is revalidated exactly, in policy order —
worker_admission_host.go:614: 	// a v2 plan is only as admitted as its weakest member.
worker_admission_host.go:615: 	for _, admitted := range b.p.admittedRepositories() {
worker_admission_host.go:616: 		var repo struct {
worker_admission_host.go:617: 			ID       int64           `json:"id"`
worker_admission_host.go:618: 			FullName string          `json:"full_name"`
worker_admission_host.go:619: 			Active   bool            `json:"active"`
worker_admission_host.go:620: 			Trusted  map[string]bool `json:"trusted"`
worker_admission_host.go:621: 		}
worker_admission_host.go:622: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d", admitted.RepositoryID), nil, &repo); err != nil {
worker_admission_host.go:623: 			return err
worker_admission_host.go:624: 		}
worker_admission_host.go:625: 		if repo.ID != admitted.RepositoryID || repo.FullName != admitted.Repository || !repo.Active || repo.Trusted["network"] || repo.Trusted["volumes"] || repo.Trusted["security"] {
worker_admission_host.go:626: 			return errors.New("ci.worker_repository_mismatch")
worker_admission_host.go:627: 		}
worker_admission_host.go:628: 	}
worker_admission_host.go:629: 	var agent struct {
worker_admission_host.go:630: 		ID          int64             `json:"id"`
worker_admission_host.go:631: 		Version     string            `json:"version"`
worker_admission_host.go:632: 		Platform    string            `json:"platform"`
worker_admission_host.go:633: 		Backend     string            `json:"backend"`
worker_admission_host.go:634: 		Capacity    int               `json:"capacity"`
worker_admission_host.go:635: 		Labels      map[string]string `json:"custom_labels"`
worker_admission_host.go:636: 		Paused      bool              `json:"no_schedule"`
worker_admission_host.go:637: 		LastContact int64             `json:"last_contact"`
worker_admission_host.go:638: 	}
worker_admission_host.go:639: 	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
worker_admission_host.go:640: 		return err
worker_admission_host.go:641: 	}
worker_admission_host.go:642: 	// Only a paused, never-connected provider record may defer metadata.
worker_admission_host.go:643: 	// No remembered mode: every connection re-reads this complete tuple.
worker_admission_host.go:644: 	fresh := agent.Paused && agent.Version == "" && agent.Platform == "" && agent.Backend == "" && agent.Capacity == 0 && len(agent.Labels) == 0 && agent.LastContact == 0
worker_admission_host.go:645: 	if agent.ID != b.p.AgentID || (!fresh && (agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3))) {
worker_admission_host.go:646: 		return errors.New("ci.worker_agent_mismatch")
worker_admission_host.go:647: 	}
worker_admission_host.go:648: 	if (registration || b.next != nil) && !agent.Paused {
worker_admission_host.go:649: 		return errors.New("ci.worker_authentication_pause_mismatch")
worker_admission_host.go:650: 	}
worker_admission_host.go:651: 	for _, label := range strings.Split(b.p.Labels, ",") {
worker_admission_host.go:652: 		kv := strings.SplitN(label, "=", 2)
worker_admission_host.go:653: 		if !fresh && !registration && agent.Labels[kv[0]] != kv[1] {
worker_admission_host.go:654: 			return errors.New("ci.worker_repository_filter_mismatch")
worker_admission_host.go:655: 		}
worker_admission_host.go:656: 	}
worker_admission_host.go:657: 	root := b.p.GuestRoot
worker_admission_host.go:658: 	// A pinned unit file is insufficient if a drop-in or an already-running
worker_admission_host.go:659: 	// different executable actually owns the service.
worker_admission_host.go:660: 	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
worker_admission_host.go:661: 	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
worker_admission_host.go:662: 		return errors.New("ci.worker_running_identity_mismatch")
worker_admission_host.go:663: 	}
worker_admission_host.go:664: 	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
worker_admission_host.go:665: 		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
worker_admission_host.go:666: 		"sed -n '/^WOODPECKER_MAX_WORKFLOWS=/p; /^WOODPECKER_AGENT_LABELS=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=/p; /^WOODPECKER_SERVER=/p' " + workerQuote(root+"/agent.env")
worker_admission_host.go:667: 	out, err := b.ssh(ctx, script)
worker_admission_host.go:668: 	if err != nil {
worker_admission_host.go:669: 		return err
worker_admission_host.go:670: 	}
worker_admission_host.go:671: 	lines := strings.Split(out, "\n")
worker_admission_host.go:672: 	if len(lines) != 12 {
worker_admission_host.go:673: 		return errors.New("ci.worker_guest_configuration_incomplete")
worker_admission_host.go:674: 	}
worker_admission_host.go:675: 	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
worker_admission_host.go:676: 		if !strings.HasPrefix(lines[i], pin+" ") {
worker_admission_host.go:677: 			return errors.New("ci.worker_guest_pin_mismatch")
worker_admission_host.go:678: 		}
worker_admission_host.go:679: 	}
worker_admission_host.go:680: 	want := map[string]string{"MemoryMax": "536870912", "CPUQuotaPerSecUSec": "500ms", "TasksMax": "128", "WOODPECKER_MAX_WORKFLOWS": "1", "WOODPECKER_AGENT_LABELS": b.p.Labels, "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA": fmt.Sprint(b.p.CPUQuota), "WOODPECKER_SERVER": fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)}
worker_admission_host.go:681: 	for _, line := range lines[3:] {
worker_admission_host.go:682: 		kv := strings.SplitN(line, "=", 2)
worker_admission_host.go:683: 		if len(kv) != 2 || want[kv[0]] != kv[1] {
worker_admission_host.go:684: 			return errors.New("ci.worker_guest_limit_mismatch")
worker_admission_host.go:685: 		}
worker_admission_host.go:686: 		delete(want, kv[0])
worker_admission_host.go:687: 	}
worker_admission_host.go:688: 	if len(want) != 0 {
worker_admission_host.go:689: 		return errors.New("ci.worker_guest_configuration_incomplete")
worker_admission_host.go:690: 	}
worker_admission_host.go:691: 	firewall, err := b.ssh(ctx, "sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD")
worker_admission_host.go:692: 	if err != nil {
worker_admission_host.go:693: 		return err
worker_admission_host.go:694: 	}
worker_admission_host.go:695: 	if BytesDigest([]byte(firewall+"\n")) != b.p.FirewallSHA256 {
worker_admission_host.go:696: 		return errors.New("ci.worker_firewall_mismatch")
worker_admission_host.go:697: 	}
worker_admission_host.go:698: 	b.mu.Lock()
worker_admission_host.go:699: 	done := b.tunnelDone
worker_admission_host.go:700: 	controlDone := b.controlDone
worker_admission_host.go:701: 	b.mu.Unlock()
worker_admission_host.go:702: 	if done != nil {
worker_admission_host.go:703: 		select {
worker_admission_host.go:704: 		case <-done:
worker_admission_host.go:705: 			return errors.New("ci.worker_transport_lost")
worker_admission_host.go:706: 		default:
worker_admission_host.go:707: 		}
worker_admission_host.go:708: 	}
worker_admission_host.go:709: 	if controlDone != nil {
worker_admission_host.go:710: 		select {
worker_admission_host.go:711: 		case <-controlDone:
worker_admission_host.go:712: 			return errors.New("ci.worker_control_transport_lost")
worker_admission_host.go:713: 		default:
worker_admission_host.go:714: 		}
worker_admission_host.go:715: 	}
worker_admission_host.go:716: 	return nil
worker_admission_host.go:717: }
worker_admission_host.go:718: 
worker_admission_host.go:719: func (b *hostWorker) checkHostFiles() error {
worker_admission_host.go:720: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
worker_admission_host.go:721: 		return err
worker_admission_host.go:722: 	}
worker_admission_host.go:723: 	for _, r := range []seatprofile.FileReference{b.p.SSHConfig, b.p.ControlSSHConfig, b.p.KnownHosts} {
worker_admission_host.go:724: 		if err := checkWorkerFile(r); err != nil {
worker_admission_host.go:725: 			return err
worker_admission_host.go:726: 		}
worker_admission_host.go:727: 	}
worker_admission_host.go:728: 	return nil
worker_admission_host.go:729: }
worker_admission_host.go:730: 
worker_admission_host.go:731: func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
worker_admission_host.go:732: 	b.transportOpened = time.Now()
worker_admission_host.go:733: 	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
worker_admission_host.go:734: 	if err != nil {
worker_admission_host.go:735: 		return err
worker_admission_host.go:736: 	}
worker_admission_host.go:737: 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
worker_admission_host.go:738: 	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
worker_admission_host.go:739: 	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
worker_admission_host.go:740: 	if err := control.Start(); err != nil {
worker_admission_host.go:741: 		return errors.New("ci.worker_control_tunnel_start_failed")
worker_admission_host.go:742: 	}
worker_admission_host.go:743: 	controlDone := make(chan error, 1)
worker_admission_host.go:744: 	b.mu.Lock()
worker_admission_host.go:745: 	b.controlTunnel = control
worker_admission_host.go:746: 	b.controlDone = controlDone
worker_admission_host.go:747: 	b.mu.Unlock()
worker_admission_host.go:748: 	go func() { controlDone <- control.Wait(); close(controlDone) }()
worker_admission_host.go:749: 	select {
worker_admission_host.go:750: 	case <-ctx.Done():
worker_admission_host.go:751: 		return ctx.Err()
worker_admission_host.go:752: 	case <-controlDone:
worker_admission_host.go:753: 		return errors.New("ci.worker_control_tunnel_failed")
worker_admission_host.go:754: 	case <-time.After(time.Second):
worker_admission_host.go:755: 	}
worker_admission_host.go:756: 	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ProxyPort))
worker_admission_host.go:757: 	if err != nil {
worker_admission_host.go:758: 		return errors.New("ci.worker_transport_bind_failed")
worker_admission_host.go:759: 	}
worker_admission_host.go:760: 	b.mu.Lock()
worker_admission_host.go:761: 	b.listener = ln
worker_admission_host.go:762: 	b.mu.Unlock()
worker_admission_host.go:763: 	go func() {
worker_admission_host.go:764: 		for {
worker_admission_host.go:765: 			c, err := ln.Accept()
worker_admission_host.go:766: 			if err != nil {
worker_admission_host.go:767: 				return
worker_admission_host.go:768: 			}
worker_admission_host.go:769: 			go b.proxy(ctx, c, check)
worker_admission_host.go:770: 		}
worker_admission_host.go:771: 	}()
worker_admission_host.go:772: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
worker_admission_host.go:773: 	if err != nil {
worker_admission_host.go:774: 		return err
worker_admission_host.go:775: 	}
worker_admission_host.go:776: 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
worker_admission_host.go:777: 	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
worker_admission_host.go:778: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
worker_admission_host.go:779: 	if err := cmd.Start(); err != nil {
worker_admission_host.go:780: 		return errors.New("ci.worker_tunnel_start_failed")
worker_admission_host.go:781: 	}
worker_admission_host.go:782: 	done := make(chan error, 1)
worker_admission_host.go:783: 	b.mu.Lock()
worker_admission_host.go:784: 	b.tunnel = cmd
worker_admission_host.go:785: 	b.tunnelDone = done
worker_admission_host.go:786: 	b.mu.Unlock()
worker_admission_host.go:787: 	go func() { done <- cmd.Wait(); close(done) }()
worker_admission_host.go:788: 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
worker_admission_host.go:789: 	select {
worker_admission_host.go:790: 	case <-ctx.Done():
worker_admission_host.go:791: 		return ctx.Err()
worker_admission_host.go:792: 	case <-done:
worker_admission_host.go:793: 		return errors.New("ci.worker_tunnel_failed")
worker_admission_host.go:794: 	case <-time.After(time.Second):
worker_admission_host.go:795: 	}
worker_admission_host.go:796: 	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
worker_admission_host.go:797: 	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
worker_admission_host.go:798: 		return errors.New("ci.worker_tunnel_unavailable")
worker_admission_host.go:799: 	}
worker_admission_host.go:800: 	return nil
worker_admission_host.go:801: }
worker_admission_host.go:802: func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.Context) error) {
worker_admission_host.go:803: 	defer c.Close()
worker_admission_host.go:804: 	if err := check(ctx); err != nil {
worker_admission_host.go:805: 		return
worker_admission_host.go:806: 	}
worker_admission_host.go:807: 	up, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ControlPort), 5*time.Second)
worker_admission_host.go:808: 	if err != nil {
worker_admission_host.go:809: 		return
worker_admission_host.go:810: 	}
worker_admission_host.go:811: 	defer up.Close()
worker_admission_host.go:812: 	b.mu.Lock()
worker_admission_host.go:813: 	if b.listener == nil {
worker_admission_host.go:814: 		b.mu.Unlock()
worker_admission_host.go:815: 		return
worker_admission_host.go:816: 	}
worker_admission_host.go:817: 	b.connections[c] = true
worker_admission_host.go:818: 	b.connections[up] = true
worker_admission_host.go:819: 	b.mu.Unlock()
worker_admission_host.go:820: 	defer func() { b.mu.Lock(); delete(b.connections, c); delete(b.connections, up); b.mu.Unlock() }()
worker_admission_host.go:821: 	done := make(chan struct{})
worker_admission_host.go:822: 	go func() { _, _ = io.Copy(up, c); _ = up.Close(); close(done) }()
worker_admission_host.go:823: 	_, _ = io.Copy(c, up)
worker_admission_host.go:824: 	_ = c.Close()
worker_admission_host.go:825: 	<-done
worker_admission_host.go:826: }
worker_admission_host.go:827: func (b *hostWorker) Enable(ctx context.Context) error {
worker_admission_host.go:828: 	return b.enable(ctx, b.Check)
worker_admission_host.go:829: }
worker_admission_host.go:830: 
worker_admission_host.go:831: // The check argument isolates storage hardware in fixtures; production always
worker_admission_host.go:832: // supplies Check, including the provider metadata and complete venue checks.
worker_admission_host.go:833: func (b *hostWorker) enable(ctx context.Context, check func(context.Context) error) error {
worker_admission_host.go:834: 	if err := b.awaitAuthentication(ctx); err != nil {
worker_admission_host.go:835: 		return err
worker_admission_host.go:836: 	}
worker_admission_host.go:837: 	// The bounded authentication wait must not make earlier admission checks stale.
worker_admission_host.go:838: 	if err := check(ctx); err != nil {
worker_admission_host.go:839: 		return err
worker_admission_host.go:840: 	}
worker_admission_host.go:841: 	return b.pause(ctx, false)
worker_admission_host.go:842: }
worker_admission_host.go:843: 
worker_admission_host.go:844: func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
worker_admission_host.go:845: 	if b.transportOpened.IsZero() {
worker_admission_host.go:846: 		return errors.New("ci.worker_transport_not_opened")
worker_admission_host.go:847: 	}
worker_admission_host.go:848: 	// Woodpecker 3.18.1 updates last_contact only after authenticated
worker_admission_host.go:849: 	// ReportHealth, normally every ten seconds. Require a newer heartbeat,
worker_admission_host.go:850: 	// while paused, rather than accepting historical registration metadata.
worker_admission_host.go:851: 	bounded, cancel := context.WithTimeout(ctx, 45*time.Second)
worker_admission_host.go:852: 	defer cancel()
worker_admission_host.go:853: 	for {
worker_admission_host.go:854: 		var actual struct {
worker_admission_host.go:855: 			ID          int64 `json:"id"`
worker_admission_host.go:856: 			Paused      bool  `json:"no_schedule"`
worker_admission_host.go:857: 			LastContact int64 `json:"last_contact"`
worker_admission_host.go:858: 		}
worker_admission_host.go:859: 		if err := b.api(bounded, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &actual); err != nil {
worker_admission_host.go:860: 			return err
worker_admission_host.go:861: 		}
worker_admission_host.go:862: 		if actual.ID != b.p.AgentID || !actual.Paused {
worker_admission_host.go:863: 			return errors.New("ci.worker_authentication_pause_mismatch")
worker_admission_host.go:864: 		}
worker_admission_host.go:865: 		now := time.Now().Unix()
worker_admission_host.go:866: 		if actual.LastContact > b.transportOpened.Unix() && actual.LastContact <= now && now-actual.LastContact <= 15 {
worker_admission_host.go:867: 			return nil
worker_admission_host.go:868: 		}
worker_admission_host.go:869: 		select {
worker_admission_host.go:870: 		case <-bounded.Done():
worker_admission_host.go:871: 			if ctx.Err() != nil {
worker_admission_host.go:872: 				return ctx.Err()
worker_admission_host.go:873: 			}
worker_admission_host.go:874: 			return errors.New("ci.worker_authenticated_heartbeat_unavailable")
worker_admission_host.go:875: 		case <-time.After(time.Second):
worker_admission_host.go:876: 		}
worker_admission_host.go:877: 	}
worker_admission_host.go:878: }
worker_admission_host.go:879: func (b *hostWorker) Quiescent(ctx context.Context) error {
worker_admission_host.go:880: 	// Repository-filtered venue: no running container can be discarded merely
worker_admission_host.go:881: 	// because the provider lost its matching execution record.
worker_admission_host.go:882: 	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
worker_admission_host.go:883: 	if err != nil {
worker_admission_host.go:884: 		return err
worker_admission_host.go:885: 	}
worker_admission_host.go:886: 	if out != "" {
worker_admission_host.go:887: 		return errors.New("ci.worker_guest_execution_unresolved")
worker_admission_host.go:888: 	}
worker_admission_host.go:889: 	// Inventory covers EVERY admitted repository: quiescence of one member
worker_admission_host.go:890: 	// never proves quiescence of the set.
worker_admission_host.go:891: 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
worker_admission_host.go:892: 	if b.next != nil {
worker_admission_host.go:893: 		repositories = append(repositories, b.next.admittedRepositories()...)
worker_admission_host.go:894: 	}
worker_admission_host.go:895: 	if b.previous != nil {
worker_admission_host.go:896: 		repositories = append(repositories, b.previous.admittedRepositories()...)
worker_admission_host.go:897: 	}
worker_admission_host.go:898: 	seen := map[WorkerRepository]bool{}
worker_admission_host.go:899: 	for _, admitted := range repositories {
worker_admission_host.go:900: 		if seen[admitted] {
worker_admission_host.go:901: 			continue
worker_admission_host.go:902: 		}
worker_admission_host.go:903: 		seen[admitted] = true
worker_admission_host.go:904: 		if err := b.repositoryInventory(ctx, admitted); err != nil {
worker_admission_host.go:905: 			return err
worker_admission_host.go:906: 		}
worker_admission_host.go:907: 	}
worker_admission_host.go:908: 	return nil
worker_admission_host.go:909: }
worker_admission_host.go:910: 
worker_admission_host.go:911: func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
worker_admission_host.go:912: 	for page := 1; page <= 20; page++ {
worker_admission_host.go:913: 		var runs []ServerPipeline
worker_admission_host.go:914: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
worker_admission_host.go:915: 			return err
worker_admission_host.go:916: 		}
worker_admission_host.go:917: 		for _, r := range runs {
worker_admission_host.go:918: 			switch r.Status {
worker_admission_host.go:919: 			case "success", "failure", "error", "canceled", "killed":
worker_admission_host.go:920: 			case "pending":
worker_admission_host.go:921: 				var detail ServerPipeline
worker_admission_host.go:922: 				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
worker_admission_host.go:923: 					return err
worker_admission_host.go:924: 				}
worker_admission_host.go:925: 				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
worker_admission_host.go:926: 					return errors.New("ci.worker_pending_execution_unresolved")
worker_admission_host.go:927: 				}
worker_admission_host.go:928: 			default:
worker_admission_host.go:929: 				return errors.New("ci.worker_provider_execution_unresolved")
worker_admission_host.go:930: 			}
worker_admission_host.go:931: 		}
worker_admission_host.go:932: 		if len(runs) < 50 {
worker_admission_host.go:933: 			return nil
worker_admission_host.go:934: 		}
worker_admission_host.go:935: 	}
worker_admission_host.go:936: 	return errors.New("ci.worker_inventory_requires_reconciliation")
worker_admission_host.go:937: }
worker_admission_host.go:938: 
worker_admission_host.go:939: func workerPipelineUnassigned(p ServerPipeline) bool {
worker_admission_host.go:940: 	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
worker_admission_host.go:941: 		return false
worker_admission_host.go:942: 	}
worker_admission_host.go:943: 	for _, w := range p.Workflows {
worker_admission_host.go:944: 		if w.AgentID != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
worker_admission_host.go:945: 			return false
worker_admission_host.go:946: 		}
worker_admission_host.go:947: 	}
worker_admission_host.go:948: 	return true
worker_admission_host.go:949: }
worker_admission_host.go:950: 
worker_admission_host.go:951: type workerBuffer struct{ bytes.Buffer }
worker_admission_host.go:952: 
worker_admission_host.go:953: func (b *workerBuffer) Write(p []byte) (int, error) {
worker_admission_host.go:954: 	if b.Len()+len(p) > 1<<20 {
worker_admission_host.go:955: 		return 0, errors.New("ci.worker_observation_limit")
worker_admission_host.go:956: 	}
worker_admission_host.go:957: 	return b.Buffer.Write(p)
worker_admission_host.go:958: }
````

## external_storage.go

SHA256 ba0a207cd36c288ed9b3dc55f1136af8aa30607efc3511986340184072f3ae37; bytes 6823.

````text
external_storage.go:1: package localci
external_storage.go:2: 
external_storage.go:3: import (
external_storage.go:4: 	"bytes"
external_storage.go:5: 	"context"
external_storage.go:6: 	"encoding/xml"
external_storage.go:7: 	"errors"
external_storage.go:8: 	"io"
external_storage.go:9: 	"math"
external_storage.go:10: 	"os"
external_storage.go:11: 	"os/exec"
external_storage.go:12: 	"path/filepath"
external_storage.go:13: 	"regexp"
external_storage.go:14: 	"runtime"
external_storage.go:15: 	"strings"
external_storage.go:16: 	"time"
external_storage.go:17: 
external_storage.go:18: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
external_storage.go:19: 	"golang.org/x/sys/unix"
external_storage.go:20: )
external_storage.go:21: 
external_storage.go:22: // ExternalStorage makes the executor's storage location an explicit signed
external_storage.go:23: // plan input. An absent or substituted volume never falls back to the production
external_storage.go:24: // default Colima root. Both the private image and its parent backing filesystem
external_storage.go:25: // retain a twenty-percent floor in addition to their admitted growth reserves.
external_storage.go:26: type ExternalStorage struct {
external_storage.go:27: 	ColimaHome          string `json:"colima_home"`
external_storage.go:28: 	MountPoint          string `json:"mount_point"`
external_storage.go:29: 	VolumeUUID          string `json:"volume_uuid"`
external_storage.go:30: 	ReservedBytes       uint64 `json:"reserved_bytes"`
external_storage.go:31: 	ParentMountPoint    string `json:"parent_mount_point"`
external_storage.go:32: 	ParentVolumeUUID    string `json:"parent_volume_uuid"`
external_storage.go:33: 	ParentReservedBytes uint64 `json:"parent_reserved_bytes"`
external_storage.go:34: }
external_storage.go:35: 
external_storage.go:36: var volumeUUIDPattern = regexp.MustCompile(`^[A-Fa-f0-9]{8}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{12}$`)
external_storage.go:37: 
external_storage.go:38: func (s ExternalStorage) validate() error {
external_storage.go:39: 	for _, path := range []string{s.ColimaHome, s.MountPoint, s.ParentMountPoint} {
external_storage.go:40: 		if !filepath.IsAbs(path) || filepath.Clean(path) != path || strings.ContainsAny(path, "\r\n\x00") {
external_storage.go:41: 			return errors.New("ci.storage_path_invalid")
external_storage.go:42: 		}
external_storage.go:43: 	}
external_storage.go:44: 	if !strings.HasPrefix(s.ColimaHome, s.MountPoint+string(filepath.Separator)) || s.MountPoint == "/" || s.ParentMountPoint == "/" || s.MountPoint == s.ParentMountPoint || !volumeUUIDPattern.MatchString(s.VolumeUUID) || !volumeUUIDPattern.MatchString(s.ParentVolumeUUID) || strings.EqualFold(s.VolumeUUID, s.ParentVolumeUUID) || s.ReservedBytes < 8<<30 || s.ParentReservedBytes < s.ReservedBytes || s.ParentReservedBytes > 1<<40 {
external_storage.go:45: 		return errors.New("ci.storage_policy_invalid")
external_storage.go:46: 	}
external_storage.go:47: 	return nil
external_storage.go:48: }
external_storage.go:49: 
external_storage.go:50: func storageCapacity(total, free, reserve uint64) error {
external_storage.go:51: 	if total == 0 || free > total || reserve > total {
external_storage.go:52: 		return errors.New("ci.storage_measurement_invalid")
external_storage.go:53: 	}
external_storage.go:54: 	floor := total / 5
external_storage.go:55: 	if total%5 != 0 {
external_storage.go:56: 		floor++
external_storage.go:57: 	}
external_storage.go:58: 	if free < floor || free-floor < reserve {
external_storage.go:59: 		return errors.New("ci.storage_capacity_refused")
external_storage.go:60: 	}
external_storage.go:61: 	return nil
external_storage.go:62: }
external_storage.go:63: 
external_storage.go:64: // Only the needed plist strings are accepted. Duplicate keys and malformed
external_storage.go:65: // documents refuse instead of choosing an ambiguous volume identity.
external_storage.go:66: func volumeStrings(raw []byte) (map[string]string, error) {
external_storage.go:67: 	d := xml.NewDecoder(bytes.NewReader(raw))
external_storage.go:68: 	values := map[string]string{}
external_storage.go:69: 	key := ""
external_storage.go:70: 	for {
external_storage.go:71: 		token, err := d.Token()
external_storage.go:72: 		if err == io.EOF {
external_storage.go:73: 			break
external_storage.go:74: 		}
external_storage.go:75: 		if err != nil {
external_storage.go:76: 			return nil, errors.New("ci.storage_identity_unavailable")
external_storage.go:77: 		}
external_storage.go:78: 		start, ok := token.(xml.StartElement)
external_storage.go:79: 		if !ok {
external_storage.go:80: 			continue
external_storage.go:81: 		}
external_storage.go:82: 		if start.Name.Local == "key" {
external_storage.go:83: 			if err := d.DecodeElement(&key, &start); err != nil {
external_storage.go:84: 				return nil, err
external_storage.go:85: 			}
external_storage.go:86: 		} else if start.Name.Local == "string" && (key == "VolumeUUID" || key == "MountPoint") {
external_storage.go:87: 			if _, exists := values[key]; exists {
external_storage.go:88: 				return nil, errors.New("ci.storage_identity_ambiguous")
external_storage.go:89: 			}
external_storage.go:90: 			var value string
external_storage.go:91: 			if err := d.DecodeElement(&value, &start); err != nil {
external_storage.go:92: 				return nil, err
external_storage.go:93: 			}
external_storage.go:94: 			values[key] = value
external_storage.go:95: 			key = ""
external_storage.go:96: 		}
external_storage.go:97: 	}
external_storage.go:98: 	if len(values) != 2 {
external_storage.go:99: 		return nil, errors.New("ci.storage_identity_unavailable")
external_storage.go:100: 	}
external_storage.go:101: 	return values, nil
external_storage.go:102: }
external_storage.go:103: 
external_storage.go:104: func validateVolume(path, uuid string, reserve uint64) error {
external_storage.go:105: 	if runtime.GOOS != "darwin" {
external_storage.go:106: 		return errors.New("ci.storage_platform_unsupported")
external_storage.go:107: 	}
external_storage.go:108: 	if info, err := os.Lstat(path); err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
external_storage.go:109: 		return errors.New("ci.storage_mount_unavailable")
external_storage.go:110: 	}
external_storage.go:111: 	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
external_storage.go:112: 	defer cancel()
external_storage.go:113: 	cmd := exec.CommandContext(ctx, "/usr/sbin/diskutil", "info", "-plist", path)
external_storage.go:114: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
external_storage.go:115: 	raw, err := cmd.Output()
external_storage.go:116: 	if err != nil || len(raw) > 1<<20 {
external_storage.go:117: 		return errors.New("ci.storage_identity_unavailable")
external_storage.go:118: 	}
external_storage.go:119: 	values, err := volumeStrings(raw)
external_storage.go:120: 	if err != nil || values["MountPoint"] != path || !strings.EqualFold(values["VolumeUUID"], uuid) {
external_storage.go:121: 		return errors.New("ci.storage_volume_mismatch")
external_storage.go:122: 	}
external_storage.go:123: 	var stat unix.Statfs_t
external_storage.go:124: 	if err := unix.Statfs(path, &stat); err != nil || stat.Bsize <= 0 {
external_storage.go:125: 		return errors.New("ci.storage_measurement_unavailable")
external_storage.go:126: 	}
external_storage.go:127: 	unit := uint64(stat.Bsize)
external_storage.go:128: 	if uint64(stat.Blocks) > math.MaxUint64/unit || uint64(stat.Bavail) > math.MaxUint64/unit {
external_storage.go:129: 		return errors.New("ci.storage_measurement_overflow")
external_storage.go:130: 	}
external_storage.go:131: 	return storageCapacity(uint64(stat.Blocks)*unit, uint64(stat.Bavail)*unit, reserve)
external_storage.go:132: }
external_storage.go:133: 
external_storage.go:134: func (s ExternalStorage) validateLive() error {
external_storage.go:135: 	if err := s.validate(); err != nil {
external_storage.go:136: 		return err
external_storage.go:137: 	}
external_storage.go:138: 	// No MkdirAll occurs before these checks: a missing mount stays missing.
external_storage.go:139: 	if err := validateVolume(s.MountPoint, s.VolumeUUID, s.ReservedBytes); err != nil {
external_storage.go:140: 		return err
external_storage.go:141: 	}
external_storage.go:142: 	if err := validateVolume(s.ParentMountPoint, s.ParentVolumeUUID, s.ParentReservedBytes); err != nil {
external_storage.go:143: 		return err
external_storage.go:144: 	}
external_storage.go:145: 	if err := seatprofile.ValidatePrivateDirectory(s.ColimaHome); err != nil {
external_storage.go:146: 		return errors.New("ci.storage_root_unsafe")
external_storage.go:147: 	}
external_storage.go:148: 	return nil
external_storage.go:149: }
external_storage.go:150: 
external_storage.go:151: func reserveExternalStorage(s *ExternalStorage) (func(), error) {
external_storage.go:152: 	return reserveExternalStorageForOwner(s, nil)
external_storage.go:153: }
external_storage.go:154: 
external_storage.go:155: func reserveExternalStorageForOwner(s *ExternalStorage, owner *workerOwner) (func(), error) {
external_storage.go:156: 	if s == nil {
external_storage.go:157: 		return func() {}, nil
external_storage.go:158: 	}
external_storage.go:159: 	return reserveExternalStorageChecked(s, owner, s.validateLive)
external_storage.go:160: }
external_storage.go:161: 
external_storage.go:162: // Keep volume probing at the boundary so fixtures exercise the real lock and
external_storage.go:163: // durable ownership checks without pretending to have an APFS host volume.
external_storage.go:164: func reserveExternalStorageChecked(s *ExternalStorage, owner *workerOwner, validateStorage func() error) (func(), error) {
external_storage.go:165: 
external_storage.go:166: 	if s == nil {
external_storage.go:167: 		return func() {}, nil
external_storage.go:168: 	}
external_storage.go:169: 	if err := validateStorage(); err != nil {
external_storage.go:170: 		return nil, err
external_storage.go:171: 	}
external_storage.go:172: 	file, err := os.OpenFile(filepath.Join(s.ColimaHome, ".zeo-ci-capacity.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
external_storage.go:173: 	if err != nil {
external_storage.go:174: 		return nil, err
external_storage.go:175: 	}
external_storage.go:176: 	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
external_storage.go:177: 		file.Close()
external_storage.go:178: 		return nil, errors.New("ci.storage_capacity_reserved")
external_storage.go:179: 	}
external_storage.go:180: 	release := func() { unix.Flock(int(file.Fd()), unix.LOCK_UN); file.Close() }
external_storage.go:181: 	// A crashed admission process loses its OS lock, but not the resources
external_storage.go:182: 	// owned by its uncertain jobs. Only its explicit reconciliation may take
external_storage.go:183: 	// the lock while this durable claim remains. Ordinary local CI refuses.
external_storage.go:184: 	claim := filepath.Join(s.ColimaHome, workerOwnerName)
external_storage.go:185: 	if _, err := os.Lstat(claim); !os.IsNotExist(err) {
external_storage.go:186: 		var actual workerOwner
external_storage.go:187: 		if err != nil || owner == nil || read(claim, &actual) != nil || actual != *owner {
external_storage.go:188: 			release()
external_storage.go:189: 			return nil, errors.New("ci.storage_worker_ownership_unreconciled")
external_storage.go:190: 		}
external_storage.go:191: 	}
external_storage.go:192: 	if err := validateStorage(); err != nil {
external_storage.go:193: 		release()
external_storage.go:194: 		return nil, err
external_storage.go:195: 	}
external_storage.go:196: 	return release, nil
external_storage.go:197: }
````

## worker_control_root_test.go

SHA256 8281a8fe6e492139ba96e7774727af660430c6468fbb8c0af306ec6dd3e3e23c; bytes 10610.

````text
worker_control_root_test.go:1: package localci
worker_control_root_test.go:2: 
worker_control_root_test.go:3: import (
worker_control_root_test.go:4: 	"context"
worker_control_root_test.go:5: 	"encoding/json"
worker_control_root_test.go:6: 	"fmt"
worker_control_root_test.go:7: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
worker_control_root_test.go:8: 	"net"
worker_control_root_test.go:9: 	"os"
worker_control_root_test.go:10: 	"path/filepath"
worker_control_root_test.go:11: 	"strings"
worker_control_root_test.go:12: 	"testing"
worker_control_root_test.go:13: 	"time"
worker_control_root_test.go:14: )
worker_control_root_test.go:15: 
worker_control_root_test.go:16: func TestWorkerControlRootPolicyBoundaries(t *testing.T) {
worker_control_root_test.go:17: 	cross := testWorkerPolicy()
worker_control_root_test.go:18: 	cross.ControlPortSourceRoot = "/Volumes/OtherWorker/colima"
worker_control_root_test.go:19: 	cross.ControlPortFile = cross.ControlPortSourceRoot + "/_lima/control/ssh.config"
worker_control_root_test.go:20: 	if err := cross.validate(); err != nil {
worker_control_root_test.go:21: 		t.Fatal(err)
worker_control_root_test.go:22: 	}
worker_control_root_test.go:23: 	for _, tc := range []struct {
worker_control_root_test.go:24: 		name   string
worker_control_root_test.go:25: 		mutate func(*WorkerPolicy)
worker_control_root_test.go:26: 	}{
worker_control_root_test.go:27: 		{"relative_root", func(p *WorkerPolicy) { p.ControlPortSourceRoot = "relative" }},
worker_control_root_test.go:28: 		{"unclean_root", func(p *WorkerPolicy) { p.ControlPortSourceRoot += "/../colima" }},
worker_control_root_test.go:29: 		{"same_home", func(p *WorkerPolicy) {
worker_control_root_test.go:30: 			p.ControlPortSourceRoot = p.Storage.ColimaHome
worker_control_root_test.go:31: 			p.ControlPortFile = p.Storage.ColimaHome + "/_lima/control/ssh.config"
worker_control_root_test.go:32: 		}},
worker_control_root_test.go:33: 		{"missing_root", func(p *WorkerPolicy) { p.ControlPortSourceRoot = "" }},
worker_control_root_test.go:34: 		{"outside_root", func(p *WorkerPolicy) { p.ControlPortFile = "/Volumes/Foreign/_lima/control/ssh.config" }},
worker_control_root_test.go:35: 		{"prefix_collision", func(p *WorkerPolicy) { p.ControlPortFile = p.ControlPortSourceRoot + "-other/_lima/control/ssh.config" }},
worker_control_root_test.go:36: 		{"relative_file", func(p *WorkerPolicy) { p.ControlPortFile = "_lima/control/ssh.config" }},
worker_control_root_test.go:37: 		{"unclean_file", func(p *WorkerPolicy) {
worker_control_root_test.go:38: 			p.ControlPortFile = p.ControlPortSourceRoot + "/_lima/other/../control/ssh.config"
worker_control_root_test.go:39: 		}},
worker_control_root_test.go:40: 		{"basename", func(p *WorkerPolicy) { p.ControlPortFile = p.ControlPortSourceRoot + "/_lima/control/config" }},
worker_control_root_test.go:41: 		{"worker_file", func(p *WorkerPolicy) { p.ControlPortFile = p.WorkerPortFile }},
worker_control_root_test.go:42: 		{"foreign_worker_file", func(p *WorkerPolicy) { p.WorkerPortFile = p.ControlPortFile }},
worker_control_root_test.go:43: 	} {
worker_control_root_test.go:44: 		t.Run(tc.name, func(t *testing.T) {
worker_control_root_test.go:45: 			p := cross
worker_control_root_test.go:46: 			tc.mutate(&p)
worker_control_root_test.go:47: 			if err := p.validate(); err == nil || err.Error() != "ci.worker_port_source_invalid" {
worker_control_root_test.go:48: 				t.Fatalf("invalid boundary: %v", err)
worker_control_root_test.go:49: 			}
worker_control_root_test.go:50: 		})
worker_control_root_test.go:51: 	}
worker_control_root_test.go:52: }
worker_control_root_test.go:53: 
worker_control_root_test.go:54: func TestWorkerControlRootLegacyBytes(t *testing.T) {
worker_control_root_test.go:55: 	// Historical single-home shape, including the DuckTyper repository/agent.
worker_control_root_test.go:56: 	for _, repository := range []string{"owner/repo", "rodriveracom/ducktyper"} {
worker_control_root_test.go:57: 		p := testWorkerPolicy()
worker_control_root_test.go:58: 		p.Repository = repository
worker_control_root_test.go:59: 		p.Labels = "platform=linux/arm64,pool=fixture,repo=" + repository
worker_control_root_test.go:60: 		if repository == "rodriveracom/ducktyper" {
worker_control_root_test.go:61: 			p.AgentID = 2
worker_control_root_test.go:62: 		}
worker_control_root_test.go:63: 		if err := p.validate(); err != nil {
worker_control_root_test.go:64: 			t.Fatal(err)
worker_control_root_test.go:65: 		}
worker_control_root_test.go:66: 		raw := mustWorkerJSON(p)
worker_control_root_test.go:67: 		var legacy workerPolicyBeforeControlRoot
worker_control_root_test.go:68: 		if err := json.Unmarshal(raw, &legacy); err != nil {
worker_control_root_test.go:69: 			t.Fatal(err)
worker_control_root_test.go:70: 		}
worker_control_root_test.go:71: 		old := mustWorkerJSON(legacy)
worker_control_root_test.go:72: 		if string(old) != string(raw) || Digest(legacy) != Digest(p) {
worker_control_root_test.go:73: 			t.Fatal("legacy policy bytes/digest changed")
worker_control_root_test.go:74: 		}
worker_control_root_test.go:75: 		if strings.Contains(string(raw), "control_port_source_root") {
worker_control_root_test.go:76: 			t.Fatal("absent pin serialized")
worker_control_root_test.go:77: 		}
worker_control_root_test.go:78: 	}
worker_control_root_test.go:79: }
worker_control_root_test.go:80: 
worker_control_root_test.go:81: func TestWorkerControlRootPortDataProtection(t *testing.T) {
worker_control_root_test.go:82: 	root, err := filepath.EvalSymlinks(t.TempDir())
worker_control_root_test.go:83: 	if err != nil {
worker_control_root_test.go:84: 		t.Fatal(err)
worker_control_root_test.go:85: 	}
worker_control_root_test.go:86: 	p := testWorkerPolicy()
worker_control_root_test.go:87: 	p.ControlPortSourceRoot = root
worker_control_root_test.go:88: 	p.ControlPortFile = filepath.Join(root, "_lima/control/ssh.config")
worker_control_root_test.go:89: 	if err := os.MkdirAll(filepath.Dir(p.ControlPortFile), 0700); err != nil {
worker_control_root_test.go:90: 		t.Fatal(err)
worker_control_root_test.go:91: 	}
worker_control_root_test.go:92: 	raw := []byte("Host malicious\nHostname attacker.example\nProxyCommand touch /tmp/not-run\nPort 59123\n")
worker_control_root_test.go:93: 	if err := os.WriteFile(p.ControlPortFile, raw, 0600); err != nil {
worker_control_root_test.go:94: 		t.Fatal(err)
worker_control_root_test.go:95: 	}
worker_control_root_test.go:96: 	b := &hostWorker{p: p}
worker_control_root_test.go:97: 	args, err := b.sshVenueArgs(p.ControlSSHConfig.Path, p.ControlSSHHost, p.ControlPortFile)
worker_control_root_test.go:98: 	if err != nil {
worker_control_root_test.go:99: 		t.Fatal(err)
worker_control_root_test.go:100: 	}
worker_control_root_test.go:101: 	joined := strings.Join(args, " ")
worker_control_root_test.go:102: 	for _, pin := range []string{"-p 59123", "StrictHostKeyChecking=yes", "HostKeyAlias=" + p.ControlSSHHost, "UserKnownHostsFile=" + p.KnownHosts.Path, "ProxyCommand=none"} {
worker_control_root_test.go:103: 		if !strings.Contains(joined, pin) {
worker_control_root_test.go:104: 			t.Fatalf("missing identity pin %s", pin)
worker_control_root_test.go:105: 		}
worker_control_root_test.go:106: 	}
worker_control_root_test.go:107: 	if strings.Contains(joined, "attacker") || strings.Contains(joined, "touch") {
worker_control_root_test.go:108: 		t.Fatal("port data interpreted as commands")
worker_control_root_test.go:109: 	}
worker_control_root_test.go:110: 	if err := os.Chmod(p.ControlPortFile, 0666); err != nil {
worker_control_root_test.go:111: 		t.Fatal(err)
worker_control_root_test.go:112: 	}
worker_control_root_test.go:113: 	if _, err := b.sshVenueArgs(p.ControlSSHConfig.Path, p.ControlSSHHost, p.ControlPortFile); err == nil {
worker_control_root_test.go:114: 		t.Fatal("writable source accepted")
worker_control_root_test.go:115: 	}
worker_control_root_test.go:116: 	if err := os.Chmod(p.ControlPortFile, 0600); err != nil {
worker_control_root_test.go:117: 		t.Fatal(err)
worker_control_root_test.go:118: 	}
worker_control_root_test.go:119: 	alias := filepath.Join(root, "alias")
worker_control_root_test.go:120: 	if err := os.Symlink(filepath.Join(root, "_lima"), alias); err != nil {
worker_control_root_test.go:121: 		t.Fatal(err)
worker_control_root_test.go:122: 	}
worker_control_root_test.go:123: 	b.p.ControlPortFile = filepath.Join(alias, "control/ssh.config")
worker_control_root_test.go:124: 	if _, err := b.sshVenueArgs(p.ControlSSHConfig.Path, p.ControlSSHHost, b.p.ControlPortFile); err == nil {
worker_control_root_test.go:125: 		t.Fatal("noncanonical ancestor accepted")
worker_control_root_test.go:126: 	}
worker_control_root_test.go:127: }
worker_control_root_test.go:128: 
worker_control_root_test.go:129: type controlRootServeProbe struct {
worker_control_root_test.go:130: 	*freshServeProbe
worker_control_root_test.go:131: 	controlRoot string
worker_control_root_test.go:132: 	owned       bool
worker_control_root_test.go:133: }
worker_control_root_test.go:134: 
worker_control_root_test.go:135: func (p *controlRootServeProbe) Reserve(context.Context) (func(), error) {
worker_control_root_test.go:136: 	return p.hostWorker.reserve(func() error { return nil })
worker_control_root_test.go:137: }
worker_control_root_test.go:138: func (p *controlRootServeProbe) Record(ctx context.Context, state WorkerAdmissionState) error {
worker_control_root_test.go:139: 	if state.State == "ENABLED" {
worker_control_root_test.go:140: 		if _, err := os.Stat(p.ownerPath()); err != nil {
worker_control_root_test.go:141: 			return err
worker_control_root_test.go:142: 		}
worker_control_root_test.go:143: 		if _, err := os.Stat(filepath.Join(p.p.Storage.ColimaHome, ".zeo-ci-capacity.lock")); err != nil {
worker_control_root_test.go:144: 			return err
worker_control_root_test.go:145: 		}
worker_control_root_test.go:146: 		p.owned = true
worker_control_root_test.go:147: 	}
worker_control_root_test.go:148: 	return p.freshServeProbe.Record(ctx, state)
worker_control_root_test.go:149: }
worker_control_root_test.go:150: func TestWorkerControlRootServeNeverClaimsControlHome(t *testing.T) {
worker_control_root_test.go:151: 	b := newMigrationHostFixture(t)
worker_control_root_test.go:152: 	b.next, b.previous = nil, nil
worker_control_root_test.go:153: 	if err := b.ReleaseOwnership(context.Background()); err != nil {
worker_control_root_test.go:154: 		t.Fatal(err)
worker_control_root_test.go:155: 	}
worker_control_root_test.go:156: 	controlRoot, err := filepath.EvalSymlinks(t.TempDir())
worker_control_root_test.go:157: 	if err != nil {
worker_control_root_test.go:158: 		t.Fatal(err)
worker_control_root_test.go:159: 	}
worker_control_root_test.go:160: 	b.p.ControlPortSourceRoot = controlRoot
worker_control_root_test.go:161: 	b.p.ControlPortFile = filepath.Join(controlRoot, "_lima/control/ssh.config")
worker_control_root_test.go:162: 	if err := os.MkdirAll(filepath.Dir(b.p.ControlPortFile), 0700); err != nil {
worker_control_root_test.go:163: 		t.Fatal(err)
worker_control_root_test.go:164: 	}
worker_control_root_test.go:165: 	if err := os.WriteFile(b.p.ControlPortFile, []byte("Port 59223\n"), 0600); err != nil {
worker_control_root_test.go:166: 		t.Fatal(err)
worker_control_root_test.go:167: 	}
worker_control_root_test.go:168: 	// A foreign worker already owns this home. Its claim and all bytes must survive.
worker_control_root_test.go:169: 	owner := filepath.Join(controlRoot, workerOwnerName)
worker_control_root_test.go:170: 	if err := os.WriteFile(owner, []byte("foreign worker claim\n"), 0600); err != nil {
worker_control_root_test.go:171: 		t.Fatal(err)
worker_control_root_test.go:172: 	}
worker_control_root_test.go:173: 	snapshot := func() map[string]string {
worker_control_root_test.go:174: 		out := map[string]string{}
worker_control_root_test.go:175: 		if err := filepath.WalkDir(controlRoot, func(path string, d os.DirEntry, err error) error {
worker_control_root_test.go:176: 			if err != nil {
worker_control_root_test.go:177: 				return err
worker_control_root_test.go:178: 			}
worker_control_root_test.go:179: 			info, err := d.Info()
worker_control_root_test.go:180: 			if err != nil {
worker_control_root_test.go:181: 				return err
worker_control_root_test.go:182: 			}
worker_control_root_test.go:183: 			value := fmt.Sprint(info.Mode())
worker_control_root_test.go:184: 			if !d.IsDir() {
worker_control_root_test.go:185: 				raw, err := os.ReadFile(path)
worker_control_root_test.go:186: 				if err != nil {
worker_control_root_test.go:187: 					return err
worker_control_root_test.go:188: 				}
worker_control_root_test.go:189: 				value += ":" + BytesDigest(raw)
worker_control_root_test.go:190: 			}
worker_control_root_test.go:191: 			out[path] = value
worker_control_root_test.go:192: 			return nil
worker_control_root_test.go:193: 		}); err != nil {
worker_control_root_test.go:194: 			t.Fatal(err)
worker_control_root_test.go:195: 		}
worker_control_root_test.go:196: 		return out
worker_control_root_test.go:197: 	}
worker_control_root_test.go:198: 	before := fmt.Sprint(snapshot())
worker_control_root_test.go:199: 	labels := map[string]string{}
worker_control_root_test.go:200: 	for _, part := range strings.Split(b.p.Labels, ",") {
worker_control_root_test.go:201: 		kv := strings.SplitN(part, "=", 2)
worker_control_root_test.go:202: 		labels[kv[0]] = kv[1]
worker_control_root_test.go:203: 	}
worker_control_root_test.go:204: 	provider := &freshServeTransport{delegate: b.client.Transport, paused: true, labels: labels}
worker_control_root_test.go:205: 	b.client.Transport = provider
worker_control_root_test.go:206: 	ln, err := net.Listen("tcp", "127.0.0.1:0")
worker_control_root_test.go:207: 	if err != nil {
worker_control_root_test.go:208: 		t.Fatal(err)
worker_control_root_test.go:209: 	}
worker_control_root_test.go:210: 	defer ln.Close()
worker_control_root_test.go:211: 	b.p.ControlPort = ln.Addr().(*net.TCPAddr).Port
worker_control_root_test.go:212: 	if err := b.p.validate(); err != nil {
worker_control_root_test.go:213: 		t.Fatal(err)
worker_control_root_test.go:214: 	}
worker_control_root_test.go:215: 	if _, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile); err != nil {
worker_control_root_test.go:216: 		t.Fatal(err)
worker_control_root_test.go:217: 	}
worker_control_root_test.go:218: 	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
worker_control_root_test.go:219: 	defer cancel()
worker_control_root_test.go:220: 	p := &controlRootServeProbe{freshServeProbe: &freshServeProbe{migrationHostFixture: b, provider: provider, cancel: cancel, control: ln}, controlRoot: controlRoot}
worker_control_root_test.go:221: 	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
worker_control_root_test.go:222: 		t.Fatal(err)
worker_control_root_test.go:223: 	}
worker_control_root_test.go:224: 	if !p.owned || !provider.enabled {
worker_control_root_test.go:225: 		t.Fatal("Serve never established worker ownership and reservation")
worker_control_root_test.go:226: 	}
worker_control_root_test.go:227: 	if fmt.Sprint(snapshot()) != before {
worker_control_root_test.go:228: 		t.Fatal("Serve wrote under the control root")
worker_control_root_test.go:229: 	}
worker_control_root_test.go:230: 	if _, err := os.Stat(filepath.Join(controlRoot, ".zeo-ci-capacity.lock")); !os.IsNotExist(err) {
worker_control_root_test.go:231: 		t.Fatalf("control reservation: %v", err)
worker_control_root_test.go:232: 	}
worker_control_root_test.go:233: 	if _, err := os.Stat(p.ownerPath()); !os.IsNotExist(err) {
worker_control_root_test.go:234: 		t.Fatalf("worker claim not released: %v", err)
worker_control_root_test.go:235: 	}
worker_control_root_test.go:236: }
worker_control_root_test.go:237: 
worker_control_root_test.go:238: // Frozen pre-R13 policy layout guards serialized compatibility.
worker_control_root_test.go:239: type workerPolicyBeforeControlRoot struct {
worker_control_root_test.go:240: 	Schema            string                    `json:"schema"`
worker_control_root_test.go:241: 	ID                string                    `json:"id"`
worker_control_root_test.go:242: 	Repository        string                    `json:"repository"`
worker_control_root_test.go:243: 	RepositoryID      int64                     `json:"repository_id"`
worker_control_root_test.go:244: 	AgentID           int64                     `json:"agent_id"`
worker_control_root_test.go:245: 	URL               string                    `json:"url"`
worker_control_root_test.go:246: 	TokenFile         string                    `json:"token_file"`
worker_control_root_test.go:247: 	Storage           ExternalStorage           `json:"storage"`
worker_control_root_test.go:248: 	SSH               seatprofile.FileReference `json:"ssh"`
worker_control_root_test.go:249: 	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
worker_control_root_test.go:250: 	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
worker_control_root_test.go:251: 	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
worker_control_root_test.go:252: 	ControlSSHHost    string                    `json:"control_ssh_host"`
worker_control_root_test.go:253: 	WorkerPortFile    string                    `json:"worker_port_file"`
worker_control_root_test.go:254: 	ControlPortFile   string                    `json:"control_port_file"`
worker_control_root_test.go:255: 	SocketDirectory   string                    `json:"socket_directory"`
worker_control_root_test.go:256: 	SSHHost           string                    `json:"ssh_host"`
worker_control_root_test.go:257: 	GuestRoot         string                    `json:"guest_root"`
worker_control_root_test.go:258: 	AgentSHA256       string                    `json:"agent_sha256"`
worker_control_root_test.go:259: 	EnvironmentSHA256 string                    `json:"environment_sha256"`
worker_control_root_test.go:260: 	ServiceSHA256     string                    `json:"service_sha256"`
worker_control_root_test.go:261: 	FirewallSHA256    string                    `json:"firewall_sha256"`
worker_control_root_test.go:262: 	Firewall          []WorkerFirewallChain     `json:"firewall"`
worker_control_root_test.go:263: 	Labels            string                    `json:"labels"`
worker_control_root_test.go:264: 	MemoryBytes       int64                     `json:"memory_bytes"`
worker_control_root_test.go:265: 	CPUQuota          int64                     `json:"cpu_quota"`
worker_control_root_test.go:266: 	ProxyPort         int                       `json:"proxy_port"`
worker_control_root_test.go:267: 	ControlPort       int                       `json:"control_port"`
worker_control_root_test.go:268: 	ControlRemotePort int                       `json:"control_remote_port"`
worker_control_root_test.go:269: 	WorkerPort        int                       `json:"worker_port"`
worker_control_root_test.go:270: 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
worker_control_root_test.go:271: 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
worker_control_root_test.go:272: 	// repo2). v1 policies leave it empty and keep the single Repository/
worker_control_root_test.go:273: 	// RepositoryID pair; v2 policies use ONLY this list and leave the single
worker_control_root_test.go:274: 	// pair zero. The plan stays immutable: changing the set is a NEW policy.
worker_control_root_test.go:275: 	Repositories []WorkerRepository `json:"repositories,omitempty"`
worker_control_root_test.go:276: }
````

## worker_live_preconditions_test.go

SHA256 6fab608783898a701c9759d423aa097d2bb1a07843203c0388da455874abe32f; bytes 8997.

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

## receipt.json

SHA256 5d0cba108479d2026b0bd15ed3cf08e4a2fb303b7c1a999da61b67dd63c63507; bytes 1176.

````text
receipt.json:1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e","plan_id":"ci-fresh-venue-3ce22ae7-v1","plan_digest":"6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0","repository":"rodriveracom/zero-employee","head_sha":"3ce22ae73ad5207f599b7a7284351188c9877416","base_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","source_digest":"4d0e4985a2d978b66bcda2e8b5d95440d52413349e263d72efe0f3ab796867f4","generation":"freshvenue1","created_at":"2026-09-20T12:48:01.502132Z"},"plan_digest":"6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-20T12:48:01.722444Z","completed_at":"2026-09-20T12:53:50.848607Z","log_digest":"50df24629b6066b7a02b98e2ee20c97d7e0e7d3bb80aef256a0bc6facf97cfa0","log_bytes":26270,"signature":"V37hpe1gaS1ioo+KWFYaviKRhpBS8KOw7nbHmPixleTbvW7dCwZ2QE0VcmEzqh78SJaTRbQI/jFgHmkuDD/9Dg=="}
````

## full-gate.log

SHA256 50df24629b6066b7a02b98e2ee20c97d7e0e7d3bb80aef256a0bc6facf97cfa0; bytes 26270.

````text
full-gate.log:1: Note: switching to '3ce22ae73ad5207f599b7a7284351188c9877416'.
full-gate.log:2: 
full-gate.log:3: You are in 'detached HEAD' state. You can look around, make experimental
full-gate.log:4: changes and commit them, and you can discard any commits you make in this
full-gate.log:5: state without impacting any branches by switching back to a branch.
full-gate.log:6: 
full-gate.log:7: If you want to create a new branch to retain commits you create, you may
full-gate.log:8: do so (now or later) by using -c with the switch command. Example:
full-gate.log:9: 
full-gate.log:10:   git switch -c <new-branch-name>
full-gate.log:11: 
full-gate.log:12: Or undo this operation with:
full-gate.log:13: 
full-gate.log:14:   git switch -
full-gate.log:15: 
full-gate.log:16: Turn off this advice by setting config variable advice.detachedHead to false
full-gate.log:17: 
full-gate.log:18: # workflow
full-gate.log:19: [verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
full-gate.log:20: [verification:L1:0s] + test ! -e /var/run/docker.sock
full-gate.log:21: [verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
full-gate.log:22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "3ce22ae73ad5207f599b7a7284351188c9877416"
full-gate.log:23: [verification:L4:0s] + git update-ref refs/remotes/origin/main aa59e0440963e09e66784baf53d285c1fe13b36d
full-gate.log:24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
full-gate.log:25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
full-gate.log:26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=1 -v ./internal/localci -run "^TestWorker(CleanServeStopReleasesPersistedClaim|FirstCheckAcceptsNeverConnectedAgent|FirstCheckRefusesPartialAgent|FreshServeRegistersThroughProxy|ControlRoot.*)$"; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; test -z "$(git status --porcelain)"'
full-gate.log:27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
full-gate.log:28: [verification:L9:12s] === RUN   TestWorkerControlRootPolicyBoundaries
full-gate.log:29: [verification:L10:12s] === RUN   TestWorkerControlRootPolicyBoundaries/relative_root
full-gate.log:30: [verification:L11:12s] === RUN   TestWorkerControlRootPolicyBoundaries/unclean_root
full-gate.log:31: [verification:L12:12s] === RUN   TestWorkerControlRootPolicyBoundaries/same_home
full-gate.log:32: [verification:L13:12s] === RUN   TestWorkerControlRootPolicyBoundaries/missing_root
full-gate.log:33: [verification:L14:12s] === RUN   TestWorkerControlRootPolicyBoundaries/outside_root
full-gate.log:34: [verification:L15:12s] === RUN   TestWorkerControlRootPolicyBoundaries/prefix_collision
full-gate.log:35: [verification:L16:12s] === RUN   TestWorkerControlRootPolicyBoundaries/relative_file
full-gate.log:36: [verification:L17:12s] === RUN   TestWorkerControlRootPolicyBoundaries/unclean_file
full-gate.log:37: [verification:L18:12s] === RUN   TestWorkerControlRootPolicyBoundaries/basename
full-gate.log:38: [verification:L19:12s] === RUN   TestWorkerControlRootPolicyBoundaries/worker_file
full-gate.log:39: [verification:L20:12s] === RUN   TestWorkerControlRootPolicyBoundaries/foreign_worker_file
full-gate.log:40: [verification:L21:12s] --- PASS: TestWorkerControlRootPolicyBoundaries (0.00s)
full-gate.log:41: [verification:L22:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/relative_root (0.00s)
full-gate.log:42: [verification:L23:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/unclean_root (0.00s)
full-gate.log:43: [verification:L24:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/same_home (0.00s)
full-gate.log:44: [verification:L25:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/missing_root (0.00s)
full-gate.log:45: [verification:L26:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/outside_root (0.00s)
full-gate.log:46: [verification:L27:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/prefix_collision (0.00s)
full-gate.log:47: [verification:L28:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/relative_file (0.00s)
full-gate.log:48: [verification:L29:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/unclean_file (0.00s)
full-gate.log:49: [verification:L30:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/basename (0.00s)
full-gate.log:50: [verification:L31:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/worker_file (0.00s)
full-gate.log:51: [verification:L32:12s]     --- PASS: TestWorkerControlRootPolicyBoundaries/foreign_worker_file (0.00s)
full-gate.log:52: [verification:L33:12s] === RUN   TestWorkerControlRootLegacyBytes
full-gate.log:53: [verification:L34:12s] --- PASS: TestWorkerControlRootLegacyBytes (0.00s)
full-gate.log:54: [verification:L35:12s] === RUN   TestWorkerControlRootPortDataProtection
full-gate.log:55: [verification:L36:12s] --- PASS: TestWorkerControlRootPortDataProtection (0.00s)
full-gate.log:56: [verification:L37:12s] === RUN   TestWorkerControlRootServeNeverClaimsControlHome
full-gate.log:57: [verification:L38:12s] --- PASS: TestWorkerControlRootServeNeverClaimsControlHome (0.17s)
full-gate.log:58: [verification:L39:12s] === RUN   TestWorkerCleanServeStopReleasesPersistedClaim
full-gate.log:59: [verification:L40:12s] --- PASS: TestWorkerCleanServeStopReleasesPersistedClaim (0.00s)
full-gate.log:60: [verification:L41:12s] === RUN   TestWorkerFirstCheckAcceptsNeverConnectedAgent
full-gate.log:61: [verification:L42:12s] --- PASS: TestWorkerFirstCheckAcceptsNeverConnectedAgent (0.05s)
full-gate.log:62: [verification:L43:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent
full-gate.log:63: [verification:L44:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/unpaused
full-gate.log:64: [verification:L45:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/version
full-gate.log:65: [verification:L46:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/platform
full-gate.log:66: [verification:L47:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/backend
full-gate.log:67: [verification:L48:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/capacity
full-gate.log:68: [verification:L49:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/labels
full-gate.log:69: [verification:L50:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/contact
full-gate.log:70: [verification:L51:12s] === RUN   TestWorkerFirstCheckRefusesPartialAgent/identity
full-gate.log:71: [verification:L52:12s] --- PASS: TestWorkerFirstCheckRefusesPartialAgent (0.07s)
full-gate.log:72: [verification:L53:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/unpaused (0.01s)
full-gate.log:73: [verification:L54:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/version (0.01s)
full-gate.log:74: [verification:L55:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/platform (0.01s)
full-gate.log:75: [verification:L56:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/backend (0.01s)
full-gate.log:76: [verification:L57:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/capacity (0.01s)
full-gate.log:77: [verification:L58:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/labels (0.01s)
full-gate.log:78: [verification:L59:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/contact (0.01s)
full-gate.log:79: [verification:L60:12s]     --- PASS: TestWorkerFirstCheckRefusesPartialAgent/identity (0.01s)
full-gate.log:80: [verification:L61:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy
full-gate.log:81: [verification:L62:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy/wrong_labels_false
full-gate.log:82: [verification:L63:12s] === RUN   TestWorkerFreshServeRegistersThroughProxy/wrong_labels_true
full-gate.log:83: [verification:L64:13s] --- PASS: TestWorkerFreshServeRegistersThroughProxy (0.26s)
full-gate.log:84: [verification:L65:13s]     --- PASS: TestWorkerFreshServeRegistersThroughProxy/wrong_labels_false (0.15s)
full-gate.log:85: [verification:L66:13s]     --- PASS: TestWorkerFreshServeRegistersThroughProxy/wrong_labels_true (0.11s)
full-gate.log:86: [verification:L67:13s] PASS
full-gate.log:87: [verification:L68:14s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	1.573s
full-gate.log:88: [verification:L69:14s] go: downloading gopkg.in/yaml.v3 v3.0.1
full-gate.log:89: [verification:L70:17s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	1.707s
full-gate.log:90: [verification:L71:17s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
full-gate.log:91: [verification:L72:17s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
full-gate.log:92: [verification:L73:17s] go: downloading modernc.org/sqlite v1.57.0
full-gate.log:93: [verification:L74:17s] go: downloading github.com/mattn/go-isatty v0.0.24
full-gate.log:94: [verification:L75:17s] go: downloading github.com/google/uuid v1.6.0
full-gate.log:95: [verification:L76:17s] go: downloading golang.org/x/text v0.14.0
full-gate.log:96: [verification:L77:23s] go: downloading modernc.org/libc v1.74.4
full-gate.log:97: [verification:L78:26s] go: downloading modernc.org/mathutil v1.7.1
full-gate.log:98: [verification:L79:26s] go: downloading github.com/dustin/go-humanize v1.0.1
full-gate.log:99: [verification:L80:26s] go: downloading modernc.org/memory v1.11.0
full-gate.log:100: [verification:L81:26s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
full-gate.log:101: [verification:L82:44s] project registry valid
full-gate.log:102: [verification:L83:44s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
full-gate.log:103: [verification:L84:44s]   zeo-app: PLANNED (verify-app)
full-gate.log:104: [verification:L85:44s] [34mRunning Go Unit 1 gate...(B[m
full-gate.log:105: [verification:L86:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	35.848s
full-gate.log:106: [verification:L87:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.017s
full-gate.log:107: [verification:L88:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.026s
full-gate.log:108: [verification:L89:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.025s
full-gate.log:109: [verification:L90:103s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
full-gate.log:110: [verification:L91:103s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
full-gate.log:111: [verification:L92:103s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
full-gate.log:112: [verification:L93:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.086s
full-gate.log:113: [verification:L94:103s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
full-gate.log:114: [verification:L95:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.024s
full-gate.log:115: [verification:L96:103s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
full-gate.log:116: [verification:L97:103s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.026s
full-gate.log:117: [verification:L98:103s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
full-gate.log:118: [verification:L99:103s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.234s
full-gate.log:119: [verification:L100:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.333s
full-gate.log:120: [verification:L101:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.058s
full-gate.log:121: [verification:L102:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.552s
full-gate.log:122: [verification:L103:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.118s
full-gate.log:123: [verification:L104:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.044s
full-gate.log:124: [verification:L105:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.377s
full-gate.log:125: [verification:L106:106s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.693s
full-gate.log:126: [verification:L107:106s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
full-gate.log:127: [verification:L108:106s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
full-gate.log:128: [verification:L109:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.525s
full-gate.log:129: [verification:L110:107s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
full-gate.log:130: [verification:L111:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	36.565s
full-gate.log:131: [verification:L112:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.861s
full-gate.log:132: [verification:L113:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.027s
full-gate.log:133: [verification:L114:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.020s
full-gate.log:134: [verification:L115:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.028s
full-gate.log:135: [verification:L116:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.007s
full-gate.log:136: [verification:L117:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.643s
full-gate.log:137: [verification:L118:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.206s
full-gate.log:138: [verification:L119:143s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.482s
full-gate.log:139: [verification:L120:145s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.023s
full-gate.log:140: [verification:L121:145s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.040s
full-gate.log:141: [verification:L122:146s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.012s
full-gate.log:142: [verification:L123:146s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.011s
full-gate.log:143: [verification:L124:149s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.887s
full-gate.log:144: [verification:L125:149s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.019s
full-gate.log:145: [verification:L126:149s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.099s
full-gate.log:146: [verification:L127:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.006s
full-gate.log:147: [verification:L128:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	56.210s
full-gate.log:148: [verification:L129:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	3.877s
full-gate.log:149: [verification:L130:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.064s
full-gate.log:150: [verification:L131:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.285s
full-gate.log:151: [verification:L132:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.011s
full-gate.log:152: [verification:L133:207s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.711s
full-gate.log:153: [verification:L134:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	127.366s
full-gate.log:154: [verification:L135:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.904s
full-gate.log:155: [verification:L136:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.658s
full-gate.log:156: [verification:L137:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.257s
full-gate.log:157: [verification:L138:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.956s
full-gate.log:158: [verification:L139:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.090s
full-gate.log:159: [verification:L140:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.305s
full-gate.log:160: [verification:L141:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
full-gate.log:161: [verification:L142:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.415s
full-gate.log:162: [verification:L143:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
full-gate.log:163: [verification:L144:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.033s
full-gate.log:164: [verification:L145:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.103s
full-gate.log:165: [verification:L146:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.075s
full-gate.log:166: [verification:L147:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
full-gate.log:167: [verification:L148:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.015s
full-gate.log:168: [verification:L149:333s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
full-gate.log:169: [verification:L150:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
full-gate.log:170: [verification:L151:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.555s
full-gate.log:171: [verification:L152:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
full-gate.log:172: [verification:L153:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.717s
full-gate.log:173: [verification:L154:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.081s
full-gate.log:174: [verification:L155:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.204s
full-gate.log:175: [verification:L156:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.573s
full-gate.log:176: [verification:L157:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.382s
full-gate.log:177: [verification:L158:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.290s
full-gate.log:178: [verification:L159:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.025s
full-gate.log:179: [verification:L160:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.121s
full-gate.log:180: [verification:L161:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.856s
full-gate.log:181: [verification:L162:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
full-gate.log:182: [verification:L163:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.835s
full-gate.log:183: [verification:L164:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.074s
full-gate.log:184: [verification:L165:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.090s
full-gate.log:185: [verification:L166:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.728s
full-gate.log:186: [verification:L167:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.578s
full-gate.log:187: [verification:L168:347s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.392s
full-gate.log:188: [verification:L169:347s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.280s
full-gate.log:189: [verification:L170:347s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.840s
full-gate.log:190: [verification:L171:347s] [32m=== make verify-go GREEN ===(B[m
full-gate.log:191: [verification:L172:347s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
full-gate.log:192: [verification:L173:347s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
full-gate.log:193: [verification:L174:347s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
full-gate.log:194: [verification:L175:347s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
full-gate.log:195: [verification:L176:347s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
full-gate.log:196: [verification:L177:347s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
full-gate.log:197: [verification:L178:347s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
full-gate.log:198: [verification:L179:347s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
full-gate.log:199: [verification:L180:347s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
full-gate.log:200: [verification:L181:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
full-gate.log:201: [verification:L182:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
full-gate.log:202: [verification:L183:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
full-gate.log:203: [verification:L184:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
full-gate.log:204: [verification:L185:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
full-gate.log:205: [verification:L186:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
full-gate.log:206: [verification:L187:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
full-gate.log:207: [verification:L188:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
full-gate.log:208: [verification:L189:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
full-gate.log:209: [verification:L190:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
full-gate.log:210: [verification:L191:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
full-gate.log:211: [verification:L192:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
full-gate.log:212: [verification:L193:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
full-gate.log:213: [verification:L194:347s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
full-gate.log:214: [verification:L195:347s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
full-gate.log:215: [verification:L196:347s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
full-gate.log:216: [verification:L197:347s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
full-gate.log:217: [verification:L198:347s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
full-gate.log:218: [verification:L199:347s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
full-gate.log:219: [verification:L200:347s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
full-gate.log:220: [verification:L201:347s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
full-gate.log:221: [verification:L202:347s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
full-gate.log:222: [verification:L203:347s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
full-gate.log:223: [verification:L204:347s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
full-gate.log:224: [verification:L205:347s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
full-gate.log:225: [verification:L206:347s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
full-gate.log:226: [verification:L207:347s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
full-gate.log:227: [verification:L208:347s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
full-gate.log:228: [verification:L209:347s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
full-gate.log:229: [verification:L210:347s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
full-gate.log:230: [verification:L211:347s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
full-gate.log:231: [verification:L212:347s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
full-gate.log:232: [verification:L213:347s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
full-gate.log:233: [verification:L214:347s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
full-gate.log:234: [verification:L215:347s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
full-gate.log:235: [verification:L216:347s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
full-gate.log:236: [verification:L217:347s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
full-gate.log:237: [verification:L218:347s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
full-gate.log:238: [verification:L219:347s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
full-gate.log:239: [verification:L220:347s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
full-gate.log:240: [verification:L221:347s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
full-gate.log:241: [verification:L222:347s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
full-gate.log:242: [verification:L223:347s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
full-gate.log:243: [verification:L224:347s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
full-gate.log:244: [verification:L225:347s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
full-gate.log:245: [verification:L226:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
full-gate.log:246: [verification:L227:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
full-gate.log:247: [verification:L228:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
full-gate.log:248: [verification:L229:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
full-gate.log:249: [verification:L230:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
full-gate.log:250: [verification:L231:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
full-gate.log:251: [verification:L232:347s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
full-gate.log:252: [verification:L233:347s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
full-gate.log:253: [verification:L234:347s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
full-gate.log:254: [verification:L235:347s] 
full-gate.log:255: [verification:L236:347s] [32m=== make verify GREEN (registry + active projects) ===(B[m
full-gate.log:256: 
````

## source-publication.json

SHA256 959dd184a59eeb963f8732823c0d4510e16cd73d56026612770f439936c98dc2; bytes 292.

````text
source-publication.json:1: {"receipt_digest":"sha256:df46723e324113b9151b2b55c867c4467a4eb2eb3ffbc0d71048a1f0ad119e8a","ref":"refs/heads/principal/org-pool-r9-20260920","request_id":"56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e","sha":"3ce22ae73ad5207f599b7a7284351188c9877416","state":"PUBLISHED"}
````

## published-ref.json

SHA256 8ab1c41229b63e5a277687f1bd3774e0de72cf44be3499196872febd375956f0; bytes 439.

````text
published-ref.json:1: {"ref":"refs/heads/principal/org-pool-r9-20260920","node_id":"REF_kwDOTyiKvdoAKXJlZnMvaGVhZHMvcHJpbmNpcGFsL29yZy1wb29sLXI5LTIwMjYwOTIw","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/org-pool-r9-20260920","object":{"sha":"3ce22ae73ad5207f599b7a7284351188c9877416","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/3ce22ae73ad5207f599b7a7284351188c9877416"}}
````

## pr-readback.json

SHA256 95dd6592c23f43205ba878c449202e869826f400c11d3179c2e91c82b1eb5a16; bytes 2593.

````text
pr-readback.json:1: {"baseRefOid":"aa59e0440963e09e66784baf53d285c1fe13b36d","body":"Fresh org/runtime workers need a dedicated scheduling pool, a first authenticated heartbeat before metadata exists, and transport to the existing singleton control VM in a separate Colima home. This PR implements those three prerequisites under [issue717 R-12/R-13a/R-14](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749873301).\n\nThe workflow uses `zeo-org-20260920`. Only an exactly empty, paused, never-connected provider record defers metadata comparison; all venue checks remain, and Enable still requires a fresh paused heartbeat and revalidation. Optional `control_port_source_root` bounds a read-only control-port source without claiming its home. Omission preserves historical single-home policy bytes and digests.\n\nValidation for combined head `3ce22ae73ad5207f599b7a7284351188c9877416`: full isolated gate PASSED/0, request `56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e`; verified log26,270bytes SHA256 `50df24629b6066b7a02b98e2ee20c97d7e0e7d3bb80aef256a0bc6facf97cfa0`. Full receipt and log accompany the issue717 review packet. Tests cover metadata refusals and full Serve/proxy registration; cross-home path refusals and legacy bytes; port-data/host-key protections; and a full Serve using production claim/reservation persistence while the foreign control tree remains unchanged. Twenty cutover race repetitions and full make verify passed before publication. Candidate code is executed only in the isolated gate.\n\nThe fifth workspace-bound bootstrap `ci-fresh-venue-bootstrap-20260920-v1` is authorized through no later than2026-10-03T00:00:00Z. Its operator procedure is prepared separately; no App success, authority installation, provisioning or activation is claimed here. Independent approval must cover this exact combined head before merge; earlier approvals covered predecessor source.\n\nAfter merge, qualify a fresh merged-main binary and merge main into PR132 without other source edits. The PR132 descendant gets fresh isolated qualification and the first standing-controller App attestation. The org-repository counterpart is deferred until the venue is live. DuckTyper remains untouched; F17 (the singleton's currently shared home) is recorded for SOW02.\n","headRefOid":"3ce22ae73ad5207f599b7a7284351188c9877416","isDraft":false,"number":137,"reviewDecision":"REVIEW_REQUIRED","state":"OPEN","title":"Admit fresh worker venues with isolated pool and pinned control transport","url":"https://github.com/rodriveracom/zero-employee/pull/137"}
````

## reviews.json

SHA256 fa9cad7e17b53f2b8a4945688084dd79997171aff72bb7815be1afd57df3a546; bytes 1627.

````text
reviews.json:1: [{"id":5260482829,"node_id":"PRR_kwDOTyiKvc8AAAABOYyZDQ","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"body":"","state":"DISMISSED","html_url":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260482829","pull_request_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137","author_association":"OWNER","_links":{"html":{"href":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260482829"},"pull_request":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137"}},"submitted_at":"2026-09-20T11:40:35Z","commit_id":"da801d1116b5d978dd66c15383ceda0bf6362443"}]
````

## check-runs.json

SHA256 e83cfac35507982a40cfeb776ce85aa0367e7646f81fe857df4a6c841ea8a170; bytes 33.

````text
check-runs.json:1: {"total_count":0,"check_runs":[]}
````

## PROCEDURE-v3.md

SHA256 b45a731768ed8f00130f28aa7f4dbc6357706629e8e379631df81fc88b27b001; bytes 14192.

````text
PROCEDURE-v3.md:1: # CI-R9 — new org/runtime venue procedure, revision 3
PROCEDURE-v3.md:2: 
PROCEDURE-v3.md:3: **Created:** 2026-09-20 · **Status:** Combined R12/R13a head3ce22ae7 PASSED the full isolated gate, request56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e. R13a supersedes the foreign-home refusal. No authority install, provisioning or activation has run. This revision replaces the route text only; earlier scripts remain retained evidence, not silently updated executable procedures.
PROCEDURE-v3.md:4: 
PROCEDURE-v3.md:5: Rulings: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010 (R-9/R-10/R-11) and https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148 (R-12–R-15). The latter controls conflicts. R-13a resolves the conflict at https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749873301. This revision voids the old v4→v5 transition and reconcile steps. No operator block has been executed. No action targets DuckTyper, its agent2, its service or its claim. Agent1 remains paused. The previously scratch-only v5 is superseded by the new lineage `org-runtime-worker-20260920-v1`, recorded in `supersession-v1.json`; no v5 installed.
PROCEDURE-v3.md:6: 
PROCEDURE-v3.md:7: ## Ground and chosen venue
PROCEDURE-v3.md:8: 
PROCEDURE-v3.md:9: - New volume: `/Volumes/ZeoOrg20260920`, new128GiB sparsebundle under `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`.
PROCEDURE-v3.md:10: - New Colima home: `/Volumes/ZeoOrg20260920/runtime-ci/colima`; profile `wp-linux-org`; VM hostname `colima-wp-linux-org`. Four CPUs,8GiB RAM,64GiB Docker data disk,20GiB root, no host mounts, no SSH-agent forwarding, no host Docker-context activation. Proposed reservation96GiB on volume and160GiB on parent. Actual UUID is an operator-block output, never guessed.
PROCEDURE-v3.md:11: - New private runtime root: `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. New guest root: `/home/rodbot.guest/org-worker-20260920`. New worker policy ID above; new agent ID is a credential-block output, never borrowed from agent1 or2.
PROCEDURE-v3.md:12: - Host public preflight:64GiB RAM,12logical CPUs, external parent ~608GiB available at read. Proposal requires at least288GiB free on parent, preserving128GiB existing reservation plus160GiB proposed. This is a proposed capacity envelope; the operator decides admission under R-9. No current claim or existing reservation is moved.
PROCEDURE-v3.md:13: - New pool `zeo-org-20260920`, labels `platform=linux/arm64,!pool=zeo-org-20260920,repo=*`, admitted repositories exactly org3 and runtime2. Ports49101guest,49102host proxy,49103host control; existing control remote49000 retained only if the cross-home pin is resolved. Never substitute the old worker's credentials.
PROCEDURE-v3.md:14: 
PROCEDURE-v3.md:15: ## W-2 outcome b — overlap is real
PROCEDURE-v3.md:16: 
PROCEDURE-v3.md:17: Current DuckTyper workflow `.woodpecker/ducktyper.yml` and the selected org workflow `.woodpecker/owned-corpus-governance-v7.yml` both name pool `zeo-canary-20260914`; runtime does too. Provider repo3 explicitly selects v7 (`org-provider-config.jsonl:2`). Other historical org workflow files are not selected and are not silently activated.
PROCEDURE-v3.md:18: 
PROCEDURE-v3.md:19: In [Woodpecker3.18.1 filter.go](https://github.com/woodpecker-ci/woodpecker/blob/v3.18.1/server/scheduler/filter.go#L28), `!pool=X` requires the task to provide poolX; it is not negation. Task repo is accepted by the agent's wildcard. Therefore retaining the old pool would allow DuckTyper tasks onto the proposed org venue. A distinct pool makes the observed DuckTyper workflow ineligible. This is a scheduling boundary, not a repository ACL; future tasks naming the new pool still require governance.
PROCEDURE-v3.md:20: 
PROCEDURE-v3.md:21: The runtime pool change and precondition fixtures are committed and qualified at `da801d1116b5d978dd66c15383ceda0bf6362443`, published via the receipt-gated publisher. The org counterpart is committed locally at `30db0cc6cda74b3169d740c4605a556fa8d29367`; it is not published or qualified. The exact org production image195bad14… is absent from zeoci's current image store, so no org gate result is invented. Its qualification/image preparation remains agent work; no manual-CI handoff is requested. Loading/extracting images from DuckTyper's VM was not attempted.
PROCEDURE-v3.md:22: 
PROCEDURE-v3.md:23: **PR132 successor (R-15):** after the combined PR137 is qualified, App-attested and merged, merge main into PR132 without rewriting history. Its only delta beyond approved d5b9285c is that merge. Fresh isolated qualification and receipt-gated publication bind the descendant; it becomes the first unattended standing-controller attestation. Any extra source change reopens review. September27 fallback remains against the current head then.
PROCEDURE-v3.md:24: 
PROCEDURE-v3.md:25: **Fifth bootstrap (R-14):** ci-fresh-venue-bootstrap-20260920-v1, exact PR137 worktree and combined head, same App4796237/Keychain/R-3 seats, expiry no later than2026-10-03T00:00:00Z. Its reviewed authority installation is an operator row. No bootstrap authority is installed by this document. Revoke all five once the standing controller is live.
PROCEDURE-v3.md:26: 
PROCEDURE-v3.md:27: **Org counterpart:** local30db0cc6 is deferred until the venue is live. Its absent195bad14 image is no longer represented as a SOW01 blocker; preparation and qualification remain agent work without reading DuckTyper's VM.
PROCEDURE-v3.md:28: 
PROCEDURE-v3.md:29: ## F-14 behavioral result
PROCEDURE-v3.md:30: 
PROCEDURE-v3.md:31: `TestWorkerCleanServeStopReleasesPersistedClaim` uses production Claim/ReleaseOwnership against a canonical private temporary venue, a fake live-boundary backend, Serve cancellation and an assertion that the actual owner file is absent and final state is STOPPED. It PASSED in the isolated gate. F-14 stands: a clean shutdown does not leave the held claim Transition requires. No hold-exit implementation was added; it remains SOW02.
PROCEDURE-v3.md:32: 
PROCEDURE-v3.md:33: An initial fixture run FAILED `ci.blob_unsafe` because that new test did not create the private directory production Claim requires. The follow-up uses the existing transitionFixture, not a weakened production check. The failed receipt and log are retained. The corrected exact commit passed both named tests,20runtimecutover race repetitions and full make verify (`qualification-v2/attempt.b6BEYc/receipt.json:1`, full retained log).
PROCEDURE-v3.md:34: 
PROCEDURE-v3.md:35: ## R-12 implementation
PROCEDURE-v3.md:36: 
PROCEDURE-v3.md:37: The candidate at5052965b implements deferral only for the exact empty paused provider tuple with last_contact zero. It adds no option, persistent mode, or database seed. All other venue checks continue. Pre-transport and proxy use the same check; Enable waits for a fresh paused heartbeat and rechecks before unpausing. Required empty/partial/unpaused/contact fixtures and a full Serve with a real production proxy against a private provider are in the candidate. Candidate5052965b PASSED/0, request6ccad1a5c4c688bad2d44964dfd8804fba83b797ff6074851d5394f419f5df84; receipt and log retained under registration-r12-5052965b-v2/attempt.RqaDfm.
PROCEDURE-v3.md:38: 
PROCEDURE-v3.md:39: ## R13a: read-only cross-home control source
PROCEDURE-v3.md:40: 
PROCEDURE-v3.md:41: One Woodpecker wp-control server is the org-wide singleton; per-worker VM venues reach it only through the runtime. The new policy sets control_port_source_root to /Volumes/ZeoCI20260914/runtime-ci/colima (the Colima home, not its _lima child) and ControlPortFile to /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config. Storage.ColimaHome remains /Volumes/ZeoOrg20260920/runtime-ci/colima. Reading the singleton's port data grants no claim on its containing home.
PROCEDURE-v3.md:42: 
PROCEDURE-v3.md:43: The optional field is omitted for historical single-home policies, preserving their serialized bytes/digests. Explicit equal-to-worker roots, missing-root external paths, noncanonical/relative paths, wrong basenames, outside/prefix-collision paths, and identical worker/control files under the explicit form refuse. Host-key and port-as-data protections remain. A full Serve fixture exercises production reservation locks and claims only in the worker home while a foreign control-home owner survives with the complete control tree unchanged.
PROCEDURE-v3.md:44: 
PROCEDURE-v3.md:45: F17 enters SOW02: separate the singleton's home from the worker-owned home during the reviewed single-controller consolidation. No control relocation is part of this SOW01 procedure.
PROCEDURE-v3.md:46: 
PROCEDURE-v3.md:47: ## Ordered blocks and expected readbacks
PROCEDURE-v3.md:48: 
PROCEDURE-v3.md:49: Every block is run from this packet directory and carries an ID. Stop on any mismatch; retain the attempt; no automatic replay after a mutation. R-11 assigns the operator rows to Rod, not Codex. This table records the complete sequence and identifies unavailable blocks rather than filling them with invented values.
PROCEDURE-v3.md:50: 
PROCEDURE-v3.md:51: | Block | Actor | Concrete act and output | Current state |
PROCEDURE-v3.md:52: |---|---|---|---|
PROCEDURE-v3.md:53: | CI-R9-REVIEW-00 | Agent / elders, operator authority row | Qualify and publish combined R-12/R-13a PR137; full isolated gate, receipt publication, fifth bootstrap App check, exact-head review and merge | Combined3ce22ae7 qualified; fifth bootstrap procedure prepared, not run |
PROCEDURE-v3.md:54: | CI-R9-PROVISION-01 | Operator | `bash operator-provision-v1.sh`: create only the new volume/home/VM; install independently pinned agent and unit without starting it; clock drop-in at provisioning;900s trace; restart persistence readback; public hashes/UUID/SSH host key | Script prepared, `bash -n` passed; not run |
PROCEDURE-v3.md:55: | CI-R9-CREDENTIAL-02 | Operator | `python3 operator-register-agent-v1.py`: create a fresh named PAUSED agent once; stream its token only to the new guest's private env; return public ID and environment SHA | Script parses, not run; no credentials created |
PROCEDURE-v3.md:56: | CI-R9-ARTIFACTS-03 | Agent then operator for guest placement | Prepare independently hashed clone/toolchain images; qualify org pool source in isolated executor; publish via receipt-gated publisher; install guest firewall/image prerequisites under reviewed provisioning block | Exact production image unavailable in zeoci; no donor access to DuckTyper; placement block not executable yet |
PROCEDURE-v3.md:57: | CI-R9-DOCUMENTS-04 | Agent | From public01/02 readbacks derive new immutable worker policy/pins, new plan revision/publisher/lifecycle cross-digests, plists; merged-main exact binary; scratch validate; install worker/local/server configuration only in new intended roots | Non-installable worker template prepared; dynamic pins and dynamic pins await actual provisioned venue; control-source root resolved by R13a |
PROCEDURE-v3.md:58: | CI-R9-AUTHORITY-05 | Operator | Install exact reviewed standing publisher policy, expiry exactly30days from actual installation; read back INSTALLED and document digest | Deferred until exact documents exist; no grant reused |
PROCEDURE-v3.md:59: | CI-R9-WORKER-06 | Operator | Bootstrap new worker plist / first supported Serve; no transition/reconcile on fresh venue; readback current claim, host/guest executable hashes, exact labels, no_schedule=false and fresh contact | Pending merged-main binary and04/05 prerequisites |
PROCEDURE-v3.md:60: | CI-R9-READINESS-07 | Agent | Observe a real zero-employee pipeline running on new agent ID, and the distinct-pool proof; retain actual provider readback | Pending real venue |
PROCEDURE-v3.md:61: | CI-R9-CONTROLLER-08 | Operator | Bootstrap reviewed standing controller plist, pinned qualified merged-main binary and installed lifecycle | Pending04/05/07 |
PROCEDURE-v3.md:62: | CI-R9-ATTEST-09 | Agent | Trigger if necessary through supported ci server request --pull132 with unique retained generation; observe unattended App4796237 success on the reviewed pool-bearing PR132 head with source/receipt/log/check binding | R-15 merge descendant required; no fabricated check |
PROCEDURE-v3.md:63: | CI-R9-REVOKE-10 | Operator | `delivery policy revoke` for all five inventory IDs (the four retained IDs plus ci-fresh-venue-bootstrap-20260920-v1) under go-only-migration-20260911; no ruleset writes | Only after live attestation; beforeOct3midnight |
PROCEDURE-v3.md:64: | CI-R9-CLOSE-11 | Agent | Verify five revocations and refusal of use; SOW01 SHIPPED, SOW02 opened, then issue719 work-ledger sequence | Pending actual completion |
PROCEDURE-v3.md:65: 
PROCEDURE-v3.md:66: The already compiled qualified merged-main binary is SHA b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20, vcs.revisionaa59e044. Any production correction changes that revision and requires a newly qualified merged-main binary; do not claim this existing one contains a fresh-agent fix.
PROCEDURE-v3.md:67: 
PROCEDURE-v3.md:68: ## Clock remedy and failure behavior
PROCEDURE-v3.md:69: 
PROCEDURE-v3.md:70: The new VM's provision YAML installs only `/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf`, `[Service]` and `CapabilityBoundingSet=~CAP_SYS_TIME`, before the first trace. Existing file bytes must match. The running guestagent must lack CAP_SYS_TIME in effective/permitted/bounding sets; NTP must be synchronized and report bounded root distance. A900second trace must show zero realtime/monotonic regressions; the packet preserves the journal, then stops/restarts only the new VM and rechecks custody. A180second trace is not acceptance. No existing canary guest is read or mutated by these blocks.
PROCEDURE-v3.md:71: 
PROCEDURE-v3.md:72: On provisioning failure, preserve the sparsebundle/readbacks, leave the new worker stopped, and reconcile the failure; do not delete evidence or retry creation. If the clock override must be rolled back in the NEW guest while its worker is fenced, require its exact bytes, remove only that override, daemon-reload and restart lima-guestagent. That voids clock trust and prohibits Serve until requalified. No automatic volume removal or authority revocation is hidden in rollback.
PROCEDURE-v3.md:73: 
PROCEDURE-v3.md:74: Credential creation has a persistent dispatch marker. If POST or placement has an uncertain result, reconcile the exact new name/public ID; never blindly create another agent, rotate a token, print a response body, or read agent1's env. The new token travels only inside the operator-owned process and stdin into the new guest; no secret is retained in this review packet. The service is not started by this credential block.
PROCEDURE-v3.md:75: 
PROCEDURE-v3.md:76: ## SOW02 queue and issue719
PROCEDURE-v3.md:77: 
PROCEDURE-v3.md:78: Carry forward F11 nondeterminism, F13 DuckTyper clock custody as its own scheduled act, F14 HELD exit, F17 singleton home separation, F15 shared-venue lint (including zeoapp's future separate venue), M1–M3, mechanical clock admission, seated-actor operations, DuckTyper controller consolidation, zeoapp venue, and **standing publisher renewal scheduled at SOW02 opening, before its actual install timestamp plus30days; bootstrap expiry remains no later than2026-10-03T00:00:00Z**. Issue719 latest work-ledger DESIGN-MEMO opens only after SOW01SHIPPED and SOW02under way; it is not discarded or started prematurely.
PROCEDURE-v3.md:79: 
PROCEDURE-v3.md:80: ```text
PROCEDURE-v3.md:81: git rev-parse HEAD
PROCEDURE-v3.md:82: eab2b32b1b46989eee514de90f52275e72d21145
PROCEDURE-v3.md:83: git status --short
PROCEDURE-v3.md:84: (no output)
PROCEDURE-v3.md:85: ```
````

## bootstrap/bootstrap-policy.json

SHA256 712f9f97b29b67254a12e85907739e2199a71362ecb1e0eb2f037de5e56a99ab; bytes 1086.

````text
bootstrap/bootstrap-policy.json:1: {
bootstrap/bootstrap-policy.json:2:   "id": "ci-fresh-venue-bootstrap-20260920-v1",
bootstrap/bootstrap-policy.json:3:   "repository": "rodriveracom/zero-employee",
bootstrap/bootstrap-policy.json:4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920",
bootstrap/bootstrap-policy.json:5:   "base_branch": "main",
bootstrap/bootstrap-policy.json:6:   "author_logins": [
bootstrap/bootstrap-policy.json:7:     "profrod-principal",
bootstrap/bootstrap-policy.json:8:     "matorclawson"
bootstrap/bootstrap-policy.json:9:   ],
bootstrap/bootstrap-policy.json:10:   "reviewer_logins": [
bootstrap/bootstrap-policy.json:11:     "rodriveracom"
bootstrap/bootstrap-policy.json:12:   ],
bootstrap/bootstrap-policy.json:13:   "branch_prefixes": [
bootstrap/bootstrap-policy.json:14:     "principal/",
bootstrap/bootstrap-policy.json:15:     "codex/"
bootstrap/bootstrap-policy.json:16:   ],
bootstrap/bootstrap-policy.json:17:   "paths": [
bootstrap/bootstrap-policy.json:18:     "**"
bootstrap/bootstrap-policy.json:19:   ],
bootstrap/bootstrap-policy.json:20:   "identity": {
bootstrap/bootstrap-policy.json:21:     "app_id": "4796237",
bootstrap/bootstrap-policy.json:22:     "installation_id": 158299297,
bootstrap/bootstrap-policy.json:23:     "slug": "zeo-delivery",
bootstrap/bootstrap-policy.json:24:     "api_base_url": "https://api.github.com",
bootstrap/bootstrap-policy.json:25:     "expected_integration_id": 4796237
bootstrap/bootstrap-policy.json:26:   },
bootstrap/bootstrap-policy.json:27:   "keychain_service": "zeo-delivery",
bootstrap/bootstrap-policy.json:28:   "keychain_account": "app-4796237",
bootstrap/bootstrap-policy.json:29:   "ruleset_id": 21196807,
bootstrap/bootstrap-policy.json:30:   "required_checks": [
bootstrap/bootstrap-policy.json:31:     "ci/zeo/runtime"
bootstrap/bootstrap-policy.json:32:   ],
bootstrap/bootstrap-policy.json:33:   "check_publisher_id": 4796237,
bootstrap/bootstrap-policy.json:34:   "check_publishers": {
bootstrap/bootstrap-policy.json:35:     "ci/zeo/runtime": 4796237
bootstrap/bootstrap-policy.json:36:   },
bootstrap/bootstrap-policy.json:37:   "bypass_evidence_scope": "delivery_actor",
bootstrap/bootstrap-policy.json:38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749873301",
bootstrap/bootstrap-policy.json:39:   "issued_at": "2026-09-20T12:49:10Z",
bootstrap/bootstrap-policy.json:40:   "expires_at": "2026-10-03T00:00:00Z"
bootstrap/bootstrap-policy.json:41: }
````

## bootstrap/operator-authorize-attest.sh

SHA256 80b70eaf82ab1a7233b27e964b9cfc6ad9983d0812d80b17c9991cbe7cdc2a77; bytes 5459.

````text
bootstrap/operator-authorize-attest.sh:1: #!/bin/bash
bootstrap/operator-authorize-attest.sh:2: set -Eeuo pipefail
bootstrap/operator-authorize-attest.sh:3: umask 077
bootstrap/operator-authorize-attest.sh:4: stage=preflight
bootstrap/operator-authorize-attest.sh:5: trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records; reconcile before retry." >&2' ERR
bootstrap/operator-authorize-attest.sh:6: unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
bootstrap/operator-authorize-attest.sh:7: export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
bootstrap/operator-authorize-attest.sh:8: PACKET=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap
bootstrap/operator-authorize-attest.sh:9: WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920
bootstrap/operator-authorize-attest.sh:10: ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
bootstrap/operator-authorize-attest.sh:11: ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
bootstrap/operator-authorize-attest.sh:12: GH=/opt/homebrew/bin/gh
bootstrap/operator-authorize-attest.sh:13: SHA=3ce22ae73ad5207f599b7a7284351188c9877416
bootstrap/operator-authorize-attest.sh:14: BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
bootstrap/operator-authorize-attest.sh:15: REQUEST=56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e
bootstrap/operator-authorize-attest.sh:16: PLAN=ci-fresh-venue-3ce22ae7-v1
bootstrap/operator-authorize-attest.sh:17: DIGEST=6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0
bootstrap/operator-authorize-attest.sh:18: POLICY=ci-fresh-venue-bootstrap-20260920-v1
bootstrap/operator-authorize-attest.sh:19: BRANCH=principal/org-pool-r9-20260920
bootstrap/operator-authorize-attest.sh:20: REF=refs/heads/$BRANCH
bootstrap/operator-authorize-attest.sh:21: shasum -a 256 -c "$PACKET/prepared.sha256"
bootstrap/operator-authorize-attest.sh:22: printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
bootstrap/operator-authorize-attest.sh:23: test ! -e "$PACKET/publication-claim"
bootstrap/operator-authorize-attest.sh:24: RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
bootstrap/operator-authorize-attest.sh:25: exec > >(tee "$RUN/transcript.log") 2>&1
bootstrap/operator-authorize-attest.sh:26: check_main() {
bootstrap/operator-authorize-attest.sh:27:  "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
bootstrap/operator-authorize-attest.sh:28:  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
bootstrap/operator-authorize-attest.sh:29: }
bootstrap/operator-authorize-attest.sh:30: check_pr() {
bootstrap/operator-authorize-attest.sh:31:  "$GH" pr view 137 --repo rodriveracom/zero-employee --json number,url,state,isDraft,headRefOid,baseRefOid,author > "$RUN/pr-$1.json"
bootstrap/operator-authorize-attest.sh:32:  jq -e --arg sha "$SHA" --arg base "$BASE" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha and .baseRefOid==$base and .author.login=="matorclawson"' "$RUN/pr-$1.json" >/dev/null
bootstrap/operator-authorize-attest.sh:33:  "$GH" api "repos/rodriveracom/zero-employee/git/ref/heads/$BRANCH" > "$RUN/ref-$1.json"
bootstrap/operator-authorize-attest.sh:34:  jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-$1.json" >/dev/null
bootstrap/operator-authorize-attest.sh:35: }
bootstrap/operator-authorize-attest.sh:36: PR=137
bootstrap/operator-authorize-attest.sh:37: URL=https://github.com/rodriveracom/zero-employee/pull/137
bootstrap/operator-authorize-attest.sh:38: echo "[1/4] Verify identity, already-published exact source, receipt, main and unused authority. Records: $RUN"
bootstrap/operator-authorize-attest.sh:39: "$GH" api user > "$RUN/identity.json"
bootstrap/operator-authorize-attest.sh:40: jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
bootstrap/operator-authorize-attest.sh:41: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
bootstrap/operator-authorize-attest.sh:42: test -z "$(git -C "$WORK" status --porcelain)"
bootstrap/operator-authorize-attest.sh:43: git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
bootstrap/operator-authorize-attest.sh:44: check_main before
bootstrap/operator-authorize-attest.sh:45: check_pr before
bootstrap/operator-authorize-attest.sh:46: test ! -e "$ROOT/delivery-authority/policies/$POLICY.json"
bootstrap/operator-authorize-attest.sh:47: test ! -e "$ROOT/delivery-authority/revocations/$POLICY.json"
bootstrap/operator-authorize-attest.sh:48: "$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
bootstrap/operator-authorize-attest.sh:49: jq -e --arg sha "$SHA" --arg base "$BASE" --arg req "$REQUEST" --arg digest "$DIGEST" --arg plan "$PLAN" '.state=="PASSED" and .exit_code==0 and .request.id==$req and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_id==$plan and .plan_digest==$digest and .request.plan_digest==$digest' "$RUN/receipt.json" >/dev/null
bootstrap/operator-authorize-attest.sh:50: python3 - "$ROOT" "$RUN/receipt.json" "$PACKET/bootstrap-policy.json" "$WORK" <<'VERIFY'
bootstrap/operator-authorize-attest.sh:51: import pathlib,json,hashlib,datetime,sys
bootstrap/operator-authorize-attest.sh:52: r=json.loads(pathlib.Path(sys.argv[2]).read_text());d=pathlib.Path(sys.argv[1])/'local-ci/requests'/r['request']['id']
bootstrap/operator-authorize-attest.sh:53: b=(d/'output.log').read_bytes();assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
bootstrap/operator-authorize-attest.sh:54: assert hashlib.sha256((d/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
bootstrap/operator-authorize-attest.sh:55: p=json.loads(pathlib.Path(sys.argv[3]).read_text());now=datetime.datetime.now(datetime.timezone.utc)
bootstrap/operator-authorize-attest.sh:56: start=datetime.datetime.fromisoformat(p['issued_at'].replace('Z','+00:00'));end=datetime.datetime.fromisoformat(p['expires_at'].replace('Z','+00:00'))
bootstrap/operator-authorize-attest.sh:57: assert start<=now<end and end-start<=datetime.timedelta(days=14)
bootstrap/operator-authorize-attest.sh:58: assert p['expires_at']=='2026-10-03T00:00:00Z' and p['repository_path']==sys.argv[4]
bootstrap/operator-authorize-attest.sh:59: assert p['id']=='ci-fresh-venue-bootstrap-20260920-v1' and p['check_publisher_id']==4796237
bootstrap/operator-authorize-attest.sh:60: VERIFY
bootstrap/operator-authorize-attest.sh:61: mkdir "$PACKET/publication-claim"
bootstrap/operator-authorize-attest.sh:62: printf '%s\n' "$RUN" > "$PACKET/publication-claim/records"
bootstrap/operator-authorize-attest.sh:63: stage=bootstrap-install
bootstrap/operator-authorize-attest.sh:64: echo '[2/4] Install the fifth authorized workspace-bound bootstrap policy.'
bootstrap/operator-authorize-attest.sh:65: "$ZEO" delivery policy install --runtime-root "$ROOT" --file "$PACKET/bootstrap-policy.json" | tee "$RUN/policy-install.json"
bootstrap/operator-authorize-attest.sh:66: stage=app-attestation
bootstrap/operator-authorize-attest.sh:67: check_main before-app
bootstrap/operator-authorize-attest.sh:68: check_pr before-app
bootstrap/operator-authorize-attest.sh:69: echo '[3/4] Post the receipt-bound App check on the already-published head.'
bootstrap/operator-authorize-attest.sh:70: "$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request "$PR" | tee "$RUN/app-publication.json"
bootstrap/operator-authorize-attest.sh:71: stage=readback
bootstrap/operator-authorize-attest.sh:72: echo '[4/4] Independent App check and PR readback.'
bootstrap/operator-authorize-attest.sh:73: "$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
bootstrap/operator-authorize-attest.sh:74: jq -e --arg sha "$SHA" '[.check_runs[]|select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")]|length>0' "$RUN/check-runs.json"
bootstrap/operator-authorize-attest.sh:75: check_main final
bootstrap/operator-authorize-attest.sh:76: "$GH" pr view "$PR" --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid,reviewDecision > "$RUN/pr-final.json"
bootstrap/operator-authorize-attest.sh:77: jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
bootstrap/operator-authorize-attest.sh:78: echo "COMPLETE: $URL head $SHA. Retain $RUN. Independent approval and merge remain."
bootstrap/operator-authorize-attest.sh:79: echo "No source push, merge or controller/worker activation. Revoke $POLICY when standing controller is live, before 2026-10-03T00:00:00Z."
````

## bootstrap/prepared.sha256

SHA256 af7d109cd7ba4c15fd713816a63c104ae17f501e5a06c71a6d0f61de7e8436dc; bytes 385.

````text
bootstrap/prepared.sha256:1: 712f9f97b29b67254a12e85907739e2199a71362ecb1e0eb2f037de5e56a99ab  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap/bootstrap-policy.json
bootstrap/prepared.sha256:2: 80b70eaf82ab1a7233b27e964b9cfc6ad9983d0812d80b17c9991cbe7cdc2a77  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap/operator-authorize-attest.sh
````

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
