package selfdeploy

import (
	"context"
	"encoding/json"
	"errors"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/localci"
)

// Trigger is where deployable commits come from and how they are built
// (R-31b). The controller that holds the App binding records deployable
// commits; the deploy job reads only those records and local stores, so it
// holds no provider credential.
type Trigger struct {
	// DeployableDir is the org controller's server-ci/deployable directory.
	DeployableDir string `json:"deployable_dir"`
	// SourceMirror is the org controller's persistent mirror, which already
	// holds every attested main commit; the build checkout fetches from it
	// locally.
	SourceMirror string `json:"source_mirror"`
	// BuildRoot is the local-ci store whose installed plan builds and
	// qualifies the runtime on zeoci, pinned by digest.
	BuildRoot       string                   `json:"build_root"`
	BuildPlanID     string                   `json:"build_plan_id"`
	BuildPlanDigest string                   `json:"build_plan_digest"`
	Retirement      localci.RetirementHelper `json:"retirement_helper"`
}

func (t Trigger) Validate() error {
	if !filepath.IsAbs(t.DeployableDir) || !filepath.IsAbs(t.SourceMirror) || !filepath.IsAbs(t.BuildRoot) || t.BuildPlanID == "" || !digestHex.MatchString(t.BuildPlanDigest) || !filepath.IsAbs(t.Retirement.Binary) || !digestHex.MatchString(t.Retirement.SHA256) {
		return errors.New("selfdeploy.trigger_invalid")
	}
	return nil
}

// deployable mirrors delivery.ServerDeployable's fields this job reads.
type deployable struct {
	Schema      string    `json:"schema"`
	Commit      string    `json:"commit"`
	PullRequest int       `json:"pull_request"`
	RecordedAt  time.Time `json:"recorded_at"`
}

// Builder produces a qualified binary for commit and its sha256. Each attempt
// is a fresh qualification request.
type Builder interface {
	// It also returns logSum, the digest of the log-proven build the binary
	// was signed from (R-31b's binding).
	Build(ctx context.Context, commit string, attempt int) (binary, sum, logSum string, err error)
}

// Watcher runs one trigger pass at a time.
type Watcher struct {
	Engine  Engine
	Trigger Trigger
	Builder Builder
	// Probe records each slot's first privacy grant at its first healthy
	// cycle (R-31 amendment 2).
	Probe Probe
}

// ArtifactPath is the binary the build plan must produce and log.
const ArtifactPath = "bin/zeo-darwin-arm64"

// Pass deploys the newest deployable commit, if it is not already deployed,
// stopped or frozen. Only the newest counts: an older record is superseded by
// a newer merge and never deployed after it.
func (w Watcher) Pass(ctx context.Context) (string, error) {
	state := w.Engine.Config.StateRoot
	if _, err := os.Lstat(filepath.Join(state, "FREEZE")); err == nil {
		return "frozen", nil
	}
	if w.Probe != nil {
		if _, err := w.Engine.RecordGrants(ctx, w.Probe); err != nil {
			return "", err
		}
	}
	newest, err := newestDeployable(w.Trigger.DeployableDir)
	if err != nil || newest.Commit == "" {
		return "idle", err
	}
	if _, err := os.Stat(w.deployedPath(newest.Commit)); err == nil {
		return "current", nil
	}
	failures, err := w.Engine.failures(newest.Commit)
	if err != nil {
		return "", err
	}
	if failures >= FailuresBeforeStop {
		return "stopped", nil
	}
	// Waiting on a first grant is checked before building, so no build is
	// spent on a deploy that could not start.
	if waiting := w.Engine.ungranted(newest.Commit); len(waiting) > 0 {
		return "waiting_on_grant", nil
	}
	_ = w.Engine.event("deploy.building", newest.Commit, map[string]string{"pull_request": strconv.Itoa(newest.PullRequest)})
	binary, sum, logSum, err := w.Builder.Build(ctx, newest.Commit, failures+1)
	if errors.Is(err, ErrSigningDeferred) {
		// A locked keychain is not a failed deploy: record it and retry the
		// signing on the next pass (ZEO-RT-SOW-13).
		_ = w.Engine.event("deploy.deferred", newest.Commit, map[string]string{"reason": err.Error()})
		return "deferred", nil
	}
	if err != nil {
		count, cerr := w.Engine.recordFailure(newest.Commit)
		detail := map[string]string{"commit": newest.Commit, "stage": "build", "error": err.Error(), "failures_of_commit": strconv.Itoa(count)}
		_ = w.Engine.event("deploy.failed", newest.Commit, detail)
		if count >= FailuresBeforeStop {
			_ = w.Engine.notify("deploy_failed_twice", newest.Commit, detail)
		}
		return "build_failed", errors.Join(err, cerr)
	}
	if _, err := w.Engine.Deploy(ctx, newest.Commit, binary, sum, logSum); errors.Is(err, ErrWaitingOnGrant) {
		return "waiting_on_grant", nil
	} else if errors.Is(err, ErrWaitingOnDrain) {
		return "waiting_on_drain", nil
	} else if err != nil {
		return "deploy_failed", err
	}
	b, _ := json.Marshal(map[string]any{"commit": newest.Commit, "sha256": sum, "at": w.Engine.Now().UTC()})
	if err := os.MkdirAll(filepath.Dir(w.deployedPath(newest.Commit)), 0700); err != nil {
		return "", err
	}
	return "deployed", os.WriteFile(w.deployedPath(newest.Commit), b, 0600)
}

