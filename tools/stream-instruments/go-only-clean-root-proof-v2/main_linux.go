//go:build linux

// PROVES: bounded foreground daemon/RPC/persistence behavior in a clean Linux root.
// PAID-FAILURE: the earlier empty-root proof had no real procfs and never started a daemon.
// proven-at: UNPROVEN; Principal must retain the isolated build and actual guest receipt.
// Revision 2: bind the measured Docker-created mount-table symlink exactly.
// This qualification executable speaks the public wire protocol independently.
// It imports no runtime implementation and refuses execution outside the finite
// nonroot PID-1 scratch-container contract. It is not a release companion.
package main

import (
	"bytes"
	"crypto/sha256"
	"debug/buildinfo"
	"encoding/binary"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"io/fs"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"time"
)

const root = "/work/runtime"
const socket = root + "/service/zeo.sock"
const transcript = "Qualification transcript. No external action is authorized.\n"
const meetingID = "meeting_0123456789abcdef0123456789abcdef"

// Bound by the isolated instrument build to its reviewed private source archive.
var proofSourceDigest = "unbound"

type response struct {
	Version int             `json:"api_version"`
	ID      string          `json:"request_id"`
	Result  json.RawMessage `json:"result"`
	Error   *struct {
		Code string `json:"code"`
	} `json:"error"`
}

func emit(kind string, value any) {
	_ = json.NewEncoder(os.Stdout).Encode(map[string]any{"event": kind, "value": value})
}
func digest(b []byte) string { sum := sha256.Sum256(b); return hex.EncodeToString(sum[:]) }
func hashFile(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer f.Close()
	h := sha256.New()
	if _, err = io.Copy(h, f); err != nil {
		return "", err
	}
	return hex.EncodeToString(h.Sum(nil)), nil
}

// Truncation is a qualification failure, never silently accepted output.
type boundedOutput struct {
	mu       sync.Mutex
	data     []byte
	overflow bool
}

func (b *boundedOutput) Write(p []byte) (int, error) {
	b.mu.Lock()
	defer b.mu.Unlock()
	n := len(p)
	room := (1 << 20) - len(b.data)
	if len(p) > room {
		b.overflow = true
		p = p[:room]
	}
	b.data = append(b.data, p...)
	return n, nil
}

func frame(w io.Writer, data []byte) error {
	if len(data) == 0 || len(data) > 1<<20 {
		return errors.New("invalid frame size")
	}
	if err := binary.Write(w, binary.BigEndian, uint32(len(data))); err != nil {
		return err
	}
	_, err := io.Copy(w, bytes.NewReader(data))
	return err
}
func readFrame(r io.Reader) ([]byte, error) {
	var n uint32
	if err := binary.Read(r, binary.BigEndian, &n); err != nil {
		return nil, err
	}
	if n == 0 || n > 1<<20 {
		return nil, errors.New("invalid response frame size")
	}
	data := make([]byte, n)
	_, err := io.ReadFull(r, data)
	return data, err
}

func call(pid int, payload []byte) (response, error) {
	var result response
	raw, err := net.DialTimeout("unix", socket, time.Second)
	if err != nil {
		return result, err
	}
	defer raw.Close()
	conn := raw.(*net.UnixConn)
	_ = conn.SetDeadline(time.Now().Add(3 * time.Second))
	fd, err := conn.SyscallConn()
	if err != nil {
		return result, err
	}
	var peer *syscall.Ucred
	var peerErr error
	err = fd.Control(func(n uintptr) {
		peer, peerErr = syscall.GetsockoptUcred(int(n), syscall.SOL_SOCKET, syscall.SO_PEERCRED)
	})
	if err != nil || peerErr != nil || peer == nil || peer.Pid != int32(pid) || peer.Uid != 65532 || peer.Gid != 65532 {
		return result, errors.New("kernel daemon peer identity mismatch")
	}
	exe, err := os.Readlink(fmt.Sprintf("/proc/%d/exe", pid))
	if err != nil || exe != "/zeo" {
		return result, errors.New("kernel daemon executable mismatch")
	}
	if err := frame(conn, payload); err != nil {
		return result, err
	}
	data, err := readFrame(conn)
	if err != nil {
		return result, err
	}
	err = json.Unmarshal(data, &result)
	return result, err
}

