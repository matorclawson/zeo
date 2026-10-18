package buildadmission

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"net"
	"net/http"
	"os"
	"os/exec"
	"os/signal"
	"path/filepath"
	"strconv"
	"strings"
	"syscall"
	"time"
)

type signalInterruption struct{ Signal syscall.Signal }

func (e signalInterruption) Error() string { return "native_signal:" + e.Signal.String() }
func forwardedSignal(ctx context.Context) syscall.Signal {
	var interruption signalInterruption
	if errors.As(context.Cause(ctx), &interruption) {
		return interruption.Signal
	}
	return syscall.SIGTERM
}

type Client struct{ Socket string }

func (c Client) call(ctx context.Context, path string, a *APIRequest) (APIReply, error) {
	var b bytes.Buffer
	method := "GET"
	if a != nil {
		method = "POST"
		if err := json.NewEncoder(&b).Encode(a); err != nil {
			return APIReply{}, err
		}
	}
	tr := &http.Transport{DialContext: func(ctx context.Context, _, _ string) (net.Conn, error) {
		return (&net.Dialer{}).DialContext(ctx, "unix", c.Socket)
	}}
	defer tr.CloseIdleConnections()
	h := &http.Client{Transport: tr, Timeout: 12 * time.Second}
	r, err := http.NewRequestWithContext(ctx, method, "http://local"+path, &b)
	if err != nil {
		return APIReply{}, err
	}
	resp, err := h.Do(r)
	if err != nil {
		return APIReply{}, err
	}
	defer resp.Body.Close()
	var out APIReply
	if err = json.NewDecoder(io.LimitReader(resp.Body, 8<<20)).Decode(&out); err != nil {
		return out, err
	}
	if out.Error != "" {
		return out, errors.New(out.Error)
	}
	if resp.StatusCode != 200 {
		return out, fmt.Errorf("capacity.http_%d", resp.StatusCode)
	}
	return out, nil
}
func argvHash(argv []string) string {
	b, _ := json.Marshal(argv)
	h := sha256.Sum256(b)
	return hex.EncodeToString(h[:])
}

const gateShell = `IFS= read -r gate <&3; exec 3<&-; [ "$gate" = GO ] || exit 125; exec "$@"`

