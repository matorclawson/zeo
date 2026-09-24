package localci

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/url"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

// WorkerPolicy is installed outside candidate workspaces. The fingerprints
// bind the venue's executable, complete service/environment and firewall. The
// explicit limits below are also checked semantically, not inferred from hashes.
type WorkerPolicy struct {
	Schema            string                    `json:"schema"`
	ID                string                    `json:"id"`
	Repository        string                    `json:"repository"`
	RepositoryID      int64                     `json:"repository_id"`
	AgentID           int64                     `json:"agent_id"`
	URL               string                    `json:"url"`
	TokenFile         string                    `json:"token_file"`
	Storage           ExternalStorage           `json:"storage"`
	SSH               seatprofile.FileReference `json:"ssh"`
	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
	ControlSSHHost    string                    `json:"control_ssh_host"`
	WorkerPortFile    string                    `json:"worker_port_file"`
	ControlPortFile   string                    `json:"control_port_file"`
	SocketDirectory   string                    `json:"socket_directory"`
	SSHHost           string                    `json:"ssh_host"`
	GuestRoot         string                    `json:"guest_root"`
	AgentSHA256       string                    `json:"agent_sha256"`
	EnvironmentSHA256 string                    `json:"environment_sha256"`
	ServiceSHA256     string                    `json:"service_sha256"`
	FirewallSHA256    string                    `json:"firewall_sha256"`
	Firewall          []WorkerFirewallChain     `json:"firewall"`
	Labels            string                    `json:"labels"`
	MemoryBytes       int64                     `json:"memory_bytes"`
	CPUQuota          int64                     `json:"cpu_quota"`
	ProxyPort         int                       `json:"proxy_port"`
	ControlPort       int                       `json:"control_port"`
	ControlRemotePort int                       `json:"control_remote_port"`
	WorkerPort        int                       `json:"worker_port"`
	// Repositories is the v2 bounded admission set: EXACTLY the repositories
	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
	// repo2). v1 policies leave it empty and keep the single Repository/
	// RepositoryID pair; v2 policies use ONLY this list and leave the single
	// pair zero. The plan stays immutable: changing the set is a NEW policy.
	Repositories []WorkerRepository `json:"repositories,omitempty"`
}

// WorkerRepository is one admitted repository of a v2 bounded-admission plan.
type WorkerRepository struct {
	Repository   string `json:"repository"`
	RepositoryID int64  `json:"repository_id"`
}

// admittedRepositories returns the admission set in policy order regardless
// of schema generation: v1 normalizes its single pair to a one-element list.
// All verification and inventory paths iterate this list so v1 behavior is
// byte-identical and v2 admits each listed repository exactly.
func (p WorkerPolicy) admittedRepositories() []WorkerRepository {
	if p.Schema == workerPolicySchemaV1 {
		return []WorkerRepository{{Repository: p.Repository, RepositoryID: p.RepositoryID}}
	}
	return p.Repositories
}

const (
	workerPolicySchemaV1      = "zeo.worker-admission-policy/v1"
	workerPolicySchemaV2      = "zeo.worker-admission-policy/v2"
	workerPolicyMaxRepository = 2
)

