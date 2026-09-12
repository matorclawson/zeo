//go:build darwin

package launchd_test

import (
	"context"
	"crypto/sha256"
	"debug/buildinfo"
	"fmt"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func TestRealLaunchdSmoke(t *testing.T) {
	if os.Getenv("ZEO_RUN_LAUNCHD_TEST") != "1" {
		t.Skip("set ZEO_RUN_LAUNCHD_TEST=1 to exercise real launchd")
	}
	binary := os.Getenv("ZEO_TEST_BINARY")
	if binary == "" {
		t.Fatal("ZEO_TEST_BINARY is required")
	}
	expectedSHA := os.Getenv("ZEO_TEST_EXPECTED_SHA")
	infoBuild, err := buildinfo.ReadFile(binary)
	if err != nil || len(expectedSHA) != 40 {
		t.Fatal("clean source attribution required", err)
	}
	revision, modified := "", ""
	for _, setting := range infoBuild.Settings {
		if setting.Key == "vcs.revision" {
			revision = setting.Value
		}
		if setting.Key == "vcs.modified" {
			modified = setting.Value
		}
	}
	if revision != expectedSHA || modified != "false" {
		t.Fatal("binary source attribution mismatch")
	}
	binaryBytes, err := os.ReadFile(binary)
	if err != nil {
		t.Fatal(err)
	}
	t.Logf("LAUNCHD_BINARY source=%s sha256=%x", revision, sha256.Sum256(binaryBytes))
	root, err := os.MkdirTemp("/tmp", "zeo-launchd-*")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	label := fmt.Sprintf("org.zeroemployee.unit1.%d", os.Getpid())
	plist := filepath.Join(t.TempDir(), label+".plist")
	manager := launchd.New(launchd.Config{
		Label:       label,
		Executable:  binary,
		RuntimeRoot: root,
		PlistPath:   plist,
		Debug:       true,
	})
	t.Cleanup(func() {
		_ = manager.Stop(context.Background())
		_ = os.Remove(plist)
	})

	if err := manager.Install(); err != nil {
		t.Fatal(err)
	}
	if err := manager.Install(); err != nil {
		t.Fatalf("idempotent install: %v", err)
	}
	status, err := manager.Status(context.Background())
	if err != nil || !status.Installed || status.Loaded || status.Running {
		t.Fatalf("installed status=%+v err=%v", status, err)
	}
	if err := manager.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	waitForAPI(t, root)
	waitForStatus(t, manager, true, true)

	info, err := os.Stat(root)
	if err != nil {
		t.Fatal(err)
	}
	if info.Mode().Perm() != 0o700 {
		t.Fatalf("runtime root mode=%o, want 700", info.Mode().Perm())
	}
	socketInfo, err := os.Stat(filepath.Join(root, "service", "zeo.sock"))
	if err != nil {
		t.Fatal(err)
	}
	if socketInfo.Mode().Perm() != 0o600 {
		t.Fatalf("socket mode=%o, want 600", socketInfo.Mode().Perm())
	}

	ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
	defer cancel()
	output, err := exec.CommandContext(ctx, binary, "daemon", "run", "--runtime-root", root).CombinedOutput()
	if err == nil || !strings.Contains(string(output), "already has a coordinator owner") {
		t.Fatalf("second coordinator was not fenced: err=%v output=%s", err, output)
	}

	observeDaemon := func() processidentity.Identity {
		t.Helper()
		output, err := exec.Command("launchctl", "print", fmt.Sprintf("gui/%d/%s", os.Getuid(), label)).Output()
		if err != nil {
			t.Fatal(err)
		}
		for _, line := range strings.Split(string(output), "\n") {
			fields := strings.Fields(line)
			if len(fields) == 3 && fields[0] == "pid" && fields[1] == "=" {
				pid, err := strconv.Atoi(fields[2])
				if err != nil {
					t.Fatal(err)
				}
				identity, err := processidentity.Observe(pid)
				if err != nil {
					t.Fatal(err)
				}
				resolved, err := filepath.EvalSymlinks(binary)
				if err != nil || identity.Executable != resolved {
					t.Fatal("unexpected daemon executable")
				}
				return identity
			}
		}
		t.Fatal("daemon PID absent")
		return processidentity.Identity{}
	}
	beforeRestart := observeDaemon()
	// Loaded start uses kickstart -k and therefore restarts the daemon.
	if err := manager.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	waitForAPI(t, root)
	afterRestart := observeDaemon()
	if beforeRestart.PID == afterRestart.PID && beforeRestart.Birth == afterRestart.Birth {
		t.Fatal("daemon incarnation did not change")
	}
	t.Logf("LAUNCHD_RESTART before_pid=%d before_birth=%s after_pid=%d after_birth=%s", beforeRestart.PID, beforeRestart.Birth, afterRestart.PID, afterRestart.Birth)

	if err := manager.Stop(context.Background()); err != nil {
		t.Fatal(err)
	}
	if err := manager.Stop(context.Background()); err != nil {
		t.Fatalf("idempotent stop: %v", err)
	}
	waitForStatus(t, manager, false, false)
}

func waitForAPI(t *testing.T, root string) {
	t.Helper()
	socket := filepath.Join(root, "service", "zeo.sock")
	deadline := time.Now().Add(10 * time.Second)
	for time.Now().Before(deadline) {
		response, err := service.Call(context.Background(), socket, service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  "macos_smoke",
			Method:     "status",
		})
		if err == nil && response.Error == nil {
			return
		}
		time.Sleep(50 * time.Millisecond)
	}
	t.Fatalf("launchd daemon API did not become ready at %s", socket)
}

func waitForStatus(t *testing.T, manager *launchd.Manager, loaded, running bool) {
	t.Helper()
	deadline := time.Now().Add(10 * time.Second)
	for time.Now().Before(deadline) {
		status, err := manager.Status(context.Background())
		if err == nil && status.Loaded == loaded && status.Running == running {
			return
		}
		time.Sleep(50 * time.Millisecond)
	}
	status, err := manager.Status(context.Background())
	t.Fatalf("launchd status did not converge: status=%+v err=%v", status, err)
}