func (w Watcher) deployedPath(commit string) string {
	return filepath.Join(w.Engine.Config.StateRoot, "deployed", commit+".json")
}

func newestDeployable(dir string) (deployable, error) {
	entries, err := os.ReadDir(dir)
	if errors.Is(err, os.ErrNotExist) {
		return deployable{}, nil
	}
	if err != nil {
		return deployable{}, err
	}
	var all []deployable
	for _, e := range entries {
		if e.IsDir() || filepath.Ext(e.Name()) != ".json" {
			continue
		}
		b, err := os.ReadFile(filepath.Join(dir, e.Name()))
		if err != nil {
			return deployable{}, err
		}
		var d deployable
		if err := json.Unmarshal(b, &d); err != nil || d.Schema != "zeo.ci-deployable/v1" || !shaPattern.MatchString(d.Commit) || e.Name() != d.Commit+".json" || d.RecordedAt.IsZero() {
			return deployable{}, errors.New("selfdeploy.deployable_invalid")
		}
		all = append(all, d)
	}
	if len(all) == 0 {
		return deployable{}, nil
	}
	sort.Slice(all, func(i, j int) bool { return all[i].RecordedAt.Before(all[j].RecordedAt) })
	return all[len(all)-1], nil
}

// Signer signs a binary in place with the pinned identity, and verifies.
type Signer interface {
	Sign(ctx context.Context, path string, s Signing) error
	// Strip removes the signature from path in place (a scratch copy).
	Strip(ctx context.Context, path string) error
	Verifier
}

// HostBuilder builds commit with the pinned build plan on zeoci. It stages
// the commit in the plan's checkout from the controller's mirror, qualifies
// it, copies the binary out of the guest before retiring the job, and proves
// the binary is the one the signed log recorded. It then signs a copy with
// the pinned identity (ZEO-RT-SOW-13) and returns the signed binary.
type HostBuilder struct {
	Trigger   Trigger
	StateRoot string
	Signing   Signing
	Signer    Signer
	// Same compares the stripped binaries; nil means SameExceptSignature.
	Same func(a, b []byte) error
	// LoggedDigest reads the digest a qualification request's signed log
	// records for the build; nil means the build store's.
	LoggedDigest func(request string) (string, error)
	// Source, when set, is a local repository to take the commit from instead
	// of the controller's mirror: a manual build of a commit the mirror has
	// not recorded (a merge the org CI could not qualify, ZEO-RT-SOW-33).
	Source string
}

// unsignedRecord remembers a log-proven build, so a deferred signing retries
// without building again.
type unsignedRecord struct {
	Commit  string `json:"commit"`
	Request string `json:"request"`
	SHA256  string `json:"sha256"`
}

func (b HostBuilder) Build(ctx context.Context, commit string, attempt int) (string, string, string, error) {
	record, err := b.Unsigned(ctx, commit, attempt)
	if err != nil {
		return "", "", "", err
	}
	dir := filepath.Join(b.StateRoot, "builds", commit)
	signed, sum, err := b.sign(ctx, dir, filepath.Join(dir, "unsigned", "zeo-darwin-arm64"), record)
	return signed, sum, record.SHA256, err
}