func (p WorkerPolicy) validate() error {
	u, e := url.Parse(p.URL)
	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
		return errors.New("ci.worker_policy_invalid")
	}
	if p.Schema == workerPolicySchemaV1 {
		// v1 keeps its exact original shape: one repository in the single
		// pair, no list. A v1 policy carrying a list is rejected rather than
		// silently reinterpreted.
		if !repoPattern.MatchString(p.Repository) || p.RepositoryID < 1 || len(p.Repositories) != 0 {
			return errors.New("ci.worker_policy_invalid")
		}
	} else {
		// v2 is the bounded set: 1..2 unique repositories, and the legacy
		// single pair must be zero so there is exactly ONE source of truth.
		if p.Repository != "" || p.RepositoryID != 0 || len(p.Repositories) < 1 || len(p.Repositories) > workerPolicyMaxRepository {
			return errors.New("ci.worker_policy_invalid")
		}
		seenName, seenID := map[string]bool{}, map[int64]bool{}
		for _, r := range p.Repositories {
			if !repoPattern.MatchString(r.Repository) || r.RepositoryID < 1 || seenName[r.Repository] || seenID[r.RepositoryID] {
				return errors.New("ci.worker_policy_invalid")
			}
			seenName[r.Repository] = true
			seenID[r.RepositoryID] = true
		}
	}
	if err := p.Storage.validate(); err != nil {
		return err
	}
	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
		return errors.New("ci.worker_socket_directory_invalid")
	}
	for _, path := range []string{p.WorkerPortFile, p.ControlPortFile} {
		if !filepath.IsAbs(path) || filepath.Clean(path) != path || !strings.HasPrefix(path, p.Storage.ColimaHome+"/_lima/") || filepath.Base(path) != "ssh.config" {
			return errors.New("ci.worker_port_source_invalid")
		}
	}
	if _, err := workerFirewallScript(p.Firewall); err != nil {
		return err
	}
	for _, s := range []string{p.AgentSHA256, p.EnvironmentSHA256, p.ServiceSHA256, p.FirewallSHA256, p.SSH.SHA256, p.SSHConfig.SHA256, p.KnownHosts.SHA256, p.ControlSSHConfig.SHA256} {
		if !digestPattern.MatchString(s) {
			return errors.New("ci.worker_pin_invalid")
		}
	}
	for _, s := range []string{p.TokenFile, p.GuestRoot, p.SSH.Path, p.SSHConfig.Path, p.KnownHosts.Path, p.ControlSSHConfig.Path} {
		if !filepath.IsAbs(s) || filepath.Clean(s) != s || strings.ContainsAny(s, "\x00\r\n") {
			return errors.New("ci.worker_path_invalid")
		}
	}
	if !namePattern.MatchString(p.SSHHost) || !namePattern.MatchString(p.ControlSSHHost) || p.SSHHost == p.ControlSSHHost || !strings.HasPrefix(p.GuestRoot, "/home/") || p.MemoryBytes < 256<<20 || p.MemoryBytes > 8<<30 || p.CPUQuota < 10000 || p.CPUQuota > 400000 {
		return errors.New("ci.worker_limits_invalid")
	}
	seen := map[string]string{}
	for _, s := range strings.Split(p.Labels, ",") {
		pair := strings.SplitN(s, "=", 2)
		if len(pair) != 2 || pair[1] == "" || seen[pair[0]] != "" {
			return errors.New("ci.worker_labels_invalid")
		}
		seen[pair[0]] = pair[1]
	}
	if len(seen) != 3 || seen["platform"] != "linux/arm64" {
		return errors.New("ci.worker_repository_filter_invalid")
	}
	if p.Schema == workerPolicySchemaV1 {
		if seen["repo"] != p.Repository || seen["pool"] == "" {
			return errors.New("ci.worker_repository_filter_invalid")
		}
	} else {
		// VERIFIED against Woodpecker 3.18.1's actual scheduler
		// (server/scheduler/filter.go createFilterFunc, run under test
		// 2026-09-16): agent labels match EXACT-OR-WILDCARD only, so a
		// comma-joined repo value matches NOTHING. The bounded multi-repo
		// shape is repo=* plus a REQUIRED !pool binding — the scheduler
		// only assigns tasks whose pipeline config carries that exact pool
		// label. Exact repository admission is enforced by the per-repo
		// host revalidation loop and the bounded server repository set;
		// the filter provides a pool scheduling boundary, not a repository fence.
		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
			return errors.New("ci.worker_repository_filter_invalid")
		}
	}
	if p.ProxyPort < 1024 || p.ProxyPort > 65535 || p.ControlPort < 1024 || p.ControlPort > 65535 || p.ControlRemotePort < 1024 || p.ControlRemotePort > 65535 || p.WorkerPort < 1024 || p.WorkerPort > 65535 || p.ProxyPort == p.ControlPort {
		return errors.New("ci.worker_transport_policy_invalid")
	}
	return nil
}

func (s Store) InstallWorker(p WorkerPolicy) error {
	if err := s.init(); err != nil {
		return err
	}
	if err := p.validate(); err != nil {
		return err
	}
	return write(s.dir("workers", p.ID, "policy.json"), p)
}

func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
	var p WorkerPolicy
	if !namePattern.MatchString(id) {
		return p, errors.New("ci.worker_id_invalid")
	}
	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
		return p, err
	}
	if p.ID != id {
		return p, errors.New("ci.worker_policy_identity_mismatch")
	}
	return p, p.validate()
}

