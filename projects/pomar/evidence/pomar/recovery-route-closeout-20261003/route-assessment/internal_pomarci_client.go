// Package pomarci runs one CI job on Pomar, the MacBook's VM job service, and
// returns its result only after checking it against the manager's pinned
// ed25519 key (elders' ruling on org issue #728, §4.2).
//
// It speaks Pomar's control-socket API as Pomar's own client does
// (zeroemployeeorg/pomar internal/manager/server.go, result.go, outputs.go and
// cmd/pomar/main.go): one POST /v1/attempts naming the class, the mirror and
// the commit; GET /v1/attempts to follow it; GET /v1/attempts/{id}/result for
// the signed document; GET /v1/attempts/{id}/outputs/output.log for the log.
// It never reads Pomar's data root and refuses the owner's socket.
package pomarci

import (
	"bytes"
	"context"
	"crypto/ed25519"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"path/filepath"
	"regexp"
	"slices"
	"strings"
	"time"
)

// Stable diagnostics. Pomar's own error text is untrusted and never surfaces.
var (
	ErrStartInvalid           = errors.New("pomar.start_invalid")
	ErrSocketRefused          = errors.New("pomar.socket_refused")
	ErrPublicKeyInvalid       = errors.New("pomar.public_key_invalid")
	ErrLogBoundInvalid        = errors.New("pomar.log_bound_invalid")
	ErrUnavailable            = errors.New("pomar.unavailable")
	ErrResponseInvalid        = errors.New("pomar.response_invalid")
	ErrStartRefused           = errors.New("pomar.start_refused")
	ErrStartConflict          = errors.New("pomar.start_conflict")
	ErrStartBindingMismatch   = errors.New("pomar.start_binding_mismatch")
	ErrCapacityRefused        = errors.New("pomar.capacity_refused")
	ErrAttemptNotFound        = errors.New("pomar.attempt_not_found")
	ErrResultNotReady         = errors.New("pomar.result_not_ready")
	ErrResultUnsigned         = errors.New("pomar.result_unsigned")
	ErrResultSignatureInvalid = errors.New("pomar.result_signature_invalid")
	ErrResultBindingMismatch  = errors.New("pomar.result_binding_mismatch")
	ErrOutputMissing          = errors.New("pomar.output_missing")
	ErrOutputDigestMismatch   = errors.New("pomar.output_digest_mismatch")
	ErrOutputLimit            = errors.New("pomar.output_limit")
)

// CapacityError is Pomar's claim-time refusal (HTTP 503). Reason is Pomar's
// capacity.Refusal reason (for example base-unverified), kept only when it
// is a plain token.
type CapacityError struct{ Reason string }

func (e *CapacityError) Error() string        { return ErrCapacityRefused.Error() }
func (e *CapacityError) Is(target error) bool { return target == ErrCapacityRefused }

const (
	// LogName is the named output the job's log is written to. Pomar signs
	// only named outputs' digests; its own output.log is neither served on
	// the control socket nor bound by result.json.
	LogName = "output.log"
	// DefaultMaxLogBytes is Pomar's MaxOutputsBytes (64 MiB across an
	// attempt's outputs), which is also the controller's default log bound.
	DefaultMaxLogBytes = 64 << 20
	maxLogBound        = 1 << 30
	// ResultSchema is Pomar's result.Schema.
	ResultSchema = "pomar.result/v1"
	// DefaultBaseBranch is Pomar's Source.base() default.
	DefaultBaseBranch = "main"

	ownerSocketName = "manager.sock" // manager.SocketPath: the owner's, never ours
	maxReplyBytes   = 1 << 20
	maxListBytes    = 32 << 20
	sha256Header    = "X-Pomar-Sha256" // manager.OutputSHA256Header
	defaultPoll     = 2 * time.Second
)