// UnsignedBuild is a log-proven build of a commit, staged in the builder's
// layout (builds/<commit>/unsigned).
type UnsignedBuild = unsignedRecord

// Unsigned returns the log-proven build of commit: the staged one, bound to
// its signed log again, or a new build on zeoci. It never signs.
func (b HostBuilder) Unsigned(ctx context.Context, commit string, attempt int) (unsignedRecord, error) {
	dir := filepath.Join(b.StateRoot, "builds", commit)
	unsigned := filepath.Join(dir, "unsigned", "zeo-darwin-arm64")
	var record unsignedRecord
	if raw, err := os.ReadFile(filepath.Join(dir, "unsigned.json")); err == nil && json.Unmarshal(raw, &record) == nil && record.Commit == commit {
		if got, err := fileDigest(unsigned); err != nil || got != record.SHA256 {
			return record, errors.New("selfdeploy.unsigned_build_changed")
		}
		// A reused build is bound to the signed log again, not only to its
		// own record (R-31b binding, item 1).
		if logged, err := b.logged(record.Request); err != nil || logged != record.SHA256 {
			return record, errors.New("selfdeploy.log_binding_lost")
		}
		return record, nil
	}
	sum, request, err := b.build(ctx, commit, attempt, unsigned)
	if err != nil {
		return record, err
	}
	record = unsignedRecord{Commit: commit, Request: request, SHA256: sum}
	raw, _ := json.Marshal(record)
	return record, os.WriteFile(filepath.Join(dir, "unsigned.json"), raw, 0600)
}

func (b HostBuilder) logged(request string) (string, error) {
	if b.LoggedDigest != nil {
		return b.LoggedDigest(request)
	}
	return localci.Store{Root: b.Trigger.BuildRoot}.LoggedArtifactDigest(request, ArtifactPath)
}

// sign copies the log-proven unsigned build, signs the copy, verifies it
// against the pinned requirement, and records both digests.
func (b HostBuilder) sign(ctx context.Context, dir, unsigned string, record unsignedRecord) (string, string, error) {
	signed := filepath.Join(dir, "signed", "zeo-darwin-arm64")
	if err := os.MkdirAll(filepath.Dir(signed), 0700); err != nil {
		return "", "", err
	}
	os.Remove(signed)
	if err := copyFile(unsigned, signed, record.SHA256); err != nil {
		return "", "", err
	}
	if err := b.Signer.Sign(ctx, signed, b.Signing); err != nil {
		return "", "", err
	}
	if err := b.Signer.Verify(ctx, signed, b.Signing.Requirement); err != nil {
		return "", "", err
	}
	sum, err := fileDigest(signed)
	if err != nil {
		return "", "", err
	}
	if err := b.bind(ctx, dir, unsigned, record.SHA256, signed, sum); err != nil {
		return "", "", err
	}
	raw, _ := json.Marshal(map[string]string{"commit": record.Commit, "request": record.Request, "unsigned_sha256": record.SHA256, "signed_sha256": sum, "identity": b.Signing.Identity, "requirement": b.Signing.Requirement, "stripped_equal": "true"})
	return signed, sum, os.WriteFile(filepath.Join(dir, "signing.json"), raw, 0600)
}

// bind proves the signed bytes are the log-proven build with only its
// signature changed: both are stripped on scratch copies and must be
// identical apart from __LINKEDIT vmsize (R-31 amendment 2, SOW-16).
func (b HostBuilder) bind(ctx context.Context, dir, unsigned, unsignedSum, signed, signedSum string) error {
	scratch := filepath.Join(dir, "strip")
	if err := os.MkdirAll(scratch, 0700); err != nil {
		return err
	}
	u, s := filepath.Join(scratch, "unsigned"), filepath.Join(scratch, "signed")
	os.Remove(u)
	os.Remove(s)
	defer os.Remove(u)
	defer os.Remove(s)
	if err := copyFile(unsigned, u, unsignedSum); err != nil {
		return err
	}
	if err := copyFile(signed, s, signedSum); err != nil {
		return err
	}
	if err := b.Signer.Strip(ctx, u); err != nil {
		return err
	}
	if err := b.Signer.Strip(ctx, s); err != nil {
		return err
	}
	ub, err := os.ReadFile(u)
	if err != nil {
		return err
	}
	sb, err := os.ReadFile(s)
	if err != nil {
		return err
	}
	same := b.Same
	if same == nil {
		same = SameExceptSignature
	}
	return same(ub, sb)
}