type workerOwner struct {
	Schema       string `json:"schema"`
	Root         string `json:"root"`
	PolicyDigest string `json:"policy_digest"`
}

const workerOwnerName = ".zeo-worker-admission-owner.json"

type hostWorker struct {
	s               Store
	p               WorkerPolicy
	client          *http.Client
	token           string
	mu              sync.Mutex
	listener        net.Listener
	connections     map[net.Conn]bool
	tunnel          *exec.Cmd
	tunnelDone      chan error
	controlTunnel   *exec.Cmd
	controlDone     chan error
	reserved        bool
	transportOpened time.Time
	// next is set ONLY by Store.TransitionWorker: the already-installed
	// incoming policy a bounded profile transition replaces p with.
	next             *WorkerPolicy
	previous         *WorkerPolicy
	transitionInputs *WorkerPolicy
	migrateLabels    bool
}

func (s Store) workerBackend(id string) (*hostWorker, error) {
	p, err := s.WorkerPolicy(id)
	if err != nil {
		return nil, err
	}
	b, err := seatprofile.ReadPrivateDocument(p.TokenFile)
	if err != nil {
		return nil, errors.New("ci.worker_credential_unavailable")
	}
	token := strings.TrimSpace(string(b))
	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
		return nil, errors.New("ci.worker_credential_invalid")
	}
	return &hostWorker{s: s, p: p, token: token, connections: map[net.Conn]bool{}, client: &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.worker_redirect_refused") }}}, nil
}

func (s Store) ServeWorker(ctx context.Context, id string) error {
	b, err := s.workerBackend(id)
	if err != nil {
		return err
	}
	defer func() { b.token = "" }()
	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
}
func (s Store) ReconcileWorker(ctx context.Context, id string) error {
	b, err := s.workerBackend(id)
	if err != nil {
		return err
	}
	defer func() { b.token = "" }()
	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
}

func (b *hostWorker) api(ctx context.Context, method, path string, body any, target any) error {
	var input io.Reader
	if body != nil {
		raw, err := json.Marshal(body)
		if err != nil {
			return err
		}
		input = bytes.NewReader(raw)
	}
	req, err := http.NewRequestWithContext(ctx, method, b.p.URL+path, input)
	if err != nil {
		return err
	}
	req.Header.Set("Authorization", "Bearer "+b.token)
	req.Header.Set("Content-Type", "application/json")
	r, err := b.client.Do(req)
	if err != nil {
		if ctx.Err() != nil {
			return ctx.Err()
		}
		return errors.New("ci.worker_provider_unavailable")
	}
	defer r.Body.Close()
	if r.StatusCode != http.StatusOK {
		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
	}
	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
	if err != nil || len(raw) >= 1<<20 {
		if ctx.Err() != nil {
			return ctx.Err()
		}
		return errors.New("ci.worker_provider_response_invalid")
	}
	if target != nil && json.Unmarshal(raw, target) != nil {
		return errors.New("ci.worker_provider_response_invalid")
	}
	return nil
}

func (b *hostWorker) pause(ctx context.Context, value bool) error {
	path := fmt.Sprintf("/api/agents/%d", b.p.AgentID)
	if err := b.api(ctx, http.MethodPatch, path, map[string]bool{"no_schedule": value}, nil); err != nil {
		return err
	}
	var actual struct {
		ID     int64 `json:"id"`
		Paused bool  `json:"no_schedule"`
	}
	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
		return err
	}
	if actual.ID != b.p.AgentID || actual.Paused != value {
		return errors.New("ci.worker_pause_not_converged")
	}
	return nil
}

func (b *hostWorker) Fence(ctx context.Context) error {
	b.mu.Lock()
	if b.listener != nil {
		_ = b.listener.Close()
		b.listener = nil
	}
	for c := range b.connections {
		_ = c.Close()
	}
	worker, control := b.tunnel, b.controlTunnel
	b.mu.Unlock()
	stopErr := b.stopTunnels(ctx)
	// Also cover interruption before SSH has created its control socket.
	for _, cmd := range []*exec.Cmd{worker, control} {
		if cmd != nil && cmd.Process != nil {
			_ = cmd.Process.Kill()
		}
	}
	pauseErr := b.pause(ctx, true)
	// Closing transport prevents new delivery, but a live agent may already
	// hold a workflow that has not created its first container. Fence that
	// executor before treating an empty Docker inventory as quiescence.
	workerErr := b.verifyWorkerInputs(ctx)
	if workerErr == nil {
		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
	}
	return errors.Join(stopErr, pauseErr, workerErr)
}

