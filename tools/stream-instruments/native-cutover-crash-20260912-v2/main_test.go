// PROVES: inert contract and exact recovery argument admission fail closed.
// PAID-FAILURE: fixture configuration cannot create authority or silently select a host runtime.
// proven-at: UNPROVEN; these tests never invoke execute, Engine, a subprocess or a syscall probe.
package main

import (
	"reflect"
	"strings"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
)

func validContract() contract {
	return contract{Schema: "zeo.native-cutover-qualification/v1", VMName: "zeo-native-qualification-case1", BuildUID: 502, BuildGID: 503, Root: fixtureParent + "/case1", Directory: fixtureParent + "/case1/cutover", Evidence: fixtureParent + "/case1/evidence", Authority: "signed-case1", PlanSHA256: strings.Repeat("a", 64), Approval: runtimecutover.PinnedFile{Path: "/private/etc/zeo-native/case1-approval.json", SHA256: strings.Repeat("b", 64)}, Harness: runtimecutover.PinnedFile{Path: "/opt/zeo-native/bin/native-cutover-crash-v1", SHA256: strings.Repeat("c", 64)}, CLI: runtimecutover.PinnedFile{Path: "/opt/zeo-native/bin/zeo-cutover", SHA256: strings.Repeat("d", 64)}}
}

func TestContractRefusesHostAndUnboundPaths(t *testing.T) {
	if err := validateContract(validContract()); err != nil {
		t.Fatal(err)
	}
	for name, mutate := range map[string]func(*contract){
		"host uid":           func(c *contract) { c.BuildUID = 501 },
		"missing gid":        func(c *contract) { c.BuildGID = 0 },
		"host root":          func(c *contract) { c.Root = "/Users/operator/.zeo" },
		"nested root":        func(c *contract) { c.Root += "/nested" },
		"traversal":          func(c *contract) { c.Directory = c.Root + "/../outside" },
		"evidence collision": func(c *contract) { c.Evidence = c.Directory },
		"unbound plan":       func(c *contract) { c.PlanSHA256 = "" },
		"unbound approval":   func(c *contract) { c.Approval.SHA256 = "" },
		"relative CLI":       func(c *contract) { c.CLI.Path = "zeo-cutover" },
		"same harness CLI":   func(c *contract) { c.CLI = c.Harness },
		"wrong vm":           func(c *contract) { c.VMName = "production" },
	} {
		t.Run(name, func(t *testing.T) {
			c := validContract()
			mutate(&c)
			if validateContract(c) == nil {
				t.Fatal("unsafe contract accepted")
			}
		})
	}
}

func TestFenceRequiresNoneWriterExactPlanAndRealApprovalBinding(t *testing.T) {
	c := validContract()
	good := runtimecutover.Event{Phase: "accepted-work-preserved", CurrentWriter: "none", Authority: c.Authority, OperatorApproval: c.Approval, PlanDigest: c.PlanSHA256, Recovery: []string{"inspect", "resume-candidate", "restore-old"}}
	if err := fenceCheckpoint(c, good, strings.Repeat("e", 64)); err != nil {
		t.Fatal(err)
	}
	for name, mutate := range map[string]func(*runtimecutover.Event){
		"old alive":              func(e *runtimecutover.Event) { e.CurrentWriter = "old" },
		"candidate ambiguous":    func(e *runtimecutover.Event) { e.CurrentWriter = "candidate-may-have-started" },
		"fence without snapshot": func(e *runtimecutover.Event) { e.Phase = "old-writer-fenced" },
		"different authority":    func(e *runtimecutover.Event) { e.Authority = "forged" },
		"different approval":     func(e *runtimecutover.Event) { e.OperatorApproval.SHA256 = strings.Repeat("0", 64) },
		"different plan":         func(e *runtimecutover.Event) { e.PlanDigest = strings.Repeat("0", 64) },
		"no restore choice":      func(e *runtimecutover.Event) { e.Recovery = []string{"resume-candidate"} },
	} {
		t.Run(name, func(t *testing.T) {
			e := good
			mutate(&e)
			if fenceCheckpoint(c, e, strings.Repeat("e", 64)) == nil {
				t.Fatal("wrong boundary accepted")
			}
		})
	}
}