// build qualifies and builds commit on zeoci and extracts the log-proven
// binary to dest. It returns its digest and the qualification request.
func (b HostBuilder) build(ctx context.Context, commit string, attempt int, dest string) (string, string, error) {
	store := localci.Store{Root: b.Trigger.BuildRoot}
	plan, err := store.Plan(b.Trigger.BuildPlanID)
	if err != nil {
		return "", "", err
	}
	if localci.Digest(plan) != b.Trigger.BuildPlanDigest {
		return "", "", errors.New("selfdeploy.build_plan_changed")
	}
	var base string
	if b.Source != "" {
		base, err = StageSourceFrom(ctx, plan.RepositoryPath, b.Source, commit, commit)
	} else {
		base, err = StageSource(ctx, plan.RepositoryPath, b.Trigger.SourceMirror, commit)
	}
	if err != nil {
		return "", "", err
	}
	request, err := store.Prepare(ctx, plan.ID, commit, base, "deploy"+strconv.Itoa(attempt))
	if err != nil {
		return "", "", err
	}
	receipt, err := store.Run(ctx, request.ID)
	if err != nil {
		return "", "", err
	}
	if receipt.State != "PASSED" {
		return "", "", errors.New("selfdeploy.build_not_passed")
	}
	if err := os.MkdirAll(filepath.Dir(dest), 0700); err != nil {
		return "", "", err
	}
	os.Remove(dest)
	sum, extractErr := store.ExtractArtifact(ctx, request.ID, ArtifactPath, dest, 256<<20)
	// The guest job is retired either way; the signed log and receipt stay.
	if _, err := store.RetireWithHelper(ctx, request.ID, b.Trigger.Retirement); err != nil {
		return "", "", errors.Join(extractErr, err)
	}
	if extractErr != nil {
		return "", "", extractErr
	}
	return sum, request.ID, nil
}

// StageSource puts commit, fetched from the local mirror, in checkout as a
// detached, clean HEAD and returns its first parent as the build's base.
func StageSource(ctx context.Context, checkout, mirror, commit string) (string, error) {
	return StageSourceFrom(ctx, checkout, mirror, "refs/zeo/seen/"+commit, commit)
}

// StageSourceFrom is StageSource from any local repository and ref.
func StageSourceFrom(ctx context.Context, checkout, repository, ref, commit string) (string, error) {
	if !shaPattern.MatchString(commit) {
		return "", errors.New("selfdeploy.commit_invalid")
	}
	if status, err := gitOut(ctx, checkout, "status", "--porcelain", "--untracked-files=all"); err != nil || status != "" {
		return "", errors.New("selfdeploy.build_checkout_not_clean")
	}
	// The mirror keeps every attested commit referenced under refs/zeo/seen/.
	if _, err := gitOut(ctx, checkout, "-c", "core.hooksPath=/dev/null", "fetch", "--no-tags", "--no-write-fetch-head", "--quiet", repository, ref); err != nil {
		return "", errors.New("selfdeploy.source_unavailable")
	}
	if got, err := gitOut(ctx, checkout, "rev-parse", "--verify", "--quiet", commit+"^{commit}"); err != nil || got != commit {
		return "", errors.New("selfdeploy.source_unavailable")
	}
	if _, err := gitOut(ctx, checkout, "-c", "core.hooksPath=/dev/null", "checkout", "--quiet", "--detach", commit); err != nil {
		return "", errors.New("selfdeploy.build_checkout_failed")
	}
	base, err := gitOut(ctx, checkout, "rev-parse", "--verify", "--quiet", commit+"^1")
	if err != nil || !shaPattern.MatchString(base) {
		return "", errors.New("selfdeploy.source_base_missing")
	}
	return base, nil
}

func gitOut(ctx context.Context, dir string, args ...string) (string, error) {
	c, cancel := context.WithTimeout(ctx, 5*time.Minute)
	defer cancel()
	cmd := exec.CommandContext(c, "git", append([]string{"-C", dir}, args...)...)
	cmd.Env = append(os.Environ(), "GIT_TERMINAL_PROMPT=0")
	out, err := cmd.Output()
	return strings.TrimSpace(string(out)), err
}