func Run(ctx context.Context, c Client, r Request, argv []string, wait time.Duration, out, errout io.Writer) (int, error) {
	if len(argv) == 0 || !filepath.IsAbs(argv[0]) {
		return 2, errors.New("capacity.absolute_command_required")
	}
	r.PID = os.Getpid()
	r.BirthUTC = true
	var err error
	_, r.Birth, err = ProcessIdentity(r.PID)
	if err != nil {
		return 3, err
	}
	r.CommandHash = argvHash(argv)
	reply, err := c.call(ctx, "/v1/submit", &APIRequest{Request: r})
	if err != nil {
		return 3, fmt.Errorf("capacity.submission_unknown_do_not_replay:%w", err)
	}
	claim := reply.Claim
	if claim == nil {
		return 3, errors.New("capacity.missing_claim")
	}
	deadline := time.Now().Add(wait)
	lastReason := ""
	for claim.State == "WAITING" {
		if claim.Reason != lastReason {
			fmt.Fprintf(errout, "capacity WAITING id=%s seat=%s reason=%s since=%s\n", claim.ID, claim.Seat, claim.Reason, claim.Submitted.Format(time.RFC3339))
			lastReason = claim.Reason
		}
		if !time.Now().Before(deadline) || ctx.Err() != nil {
			_, e := c.call(context.Background(), "/v1/cancel", &APIRequest{ID: r.ID, Token: claim.Token})
			if e != nil {
				return 3, fmt.Errorf("capacity.cancel_unknown_do_not_replay:%w", e)
			}
			return 3, errors.New("capacity.wait_cancelled_before_admission")
		}
		select {
		case <-ctx.Done():
		case <-time.After(time.Second):
		}
		reply, err = c.call(context.Background(), "/v1/claim", &APIRequest{ID: r.ID, Token: claim.Token})
		if err != nil {
			return 3, fmt.Errorf("capacity.claim_unknown_do_not_replay:%w", err)
		}
		claim = reply.Claim
	}
	if claim.State != "ADMITTED" {
		return 3, fmt.Errorf("capacity.original_state_%s_do_not_replay", claim.State)
	}
	// Hold the child before exec until its process-group identity is durable.
	rd, wr, err := os.Pipe()
	if err != nil {
		return 3, err
	}
	shell := gateShell
	cmd := exec.Command("/bin/sh", append([]string{"-c", shell, "zeo-capacity-child"}, argv...)...)
	cmd.ExtraFiles = []*os.File{rd}
	cmd.SysProcAttr = &syscall.SysProcAttr{Setpgid: true}
	cmd.Stdin = os.Stdin
	cmd.Stdout = out
	cmd.Stderr = errout
	// Keep environment names and runtime values structured; no credential-valued
	// assignment is embedded in source. Later entries replace inherited markers.
	cmd.Env = os.Environ()
	for _, setting := range []struct{ name, value string }{
		{"ZEO_BUILD_CLAIM_ID", claim.ID},
		{"ZEO_BUILD_CLAIM_TOKEN", claim.Token},
		{"ZEO_BUILD_SOCKET", c.Socket},
	} {
		cmd.Env = append(cmd.Env, setting.name+"="+setting.value)
	}
	if err = cmd.Start(); err != nil {
		rd.Close()
		wr.Close()
		_, e := c.call(context.Background(), "/v1/end", &APIRequest{ID: r.ID, Token: claim.Token, Result: "start_failed"})
		if e != nil {
			return 3, e
		}
		return 127, err
	}
	rd.Close()
	group := cmd.Process.Pid
	_, err = c.call(context.Background(), "/v1/start", &APIRequest{ID: r.ID, Token: claim.Token, Group: group})
	if err != nil {
		wr.Close()
		_ = cmd.Wait()
		_, releaseErr := c.call(context.Background(), "/v1/end", &APIRequest{ID: r.ID, Token: claim.Token, Result: "pre_exec_start_unknown"})
		if releaseErr != nil {
			return 3, releaseErr
		}
		return 3, fmt.Errorf("capacity.child_never_execed:%w", err)
	}
	fmt.Fprintf(errout, "capacity ADMITTED id=%s cpu=%d memory=%d scratch=%d group=%d\n", claim.ID, r.Resources.CPU, r.Resources.Memory, r.Resources.Disk, group)
	if _, err = io.WriteString(wr, "GO\n"); err != nil {
		wr.Close()
		_ = cmd.Wait()
		return 3, err
	}
	wr.Close()
	done := make(chan error, 1)
	go func() { done <- cmd.Wait() }()
	var runErr error
	select {
	case runErr = <-done:
	case <-ctx.Done():
		_ = syscall.Kill(-group, forwardedSignal(ctx))
		runErr = <-done
	}
	code := 0
	if runErr != nil {
		code = 1
		var e *exec.ExitError
		if errors.As(runErr, &e) {
			if ws, ok := e.Sys().(syscall.WaitStatus); ok && ws.Signaled() {
				code = 128 + int(ws.Signal())
			} else {
				code = e.ExitCode()
			}
		}
	}
	result := "exit:" + strconv.Itoa(code)
	if ctx.Err() != nil {
		result = "interrupted"
		code = 3
		var interruption signalInterruption
		if errors.As(context.Cause(ctx), &interruption) {
			code = 128 + int(interruption.Signal)
		}
	}
	_, err = c.call(context.Background(), "/v1/end", &APIRequest{ID: r.ID, Token: claim.Token, Result: result})
	if err != nil {
		fmt.Fprintf(errout, "capacity RETAINED id=%s reason=%s; do not replay\n", r.ID, err)
		if code >= 128 {
			return code, err
		}
		return 3, err
	}
	fmt.Fprintf(errout, "capacity RELEASED id=%s result=exit:%d\n", r.ID, code)
	return code, nil
}
func Main(args []string, out, errout io.Writer) int {
	if len(args) == 0 {
		fmt.Fprintln(errout, "usage: zeo ci capacity <serve|status|run> --root ROOT [resource options] [-- ABSOLUTE_COMMAND ...]")
		return 2
	}
	f := flag.NewFlagSet("ci capacity", flag.ContinueOnError)
	f.SetOutput(errout)
	root := f.String("root", "", "existing trusted shared admission root")
	diskRoot := f.String("disk-root", "", "host filesystem observed for scratch")
	cpu := f.Int("cpu", 0, "declared logical cores or server CPU budget")
	mem := f.Int64("memory", 0, "declared bytes or server memory budget")
	disk := f.Int64("scratch", 0, "declared bytes or server scratch budget")
	floor := f.Int64("disk-floor", 20<<30, "minimum free disk bytes")
	pressure := f.Int("memory-free-floor", 10, "minimum memory_pressure free percentage")
	load := f.Float64("load-ceiling", 0, "maximum 5-minute load before new admissions")
	job := f.String("job", "", "stable original job id")
	seat := f.String("seat", "", "seat cost centre")
	sow := f.String("sow", "", "SOW cost object")
	wait := f.Duration("wait", time.Hour, "maximum queue wait")
	legacy := f.String("legacy-lock", "", "observe existing exclusive originals during migration")
	profiles := f.String("legacy-profiles", "", "hash-bound map of exact legacy job to declared resources")
	reason := f.String("reason", "", "named native reconciliation reason")
	evidencePath := f.String("evidence", "", "owned native-quiescence JSON file")
	confirmID := f.String("confirm-native-quiescence", "", "exact original job ID confirmed by native account owner")
	if err := f.Parse(args[1:]); err != nil {
		return 2
	}
	if !filepath.IsAbs(*root) || filepath.Clean(*root) != *root {
		fmt.Fprintln(errout, "capacity.absolute_root_required")
		return 2
	}
	ctx, cancel := context.WithCancelCause(context.Background())
	signals := make(chan os.Signal, 1)
	signal.Notify(signals, os.Interrupt, syscall.SIGTERM, syscall.SIGHUP)
	defer signal.Stop(signals)
	defer cancel(nil)
	go func() {
		select {
		case sig := <-signals:
			cancel(signalInterruption{Signal: sig.(syscall.Signal)})
		case <-ctx.Done():
		}
	}()
	client := Client{Socket: filepath.Join(*root, "control.sock")}
	var err error
	switch args[0] {
	case "serve":
		p := map[string]Resources{}
		if *profiles != "" {
			err = readJSON(*profiles, &p)
			if err != nil {
				break
			}
		}
		err = Serve(ctx, *root, *diskRoot, *legacy, p, Config{Resources{*cpu, *mem, *disk}, *floor, *pressure, *load})
	case "reconcile-template":
		var r APIReply
		r, err = client.call(ctx, "/v1/status", nil)
		if err != nil {
			break
		}
		var c *Claim
		for _, v := range r.Status.Claims {
			if v.ID == *job {
				c = v
			}
		}
		if c == nil || c.UID != os.Getuid() {
			err = errors.New("capacity.reconciliation_owner_refused")
			break
		}
		host, _ := os.Hostname()
		e := RecoveryEvidence{Schema: "zeo.native-quiescence/v1", ClaimID: c.ID, OwnerUID: c.UID, OriginalPID: c.PID, OriginalBirth: c.Birth, OriginalGroup: c.Group, CommandHash: c.CommandHash, ObservedAt: time.Now().UTC(), Host: host, SOW: *sow}
		err = json.NewEncoder(out).Encode(e)
	case "reconcile":
		var e RecoveryEvidence
		err = boundedJSON(*evidencePath, os.Getuid(), 16384, &e)
		if err != nil {
			break
		}
		var r APIReply
		r, err = client.call(ctx, "/v1/reconcile", &APIRequest{ID: *job, Evidence: &e, EvidenceDigest: evidenceSHA(&e), ConfirmID: *confirmID})
		if err == nil {
			err = json.NewEncoder(out).Encode(r.Claim)
		}
	case "retain":
		_, err = client.call(ctx, "/v1/retain", &APIRequest{ID: os.Getenv("ZEO_BUILD_CLAIM_ID"), Token: os.Getenv("ZEO_BUILD_CLAIM_TOKEN"), Request: Request{PID: os.Getpid()}, Reason: *reason})
		if err == nil {
			fmt.Fprintln(out, "capacity RETAINED; native reconciliation required before capacity reuse")
		}
	case "verify-held":
		var c *Claim
		c, err = Inherited(ctx, client, Resources{*cpu, *mem, *disk})
		if err == nil {
			err = json.NewEncoder(out).Encode(c)
		}
	case "status":
		var r APIReply
		r, err = client.call(ctx, "/v1/status", nil)
		if err == nil {
			err = json.NewEncoder(out).Encode(r.Status)
		}
	case "run":
		if os.Getenv("ZEO_BUILD_CLAIM_ID") != "" {
			r, e := Inherited(ctx, client, Resources{*cpu, *mem, *disk})
			if e != nil {
				fmt.Fprintln(errout, e)
				return 3
			}
			fmt.Fprintf(errout, "capacity INHERITED id=%s resources remain in outer claim\n", r.ID)
			if len(f.Args()) == 0 || !filepath.IsAbs(f.Args()[0]) {
				fmt.Fprintln(errout, "capacity.absolute_command_required")
				return 2
			}
			cmd := exec.CommandContext(ctx, f.Args()[0], f.Args()[1:]...)
			cmd.Stdin = os.Stdin
			cmd.Stdout = out
			cmd.Stderr = errout
			e = cmd.Run()
			if e != nil {
				fmt.Fprintln(errout, e)
				var x *exec.ExitError
				if errors.As(e, &x) {
					return x.ExitCode()
				}
				return 3
			}
			return 0
		}
		if *wait < 0 || *wait > 24*time.Hour {
			fmt.Fprintln(errout, "capacity.invalid_wait")
			return 2
		}
		code, e := Run(ctx, client, Request{ID: *job, Seat: *seat, SOW: *sow, Resources: Resources{*cpu, *mem, *disk}}, f.Args(), *wait, out, errout)
		if e != nil {
			fmt.Fprintln(errout, e)
		}
		return code
	default:
		err = errors.New("capacity.unknown_command:" + strings.TrimSpace(args[0]))
	}
	if err != nil {
		fmt.Fprintln(errout, err)
		return 3
	}
	return 0
}

// Inherited is for owner integrations replacing their obsolete whole-host lock.
// It verifies Unix peer UID, secret lease token and actual process ancestry.
// Environment variables alone never establish a resource claim.
func Inherited(ctx context.Context, c Client, resources Resources) (*Claim, error) {
	if !resources.valid() {
		return nil, errors.New("capacity.inherited_request_resources_required")
	}
	id, token := os.Getenv("ZEO_BUILD_CLAIM_ID"), os.Getenv("ZEO_BUILD_CLAIM_TOKEN")
	if id == "" || token == "" {
		return nil, errors.New("capacity.no_inherited_claim")
	}
	r, e := c.call(ctx, "/v1/inherit", &APIRequest{ID: id, Token: token, Request: Request{PID: os.Getpid(), Resources: resources}})
	if e != nil {
		return nil, e
	}
	return r.Claim, nil
}