func TestStandaloneRecoveryCarriesSignedAuthorityAndObservedEvent(t *testing.T) {
	c := validContract()
	want := []string{"daemon", "recover", "--directory", fixtureParent + "/case1/cutover", "--operator-authority", "signed-case1", "--operator-approval", "/private/etc/zeo-native/case1-approval.json", "--operator-approval-sha256", strings.Repeat("b", 64), "--event", strings.Repeat("e", 64), "--action", "resume-candidate"}
	if got := recoveryArgs(c, strings.Repeat("e", 64)); !reflect.DeepEqual(got, want) {
		t.Fatalf("%q", got)
	}
}

func TestSoleWriterRequiresCompleteCensusAndExactlyOneCandidate(t *testing.T) {
	for _, tc := range []struct {
		name, output string
		exit         int
		wantPID      int
	}{
		{"one candidate", "1 /sbin/launchd\n77 /fixture/new\n", 0, 77},
		{"duplicate candidate", "1 /sbin/launchd\n77 /fixture/new\n78 /fixture/new\n", 0, 0},
		{"old and candidate", "76 /fixture/old\n77 /fixture/new\n", 0, 0},
		{"empty", "", 0, 0},
		{"no candidate", "1 /sbin/launchd\n", 0, 0},
		{"malformed", "bad\n77 /fixture/new\n", 0, 0},
		{"failed command", "77 /fixture/new\n", 2, 0},
	} {
		t.Run(tc.name, func(t *testing.T) {
			pid, err := soleCandidate(runtimecutover.Result{Exit: tc.exit, Stdout: tc.output}, "/fixture/old", "/fixture/new")
			if tc.wantPID == 0 {
				if err == nil {
					t.Fatal("unsafe census accepted")
				}
			} else if err != nil || pid != tc.wantPID {
				t.Fatalf("pid=%d err=%v", pid, err)
			}
		})
	}
}

func TestPostStaleRequiresSameRegisteredPIDAndFreshCleanSocketStatus(t *testing.T) {
	for _, name := range []string{"valid", "wrong pid", "no registration", "duplicate pid", "wrong request", "wrong API", "socket error", "not ready", "dirty source", "wrong source", "unknown build"} {
		t.Run(name, func(t *testing.T) {
			reg := runtimecutover.Result{Stdout: "gui/502/fixture = {\n pid = 77\n}\n"}
			result := map[string]any{"ready": true, "runtime_release_sha": "exact-source", "build_identity_available": true, "build_identity_modified": false}
			r := service.ResponseEnvelope{APIVersion: service.APIVersion, RequestID: "actual-request", Result: result}
			switch name {
			case "wrong pid":
				reg.Stdout = "pid = 78\n"
			case "no registration":
				reg.Exit = 113
			case "duplicate pid":
				reg.Stdout = "pid = 77\npid = 77\n"
			case "wrong request":
				r.RequestID = "old-request"
			case "wrong API":
				r.APIVersion = 99
			case "socket error":
				r.Error = &service.ErrorEnvelope{Code: "unavailable"}
			case "not ready":
				result["ready"] = false
			case "dirty source":
				result["build_identity_modified"] = true
			case "wrong source":
				result["runtime_release_sha"] = "other"
			case "unknown build":
				delete(result, "build_identity_available")
			}
			err := postStaleService(reg, "77/exact birth", r, "actual-request", "exact-source")
			if name == "valid" {
				if err != nil {
					t.Fatal(err)
				}
			} else if err == nil {
				t.Fatal("unsafe post-refusal state accepted")
			}
		})
	}
}
