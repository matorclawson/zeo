package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
)

const p = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3"
const prev = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2"
const root = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
const binary = "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"

func ck(e error) {
	if e != nil {
		panic(e)
	}
}
func req(b bool, s string) {
	if !b {
		panic(s)
	}
}
func read(s string) []byte    { b, e := os.ReadFile(s); ck(e); return b }
func sha(b []byte) string     { return fmt.Sprintf("%x", sha256.Sum256(b)) }
func save(n string, b []byte) { ck(os.WriteFile(filepath.Join(p, n), b, 0600)) }
func js(n string, v any)      { b, e := json.MarshalIndent(v, "", "  "); ck(e); save(n, append(b, '\n')) }
func main() {
	syscall.Umask(0077)
	ck(os.Mkdir(p+"/preparation-dispatched", 0700))
	_, e := os.Lstat("/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json")
	req(os.IsNotExist(e), "owner must be absent")
	_, e = os.Stat("/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-ci-capacity.lock")
	ck(e)
	js("act3-independent-readback.json", map[string]any{"owner_absent": true, "capacity_lock_present": true, "observed_at": time.Now().UTC(), "operator_evidence": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751865321", "raw_owner_sha_before": "5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6", "policy_digest": "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7", "removed_by": "operator, per posted shell transcript", "operator_removal_timestamp": "UNKNOWN; comment timestamp is publication time"})
	old := read(root + "/local-ci/workers/org-runtime-worker-20260920-v2/policy.json")
	req(sha(old) == "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7", "v2 changed")
	save("worker-policy-v2.json", old)
	var policy map[string]json.RawMessage
	ck(json.Unmarshal(old, &policy))
	var known struct {
		Path string `json:"path"`
		SHA  string `json:"sha256"`
	}
	ck(json.Unmarshal(policy["known_hosts"], &known))
	kh := read(known.Path)
	req(sha(kh) == known.SHA, "old knownhosts changed")
	save("known_hosts-v2", kh)
	colima := "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"
	req(sha(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "colima changed")
	cmd := exec.Command(colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", "set -eu; sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub; sudo cat /etc/ssh/ssh_host_ed25519_key.pub")
	cmd.Env = append(os.Environ(), "COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima")
	pub, e := cmd.Output()
	ck(e)
	save("guest-public-key-readback.txt", pub)
	lines := strings.Split(strings.TrimSpace(string(pub)), "\n")
	req(len(lines) == 2, "unexpected key output")
	proved := strings.TrimSpace(string(read(prev + "/r19-runbook-recovery-v1/act1-dispatched/hostkey-after.txt")))
	req(lines[0] == proved, "key changed since restart proof")
	fields := strings.Fields(lines[1])
	req(len(fields) >= 2 && fields[0] == "ssh-ed25519", "unexpected public key")
	var newKH bytes.Buffer
	org := 0
	control := 0
	for _, line := range bytes.SplitAfter(kh, []byte("\n")) {
		if len(line) == 0 {
			continue
		}
		if bytes.HasPrefix(line, []byte("lima-colima-wp-linux-org ")) {
			fmt.Fprintf(&newKH, "lima-colima-wp-linux-org %s %s\n", fields[0], fields[1])
			org++
		} else {
			newKH.Write(line)
			if bytes.HasPrefix(line, []byte("lima-colima-wp-control ")) {
				control++
			}
		}
	}
	req(org == 1 && control == 1, "knownhosts aliases unexpected")
	save("known_hosts", newKH.Bytes())
	policy["id"], _ = json.Marshal("org-runtime-worker-20260920-v3")
	policy["known_hosts"], _ = json.Marshal(map[string]string{"path": p + "/known_hosts", "sha256": sha(newKH.Bytes())})
	js("worker-policy.json", policy)
	// Compare semantic delta; retain unified diffs separately for readers.
	var newDoc, oldDoc map[string]json.RawMessage
	ck(json.Unmarshal(read(p+"/worker-policy.json"), &newDoc))
	ck(json.Unmarshal(old, &oldDoc))
	for k, v := range oldDoc {
		if k != "id" && k != "known_hosts" {
			var a, b any
			ck(json.Unmarshal(v, &a))
			ck(json.Unmarshal(newDoc[k], &b))
			aa, _ := json.Marshal(a)
			bb, _ := json.Marshal(b)
			req(bytes.Equal(aa, bb), "unexpected policy delta: "+k)
		}
	}
	js("worker-policy-v2-pretty.json", oldDoc)
	for _, pair := range [][3]string{{"policy.diff", "worker-policy-v2-pretty.json", "worker-policy.json"}, {"known-hosts.diff", "known_hosts-v2", "known_hosts"}} {
		c := exec.Command("/usr/bin/diff", "-u", p+"/"+pair[1], p+"/"+pair[2])
		b, err := c.CombinedOutput()
		if err != nil {
			ex, ok := err.(*exec.ExitError)
			req(ok && ex.ExitCode() == 1, "diff failed")
		}
		save(pair[0], b)
	}
	plist := read(prev + "/worker-port-correction-v1/immutable-policy-reconciliation/worker-v2.plist")
	plist = bytes.ReplaceAll(plist, []byte("org.zeroemployee.zeo.ci.worker.org.20260920.v2"), []byte("org.zeroemployee.zeo.ci.worker.org.20260920.v3"))
	plist = bytes.ReplaceAll(plist, []byte("org-runtime-worker-20260920-v2"), []byte("org-runtime-worker-20260920-v3"))
	save("worker.plist", plist)
	req(sha(read(binary)) == "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1", "binary changed")
	ck(os.Mkdir(p+"/offline-runtime", 0700))
	for _, target := range []struct{ root, name string }{{p + "/offline-runtime", "offline-install.json"}, {root, "live-install.json"}} {
		r := exec.Command(binary, "ci", "worker", "install", "--runtime-root", target.root, "--file", p+"/worker-policy.json")
		b, err := r.CombinedOutput()
		save(target.name, b)
		ck(err)
	}
	actual := read(root + "/local-ci/workers/org-runtime-worker-20260920-v3/policy.json")
	save("installed-policy.json", actual)
	var live any
	ck(json.Unmarshal(actual, &live))
	var input any
	ck(json.Unmarshal(read(p+"/worker-policy.json"), &input))
	a, _ := json.Marshal(live)
	b, _ := json.Marshal(input)
	req(bytes.Equal(a, b), "installed policy mismatch")
	js("install-readback.json", map[string]any{"policy_digest": sha(actual), "known_hosts_sha256": sha(newKH.Bytes()), "v2_preserved": sha(read(root+"/local-ci/workers/org-runtime-worker-20260920-v2/policy.json")) == sha(old), "activation_performed": false})
	fmt.Println("V3 installed and read back; no activation. Digest", sha(actual))
}
