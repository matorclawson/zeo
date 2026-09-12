//go:build darwin

// PROVES: real service fencing, own-child SIGKILL, then real CLI recovery in one bounded guest job.
// PAID-FAILURE: v1 checked only journal after stale refusal; v2 reobserves actual process, service and socket.
// proven-at: UNPROVEN; no host execution. Same-UID hostile mutation is outside this fixture's trust boundary.
package main

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"syscall"
	"time"
	"unsafe"

	"github.com/zeroemployeeorg/zero-employee/internal/nativecontroller"
	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
)

var fixedEnv = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LANG=C", "LC_ALL=C"}

// Copied from native-custody-20260911-v1/guest-probe/probe_darwin.go.
// Apple AF_VSOCK=40 and _IOR('s',209,uint32_t)=0x400473d1.
func localCID() (uint32, error) {
	fd, err := syscall.Socket(40, syscall.SOCK_STREAM, 0)
	if err != nil {
		return 0, err
	}
	defer syscall.Close(fd)
	var cid uint32
	_, _, e := syscall.Syscall(syscall.SYS_IOCTL, uintptr(fd), 0x400473d1, uintptr(unsafe.Pointer(&cid)))
	runtime.KeepAlive(&cid)
	if e != 0 {
		return 0, e
	}
	if cid <= 2 || cid == ^uint32(0) {
		return 0, errors.New("guest local CID required")
	}
	return cid, nil
}

func privateDirectory(path string, uid int) error {
	i, err := os.Lstat(path)
	if err != nil {
		return err
	}
	s, ok := i.Sys().(*syscall.Stat_t)
	if !ok || int(s.Uid) != uid || !i.IsDir() || i.Mode().Perm() != 0700 {
		return errors.New("private owned directory required")
	}
	return nil
}

func rootPin(pin runtimecutover.PinnedFile) error {
	b, err := nativecontroller.ReadRootArtifact(pin.Path, 64<<20)
	if err != nil {
		return err
	}
	if runtimecutover.Digest(b) != pin.SHA256 {
		return errors.New("protected artifact digest mismatch")
	}
	return nil
}

func admitted() (contract, runtimecutover.Plan, uint32, error) {
	var c contract
	var p runtimecutover.Plan
	b, err := nativecontroller.ReadRootArtifact(contractPath, 32768)
	if err != nil {
		return c, p, 0, err
	}
	if err = operator.Decode(b, &c); err != nil {
		return c, p, 0, err
	}
	if err = validateContract(c); err != nil {
		return c, p, 0, err
	}
	for path := fixtureParent; ; path = filepath.Dir(path) {
		i, e := os.Lstat(path)
		if e != nil {
			return c, p, 0, e
		}
		s, ok := i.Sys().(*syscall.Stat_t)
		if !ok || s.Uid != 0 || !i.IsDir() || i.Mode().Perm()&0022 != 0 {
			return c, p, 0, errors.New("fixture parent and ancestors must be protected root directories")
		}
		if path == "/" {
			break
		}
	}
	i, err := os.Lstat(contractPath)
	if err != nil || i.Mode().Perm() != 0644 {
		return c, p, 0, errors.New("root contract must be public 0644")
	}
	groups, err := syscall.Getgroups()
	if err != nil || len(groups) != 0 || syscall.Getuid() != c.BuildUID || syscall.Geteuid() != c.BuildUID || syscall.Getgid() != c.BuildGID || syscall.Getegid() != c.BuildGID {
		return c, p, 0, errors.New("actual dedicated dropped credentials required")
	}
	cid, err := localCID()
	if err != nil {
		return c, p, 0, err
	}
	// The root-protected instrument/CLI and contract are never candidate-writable.
	for _, pin := range []runtimecutover.PinnedFile{c.Harness, c.CLI} {
		if err = rootPin(pin); err != nil {
			return c, p, 0, err
		}
	}
	self, err := os.Executable()
	if err != nil || self != c.Harness.Path {
		return c, p, 0, errors.New("execute only the protected pinned harness path")
	}
	for _, dir := range []string{c.Root, c.Directory} {
		if err = privateDirectory(dir, c.BuildUID); err != nil {
			return c, p, 0, err
		}
	}
	b, err = runtimecutover.ReadRegular(filepath.Join(c.Directory, "plan.json"))
	if err != nil {
		return c, p, 0, err
	}
	if runtimecutover.Digest(b) != c.PlanSHA256 {
		return c, p, 0, errors.New("prepared plan digest mismatch")
	}
	if err = operator.Decode(b, &p); err != nil {
		return c, p, 0, err
	}
	if p.Root != c.Root || p.Directory != c.Directory || p.Authority != c.Authority || p.UID != c.BuildUID {
		return c, p, 0, errors.New("prepared plan contract mismatch")
	}
	if err = p.Validate(); err != nil {
		return c, p, 0, err
	}
	// Engine and CLI independently verify the actual approval and system public key.
	return c, p, cid, nil
}