func rpc(pid int, method string, params any) (response, error) {
	request, err := json.Marshal(map[string]any{"api_version": 1, "request_id": "clean-root-proof", "method": method, "params": params})
	if err != nil {
		return response{}, err
	}
	r, err := call(pid, request)
	if err == nil && (r.ID != "clean-root-proof" || r.Version != 1) {
		err = errors.New("response identity mismatch")
	}
	return r, err
}

type child struct {
	command *exec.Cmd
	done    chan error
	running bool
	output  *boundedOutput
}

func start() (*child, error) {
	c := &child{command: exec.Command("/zeo", "daemon", "run", "--runtime-root", root), done: make(chan error, 1), output: &boundedOutput{}}
	c.command.Env = []string{"HOME=/work/home", "PATH=/", "TMPDIR=/tmp", "LC_ALL=C", "TZ=UTC"}
	c.command.Stdin = nil
	c.command.Stdout = c.output
	c.command.Stderr = c.output
	if err := c.command.Start(); err != nil {
		return nil, err
	}
	c.running = true
	go func() { c.done <- c.command.Wait() }()
	return c, nil
}
func (c *child) finish(label string, timeout time.Duration) error {
	select {
	case err := <-c.done:
		c.running = false
		c.output.mu.Lock()
		emit(label+"_output", string(c.output.data))
		overflow := c.output.overflow
		c.output.mu.Unlock()
		if overflow {
			return errors.New("daemon output exceeded evidence bound")
		}
		return err
	case <-time.After(timeout):
		return errors.New("owned daemon failed to exit within bound")
	}
}
func (c *child) stop(label string) error {
	if !c.running {
		return nil
	}
	if err := c.command.Process.Signal(syscall.SIGTERM); err != nil {
		return err
	}
	err := c.finish(label, 15*time.Second)
	if c.running {
		_ = c.command.Process.Kill()
		_ = c.finish(label+"_forced_cleanup", 3*time.Second)
		return errors.New("orderly shutdown failed; exact spawned child forcibly cleaned up")
	}
	return err
}
func ready(c *child, source string) error {
	deadline := time.Now().Add(20 * time.Second)
	for time.Now().Before(deadline) {
		select {
		case err := <-c.done:
			c.running = false
			emit("startup_output", string(c.output.data))
			return fmt.Errorf("daemon exited before readiness: %v", err)
		default:
		}
		r, err := rpc(c.command.Process.Pid, "status", nil)
		if err == nil {
			var status struct {
				Ready     bool   `json:"ready"`
				Debug     bool   `json:"debug"`
				SHA       string `json:"runtime_release_sha"`
				Available bool   `json:"build_identity_available"`
				Modified  bool   `json:"build_identity_modified"`
			}
			if r.Error != nil || json.Unmarshal(r.Result, &status) != nil || !status.Ready || status.Debug || status.SHA != source || !status.Available || status.Modified {
				return errors.New("daemon status identity invalid")
			}
			emit("ready", map[string]any{"pid": c.command.Process.Pid, "uid": 65532, "executable": "/zeo", "status": status})
			return nil
		}
		time.Sleep(25 * time.Millisecond)
	}
	return errors.New("daemon readiness deadline exceeded")
}

