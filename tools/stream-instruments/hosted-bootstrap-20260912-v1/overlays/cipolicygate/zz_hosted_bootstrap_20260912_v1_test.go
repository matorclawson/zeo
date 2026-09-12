// PROVES: Actual generated hosted bootstrap shell reaches fixed root CLI custody checks and refuses authority replacement.
// PAID-FAILURE: A reader-only test does not qualify the generated shell and CLI input path.
// proven-at: UNQUALIFIED - explicit disposable root Linux container execution required.
package cipolicygate

import (
	"bytes"
	"context"
	"crypto/ed25519"
	"crypto/rand"
	"debug/buildinfo"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"io/fs"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"runtime"
	"strings"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
	"gopkg.in/yaml.v3"
)

const hostedQualificationSource = "129d107e8040deba2ef50dcaa5c6d3871e25ed81"
const hostedQualificationRoot = "/run/zeo-hosted-bootstrap-qualification-v1"

func hostedQualificationWrite(t *testing.T, path string, data []byte, mode fs.FileMode) {
	t.Helper()
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, mode)
	if err != nil {
		t.Fatal("exclusive fixture creation failed")
	}
	_, err = f.Write(data)
	closeErr := f.Close()
	if err != nil || closeErr != nil {
		t.Fatal("fixture write failed")
	}
}

func hostedQualificationRead(t *testing.T, path string) []byte {
	t.Helper()
	b, err := os.ReadFile(path)
	if err != nil {
		t.Fatal("fixture read failed")
	}
	return b
}