func writeEvidence(c contract, name string, value any) error {
	if err := privateDirectory(c.Evidence, c.BuildUID); err != nil {
		return err
	}
	b, err := json.MarshalIndent(value, "", "  ")
	if err != nil {
		return err
	}
	f, err := os.OpenFile(filepath.Join(c.Evidence, name), os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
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
	if err = f.Close(); err != nil {
		return err
	}
	d, err := os.Open(c.Evidence)
	if err != nil {
		return err
	}
	defer d.Close()
	return d.Sync()
}

func child(c contract, cid uint32) error {
	if err := privateDirectory(c.Evidence, c.BuildUID); err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 90*time.Second)
	defer cancel()
	e := runtimecutover.Engine{Runner: runtimecutover.ExecRunner{}, OperatorApproval: c.Approval}
	e.AfterFence = func() error {
		event, digest, err := runtimecutover.Status(c.Directory)
		if err != nil {
			return err
		}
		if err = fenceCheckpoint(c, event, digest); err != nil {
			return err
		}
		birth := runtimecutover.ExecRunner{}.Run(ctx, []string{"/bin/ps", "-p", fmt.Sprint(os.Getpid()), "-o", "lstart="}, nil)
		if !birth.OK() || strings.TrimSpace(birth.Stdout) == "" {
			return errors.New("own process birth unavailable")
		}
		if err = writeEvidence(c, "after-fence.json", checkpoint{Schema: "zeo.native-cutover-crash/v1", VMName: c.VMName, LocalCID: cid, PID: os.Getpid(), Birth: strings.TrimSpace(birth.Stdout), Event: event, EventSHA256: digest}); err != nil {
			return err
		}
		// Only this process is signalled. No broad UID/process-name kill is used.
		if err = syscall.Kill(os.Getpid(), syscall.SIGKILL); err != nil {
			return err
		}
		return errors.New("SIGKILL unexpectedly returned; candidate start refused")
	}
	if err := e.Apply(ctx, c.Directory, c.Authority); err != nil {
		return err
	}
	return errors.New("apply returned without the required fatal boundary")
}

func unavailable(c contract, p runtimecutover.Plan) error {
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	r := runtimecutover.ExecRunner{}
	registration := r.Run(ctx, []string{"/bin/launchctl", "print", fmt.Sprintf("gui/%d/%s", p.UID, p.Label)}, nil)
	census := r.Run(ctx, []string{"/bin/ps", "-axo", "pid=,comm="}, nil)
	old, _ := runtimecutover.Census(census, p.OriginalBinary.Path)
	candidate, _ := runtimecutover.Census(census, p.CandidateBinary)
	conn, socketErr := net.DialTimeout("unix", filepath.Join(c.Root, "service", "zeo.sock"), time.Second)
	if conn != nil {
		conn.Close()
	}
	err := writeEvidence(c, "both-relays-unavailable.json", map[string]any{"registration": registration, "full_process_census": census, "old_process": old, "candidate_process": candidate, "socket_error": fmt.Sprint(socketErr)})
	if err != nil {
		return err
	}
	if ctx.Err() != nil || registration.Exit != 113 || registration.Uncertain != "" || old != runtimecutover.No || candidate != runtimecutover.No || (!errors.Is(socketErr, syscall.ENOENT) && !errors.Is(socketErr, syscall.ECONNREFUSED)) {
		return errors.New("both relay services unavailable not established")
	}
	return nil
}