func boundary(zeoHash, proofHash, source, proofSource string) error {
	if os.Getpid() != 1 || os.Getuid() != 65532 || os.Getgid() != 65532 || !regexp.MustCompile(`^[a-f0-9]{40}$`).MatchString(source) {
		return errors.New("nonroot private PID-1 receiving container required")
	}
	if !regexp.MustCompile(`^[a-f0-9]{64}$`).MatchString(proofSource) || proofSourceDigest != proofSource {
		return errors.New("private proof source binding mismatch")
	}
	for path, want := range map[string]string{"/zeo": zeoHash, "/proof": proofHash} {
		if !regexp.MustCompile(`^[a-f0-9]{64}$`).MatchString(want) {
			return errors.New("independent artifact pins required")
		}
		info, err := os.Lstat(path)
		if err != nil || !info.Mode().IsRegular() || info.Mode().Perm() != 0555 {
			return errors.New("immutable executable mode invalid")
		}
		st := info.Sys().(*syscall.Stat_t)
		if st.Uid != 0 || st.Gid != 0 {
			return errors.New("installed executable custody invalid")
		}
		got, err := hashFile(path)
		if err != nil || got != want {
			return errors.New("received executable digest mismatch")
		}
		identity, err := buildinfo.ReadFile(path)
		if err != nil {
			return err
		}
		settings := map[string]string{}
		for _, s := range identity.Settings {
			settings[s.Key] = s.Value
		}
		if settings["GOOS"] != "linux" || settings["GOARCH"] != "arm64" || settings["CGO_ENABLED"] != "0" {
			return errors.New("received executable build identity mismatch")
		}
		wanted := "github.com/zeroemployeeorg/zero-employee/cmd/zeo"
		if path == "/proof" {
			wanted = "zeo.local/qualification/clean-root-proof"
		} else if settings["vcs.revision"] != source || settings["vcs.modified"] != "false" {
			return errors.New("product source identity mismatch")
		}
		if identity.Path != wanted {
			return errors.New("received command package mismatch")
		}
	}
	var st syscall.Statfs_t
	if err := syscall.Statfs("/proc", &st); err != nil || st.Type != 0x9fa0 {
		return errors.New("real procfs required")
	}
	exe, err := os.Readlink("/proc/1/exe")
	if err != nil || exe != "/proof" {
		return errors.New("private process namespace evidence invalid")
	}
	status, err := os.ReadFile("/proc/self/status")
	if err != nil {
		return err
	}
	if !strings.Contains(string(status), "CapEff:\t0000000000000000") {
		return errors.New("candidate capabilities must be empty")
	}
	for _, e := range os.Environ() {
		key, _, _ := strings.Cut(e, "=")
		switch key {
		case "HOME", "PATH", "HOSTNAME", "LC_ALL", "TZ", "TMPDIR":
		default:
			return fmt.Errorf("unexpected environment name %s", key)
		}
	}
	entries, err := os.ReadDir("/work")
	if err != nil || len(entries) != 0 {
		return errors.New("fresh work tmpfs required")
	}
	if err := inventory(); err != nil {
		return err
	}
	return nil
}

func mountTableLink(mode fs.FileMode, uid, gid uint32, target string) error {
	if mode != os.ModeSymlink|0777 || uid != 0 || gid != 0 || target != "/proc/mounts" {
		return errors.New("receiving-root mount table must be the measured root-owned procfs symlink")
	}
	return nil
}

func mountTable() error {
	info, err := os.Lstat("/etc/mtab")
	if err != nil {
		return err
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return errors.New("mount-table custody metadata unavailable")
	}
	target, err := os.Readlink("/etc/mtab")
	if err != nil {
		return err
	}
	if err := mountTableLink(info.Mode(), stat.Uid, stat.Gid, target); err != nil {
		return err
	}
	parent, err := os.Lstat("/etc")
	if err != nil || parent.Mode() != os.ModeDir|0755 {
		return errors.New("mount-table parent must be the measured directory")
	}
	parentStat, ok := parent.Sys().(*syscall.Stat_t)
	if !ok || parentStat.Uid != 0 || parentStat.Gid != 0 {
		return errors.New("mount-table parent custody mismatch")
	}
	var parentFS, targetFS syscall.Statfs_t
	// Linux ST_RDONLY is bit 1. The link itself must reside on the immutable
	// receiving root; the destination must be the kernel's read-only mounts file.
	if err := syscall.Statfs("/etc", &parentFS); err != nil || parentFS.Flags&1 == 0 {
		return errors.New("mount-table parent filesystem is not read-only")
	}
	if err := syscall.Statfs("/etc/mtab", &targetFS); err != nil || targetFS.Type != 0x9fa0 {
		return errors.New("mount-table destination is not real procfs")
	}
	destination, err := os.Stat("/etc/mtab")
	if err != nil || destination.Mode() != 0444 {
		return errors.New("mount-table destination must be a read-only regular file")
	}
	emit("mount_table", map[string]any{"path": "/etc/mtab", "target": target, "uid": stat.Uid, "gid": stat.Gid, "symlink_mode": "0777", "parent_readonly": true, "target_procfs": true})
	return nil
}

