// PROVES: real after-fence process death followed by the standalone recovery entry point.
// PAID-FAILURE: elders require recovery with both relays unavailable; simulated runners do not prove it.
// proven-at: UNPROVEN; compile and pure tests are not actual native qualification.
package main

import (
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strings"

	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
)

const contractPath = "/private/etc/zeo-native/cutover-qualification-v1.json"
const fixtureParent = "/private/var/zeo-native-cutover-qualification"

type contract struct {
	Schema     string                    `json:"schema"`
	VMName     string                    `json:"vm_name"`
	BuildUID   int                       `json:"build_uid"`
	BuildGID   int                       `json:"build_gid"`
	Root       string                    `json:"runtime_root"`
	Directory  string                    `json:"cutover_directory"`
	Evidence   string                    `json:"new_evidence_directory"`
	Authority  string                    `json:"operator_authority"`
	PlanSHA256 string                    `json:"prepared_plan_sha256"`
	Approval   runtimecutover.PinnedFile `json:"operator_approval"`
	Harness    runtimecutover.PinnedFile `json:"protected_harness"`
	CLI        runtimecutover.PinnedFile `json:"protected_cutover_cli"`
}

type checkpoint struct {
	Schema      string               `json:"schema"`
	VMName      string               `json:"vm_name"`
	LocalCID    uint32               `json:"actual_local_vsock_cid"`
	PID         int                  `json:"actual_child_pid"`
	Birth       string               `json:"actual_child_ps_lstart"`
	Event       runtimecutover.Event `json:"event"`
	EventSHA256 string               `json:"event_sha256"`
}

func validateContract(c contract) error {
	hex := regexp.MustCompile(`^[0-9a-f]{64}$`)
	if c.Schema != "zeo.native-cutover-qualification/v1" || !regexp.MustCompile(`^zeo-native-qualification-[a-z0-9-]+$`).MatchString(c.VMName) || c.BuildUID <= 501 || c.BuildGID <= 0 || c.Authority == "" || !hex.MatchString(c.PlanSHA256) {
		return errors.New("invalid fixed qualification contract")
	}
	if filepath.Dir(c.Root) != fixtureParent || filepath.Clean(c.Root) != c.Root || c.Root == fixtureParent {
		return errors.New("runtime must be a direct child of the dedicated fixture parent")
	}
	for _, path := range []string{c.Directory, c.Evidence} {
		if filepath.Dir(path) != c.Root || filepath.Clean(path) != path || path == c.Root {
			return errors.New("cutover and evidence must be direct private fixture children")
		}
	}
	if c.Directory == c.Evidence {
		return errors.New("evidence and cutover directories must differ")
	}
	for _, pin := range []runtimecutover.PinnedFile{c.Approval, c.Harness, c.CLI} {
		if !filepath.IsAbs(pin.Path) || filepath.Clean(pin.Path) != pin.Path || !hex.MatchString(pin.SHA256) {
			return errors.New("absolute pinned artifacts required")
		}
	}
	if c.Harness.Path == c.CLI.Path {
		return errors.New("standalone recovery CLI must differ from harness")
	}
	return nil
}

func fenceCheckpoint(c contract, e runtimecutover.Event, digest string) error {
	if e.Phase != "accepted-work-preserved" || e.CurrentWriter != "none" || e.PlanDigest != c.PlanSHA256 || e.Authority != c.Authority || e.OperatorApproval != c.Approval || !slices.Contains(e.Recovery, "resume-candidate") || !slices.Contains(e.Recovery, "restore-old") || !regexp.MustCompile(`^[0-9a-f]{64}$`).MatchString(digest) {
		return errors.New("exact durable after-fence custody boundary not established")
	}
	return nil
}

func recoveryArgs(c contract, event string) []string {
	return []string{"daemon", "recover", "--directory", c.Directory, "--operator-authority", c.Authority, "--operator-approval", c.Approval.Path, "--operator-approval-sha256", c.Approval.SHA256, "--event", event, "--action", "resume-candidate"}
}

func soleCandidate(raw runtimecutover.Result, oldPath, candidatePath string) (int, error) {
	old, _ := runtimecutover.Census(raw, oldPath)
	candidate, pid := runtimecutover.Census(raw, candidatePath)
	if old != runtimecutover.No || candidate != runtimecutover.Yes || pid <= 0 {
		return 0, errors.New("sole candidate process not established")
	}
	count := 0
	for _, line := range strings.Split(raw.Stdout, "\n") {
		line = strings.TrimSpace(line)
		fields := strings.Fields(line)
		if len(fields) >= 2 && strings.TrimSpace(strings.TrimPrefix(line, fields[0])) == candidatePath {
			count++
		}
	}
	if count != 1 {
		return 0, errors.New("multiple candidate processes observed")
	}
	return pid, nil
}

func main() {
	if err := execute(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "REFUSED:", err)
		os.Exit(1)
	}
}

func postStaleService(registration runtimecutover.Result, expectedIdentity string, response service.ResponseEnvelope, requestID, head string) error {
	parts := strings.SplitN(expectedIdentity, "/", 2)
	matches := regexp.MustCompile(`(?m)^\s*pid = ([0-9]+)\s*$`).FindAllStringSubmatch(registration.Stdout, -1)
	if !registration.OK() || len(parts) != 2 || parts[0] == "" || len(matches) != 1 || matches[0][1] != parts[0] {
		return errors.New("post-stale launchd registration PID mismatch")
	}
	result, ok := response.Result.(map[string]any)
	if !ok || response.APIVersion != service.APIVersion || response.RequestID != requestID || response.Error != nil || result["ready"] != true || result["runtime_release_sha"] != head || result["build_identity_available"] != true || result["build_identity_modified"] != false {
		return errors.New("post-stale socket readiness or source mismatch")
	}
	return nil
}
