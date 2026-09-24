// Act 9 preparation. Live revocation requires explicit operator delegation.
// --rehearse uses only a fresh scratch root and the original pinned A-3 fixture.
package main

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
)

const packet = "/Users/rodbot/.local/share/zeo-independent/overnight-717-719-20260921"
const transfer = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920"
const binary = "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"
const binarySHA = "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1"
const liveRoot = "/Users/rodbot/.local/share/zeo/go-only-migration-20260911"

type row struct {
	Root string `json:"root"`
	ID   string `json:"id"`
	SHA  string `json:"policy_sha256"`
}
type commandResult struct {
	Exit   int    `json:"exit_code"`
	Stdout string `json:"stdout"`
	Stderr string `json:"stderr"`
}

func main() {
	if err := run(); err != nil {
		fmt.Fprintln(os.Stderr, "STOP:", err)
		os.Exit(1)
	}
}

func run() error {
	syscall.Umask(0077)
	if len(os.Args) != 2 || (os.Args[1] != "--rehearse" && os.Args[1] != "--check" && os.Args[1] != "--revoke") {
		return errors.New("usage: act9 --rehearse|--check|--revoke")
	}
	if _, err := pinnedRead(binary, binarySHA, false); err != nil {
		return err
	}
	if os.Args[1] == "--rehearse" {
		return rehearse()
	}
	// The helper never creates or refreshes its own independent attestation.
	b, err := safeRead(filepath.Join(transfer, "standing-attestation-verified.json"), true)
	if err != nil {
		return fmt.Errorf("independent attestation marker unavailable: %w", err)
	}
	var proof struct {
		Live       bool   `json:"standing_controller_live"`
		Agent      int    `json:"worker_agent_id"`
		App        int    `json:"publisher_app_id"`
		Conclusion string `json:"conclusion"`
		Head       string `json:"head_sha"`
	}
	if json.Unmarshal(b, &proof) != nil || !proof.Live || proof.Agent != 4 || proof.App != 4796237 || proof.Conclusion != "success" || proof.Head != "58d06c7aed009c90b3fdf3458827a10d5e42e2a1" {
		return errors.New("independent standing attestation does not match reviewed act 8")
	}
	b, err = pinnedRead(filepath.Join(transfer, "bootstrap-root-inventory.json"), "434154d45ad9127c60bdaf81a866ea4a4fc7f5aaaa0468248534ac071de37a9e", true)
	if err != nil {
		return err
	}
	var inventory []row
	if json.Unmarshal(b, &inventory) != nil {
		return errors.New("inventory malformed")
	}
	rows := []row{}
	seen := map[string]bool{}
	for _, r := range inventory {
		if r.Root != liveRoot {
			continue
		}
		if !safeID(r.ID) || seen[r.ID] {
			return errors.New("inventory duplicate or unsafe id")
		}
		seen[r.ID] = true
		rows = append(rows, r)
	}
	if len(rows) != 5 {
		return errors.New("inventory does not contain exactly five targets")
	}
	for _, r := range rows {
		if err := checkPolicy(r); err != nil {
			return err
		}
	}
	if os.Args[1] == "--check" {
		fmt.Println("CHECK PASSED: five pinned policies; no revocation dispatched")
		return nil
	}
	// Fixed exclusive directory is a durable no-replay barrier. A partial run
	// requires independent reconciliation; rerunning this helper cannot dispatch.
	out := filepath.Join(packet, "act9-live-dispatched")
	if err := os.Mkdir(out, 0700); err != nil {
		return fmt.Errorf("live intent directory must be new; do not replay: %w", err)
	}
	if err := writeJSON(filepath.Join(out, "intent.json"), rows); err != nil {
		return err
	}
	for _, r := range rows {
		if err := checkPolicy(r); err != nil {
			return err
		}
		if err := revokeAndRead(r.Root, r.ID, out); err != nil {
			return err
		}
	}
	fmt.Println("PASSED: five revoked records and five policy_revoked refusal probes; evidence", out)
	return nil
}

func rehearse() error {
	source := filepath.Join(transfer, "standing-activation-review-v2/a3-revocation-rehearsal/policy.json")
	b, err := pinnedRead(source, "08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674", true)
	if err != nil {
		return err
	}
	var policy struct {
		ID string `json:"id"`
	}
	if json.Unmarshal(b, &policy) != nil || policy.ID != "issue-717-a3-rehearsal-20260920" {
		return errors.New("A-3 fixture identity mismatch")
	}
	out, err := os.MkdirTemp(packet, "act9-a3-rehearsal-")
	if err != nil {
		return err
	}
	root := filepath.Join(out, "runtime")
	if err := os.Mkdir(root, 0700); err != nil {
		return err
	}
	fixture := filepath.Join(out, "policy.json")
	if err := os.WriteFile(fixture, b, 0600); err != nil {
		return err
	}
	result := command("delivery", "policy", "install", "--runtime-root", root, "--file", fixture)
	if err := writeJSON(filepath.Join(out, "install.json"), result); err != nil {
		return err
	}
	if result.Exit != 0 {
		return errors.New("scratch policy install refused; inspect retained evidence")
	}
	if err := revokeAndRead(root, policy.ID, out); err != nil {
		return err
	}
	// The predicate accepts additive metadata but rejects a different ID/state.
	for _, tc := range []struct {
		raw  string
		want bool
	}{
		{`{"id":"fixture","state":"REVOKED","extra":"retained"}`, true},
		{`{"id":"other","state":"REVOKED"}`, false},
		{`{"id":"fixture","state":"ACTIVE"}`, false},
		{`{"id":"fixture"}`, false},
	} {
		if revokedSubset([]byte(tc.raw), "fixture") != tc.want {
			return errors.New("subset rehearsal failed")
		}
	}
	if err := writeJSON(filepath.Join(out, "result.json"), map[string]any{"state": "PASSED", "fixture_sha256": "08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674", "binary_sha256": binarySHA, "live_root_touched": false, "subset_negative_fixtures": 3}); err != nil {
		return err
	}
	fmt.Println("A-3 GO REHEARSAL PASSED; live authority untouched. Evidence", out)
	return nil
}