var (
	idPattern     = regexp.MustCompile(`^[a-z0-9][a-z0-9-]{0,39}$`)   // manager.validID
	mirrorPattern = regexp.MustCompile(`^[a-z0-9][a-z0-9._-]{0,63}$`) // mirror.validName
	classPattern  = regexp.MustCompile(`^[a-z0-9][a-z0-9-]{0,31}$`)
	branchPattern = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._/-]{0,127}$`)
	shaPattern    = regexp.MustCompile(`^[0-9a-f]{40}$`)
	digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
	reasonPattern = regexp.MustCompile(`^[a-z0-9][a-z0-9._-]{0,63}$`)
)

// Client talks to Pomar's control socket (group pomarctl). PublicKey is the
// manager's result-signing key, pinned out of band: the client never asks
// the manager which key to trust.
type Client struct {
	Socket    string
	PublicKey ed25519.PublicKey
	// MaxLogBytes bounds output.log; zero is DefaultMaxLogBytes.
	MaxLogBytes int64
	// HTTP replaces the socket transport in tests.
	HTTP *http.Client
}

// Job is one CI run: `make verify RELEASE_BASE=<Base>` on commit Head of
// Mirror, in Class. The class fixes image, vCPUs, memory, time limit and
// egress; the client never names an image, a URL or a bundle.
type Job struct {
	ID     string
	Class  string
	Mirror string
	Head   string
	Base   string
	// Branch, when set, gives the guest a repository (Pomar's Source.Git): a
	// bundle of Branch and BaseBranch checked out at the commit Branch
	// resolves to, which must be Head. Empty sends Head itself as the ref and
	// the guest gets a tree with no history.
	Branch     string
	BaseBranch string
}

// Command is the argv Pomar runs in /work. The shell only redirects the log
// into the named output that the signed result binds by sha256; exec keeps
// make's exit status as the attempt's.
func (j Job) Command() []string {
	return []string{"/bin/sh", "-c", "exec make verify RELEASE_BASE=" + j.Base + " >/pomar/outputs/" + LogName + " 2>&1"}
}

func (j Job) baseBranch() string {
	if j.BaseBranch == "" {
		return DefaultBaseBranch
	}
	return j.BaseBranch
}

// source is Pomar's manager.Source as this job sends it.
func (j Job) source() *wireSource {
	if j.Branch == "" {
		return &wireSource{Mirror: j.Mirror, Ref: j.Head}
	}
	return &wireSource{Mirror: j.Mirror, Ref: j.Branch, Git: true, Base: j.baseBranch()}
}

// Validate refuses a job before any request is made.
func (j Job) Validate() error {
	if !idPattern.MatchString(j.ID) || !classPattern.MatchString(j.Class) || !mirrorPattern.MatchString(j.Mirror) || strings.Contains(j.Mirror, "..") {
		return ErrStartInvalid
	}
	if !shaPattern.MatchString(j.Head) || !shaPattern.MatchString(j.Base) || j.Head == j.Base {
		return ErrStartInvalid
	}
	if j.Branch == "" {
		if j.BaseBranch != "" {
			return ErrStartInvalid
		}
		return nil
	}
	if !validBranch(j.Branch) || !validBranch(j.baseBranch()) {
		return ErrStartInvalid
	}
	return nil
}

func validBranch(b string) bool {
	return branchPattern.MatchString(b) && !strings.Contains(b, "..") && !strings.Contains(b, "//") &&
		!strings.HasSuffix(b, "/") && !strings.HasSuffix(b, ".") && !strings.HasSuffix(b, ".lock") && !shaPattern.MatchString(b)
}

// wireSource and startRequest mirror manager.Source and manager.StartRequest.
type wireSource struct {
	Mirror   string `json:"mirror"`
	Ref      string `json:"ref"`
	Git      bool   `json:"git,omitempty"`
	Base     string `json:"base,omitempty"`
	ReadOnly bool   `json:"readonly,omitempty"`
}

type startRequest struct {
	ID      string      `json:"id"`
	Command []string    `json:"command"`
	Source  *wireSource `json:"source,omitempty"`
	Class   string      `json:"class,omitempty"`
	Outputs []string    `json:"outputs,omitempty"`
}

// PinnedSource mirrors manager.PinnedSource: the ref asked for and the
// commit Pomar pinned it to at admission.
type PinnedSource struct {
	Mirror string `json:"mirror"`
	Ref    string `json:"ref"`
	SHA    string `json:"sha"`
	Git    bool   `json:"git,omitempty"`
	Base   string `json:"base,omitempty"`
}

// ClassRef is the name of Pomar's capacity.Class, the part the client binds.
type ClassRef struct {
	Name string `json:"name"`
}

// OutputRecord mirrors manager.OutputRecord.
type OutputRecord struct {
	Name   string `json:"name"`
	Status string `json:"status"`
	Bytes  int64  `json:"bytes,omitempty"`
	SHA256 string `json:"sha256,omitempty"`
}

// Attempt is the part of manager.Entry the controller reads. It is progress
// only; nothing in it is evidence until Result verifies the signed document.
type Attempt struct {
	Attempt       string        `json:"attempt"`
	Command       []string      `json:"command"`
	State         string        `json:"state"`
	Reason        string        `json:"reason,omitempty"`
	ExitCode      *int          `json:"exit_code,omitempty"`
	Class         ClassRef      `json:"class"`
	Source        *PinnedSource `json:"source,omitempty"`
	HostCondition string        `json:"host_condition,omitempty"`
	OutputNames   []string      `json:"output_names,omitempty"`
	// Resumed is set when Start found the attempt already there (409).
	Resumed bool `json:"-"`
}

// Terminal is manager.Entry.Terminal.
func (a Attempt) Terminal() bool {
	switch a.State {
	case "exited", "stopped", "failed", "lost":
		return true
	}
	return false
}

// VerifiedResult exists only after the signature, the bindings and the log
// digest have all been checked.
type VerifiedResult struct {
	Attempt       string
	Class         string
	Mirror        string
	Head          string
	Base          string
	State         string
	ExitCode      *int
	Reason        string
	HostCondition string
	// Document is the exact canonical bytes the signature covers.
	Document  []byte
	Signature []byte
	KeyID     string
	// Log is output.log as copied out; LogStatus is Pomar's output status
	// ("ok", or why there is none for an attempt that did not exit).
	Log       []byte
	LogSHA256 string
	LogStatus string
}

// Passed is a clean exit 0 with no host condition.
func (r VerifiedResult) Passed() bool {
	return r.State == "exited" && r.ExitCode != nil && *r.ExitCode == 0 && r.HostCondition == ""
}

func (c Client) logLimit() (int64, error) {
	if c.MaxLogBytes == 0 {
		return DefaultMaxLogBytes, nil
	}
	if c.MaxLogBytes < 1 || c.MaxLogBytes > maxLogBound {
		return 0, ErrLogBoundInvalid
	}
	return c.MaxLogBytes, nil
}

// checkSocket refuses a relative path and the owner's socket: the controller
// reaches Pomar only through the control socket's group.
func (c Client) checkSocket() error {
	if c.HTTP != nil && c.Socket == "" {
		return nil
	}
	if c.Socket == "" || !filepath.IsAbs(c.Socket) || filepath.Clean(c.Socket) != c.Socket || filepath.Base(c.Socket) == ownerSocketName {
		return ErrSocketRefused
	}
	return nil
}

func (c Client) client() *http.Client {
	if c.HTTP != nil {
		return c.HTTP
	}
	socket := c.Socket
	// No overall timeout: a start blocks while the manager syncs its mirror.
	// The caller's context bounds every exchange.
	return &http.Client{
		Transport: &http.Transport{
			DisableKeepAlives: true,
			DialContext: func(ctx context.Context, _, _ string) (net.Conn, error) {
				return (&net.Dialer{}).DialContext(ctx, "unix", socket)
			},
		},
		CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse },
	}
}

type reply struct {
	status int
	header http.Header
	body   []byte
}

// exchange sends one request and reads at most limit bytes of the reply.
func (c Client) exchange(ctx context.Context, method, path string, body any, limit int64) (reply, error) {
	if err := c.checkSocket(); err != nil {
		return reply{}, err
	}
	var reader io.Reader
	if body != nil {
		b, err := json.Marshal(body)
		if err != nil {
			return reply{}, ErrStartInvalid
		}
		reader = bytes.NewReader(b)
	}
	req, err := http.NewRequestWithContext(ctx, method, "http://pomar"+path, reader)
	if err != nil {
		return reply{}, ErrUnavailable
	}
	if body != nil {
		req.Header.Set("Content-Type", "application/json")
	}
	res, err := c.client().Do(req)
	if err != nil {
		if ctx.Err() != nil {
			return reply{}, ctx.Err()
		}
		return reply{}, ErrUnavailable
	}
	defer res.Body.Close()
	b, err := io.ReadAll(io.LimitReader(res.Body, limit+1))
	if err != nil {
		return reply{}, ErrUnavailable
	}
	if int64(len(b)) > limit {
		return reply{}, ErrResponseInvalid
	}
	return reply{status: res.StatusCode, header: res.Header, body: b}, nil
}

func httpError(status int) error { return fmt.Errorf("pomar.http_%d", status) }

// Start submits the job. A 409 means the attempt ID is taken: when the
// existing attempt is this job, Start resumes it; otherwise it refuses.
func (c Client) Start(ctx context.Context, job Job) (Attempt, error) {
	if err := job.Validate(); err != nil {
		return Attempt{}, err
	}
	if err := c.checkSocket(); err != nil {
		return Attempt{}, err
	}
	req := startRequest{ID: job.ID, Command: job.Command(), Source: job.source(), Class: job.Class, Outputs: []string{LogName}}
	r, err := c.exchange(ctx, http.MethodPost, "/v1/attempts", req, maxReplyBytes)
	if err != nil {
		return Attempt{}, err
	}
	switch r.status {
	case http.StatusCreated:
		var a Attempt
		if json.Unmarshal(r.body, &a) != nil {
			return Attempt{}, ErrResponseInvalid
		}
		if !job.admitted(a) {
			return a, ErrStartBindingMismatch
		}
		return a, nil
	case http.StatusConflict:
		a, err := c.Get(ctx, job.ID)
		if err != nil {
			return Attempt{}, err
		}
		if !job.admitted(a) {
			return Attempt{}, ErrStartConflict
		}
		a.Resumed = true
		return a, nil
	case http.StatusServiceUnavailable:
		var refusal struct {
			Reason string `json:"reason"`
		}
		_ = json.Unmarshal(r.body, &refusal)
		if !reasonPattern.MatchString(refusal.Reason) {
			refusal.Reason = "unknown"
		}
		return Attempt{}, &CapacityError{Reason: refusal.Reason}
	case http.StatusBadRequest:
		return Attempt{}, ErrStartRefused
	}
	return Attempt{}, httpError(r.status)
}

// admitted reports whether an attempt entry is this job as Pomar admitted
// it. The pinned SHA may be absent only while Pomar has not written it.
func (j Job) admitted(a Attempt) bool {
	src := j.source()
	if a.Attempt != j.ID || a.Class.Name != j.Class || !slices.Equal(a.Command, j.Command()) || a.Source == nil {
		return false
	}
	s := a.Source
	if s.Mirror != src.Mirror || s.Ref != src.Ref || s.Git != src.Git || s.SHA != j.Head {
		return false
	}
	return !src.Git || s.Base == src.Base
}

// Get finds one attempt in GET /v1/attempts, the only read of an attempt
// the control socket serves.
func (c Client) Get(ctx context.Context, id string) (Attempt, error) {
	if !idPattern.MatchString(id) {
		return Attempt{}, ErrStartInvalid
	}
	r, err := c.exchange(ctx, http.MethodGet, "/v1/attempts", nil, maxListBytes)
	if err != nil {
		return Attempt{}, err
	}
	if r.status != http.StatusOK {
		return Attempt{}, httpError(r.status)
	}
	var list []Attempt
	if json.Unmarshal(r.body, &list) != nil {
		return Attempt{}, ErrResponseInvalid
	}
	for _, a := range list {
		if a.Attempt == id {
			return a, nil
		}
	}
	return Attempt{}, ErrAttemptNotFound
}

// Wait polls until the attempt is terminal or ctx ends.
func (c Client) Wait(ctx context.Context, id string, poll time.Duration) (Attempt, error) {
	if poll <= 0 {
		poll = defaultPoll
	}
	for {
		a, err := c.Get(ctx, id)
		if err != nil {
			return Attempt{}, err
		}
		if a.Terminal() {
			return a, nil
		}
		timer := time.NewTimer(poll)
		select {
		case <-ctx.Done():
			timer.Stop()
			return Attempt{}, ctx.Err()
		case <-timer.C:
		}
	}
}

// Stop asks Pomar to stop a live attempt (a control-socket route).
func (c Client) Stop(ctx context.Context, id string) (Attempt, error) {
	if !idPattern.MatchString(id) {
		return Attempt{}, ErrStartInvalid
	}
	r, err := c.exchange(ctx, http.MethodPost, "/v1/attempts/"+id+"/stop", nil, maxReplyBytes)
	if err != nil {
		return Attempt{}, err
	}
	if r.status != http.StatusOK {
		return Attempt{}, httpError(r.status)
	}
	var a Attempt
	if json.Unmarshal(r.body, &a) != nil {
		return Attempt{}, ErrResponseInvalid
	}
	return a, nil
}

// resultReply mirrors manager.ResultReply.
type resultReply struct {
	Result    json.RawMessage `json:"result"`
	Signature string          `json:"signature,omitempty"`
	KeyID     string          `json:"key_id,omitempty"`
}

// resultDoc is the part of manager.resultDoc the controller binds.
type resultDoc struct {
	Schema        string         `json:"schema"`
	Attempt       string         `json:"attempt"`
	Command       []string       `json:"command"`
	CommandSHA256 string         `json:"command_sha256"`
	State         string         `json:"state"`
	ExitCode      *int           `json:"exit_code"`
	HostCondition string         `json:"host_condition"`
	Reason        string         `json:"reason"`
	Class         ClassRef       `json:"class"`
	Host          string         `json:"host"`
	Mirror        string         `json:"mirror"`
	Ref           string         `json:"ref"`
	SHA           string         `json:"sha"`
	Git           bool           `json:"git"`
	ReleaseBase   string         `json:"release_base"`
	Outputs       []OutputRecord `json:"outputs"`
}

// Result fetches the attempt's signed result and its log, and returns them
// only when the signature verifies against the pinned key, the document
// binds this job, and the log's sha256 is the signed one.
func (c Client) Result(ctx context.Context, job Job) (VerifiedResult, error) {
	if err := job.Validate(); err != nil {
		return VerifiedResult{}, err
	}
	if len(c.PublicKey) != ed25519.PublicKeySize {
		return VerifiedResult{}, ErrPublicKeyInvalid
	}
	limit, err := c.logLimit()
	if err != nil {
		return VerifiedResult{}, err
	}
	r, err := c.exchange(ctx, http.MethodGet, "/v1/attempts/"+job.ID+"/result", nil, maxReplyBytes)
	if err != nil {
		return VerifiedResult{}, err
	}
	switch r.status {
	case http.StatusOK:
	case http.StatusNotFound:
		return VerifiedResult{}, ErrResultNotReady
	default:
		return VerifiedResult{}, httpError(r.status)
	}
	var rep resultReply
	if json.Unmarshal(r.body, &rep) != nil || len(rep.Result) == 0 {
		return VerifiedResult{}, ErrResponseInvalid
	}
	if rep.Signature == "" {
		return VerifiedResult{}, ErrResultUnsigned
	}
	sig, err := base64.StdEncoding.DecodeString(rep.Signature)
	if err != nil || len(sig) != ed25519.SignatureSize {
		return VerifiedResult{}, ErrResultSignatureInvalid
	}
	keyID := KeyID(c.PublicKey)
	if rep.KeyID != "" && rep.KeyID != keyID {
		return VerifiedResult{}, ErrResultSignatureInvalid
	}
	signed, err := canonical(rep.Result)
	if err != nil {
		return VerifiedResult{}, ErrResponseInvalid
	}
	if !ed25519.Verify(c.PublicKey, signed, sig) {
		return VerifiedResult{}, ErrResultSignatureInvalid
	}
	// Everything below reads the verified bytes, never the reply.
	var doc resultDoc
	if json.Unmarshal(signed, &doc) != nil {
		return VerifiedResult{}, ErrResultBindingMismatch
	}
	if err := job.bound(doc, keyID); err != nil {
		return VerifiedResult{}, err
	}
	out := VerifiedResult{
		Attempt: doc.Attempt, Class: doc.Class.Name, Mirror: doc.Mirror, Head: doc.SHA, Base: job.Base,
		State: doc.State, ExitCode: doc.ExitCode, Reason: doc.Reason, HostCondition: doc.HostCondition,
		Document: signed, Signature: sig, KeyID: keyID,
	}
	var log *OutputRecord
	for i := range doc.Outputs {
		if doc.Outputs[i].Name == LogName {
			if log != nil {
				return VerifiedResult{}, ErrResultBindingMismatch
			}
			log = &doc.Outputs[i]
		}
	}
	if log == nil {
		return VerifiedResult{}, ErrResultBindingMismatch
	}
	out.LogStatus = log.Status
	if log.Status != "ok" {
		// Only an attempt that did not exit may end without its log: an exit
		// code with no log is not evidence.
		if doc.State == "exited" {
			return VerifiedResult{}, ErrOutputMissing
		}
		return out, nil
	}
	if !digestPattern.MatchString(log.SHA256) || log.Bytes < 0 {
		return VerifiedResult{}, ErrResultBindingMismatch
	}
	if log.Bytes > limit {
		return VerifiedResult{}, ErrOutputLimit
	}
	body, err := c.fetchLog(ctx, job.ID, log.SHA256, limit)
	if err != nil {
		return VerifiedResult{}, err
	}
	if int64(len(body)) != log.Bytes {
		return VerifiedResult{}, ErrOutputDigestMismatch
	}
	out.Log, out.LogSHA256 = body, log.SHA256
	return out, nil
}

// bound checks that the verified document is this job's attempt: its ID,
// class, mirror, pinned head, base (in the signed command, and as the
// bundle's base branch), the signing key, and a terminal state.
func (j Job) bound(doc resultDoc, keyID string) error {
	src := j.source()
	cmd := j.Command()
	switch {
	case doc.Schema != ResultSchema, doc.Attempt != j.ID, doc.Class.Name != j.Class, doc.Host != keyID:
		return ErrResultBindingMismatch
	case doc.Mirror != j.Mirror, doc.SHA != j.Head, doc.Ref != src.Ref, doc.Git != src.Git, doc.ReleaseBase != src.Base:
		return ErrResultBindingMismatch
	case !slices.Equal(doc.Command, cmd), doc.CommandSHA256 != commandHash(cmd):
		return ErrResultBindingMismatch
	}
	switch doc.State {
	case "exited":
		if doc.ExitCode == nil {
			return ErrResultBindingMismatch
		}
	case "stopped", "failed", "lost":
	default:
		return ErrResultBindingMismatch
	}
	return nil
}

// fetchLog reads output.log, at most limit bytes, and checks it against the
// signed digest, never against the header alone.
func (c Client) fetchLog(ctx context.Context, id, want string, limit int64) ([]byte, error) {
	r, err := c.exchange(ctx, http.MethodGet, "/v1/attempts/"+id+"/outputs/"+LogName, nil, limit)
	if errors.Is(err, ErrResponseInvalid) {
		return nil, ErrOutputLimit
	}
	if err != nil {
		return nil, err
	}
	if r.status == http.StatusNotFound {
		return nil, ErrOutputMissing
	}
	if r.status != http.StatusOK {
		return nil, httpError(r.status)
	}
	if r.header.Get(sha256Header) != want {
		return nil, ErrOutputDigestMismatch
	}
	sum := sha256.Sum256(r.body)
	if hex.EncodeToString(sum[:]) != want {
		return nil, ErrOutputDigestMismatch
	}
	return r.body, nil
}

// Run starts the job (or resumes it), waits for its end and returns the
// verified result. Pomar marks an attempt terminal just before it writes the
// result, so a missing result is retried until ctx ends.
func (c Client) Run(ctx context.Context, job Job, poll time.Duration) (VerifiedResult, error) {
	if poll <= 0 {
		poll = defaultPoll
	}
	if _, err := c.Start(ctx, job); err != nil {
		return VerifiedResult{}, err
	}
	if _, err := c.Wait(ctx, job.ID, poll); err != nil {
		return VerifiedResult{}, err
	}
	for {
		res, err := c.Result(ctx, job)
		if !errors.Is(err, ErrResultNotReady) {
			return res, err
		}
		timer := time.NewTimer(poll)
		select {
		case <-ctx.Done():
			timer.Stop()
			return VerifiedResult{}, ctx.Err()
		case <-timer.C:
		}
	}
}

// KeyID is Pomar's result.KeyID: the hex sha256 of the public key, which the
// signed document records as its host.
func KeyID(pub ed25519.PublicKey) string {
	h := sha256.Sum256(pub)
	return hex.EncodeToString(h[:])
}

// commandHash is Pomar's manager.CommandHash.
func commandHash(command []string) string {
	b, _ := json.Marshal(command)
	h := sha256.Sum256(b)
	return hex.EncodeToString(h[:])
}

// canonical re-encodes a served result document as Pomar's result.Canonical
// wrote it: sorted keys, numbers as written, no HTML escaping, no trailing
// newline. Pomar serves the document through a json.Encoder that escapes
// <, > and & inside it, so json.Compact alone (what `pomar result verify`
// does) cannot recover the signed bytes of a command with a redirect.
// Re-encoding changes only the encoding: any change to a value still fails.
func canonical(raw []byte) ([]byte, error) {
	dec := json.NewDecoder(bytes.NewReader(raw))
	dec.UseNumber()
	var v map[string]any
	if err := dec.Decode(&v); err != nil || v == nil {
		return nil, ErrResponseInvalid
	}
	if _, err := dec.Token(); err != io.EOF {
		return nil, ErrResponseInvalid
	}
	var buf bytes.Buffer
	enc := json.NewEncoder(&buf)
	enc.SetEscapeHTML(false)
	if err := enc.Encode(v); err != nil {
		return nil, ErrResponseInvalid
	}
	return bytes.TrimRight(buf.Bytes(), "\n"), nil
}

// ParsePublicKey decodes a pinned key as `pomar attempt signing-key` prints
// it (base64 of the raw 32-byte ed25519 key).
func ParsePublicKey(b64 string) (ed25519.PublicKey, error) {
	b, err := base64.StdEncoding.DecodeString(strings.TrimSpace(b64))
	if err != nil || len(b) != ed25519.PublicKeySize {
		return nil, ErrPublicKeyInvalid
	}
	return ed25519.PublicKey(b), nil
}