func inventory() error {
	allowed := map[string]bool{"/": true, "/zeo": true, "/proof": true, "/proc": true, "/dev": true, "/sys": true, "/etc": true, "/etc/hosts": true, "/etc/hostname": true, "/etc/resolv.conf": true, "/.dockerenv": true, "/work": true, "/tmp": true}
	return filepath.WalkDir("/", func(path string, d fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if path == "/etc/mtab" {
			return mountTable()
		}
		if !allowed[path] {
			return fmt.Errorf("unexpected receiving-root payload %s", path)
		}
		switch path {
		case "/proc", "/dev", "/sys", "/work", "/tmp":
			return filepath.SkipDir
		}
		return nil
	})
}

func refusal(pid int, method, code string, params any) error {
	r, err := rpc(pid, method, params)
	if err != nil {
		return err
	}
	if r.Error == nil || r.Error.Code != code {
		return fmt.Errorf("%s did not refuse with %s", method, code)
	}
	emit("refused", map[string]string{"method": method, "code": code})
	return nil
}
func absentAfterStop(pid int) error {
	for _, path := range []string{socket, "/proc/" + strconv.Itoa(pid)} {
		if _, err := os.Lstat(path); !os.IsNotExist(err) {
			return fmt.Errorf("shutdown left %s", path)
		}
	}
	return nil
}