func recoverCLI(c contract, name, digest string, expectSuccess bool) error {
	if err := rootPin(c.CLI); err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 90*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, c.CLI.Path, recoveryArgs(c, digest)...)
	cmd.Env = fixedEnv
	cmd.Dir = c.Root
	cmd.WaitDelay = time.Second
	output, err := cmd.CombinedOutput()
	if save := writeEvidence(c, name+"-cli.json", map[string]any{"argv": cmd.Args, "output": string(output), "error": fmt.Sprint(err), "context_error": fmt.Sprint(ctx.Err())}); save != nil {
		return save
	}
	if ctx.Err() != nil {
		return errors.New("CLI deadline expired; preserve fixture for reconciliation")
	}
	if expectSuccess && err != nil {
		return fmt.Errorf("real standalone recovery failed: %w", err)
	}
	if !expectSuccess {
		var exit *exec.ExitError
		if !errors.As(err, &exit) || exit.ExitCode() != 1 || !strings.Contains(string(output), "recovery requires the exact observed current event digest") {
			return errors.New("expected stale-event refusal not established")
		}
	}
	return nil
}

func candidateIdentity(c contract, p runtimecutover.Plan, label string) (string, error) {
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	r := runtimecutover.ExecRunner{}
	census := r.Run(ctx, []string{"/bin/ps", "-axo", "pid=,comm="}, nil)
	pid, err := soleCandidate(census, p.OriginalBinary.Path, p.CandidateBinary)
	if err != nil {
		return "", err
	}
	birth := r.Run(ctx, []string{"/bin/ps", "-p", fmt.Sprint(pid), "-o", "lstart="}, nil)
	if err := writeEvidence(c, label+"-processes.json", map[string]any{"full_process_census": census, "candidate_pid": pid, "candidate_birth": birth}); err != nil {
		return "", err
	}
	if ctx.Err() != nil || !birth.OK() || strings.TrimSpace(birth.Stdout) == "" {
		return "", errors.New("candidate process birth unavailable")
	}
	return fmt.Sprintf("%d/%s", pid, strings.TrimSpace(birth.Stdout)), nil
}

func observeAfterStale(c contract, p runtimecutover.Plan, expectedIdentity string) error {
	identity, err := candidateIdentity(c, p, "stale-event")
	if err != nil {
		return err
	}
	if identity != expectedIdentity {
		return errors.New("stale refusal changed candidate PID or birth")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	registration := runtimecutover.ExecRunner{}.Run(ctx, []string{"/bin/launchctl", "print", fmt.Sprintf("gui/%d/%s", p.UID, p.Label)}, nil)
	endpoint := filepath.Join(c.Root, "service", "zeo.sock")
	i, err := os.Lstat(endpoint)
	if err != nil {
		return err
	}
	owner, ok := i.Sys().(*syscall.Stat_t)
	if !ok || int(owner.Uid) != c.BuildUID || i.Mode()&os.ModeSocket == 0 || i.Mode().Perm() != 0600 {
		return errors.New("post-stale socket ownership or mode mismatch")
	}
	request := service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: fmt.Sprintf("cutover_post_stale_%d", time.Now().UnixNano()), Method: "status", Params: json.RawMessage(`{}`)}
	response, callErr := service.Call(ctx, endpoint, request)
	if err = writeEvidence(c, "stale-event-service.json", map[string]any{"launchctl": registration, "socket": endpoint, "request": request, "response": response, "call_error": fmt.Sprint(callErr), "context_error": fmt.Sprint(ctx.Err())}); err != nil {
		return err
	}
	if ctx.Err() != nil || callErr != nil {
		return errors.New("post-stale live socket status unavailable")
	}
	if err = postStaleService(registration, expectedIdentity, response, request.RequestID, p.ExpectedHead); err != nil {
		return err
	}
	// Bracket registration/status with fresh process identity observations.
	identity, err = candidateIdentity(c, p, "stale-event-final")
	if err != nil {
		return err
	}
	if identity != expectedIdentity {
		return errors.New("candidate changed during post-stale service observation")
	}
	return nil
}