func (b *hostWorker) socketPath(kind string) string {
	return filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + b.p.ID))[:32]+"-"+kind+".sock")
}

// OpenSSH's private control socket is the supported owner handle for an
// orphaned tunnel. Reconciliation does not guess PIDs or kill matching names.
func (b *hostWorker) stopTunnels(ctx context.Context) error {
	if seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
		return errors.New("ci.worker_socket_directory_unsafe")
	}
	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
		return err
	}
	for _, kind := range []string{"worker", "control"} {
		path := b.socketPath(kind)
		info, err := os.Lstat(path)
		if os.IsNotExist(err) {
			continue
		}
		if err != nil || info.Mode()&os.ModeSocket == 0 {
			return errors.New("ci.worker_tunnel_handle_unsafe")
		}
		c, cancel := context.WithTimeout(ctx, 5*time.Second)
		cmd := exec.CommandContext(c, b.p.SSH.Path, "-F", "/dev/null", "-S", path, "-O", "exit", b.p.SSHHost)
		cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
		err = cmd.Run()
		cancel()
		if err != nil {
			// An interrupted master can leave its filesystem socket behind.
			// Remove only this unchanged, proved-unlistened owner handle.
			if err := removeDeadWorkerSocket(ctx, path, info); err != nil {
				return err
			}
		}
	}
	return nil
}

func (b *hostWorker) owner() workerOwner {
	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
}
func (b *hostWorker) ownerPath() string {
	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
}
func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
	_, err := os.Lstat(b.ownerPath())
	if os.IsNotExist(err) {
		return false, nil
	}
	if err != nil {
		return true, err
	}
	var old workerOwner
	if err = read(b.ownerPath(), &old); err != nil {
		return true, errors.New("ci.worker_owner_unreadable")
	}
	if old != b.owner() {
		return true, errors.New("ci.worker_foreign_ownership")
	}
	return true, nil
}
func (b *hostWorker) Reserve(context.Context) (func(), error) {
	release, err := reserveExternalStorageForOwner(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)})
	if err != nil {
		return nil, err
	}
	b.mu.Lock()
	b.reserved = true
	b.mu.Unlock()
	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
}
func (b *hostWorker) Claim(context.Context) error {
	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
}

// Runtime owns repair logic; independently installed policy supplies only
// desired rules. The complete firewall fingerprint must still match afterward.
func (b *hostWorker) Prepare(ctx context.Context) error {
	script, err := workerFirewallScript(b.p.Firewall)
	if err != nil {
		return err
	}
	if _, err = b.ssh(ctx, script); err != nil {
		return errors.New("ci.worker_firewall_repair_failed")
	}
	// A disconnected agent can exit successfully, so Restart=on-failure is
	// insufficient. Start it once under this admission claim after checking
	// all executable inputs. Scheduling and the owned transport remain closed.
	if err := b.verifyWorkerInputs(ctx); err != nil {
		return err
	}
	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
		return errors.New("ci.worker_service_start_failed")
	}
	return nil
}

func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
	inputs := b.p
	if b.transitionInputs != nil {
		inputs = *b.transitionInputs
	}
	root := inputs.GuestRoot
	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
	if err != nil {
		return err
	}
	lines := strings.Split(files, "\n")
	if len(lines) != 3 {
		return errors.New("ci.worker_guest_configuration_incomplete")
	}
	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
		if !strings.HasPrefix(lines[i], pin+" ") {
			return errors.New("ci.worker_guest_pin_mismatch")
		}
	}
	return nil
}
func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
func (b *hostWorker) ReleaseOwnership(context.Context) error {
	var old workerOwner
	if err := read(b.ownerPath(), &old); err != nil {
		return err
	}
	if old != b.owner() {
		return errors.New("ci.worker_foreign_ownership")
	}
	if err := os.Remove(b.ownerPath()); err != nil {
		return err
	}
	d, err := os.Open(filepath.Dir(b.ownerPath()))
	if err != nil {
		return err
	}
	defer d.Close()
	return d.Sync()
}
func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
	dir := b.s.dir("workers", b.p.ID, "observations")
	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
		return err
	}
	return b.recordSuperseded(state)
}