func checkPolicy(r row) error {
	b, err := pinnedRead(filepath.Join(r.Root, "delivery-authority/policies", r.ID+".json"), r.SHA, true)
	if err != nil {
		return err
	}
	var p struct {
		ID string `json:"id"`
	}
	if json.Unmarshal(b, &p) != nil || p.ID != r.ID {
		return errors.New("policy identity mismatch")
	}
	_, err = os.Lstat(filepath.Join(r.Root, "delivery-authority/revocations", r.ID+".json"))
	if !errors.Is(err, os.ErrNotExist) {
		return errors.New("revocation exists or cannot be independently excluded")
	}
	return nil
}

func revokeAndRead(root, id, out string) error {
	if root != liveRoot && !strings.HasPrefix(root, packet+"/act9-a3-rehearsal-") {
		return errors.New("unreviewed root")
	}
	result := command("delivery", "policy", "revoke", "--runtime-root", root, "--id", id)
	if err := writeJSON(filepath.Join(out, id+"-revoke.json"), result); err != nil {
		return err
	}
	if result.Exit != 0 {
		return errors.New("revocation result unresolved; do not replay")
	}
	b, err := safeRead(filepath.Join(root, "delivery-authority/revocations", id+".json"), true)
	if err != nil {
		return err
	}
	if !revokedSubset(b, id) {
		return errors.New("revoked subset readback failed")
	}
	if err := os.WriteFile(filepath.Join(out, id+"-readback.json"), b, 0600); err != nil {
		return err
	}
	probe := command("delivery", "policy", "probe", "--runtime-root", root, "--id", id)
	if err := writeJSON(filepath.Join(out, id+"-probe.json"), probe); err != nil {
		return err
	}
	if probe.Exit != 1 || strings.TrimSpace(probe.Stderr) != "zeo: delivery.policy_revoked" || strings.TrimSpace(probe.Stdout) != "" {
		return errors.New("revoked policy probe did not refuse exactly before credentials")
	}
	return nil
}

func revokedSubset(b []byte, id string) bool {
	var v map[string]any
	return json.Unmarshal(b, &v) == nil && v["id"] == id && v["state"] == "REVOKED"
}
func safeID(id string) bool {
	return id != "" && id != "." && id != ".." && !strings.ContainsAny(id, "/\\\r\n\x00")
}
func safeRead(path string, private bool) ([]byte, error) {
	info, err := os.Lstat(path)
	if err != nil {
		return nil, err
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok || int(stat.Uid) != os.Getuid() || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || (private && info.Mode().Perm()&0077 != 0) {
		return nil, errors.New("unsafe file identity or mode")
	}
	f, err := os.OpenFile(path, os.O_RDONLY|syscall.O_NOFOLLOW, 0)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	opened, err := f.Stat()
	if err != nil || !os.SameFile(info, opened) {
		return nil, errors.New("file identity changed")
	}
	if info.Size() > 128<<20 {
		return nil, errors.New("file too large")
	}
	b, err := io.ReadAll(io.LimitReader(f, 128<<20+1))
	if err != nil || len(b) > 128<<20 {
		return nil, errors.New("file read failed or exceeded bound")
	}
	after, err := os.Lstat(path)
	if err != nil || !os.SameFile(info, after) || info.Size() != after.Size() || !info.ModTime().Equal(after.ModTime()) {
		return nil, errors.New("file changed")
	}
	return b, nil
}
func pinnedRead(path, want string, private bool) ([]byte, error) {
	b, err := safeRead(path, private)
	if err != nil {
		return nil, err
	}
	sum := sha256.Sum256(b)
	if hex.EncodeToString(sum[:]) != want {
		return nil, errors.New("file hash mismatch: " + path)
	}
	return b, nil
}
func command(args ...string) commandResult {
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, binary, args...)
	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
	var out, stderr bytes.Buffer
	cmd.Stdout = &out
	cmd.Stderr = &stderr
	err := cmd.Run()
	code := 0
	if err != nil {
		code = -1
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			code = exit.ExitCode()
		}
	}
	return commandResult{code, out.String(), stderr.String()}
}
func writeJSON(path string, v any) error {
	b, err := json.MarshalIndent(v, "", "  ")
	if err != nil {
		return err
	}
	f, err := os.OpenFile(path, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
	if err != nil {
		return err
	}
	defer f.Close()
	if _, err = f.Write(append(b, '\n')); err != nil {
		return err
	}
	if err = f.Sync(); err != nil {
		return err
	}
	d, err := os.Open(filepath.Dir(path))
	if err != nil {
		return err
	}
	defer d.Close()
	return d.Sync()
}