func qualify(zeoHash, proofHash, source, proofSource string) (retErr error) {
	if err := boundary(zeoHash, proofHash, source, proofSource); err != nil {
		return err
	}
	if err := os.Mkdir("/work/home", 0700); err != nil {
		return err
	}
	if err := os.WriteFile("/work/sibling", []byte("unrelated owned sibling\n"), 0600); err != nil {
		return err
	}
	c, err := start()
	if err != nil {
		return err
	}
	defer func() {
		if c != nil && c.running {
			if e := c.stop("failure_cleanup"); e != nil {
				retErr = errors.Join(retErr, e)
			}
		}
	}()
	if err := ready(c, source); err != nil {
		return err
	}
	info, err := os.Lstat(socket)
	if err != nil || info.Mode()&os.ModeSocket == 0 || info.Mode().Perm() != 0600 || info.Sys().(*syscall.Stat_t).Uid != 65532 {
		return errors.New("socket permission/ownership contract invalid")
	}
	other, err := start()
	if err != nil {
		return err
	}
	err = other.finish("competing_daemon", 5*time.Second)
	if other.running {
		_ = other.stop("competing_cleanup")
		return errors.New("competing daemon did not refuse")
	}
	var exit *exec.ExitError
	if !errors.As(err, &exit) || exit.ExitCode() != 1 || !strings.Contains(string(other.output.data), "runtime root already has a coordinator owner") {
		return errors.New("competing daemon refusal was not fence ownership")
	}
	if err := ready(c, source); err != nil {
		return err
	}
	for _, pair := range [][2]string{{"unsupported-clean-root-method", "method_not_found"}, {"debug.seed", "debug_disabled"}} {
		if err := refusal(c.command.Process.Pid, pair[0], pair[1], nil); err != nil {
			return err
		}
	}
	for _, probe := range []struct{ data, code string }{{`{"api_version":2,"request_id":"version","method":"status"}`, "unsupported_version"}, {`{`, "invalid_json"}} {
		r, e := call(c.command.Process.Pid, []byte(probe.data))
		if e != nil || r.Error == nil || r.Error.Code != probe.code {
			return errors.New("malformed/version refusal failed")
		}
		emit("refused", probe.code)
	}
	admit := map[string]any{"schema_version": 1, "meeting_id": meetingID, "organization_id": "qualification", "project_id": "clean-root", "source_kind": "IMPORTED_TRANSCRIPT", "source_filename": "qualification.txt", "media_type": "text/plain", "meeting_started_at": "2026-09-11T00:00:00Z", "meeting_timezone": "UTC", "transcript": transcript, "capture_consent_attested_at": "2026-09-11T00:00:00Z", "retention_policy_ref": "qualification-only", "idempotency_key": "clean-root-persistence-v1"}
	r, err := rpc(c.command.Process.Pid, "meeting.artifact.admit", admit)
	if err != nil || r.Error != nil {
		return fmt.Errorf("real artifact admission failed: %v %+v", err, r.Error)
	}
	var artifact struct {
		SHA string `json:"sha256"`
		ID  string `json:"meeting_id"`
	}
	if json.Unmarshal(r.Result, &artifact) != nil || artifact.ID != meetingID || artifact.SHA != digest([]byte(transcript)) {
		return errors.New("admitted artifact identity mismatch")
	}
	artifactPath := root + "/meetings/artifacts/" + meetingID + "/artifact.json"
	artifactHash, err := hashFile(artifactPath)
	if err != nil {
		return err
	}
	emit("admitted_artifact", json.RawMessage(r.Result))
	transcriptHash, err := hashFile(root + "/meetings/artifacts/" + meetingID + "/transcript.txt")
	if err != nil || transcriptHash != artifact.SHA {
		return errors.New("persisted transcript differs")
	}
	admit["transcript"] = "different transcript"
	if err := refusal(c.command.Process.Pid, "meeting.artifact.admit", "meeting_artifact_refused", admit); err != nil {
		return err
	}
	pid := c.command.Process.Pid
	if err := c.stop("first_shutdown"); err != nil {
		return err
	}
	if err := absentAfterStop(pid); err != nil {
		return err
	}
	c, err = start()
	if err != nil {
		return err
	}
	if err := ready(c, source); err != nil {
		return err
	}
	r, err = rpc(c.command.Process.Pid, "meeting.snapshot", map[string]string{"meeting_id": meetingID, "organization_id": "qualification", "project_id": "clean-root"})
	if err != nil || r.Error != nil {
		return errors.New("restart snapshot failed")
	}
	var snapshot struct {
		Transcript string `json:"transcript"`
	}
	if json.Unmarshal(r.Result, &snapshot) != nil || snapshot.Transcript != transcript {
		return errors.New("restart lost admitted transcript")
	}
	emit("restarted_snapshot", json.RawMessage(r.Result))
	got, err := hashFile(artifactPath)
	if err != nil || got != artifactHash {
		return errors.New("restart changed immutable artifact")
	}
	if err := refusal(c.command.Process.Pid, "meeting.snapshot", "meeting_snapshot_failed", map[string]string{"meeting_id": meetingID, "organization_id": "different", "project_id": "clean-root"}); err != nil {
		return err
	}
	pid = c.command.Process.Pid
	if err := c.stop("second_shutdown"); err != nil {
		return err
	}
	if err := absentAfterStop(pid); err != nil {
		return err
	}
	sibling, err := os.ReadFile("/work/sibling")
	if err != nil || string(sibling) != "unrelated owned sibling\n" {
		return errors.New("sibling changed")
	}
	if err := inventory(); err != nil {
		return err
	}
	for _, writable := range []string{"/work", "/tmp"} {
		if err := filepath.WalkDir(writable, func(path string, entry fs.DirEntry, err error) error {
			if err != nil {
				return err
			}
			info, err := entry.Info()
			if err != nil {
				return err
			}
			if !entry.IsDir() && (info.Mode().Perm()&0111 != 0 || strings.HasSuffix(path, ".go") || strings.HasSuffix(path, ".py")) {
				return fmt.Errorf("unexpected executable or source in writable root: %s", path)
			}
			return nil
		}); err != nil {
			return err
		}
	}
	entries, err := os.ReadDir("/proc")
	if err != nil {
		return err
	}
	for _, entry := range entries {
		if n, e := strconv.Atoi(entry.Name()); e == nil && n != 1 {
			return fmt.Errorf("unexpected remaining process %d", n)
		}
	}
	emit("PASS", map[string]any{"source": source, "proof_source_sha256": proofSource, "zeo_sha256": zeoHash, "proof_sha256": proofHash, "uid": 65532, "foreground_daemon": true, "kernel_peer_identity": true, "persistent_rpc_restart": true, "owned_shutdown_cleanup": true, "artifact_sha256": artifactHash, "source_checkout": false, "shell": false, "service_manager_install": false, "separate_recipient_G20": false})
	return nil
}

func main() {
	zeoHash := flag.String("zeo-sha256", "", "independently received product digest")
	proofHash := flag.String("proof-sha256", "", "independently received harness digest")
	source := flag.String("source", "", "exact clean build source")
	proofSource := flag.String("proof-source-sha256", "", "independently reviewed private instrument source archive")
	flag.Parse()
	if flag.NArg() != 0 {
		emit("FAIL", "unexpected arguments")
		os.Exit(2)
	}
	if err := qualify(*zeoHash, *proofHash, *source, *proofSource); err != nil {
		emit("FAIL", err.Error())
		os.Exit(1)
	}
}