func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
func checkWorkerFile(ref seatprofile.FileReference) error {
	info, err := os.Lstat(ref.Path)
	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 {
		return errors.New("ci.worker_host_file_unsafe")
	}
	raw, err := os.ReadFile(ref.Path)
	if err != nil || len(raw) > 1<<20 || BytesDigest(raw) != ref.SHA256 {
		return errors.New("ci.worker_host_file_changed")
	}
	return nil
}
func workerSSHPort(raw []byte) (string, error) {
	port := ""
	for _, line := range strings.Split(string(raw), "\n") {
		fields := strings.Fields(line)
		if len(fields) > 0 && strings.EqualFold(fields[0], "Port") {
			if len(fields) != 2 || port != "" {
				return "", errors.New("ci.worker_port_ambiguous")
			}
			v, err := strconv.Atoi(fields[1])
			if err != nil || v < 1024 || v > 65535 {
				return "", errors.New("ci.worker_port_invalid")
			}
			port = strconv.Itoa(v)
		}
	}
	if port == "" {
		return "", errors.New("ci.worker_port_unavailable")
	}
	return port, nil
}

// Lima may choose a new localhost port on boot. Only that integer is consumed
// as data; identity, commands and host authentication come from pinned policy.
func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
	info, err := os.Lstat(portFile)
	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
		return nil, errors.New("ci.worker_port_source_unsafe")
	}
	raw, err := os.ReadFile(portFile)
	if err != nil {
		return nil, errors.New("ci.worker_port_unavailable")
	}
	port, err := workerSSHPort(raw)
	if err != nil {
		return nil, err
	}
	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
}
func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
	if err := b.checkHostFiles(); err != nil {
		return "", err
	}
	c, cancel := context.WithTimeout(ctx, 15*time.Second)
	defer cancel()
	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
	if err != nil {
		return "", err
	}
	args = append(args, "-o", "ControlMaster=no", "-o", "ControlPath=none", b.p.SSHHost, "sh -eu -c "+workerQuote(script))
	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
	var out workerBuffer
	cmd.Stdout = &out
	if err := cmd.Run(); err != nil {
		if ctx.Err() != nil {
			return "", ctx.Err()
		}
		return "", errors.New("ci.worker_guest_observation_failed")
	}
	return strings.TrimSpace(out.String()), nil
}