func rehearse(c contract, p runtimecutover.Plan, cid uint32) error {
	if err := os.Mkdir(c.Evidence, 0700); err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 100*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, c.Harness.Path, "after-fence-child")
	cmd.Env = fixedEnv
	cmd.Dir = c.Root
	cmd.WaitDelay = time.Second
	output, err := cmd.CombinedOutput()
	if save := writeEvidence(c, "apply-child.json", map[string]any{"pid": func() int {
		if cmd.Process != nil {
			return cmd.Process.Pid
		}
		return 0
	}(), "output": string(output), "error": fmt.Sprint(err), "context_error": fmt.Sprint(ctx.Err())}); save != nil {
		return save
	}
	var exit *exec.ExitError
	if ctx.Err() != nil || !errors.As(err, &exit) {
		return errors.New("expected child fatal exit not observed")
	}
	status, ok := exit.Sys().(syscall.WaitStatus)
	if !ok || !status.Signaled() || status.Signal() != syscall.SIGKILL {
		return errors.New("child did not die by SIGKILL")
	}
	b, err := runtimecutover.ReadRegular(filepath.Join(c.Evidence, "after-fence.json"))
	if err != nil {
		return err
	}
	var cp checkpoint
	if err = operator.Decode(b, &cp); err != nil {
		return err
	}
	if cp.Schema != "zeo.native-cutover-crash/v1" || cp.PID != cmd.Process.Pid || cp.LocalCID != cid || cp.VMName != c.VMName || cp.Birth == "" {
		return errors.New("child checkpoint identity mismatch")
	}
	event, digest, err := runtimecutover.Status(c.Directory)
	if err != nil {
		return err
	}
	if digest != cp.EventSHA256 {
		return errors.New("journal advanced after fatal boundary")
	}
	if err = fenceCheckpoint(c, event, digest); err != nil {
		return err
	}
	if err = fenceCheckpoint(c, cp.Event, cp.EventSHA256); err != nil {
		return err
	}
	if err = unavailable(c, p); err != nil {
		return err
	}
	firstCandidate := ""
	for n := 0; n < 3; n++ {
		if err = recoverCLI(c, fmt.Sprintf("recover-%d", n), digest, true); err != nil {
			return err
		}
		event, digest, err = runtimecutover.Status(c.Directory)
		if err != nil {
			return err
		}
		if event.Phase != "candidate-ready" || event.CurrentWriter != "candidate" || event.PlanDigest != c.PlanSHA256 {
			return errors.New("real candidate readiness boundary absent")
		}
		if err = writeEvidence(c, fmt.Sprintf("recover-%d-event.json", n), map[string]any{"record": event, "event_sha256": digest}); err != nil {
			return err
		}
		identity, identityErr := candidateIdentity(c, p, fmt.Sprintf("recover-%d", n))
		if identityErr != nil {
			return identityErr
		}
		if n == 0 {
			firstCandidate = identity
		} else if identity != firstCandidate {
			return errors.New("repeat recovery changed candidate PID or birth")
		}
	}
	if err = recoverCLI(c, "stale-event", cp.EventSHA256, false); err != nil {
		return err
	}
	_, after, err := runtimecutover.Status(c.Directory)
	if err != nil {
		return err
	}
	if after != digest {
		return errors.New("stale recovery changed journal")
	}
	if err = observeAfterStale(c, p, firstCandidate); err != nil {
		return err
	}
	_, after, err = runtimecutover.Status(c.Directory)
	if err != nil {
		return err
	}
	if after != digest {
		return errors.New("journal changed during post-stale service observation")
	}
	return writeEvidence(c, "disposition.json", map[string]any{"disposition": "REAL_CRASH_AND_CLI_BOUNDARIES_OBSERVED", "accepted_work_and_effect_ledger": "REQUIRES_SEPARATE_ACTUAL_FIXTURE_REVIEW", "render_acceptance": "NOT_ASSERTED", "native_custody_acceptance": "NOT_ASSERTED"})
}

func execute(args []string) error {
	if len(args) != 1 || (args[0] != "rehearse" && args[0] != "after-fence-child") {
		return errors.New("usage: native-cutover-crash <rehearse|after-fence-child>; fixed root contract only")
	}
	c, p, cid, err := admitted()
	if err != nil {
		return err
	}
	if args[0] == "after-fence-child" {
		return child(c, cid)
	}
	return rehearse(c, p, cid)
}