func hostedQualificationGuard(t *testing.T) []byte {
	t.Helper()
	// No default test may reach the fixed system paths. Marker is one part of
	// admission; the qualified controller supplies the actual namespace custody.
	if os.Getenv("ZEO_HOSTED_BOOTSTRAP_ISOLATED") != "disposable-root-container-v1" || runtime.GOOS != "linux" || os.Geteuid() != 0 {
		t.Fatal("explicit disposable root Linux qualification is required")
	}
	if string(hostedQualificationRead(t, "/run/zeo-hosted-bootstrap-source-v1")) != hostedQualificationSource+"\n" {
		t.Fatal("source marker mismatch")
	}
	for _, query := range []struct {
		args     []string
		expected string
	}{
		{[]string{"--no-replace-objects", "rev-parse", "HEAD"}, hostedQualificationSource + "\n"},
		{[]string{"--no-replace-objects", "status", "--porcelain", "--untracked-files=all"}, ""},
	} {
		command := exec.Command("/usr/bin/git", query.args...)
		command.Env = []string{"PATH=/usr/bin:/bin", "HOME=/nonexistent-hosted-fixture", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_TERMINAL_PROMPT=0"}
		output, err := command.Output()
		if err != nil || string(output) != query.expected {
			t.Fatal("test source is not the pinned clean checkout")
		}
	}
	if _, err := os.Stat("/.dockerenv"); err != nil {
		t.Fatal("container marker absent")
	}
	var rootMount syscall.Statfs_t
	if syscall.Statfs("/", &rootMount) != nil || uint64(rootMount.Type) != 0x794c7630 {
		t.Fatal("container root is not overlayfs")
	}
	mounts := string(hostedQualificationRead(t, "/proc/self/mountinfo"))
	for _, line := range strings.Split(strings.TrimSpace(mounts), "\n") {
		fields := strings.Fields(line)
		separator := -1
		for i, field := range fields {
			if field == "-" {
				separator = i
				break
			}
		}
		if len(fields) < 7 || separator < 6 || separator+2 >= len(fields) {
			t.Fatal("kernel mount inventory invalid")
		}
		mountpoint := strings.NewReplacer(`\040`, " ", `\011`, "\t", `\012`, "\n", `\134`, `\`).Replace(fields[4])
		filesystem := fields[separator+1]
		if filesystem == "virtiofs" || filesystem == "9p" || filesystem == "fuse.sshfs" {
			t.Fatal("shared host filesystem detected")
		}
		for _, forbidden := range []string{"/Users", "/host", "/var/run/docker.sock", "/run/docker.sock", "/run/podman/podman.sock"} {
			if mountpoint == forbidden || strings.HasPrefix(mountpoint, forbidden+"/") {
				t.Fatal("shared host or daemon mount detected")
			}
		}
	}
	for _, path := range []string{"/Users", "/host", "/var/run/docker.sock", "/run/docker.sock", "/run/podman/podman.sock", "/etc/zeo", "/usr/local/lib/zeo-ci-policy", hostedQualificationRoot} {
		if _, err := os.Lstat(path); !os.IsNotExist(err) {
			t.Fatal("qualification destination is not fresh or host path is exposed")
		}
	}
	interfaces, err := net.Interfaces()
	if err != nil {
		t.Fatal("network boundary unavailable")
	}
	for _, iface := range interfaces {
		if iface.Flags&net.FlagLoopback == 0 {
			t.Fatal("network interface outside loopback exists")
		}
	}
	for _, name := range []string{"GH_TOKEN", "GITHUB_TOKEN", "GH_ENTERPRISE_TOKEN", "GITHUB_ENTERPRISE_TOKEN", "SSH_AUTH_SOCK", "AWS_ACCESS_KEY_ID", "AWS_SECRET_ACCESS_KEY", "ZEO_POLICY_ANCHOR", "ZEO_POLICY_READER_TOKEN", "ZEO_POLICY_PROOF_TOKEN", "ZEO_CI_POLICY_PUBLISHER_TOKEN"} {
		if os.Getenv(name) != "" {
			t.Fatal("ambient authority present")
		}
	}
	candidate := os.Getenv("ZEO_HOSTED_BOOTSTRAP_CANDIDATE")
	if !filepath.IsAbs(candidate) {
		t.Fatal("absolute admitted candidate path required")
	}
	b, err := runtimecutover.ReadRegular(candidate)
	if err != nil || runtimecutover.Digest(b) != os.Getenv("ZEO_HOSTED_BOOTSTRAP_CANDIDATE_SHA256") {
		t.Fatal("candidate artifact identity mismatch")
	}
	info, err := buildinfo.ReadFile(candidate)
	if err != nil {
		t.Fatal("candidate Go build identity unavailable")
	}
	settings := map[string]string{}
	for _, setting := range info.Settings {
		settings[setting.Key] = setting.Value
	}
	if settings["vcs.revision"] != hostedQualificationSource || settings["vcs.modified"] != "false" || settings["GOOS"] != "linux" {
		t.Fatal("candidate source or platform mismatch")
	}
	return b
}

func hostedQualificationSnapshot(t *testing.T) map[string]string {
	t.Helper()
	out := map[string]string{}
	err := filepath.WalkDir("/etc/zeo", func(path string, entry fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		info, err := entry.Info()
		if err != nil {
			return err
		}
		stat, ok := info.Sys().(*syscall.Stat_t)
		if !ok || stat.Uid != 0 || info.Mode()&os.ModeSymlink != 0 {
			return fmt.Errorf("non-root or indirect installation")
		}
		if entry.IsDir() {
			if info.Mode().Perm() != 0700 {
				return fmt.Errorf("directory custody")
			}
			out[path] = "root:0700:directory"
			return nil
		}
		if !info.Mode().IsRegular() || info.Mode().Perm() != 0600 {
			return fmt.Errorf("file custody")
		}
		b, err := os.ReadFile(path)
		if err != nil {
			return err
		}
		out[path] = "root:0600:" + runtimecutover.Digest(b)
		return nil
	})
	if err != nil {
		t.Fatal("installation custody snapshot failed")
	}
	return out
}

func TestHostedBootstrapGeneratedShellAndRootCLIQualification(t *testing.T) {
	candidate := hostedQualificationGuard(t)
	if os.Mkdir(hostedQualificationRoot, 0700) != nil {
		t.Fatal("fresh evidence directory unavailable")
	}
	for _, folder := range []string{"release", "adapter", "runner"} {
		if os.Mkdir(filepath.Join(hostedQualificationRoot, folder), 0700) != nil {
			t.Fatal("fixture directory failed")
		}
	}
	gh := []byte("#!/bin/sh\nprintf called >> /run/zeo-hosted-bootstrap-qualification-v1/provider-calls\nexit 97\n")
	hostedQualificationWrite(t, filepath.Join(hostedQualificationRoot, "release", "zeo"), candidate, 0755)
	hostedQualificationWrite(t, filepath.Join(hostedQualificationRoot, "release", "gh"), gh, 0755)
	// This adapter preserves argument/environment data and runs as the already
	// isolated root test. It is not a sudo privilege-transition qualification.
	adapter := []byte(`#!/bin/sh
set -eu
case "$*" in
  'install -d -m 0755 /usr/local/lib/zeo-ci-policy'|'install -m 0755 zeo /usr/local/lib/zeo-ci-policy/zeo'|'install -m 0755 gh /usr/local/lib/zeo-ci-policy/gh'|'install -d -m 0700 /etc/zeo')
    printf 'install\n' >> /run/zeo-hosted-bootstrap-qualification-v1/adapter-calls
    shift; exec /usr/bin/install "$@" ;;
  '--preserve-env=ZEO_POLICY_ANCHOR /usr/local/lib/zeo-ci-policy/zeo ci policy-gate install-hosted-anchor')
    printf 'anchor\n' >> /run/zeo-hosted-bootstrap-qualification-v1/adapter-calls
    shift; exec "$@" ;;
  'tee /etc/zeo/incoming-envelope.json')
    printf 'stage\n' >> /run/zeo-hosted-bootstrap-qualification-v1/adapter-calls
    shift; exec /usr/bin/tee "$@" ;;
  'chmod 0600 /etc/zeo/incoming-envelope.json')
    printf 'mode\n' >> /run/zeo-hosted-bootstrap-qualification-v1/adapter-calls
    shift; exec /usr/bin/chmod "$@" ;;
  '--preserve-env=ZEO_POLICY_READER_TOKEN,ZEO_POLICY_PROOF_TOKEN /usr/local/lib/zeo-ci-policy/zeo ci policy-gate install-hosted --repository owner/runtime --file /etc/zeo/incoming-envelope.json')
    printf 'admission\n' >> /run/zeo-hosted-bootstrap-qualification-v1/adapter-calls
    shift; exec "$@" ;;
  *) exit 125 ;;