func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
func (b *hostWorker) check(ctx context.Context, registration bool) error {
	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
}
func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
	b.mu.Lock()
	reserved := b.reserved
	b.mu.Unlock()
	if !reserved {
		return errors.New("ci.worker_reservation_not_held")
	}
	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
		return errors.New("ci.worker_ownership_lost")
	}
	if err := storageCheck(); err != nil {
		return err
	}
	if err := b.checkHostFiles(); err != nil {
		return err
	}
	// EVERY admitted repository is revalidated exactly, in policy order —
	// a v2 plan is only as admitted as its weakest member.
	for _, admitted := range b.p.admittedRepositories() {
		var repo struct {
			ID       int64           `json:"id"`
			FullName string          `json:"full_name"`
			Active   bool            `json:"active"`
			Trusted  map[string]bool `json:"trusted"`
		}
		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d", admitted.RepositoryID), nil, &repo); err != nil {
			return err
		}
		if repo.ID != admitted.RepositoryID || repo.FullName != admitted.Repository || !repo.Active || repo.Trusted["network"] || repo.Trusted["volumes"] || repo.Trusted["security"] {
			return errors.New("ci.worker_repository_mismatch")
		}
	}
	var agent struct {
		ID       int64             `json:"id"`
		Version  string            `json:"version"`
		Platform string            `json:"platform"`
		Backend  string            `json:"backend"`
		Capacity int               `json:"capacity"`
		Labels   map[string]string `json:"custom_labels"`
		Paused   bool              `json:"no_schedule"`
	}
	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
		return err
	}
	if agent.ID != b.p.AgentID || agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3) {
		return errors.New("ci.worker_agent_mismatch")
	}
	if (registration || b.next != nil) && !agent.Paused {
		return errors.New("ci.worker_authentication_pause_mismatch")
	}
	for _, label := range strings.Split(b.p.Labels, ",") {
		kv := strings.SplitN(label, "=", 2)
		if !registration && agent.Labels[kv[0]] != kv[1] {
			return errors.New("ci.worker_repository_filter_mismatch")
		}
	}
	root := b.p.GuestRoot
	// A pinned unit file is insufficient if a drop-in or an already-running
	// different executable actually owns the service.
	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
		return errors.New("ci.worker_running_identity_mismatch")
	}
	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
		"sed -n '/^WOODPECKER_MAX_WORKFLOWS=/p; /^WOODPECKER_AGENT_LABELS=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=/p; /^WOODPECKER_SERVER=/p' " + workerQuote(root+"/agent.env")
	out, err := b.ssh(ctx, script)
	if err != nil {
		return err
	}
	lines := strings.Split(out, "\n")
	if len(lines) != 12 {
		return errors.New("ci.worker_guest_configuration_incomplete")
	}
	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
		if !strings.HasPrefix(lines[i], pin+" ") {
			return errors.New("ci.worker_guest_pin_mismatch")
		}
	}
	want := map[string]string{"MemoryMax": "536870912", "CPUQuotaPerSecUSec": "500ms", "TasksMax": "128", "WOODPECKER_MAX_WORKFLOWS": "1", "WOODPECKER_AGENT_LABELS": b.p.Labels, "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA": fmt.Sprint(b.p.CPUQuota), "WOODPECKER_SERVER": fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)}
	for _, line := range lines[3:] {
		kv := strings.SplitN(line, "=", 2)
		if len(kv) != 2 || want[kv[0]] != kv[1] {
			return errors.New("ci.worker_guest_limit_mismatch")
		}
		delete(want, kv[0])
	}
	if len(want) != 0 {
		return errors.New("ci.worker_guest_configuration_incomplete")
	}
	firewall, err := b.ssh(ctx, "sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD")
	if err != nil {
		return err
	}
	if BytesDigest([]byte(firewall+"\n")) != b.p.FirewallSHA256 {
		return errors.New("ci.worker_firewall_mismatch")
	}
	b.mu.Lock()
	done := b.tunnelDone
	controlDone := b.controlDone
	b.mu.Unlock()
	if done != nil {
		select {
		case <-done:
			return errors.New("ci.worker_transport_lost")
		default:
		}
	}
	if controlDone != nil {
		select {
		case <-controlDone:
			return errors.New("ci.worker_control_transport_lost")
		default:
		}
	}
	return nil
}

func (b *hostWorker) checkHostFiles() error {
	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
		return err
	}
	for _, r := range []seatprofile.FileReference{b.p.SSHConfig, b.p.ControlSSHConfig, b.p.KnownHosts} {
		if err := checkWorkerFile(r); err != nil {
			return err
		}
	}
	return nil
}

func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
	b.transportOpened = time.Now()
	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
	if err != nil {
		return err
	}
	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
	if err := control.Start(); err != nil {
		return errors.New("ci.worker_control_tunnel_start_failed")
	}
	controlDone := make(chan error, 1)
	b.mu.Lock()
	b.controlTunnel = control
	b.controlDone = controlDone
	b.mu.Unlock()
	go func() { controlDone <- control.Wait(); close(controlDone) }()
	select {
	case <-ctx.Done():
		return ctx.Err()
	case <-controlDone:
		return errors.New("ci.worker_control_tunnel_failed")
	case <-time.After(time.Second):
	}
	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ProxyPort))
	if err != nil {
		return errors.New("ci.worker_transport_bind_failed")
	}
	b.mu.Lock()
	b.listener = ln
	b.mu.Unlock()
	go func() {
		for {
			c, err := ln.Accept()
			if err != nil {
				return
			}
			go b.proxy(ctx, c, check)
		}
	}()
	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
	if err != nil {
		return err
	}
	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
	if err := cmd.Start(); err != nil {
		return errors.New("ci.worker_tunnel_start_failed")
	}
	done := make(chan error, 1)
	b.mu.Lock()
	b.tunnel = cmd
	b.tunnelDone = done
	b.mu.Unlock()
	go func() { done <- cmd.Wait(); close(done) }()
	// Do not interpret merely starting ssh as a successful authenticated tunnel.
	select {
	case <-ctx.Done():
		return ctx.Err()
	case <-done:
		return errors.New("ci.worker_tunnel_failed")
	case <-time.After(time.Second):
	}
	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
		return errors.New("ci.worker_tunnel_unavailable")
	}
	return nil
}
func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.Context) error) {
	defer c.Close()
	if err := check(ctx); err != nil {
		return
	}
	up, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ControlPort), 5*time.Second)
	if err != nil {
		return
	}
	defer up.Close()
	b.mu.Lock()
	if b.listener == nil {
		b.mu.Unlock()
		return
	}
	b.connections[c] = true
	b.connections[up] = true
	b.mu.Unlock()
	defer func() { b.mu.Lock(); delete(b.connections, c); delete(b.connections, up); b.mu.Unlock() }()
	done := make(chan struct{})
	go func() { _, _ = io.Copy(up, c); _ = up.Close(); close(done) }()
	_, _ = io.Copy(c, up)
	_ = c.Close()
	<-done
}
func (b *hostWorker) Enable(ctx context.Context) error {
	if err := b.awaitAuthentication(ctx); err != nil {
		return err
	}
	// The bounded authentication wait must not make earlier admission checks stale.
	if err := b.Check(ctx); err != nil {
		return err
	}
	return b.pause(ctx, false)
}