esac
`)
	hostedQualificationWrite(t, filepath.Join(hostedQualificationRoot, "adapter", "sudo"), adapter, 0755)
	public, private, err := ed25519.GenerateKey(rand.Reader)
	if err != nil {
		t.Fatal("synthetic key creation failed")
	}
	gate, _, _ := gateFixture()
	gate.Config.ArtifactState = stateContract()
	gate.Config.LiveReceiptRoot = ""
	now := time.Now().UTC()
	envelope := AdmissionEnvelope{Body: AdmissionEnvelopeBody{Schema: "zeo.ci-policy-caller-envelope/v1", Repository: "owner/runtime", Admission: Admission{Config: gate.Config, OperatorKey: public}, VerifierSHA256: runtimecutover.Digest(candidate), GitHubSHA256: runtimecutover.Digest(gh), IssuedAt: now.Add(-time.Minute), ExpiresAt: now.Add(time.Hour)}}
	body, _ := json.Marshal(envelope.Body)
	envelope.Signature = ed25519.Sign(private, append(body, '\n'))
	raw, _ := json.Marshal(envelope)
	raw = append(raw, '\n')
	deployment := ReusableDeployment{Schema: "zeo.ci-policy-reusable/v1", ReleaseRepository: "owner/trusted", ReleaseRunID: 11, ReleaseArtifactID: 12, VerifierSHA256: runtimecutover.Digest(candidate), GitHubSHA256: runtimecutover.Digest(gh), DownloadActionCommit: strings.Repeat("c", 40), UploadActionCommit: strings.Repeat("d", 40), Environment: "fixture-only", ArtifactName: "preparations"}
	workflow, err := RenderReusable(deployment)
	if err != nil {
		t.Fatal("actual workflow rendering failed")
	}
	var parsed struct {
		Jobs map[string]struct {
			Steps []struct {
				Name string `yaml:"name"`
				Run  string `yaml:"run"`
			} `yaml:"steps"`
		} `yaml:"jobs"`
	}
	if yaml.Unmarshal(workflow, &parsed) != nil {
		t.Fatal("generated workflow invalid")
	}
	blocks := map[string]string{}
	for _, step := range parsed.Jobs["verify"].Steps {
		if _, exists := blocks[step.Name]; exists {
			t.Fatal("duplicate generated step")
		}
		blocks[step.Name] = step.Run
	}
	install := blocks["Verify and install qualified executable bytes"]
	bootstrap := blocks["Verify protected Operator envelope and install fresh custody"]
	if install == "" || bootstrap == "" {
		t.Fatal("required generated shell missing")
	}
	hostedQualificationWrite(t, filepath.Join(hostedQualificationRoot, "generated-workflow.yml"), workflow, 0600)
	hostedQualificationWrite(t, filepath.Join(hostedQualificationRoot, "install.sh"), []byte(install), 0600)
	hostedQualificationWrite(t, filepath.Join(hostedQualificationRoot, "bootstrap.sh"), []byte(bootstrap), 0600)
	// The generated install block uses this exact release directory suffix.
	if os.Rename(filepath.Join(hostedQualificationRoot, "release"), filepath.Join(hostedQualificationRoot, "zeo-qualified-release")) != nil {
		t.Fatal("release fixture rename failed")
	}
	baseEnv := []string{"PATH=" + filepath.Join(hostedQualificationRoot, "adapter") + ":/usr/bin:/bin", "HOME=/nonexistent-hosted-fixture", "LC_ALL=C", "RUNNER_TEMP=" + hostedQualificationRoot, "VERIFIER_SHA256=" + runtimecutover.Digest(candidate), "GITHUB_SHA256=" + runtimecutover.Digest(gh), "POLICY_REPOSITORY=owner/runtime", "ACTUAL_REPOSITORY=owner/runtime", "POLICY_OPERATION=coordinate", "ZEO_POLICY_ANCHOR=" + base64.StdEncoding.EncodeToString(public), "ZEO_POLICY_ENVELOPE_BASE64=" + base64.StdEncoding.EncodeToString(raw), "ZEO_POLICY_READER_TOKEN=fixture-only-reader", "ZEO_POLICY_PROOF_TOKEN=fixture-only-proof"}
	run := func(env []string, path string, args ...string) ([]byte, error) {
		ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
		defer cancel()
		c := exec.CommandContext(ctx, path, args...)
		c.Env = env
		return c.CombinedOutput()
	}
	if _, err := run(baseEnv, "/bin/bash", filepath.Join(hostedQualificationRoot, "install.sh")); err != nil {
		t.Fatal("actual generated executable installation failed")
	}
	if !bytes.Equal(hostedQualificationRead(t, HostedVerifierPath), candidate) || !bytes.Equal(hostedQualificationRead(t, HostedGitHubPath), gh) {
		t.Fatal("installed executable bytes changed")
	}
	if os.Mkdir("/etc/zeo", 0700) != nil {
		t.Fatal("root anchor directory failed")
	}
	if _, err := run(baseEnv, HostedVerifierPath, "ci", "policy-gate", "install-hosted-anchor"); err != nil {
		t.Fatal("actual root anchor CLI failed")
	}
	anchorBefore := hostedQualificationRead(t, "/etc/zeo/cutover-operator.ed25519.pub")
	other, _, err := ed25519.GenerateKey(rand.Reader)
	if err != nil {
		t.Fatal("second synthetic key failed")
	}
	otherEnv := append([]string(nil), baseEnv...)
	for i, s := range otherEnv {
		if strings.HasPrefix(s, "ZEO_POLICY_ANCHOR=") {
			otherEnv[i] = "ZEO_POLICY_ANCHOR=" + base64.StdEncoding.EncodeToString(other)
		}
	}
	before := hostedQualificationSnapshot(t)
	if output, err := run(otherEnv, HostedVerifierPath, "ci", "policy-gate", "install-hosted-anchor"); err == nil || !strings.Contains(string(output), "ci.policy_gate_pending_conflict") {
		t.Fatal("different anchor did not trigger create-only authority conflict")
	}
	if !bytes.Equal(anchorBefore, hostedQualificationRead(t, "/etc/zeo/cutover-operator.ed25519.pub")) || !reflect.DeepEqual(before, hostedQualificationSnapshot(t)) {
		t.Fatal("anchor refusal changed authority")
	}
	runnerFile := filepath.Join(hostedQualificationRoot, "runner", "envelope.json")
	hostedQualificationWrite(t, runnerFile, raw, 0600)
	if os.Chown(runnerFile, 12345, 12345) != nil || os.Chown(filepath.Dir(runnerFile), 12345, 12345) != nil {
		t.Fatal("runner custody fixture failed")
	}
	if output, err := run(baseEnv, HostedVerifierPath, "ci", "policy-gate", "install-hosted", "--repository", "owner/runtime", "--file", runnerFile); err == nil || !strings.Contains(string(output), "untrusted directory custody") {
		t.Fatal("actual root CLI did not refuse runner-owned envelope for directory custody")
	}
	if !reflect.DeepEqual(before, hostedQualificationSnapshot(t)) {
		t.Fatal("runner custody refusal changed installation")
	}
	// The input is signed data. Isolate signature refusal with root-owned
	// ancestry instead of inventing a leaf-UID condition absent from ReadRegular.
	for _, variant := range []string{"tampered", "unsigned"} {
		invalid := envelope
		invalid.Signature = nil
		if variant == "tampered" {
			invalid.Signature = append([]byte(nil), envelope.Signature...)
			invalid.Signature[0] ^= 1
		}
		invalidBytes, _ := json.Marshal(invalid)
		invalidPath := filepath.Join(hostedQualificationRoot, variant+"-signature.json")
		hostedQualificationWrite(t, invalidPath, append(invalidBytes, '\n'), 0600)
		if output, err := run(baseEnv, HostedVerifierPath, "ci", "policy-gate", "install-hosted", "--repository", "owner/runtime", "--file", invalidPath); err == nil || !strings.Contains(string(output), "ci.policy_gate_envelope_signature") {
			t.Fatal("actual root CLI did not refuse invalid envelope signature")
		}
		if !reflect.DeepEqual(before, hostedQualificationSnapshot(t)) {
			t.Fatal("signature refusal changed installation")
		}
	}
	if _, err := run(baseEnv, "/bin/bash", filepath.Join(hostedQualificationRoot, "bootstrap.sh")); err != nil {
		t.Fatal("generated protected staging and root install CLI failed")
	}
	if !bytes.Equal(raw, hostedQualificationRead(t, "/etc/zeo/incoming-envelope.json")) {
		t.Fatal("root stage changed signed envelope bytes")
	}
	installed, err := LoadInstalled(nil)
	if err != nil || installed.Admission.Config.ArtifactState == nil || installed.Admission.Config.LiveReceiptRoot != "" {
		t.Fatal("installed artifact admission unavailable")
	}
	if !bytes.Equal(installed.Admission.OperatorKey, public) {
		t.Fatal("installed key not bound to established fixture anchor")
	}
	registry := hostedQualificationRead(t, "/etc/zeo/ci-policy-admission.json")
	var record struct {
		Observation runtimecutover.CIPolicyGitHubAdmission `json:"observation_github"`
		Proof       runtimecutover.CIPolicyGitHubAdmission `json:"proof_github"`
	}
	if json.Unmarshal(registry, &record) != nil || record.Observation.ConfigDirectory == record.Proof.ConfigDirectory || record.Observation.Executable.SHA256 != runtimecutover.Digest(gh) || record.Proof.Executable.SHA256 != runtimecutover.Digest(gh) {
		t.Fatal("separate pinned provider custody missing")
	}
	for _, pair := range []struct{ path, token string }{{record.Observation.Hosts.Path, "fixture-only-reader"}, {record.Proof.Hosts.Path, "fixture-only-proof"}} {
		var config map[string]map[string]string
		if json.Unmarshal(hostedQualificationRead(t, pair.path), &config) != nil || config["github.com"]["oauth_token"] != pair.token {
			t.Fatal("role credential custody mismatch")
		}
	}
	before = hostedQualificationSnapshot(t)
	if _, err := run(baseEnv, "/bin/bash", filepath.Join(hostedQualificationRoot, "bootstrap.sh")); err != nil || !reflect.DeepEqual(before, hostedQualificationSnapshot(t)) {
		t.Fatal("identical bootstrap replay changed authority or refused")
	}
	if _, err := os.Lstat(filepath.Join(hostedQualificationRoot, "provider-calls")); !os.IsNotExist(err) {
		t.Fatal("bootstrap invoked provider")
	}
	journal := string(hostedQualificationRead(t, filepath.Join(hostedQualificationRoot, "adapter-calls")))
	if journal != "install\ninstall\ninstall\ninstall\nanchor\nstage\nmode\nadmission\ninstall\nanchor\nstage\nmode\nadmission\n" {
		t.Fatal("generated shell bypassed expected root command sequence")
	}
	t.Logf("source=%s verifier_sha256=%s gh_fixture_sha256=%s workflow_sha256=%s install_shell_sha256=%s bootstrap_shell_sha256=%s provider_calls=0 privilege_transition=NOT_QUALIFIED", hostedQualificationSource, runtimecutover.Digest(candidate), runtimecutover.Digest(gh), runtimecutover.Digest(workflow), runtimecutover.Digest([]byte(install)), runtimecutover.Digest([]byte(bootstrap)))
}