func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
	if b.transportOpened.IsZero() {
		return errors.New("ci.worker_transport_not_opened")
	}
	// Woodpecker 3.18.1 updates last_contact only after authenticated
	// ReportHealth, normally every ten seconds. Require a newer heartbeat,
	// while paused, rather than accepting historical registration metadata.
	bounded, cancel := context.WithTimeout(ctx, 45*time.Second)
	defer cancel()
	for {
		var actual struct {
			ID          int64 `json:"id"`
			Paused      bool  `json:"no_schedule"`
			LastContact int64 `json:"last_contact"`
		}
		if err := b.api(bounded, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &actual); err != nil {
			return err
		}
		if actual.ID != b.p.AgentID || !actual.Paused {
			return errors.New("ci.worker_authentication_pause_mismatch")
		}
		now := time.Now().Unix()
		if actual.LastContact > b.transportOpened.Unix() && actual.LastContact <= now && now-actual.LastContact <= 15 {
			return nil
		}
		select {
		case <-bounded.Done():
			if ctx.Err() != nil {
				return ctx.Err()
			}
			return errors.New("ci.worker_authenticated_heartbeat_unavailable")
		case <-time.After(time.Second):
		}
	}
}
func (b *hostWorker) Quiescent(ctx context.Context) error {
	// Repository-filtered venue: no running container can be discarded merely
	// because the provider lost its matching execution record.
	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
	if err != nil {
		return err
	}
	if out != "" {
		return errors.New("ci.worker_guest_execution_unresolved")
	}
	// Inventory covers EVERY admitted repository: quiescence of one member
	// never proves quiescence of the set.
	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
	if b.next != nil {
		repositories = append(repositories, b.next.admittedRepositories()...)
	}
	if b.previous != nil {
		repositories = append(repositories, b.previous.admittedRepositories()...)
	}
	seen := map[WorkerRepository]bool{}
	for _, admitted := range repositories {
		if seen[admitted] {
			continue
		}
		seen[admitted] = true
		if err := b.repositoryInventory(ctx, admitted); err != nil {
			return err
		}
	}
	return nil
}

func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
	for page := 1; page <= 20; page++ {
		var runs []ServerPipeline
		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
			return err
		}
		for _, r := range runs {
			switch r.Status {
			case "success", "failure", "error", "canceled", "killed":
			case "pending":
				var detail ServerPipeline
				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
					return err
				}
				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
					return errors.New("ci.worker_pending_execution_unresolved")
				}
			default:
				return errors.New("ci.worker_provider_execution_unresolved")
			}
		}
		if len(runs) < 50 {
			return nil
		}
	}
	return errors.New("ci.worker_inventory_requires_reconciliation")
}

func workerPipelineUnassigned(p ServerPipeline) bool {
	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
		return false
	}
	for _, w := range p.Workflows {
		if w.AgentID != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
			return false
		}
	}
	return true
}

type workerBuffer struct{ bytes.Buffer }

func (b *workerBuffer) Write(p []byte) (int, error) {
	if b.Len()+len(p) > 1<<20 {
		return 0, errors.New("ci.worker_observation_limit")
	}
	return b.Buffer.Write(p)
}
