## Self-contained implementation packet — Part 04/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S022 — `internal/seatprofile/profile_test.go` — lines 1–233, segment 1/1

Full-file SHA-256: `4a0cc31c3545f011bd9a9dbcc55370e6acf7491862684f3ba6b87d144c55bd4f`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package seatprofile

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func fixture(t *testing.T) (Loaded, string) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0o700); err != nil {
		t.Fatal(err)
	}
	file := func(name, body string, mode os.FileMode) FileReference {
		path := filepath.Join(root, name)
		if err := os.WriteFile(path, []byte(body), mode); err != nil {
			t.Fatal(err)
		}
		if err := os.Chmod(path, mode); err != nil {
			t.Fatal(err)
		}
		return FileReference{Path: path, SHA256: digest([]byte(body))}
	}
	git, err := exec.LookPath("git")
	if err != nil {
		t.Fatal(err)
	}
	// Prefer the system installation: a package-manager prefix may deliberately
	// have group-writable ancestors and is correctly refused by production policy.
	if _, err := os.Stat("/usr/bin/git"); err == nil {
		git = "/usr/bin/git"
	}
	git, err = filepath.EvalSymlinks(git)
	if err != nil {
		t.Fatal(err)
	}
	gitBytes, err := os.ReadFile(git)
	if err != nil {
		t.Fatal(err)
	}
	p := Profile{
		Schema: Schema, ID: "review-profile", Seat: "review", Enabled: true,
		Account: "expected-account", AccountID: 42, Home: root, GHDirectory: root,
		GHFiles: []FileReference{file("hosts.yml", "fixture-provider-store", 0o600), file("config.yml", "fixture-provider-config", 0o600)},
		GH:      file("gh", "#!/bin/sh\nexit 0\n", 0o700), SSH: file("ssh", "#!/bin/sh\nexit 0\n", 0o700),
		Git: FileReference{Path: git, SHA256: digest(gitBytes)}, SSHKey: file("key", "fixture-key-reference", 0o600),
		KnownHosts: file("known_hosts", "fixture-known-host", 0o600), SSHRemoteHost: "github-review",
		AuthorName: "Expected Author", AuthorEmail: "42+expected-account@users.noreply.github.com", MaximumAge: 30,
	}
	data, err := json.Marshal(p)
	if err != nil {
		t.Fatal(err)
	}
	manifest := file("profile.json", string(data), 0o600)
	loaded, err := Load(manifest.Path)
	if err != nil {
		t.Fatal(err)
	}
	return loaded, manifest.Path
}

func TestEnvironmentDropsInheritedIdentityAndShellControls(t *testing.T) {
	l, _ := fixture(t)
	for _, key := range []string{"GH_TOKEN", "GITHUB_TOKEN", "SSH_AUTH_SOCK", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT", "GIT_ASKPASS", "SSH_ASKPASS", "BASH_ENV", "ZDOTDIR", "DYLD_INSERT_LIBRARIES", "HTTPS_PROXY"} {
		t.Setenv(key, "foreign-secret")
	}
	env := strings.Join(l.Profile.Environment(), "\n")
	if strings.Contains(env, "foreign-secret") {
		t.Fatal("ambient identity leaked")
	}
	for _, pair := range []string{"GH_PROMPT_DISABLED=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_AUTHOR_NAME=Expected Author", "GIT_COMMITTER_EMAIL=42+expected-account@users.noreply.github.com", "IdentityAgent=none"} {
		if !strings.Contains(env, pair) {
			t.Fatalf("missing explicit policy: %s", pair)
		}
	}
}

type verifyRunner struct {
	login string
	id    int
	code  int
	calls int
}

func (r *verifyRunner) Run(_ context.Context, _ string, args, env []string, _ string) Result {
	r.calls++
	if strings.Contains(strings.Join(env, "\n"), "foreign-secret") {
		panic("ambient secret reached child")
	}
	if args[0] == "api" {
		data, _ := json.Marshal(map[string]any{"login": r.login, "id": r.id})
		return Result{Stdout: data, Stderr: []byte("foreign-secret"), Code: r.code}
	}
	return Result{Stderr: []byte("Hi expected-account! You've successfully authenticated, but GitHub does not provide shell access.\n"), Code: 1}
}

func TestVerificationDoesNotOverclaimTransportsOrAuthority(t *testing.T) {
	l, _ := fixture(t)
	now := time.Now().UTC()
	r := &verifyRunner{login: "expected-account", id: 42}
	v, err := l.Verify(context.Background(), r, now)
	if err != nil {
		t.Fatal(err)
	}
	if r.calls != 2 || v.API != "AUTHENTICATED" || v.SSH != "AUTHENTICATED" || v.HTTPS != "UNVERIFIED" || v.Authorship != "CONFIGURED_UNVERIFIED" || v.Authority != "NONE" || !v.ExpiresAt.Equal(now.Add(30*time.Second)) {
		t.Fatalf("incorrect evidence: %+v", v)
	}
	data, _ := json.Marshal(v)
	if strings.Contains(string(data), l.Profile.Home) || strings.Contains(string(data), "foreign-secret") {
		t.Fatal("private reference or secret in receipt")
	}
}

func TestFailedAuthenticationDoesNotRetryOrExposeOutput(t *testing.T) {
	for _, r := range []*verifyRunner{{login: "other-account", id: 42}, {login: "expected-account", id: 43}, {code: 1}} {
		l, _ := fixture(t)
		_, err := l.Verify(context.Background(), r, time.Now().UTC())
		if err == nil || strings.Contains(err.Error(), "foreign-secret") || r.calls != 1 {
			t.Fatalf("failure was retried or leaked: %v calls=%d", err, r.calls)
		}
	}
}

func TestProfileDriftAndUnsafeFilesystemRefuse(t *testing.T) {
	for _, test := range []string{"disabled", "manifest-mode", "provider-mode", "provider-content", "executable-content", "symlink", "ancestor-mode"} {
		t.Run(test, func(t *testing.T) {
			l, path := fixture(t)
			switch test {
			case "disabled":
				l.Profile.Enabled = false
				if err := l.Profile.Validate(); err == nil {
					t.Fatal("disabled profile admitted")
				}
				return
			case "manifest-mode":
				if err := os.Chmod(path, 0o644); err != nil {
					t.Fatal(err)
				}
			case "provider-mode":
				if err := os.Chmod(l.Profile.GHFiles[0].Path, 0o644); err != nil {
					t.Fatal(err)
				}
			case "provider-content":
				if err := os.WriteFile(l.Profile.GHFiles[0].Path, []byte("changed"), 0o600); err != nil {
					t.Fatal(err)
				}
			case "executable-content":
				if err := os.WriteFile(l.Profile.GH.Path, []byte("changed"), 0o700); err != nil {
					t.Fatal(err)
				}
			case "symlink":
				link := filepath.Join(l.Profile.Home, "linked-profile.json")
				if err := os.Symlink(path, link); err != nil {
					t.Fatal(err)
				}
				path = link
			case "ancestor-mode":
				if err := os.Chmod(l.Profile.Home, 0o777); err != nil {
					t.Fatal(err)
				}
			}
			if _, err := Load(path); err == nil {
				t.Fatal("unsafe or changed profile admitted")
			}
		})
	}
}

func TestWorkspaceVerifiesRealGitAndRejectsOverrides(t *testing.T) {
	l, _ := fixture(t)
	root := filepath.Join(l.Profile.Home, "worktree")
	if err := os.Mkdir(root, 0o700); err != nil {
		t.Fatal(err)
	}
	runner := ExecRunner{}
	git := func(args ...string) {
		t.Helper()
		if result := runner.Run(context.Background(), l.Profile.Git.Path, args, l.Profile.Environment(), root); result.Code != 0 {
			t.Fatalf("fixture git failed: %v", args)
		}
	}
	git("init", "-b", "principal/review")
	git("commit", "--allow-empty", "-m", "Initial fixture")
	git("remote", "add", "origin", "https://github.com/example/review.git")
	w := Workspace{Path: root, Branch: "principal/review"}
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err != nil {
		t.Fatal(err)
	}
	git("config", "url.https://github.com/.insteadOf", "https://elsewhere/")
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
		t.Fatalf("rewrite not refused: %v", err)
	}
	git("config", "--unset", "url.https://github.com/.insteadOf")
	w.Branch = "principal/other"
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
		t.Fatal("wrong branch accepted")
	}
	w.Branch = "principal/review"
	if err := os.WriteFile(filepath.Join(root, "unsaved"), []byte("work"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
		t.Fatal("dirty launch accepted")
	}
}

func TestRemoteAndConfigurationRefusals(t *testing.T) {
	p := Profile{SSHRemoteHost: "github-review"}
	for _, value := range []string{"https://github.com/example/repo.git", "git@github-review:example/repo.git", "ssh://git@github.com/example/repo"} {
		if !p.allowedRemote(value) {
			t.Fatalf("valid remote refused: %s", value)
		}
	}
	for _, value := range []string{"https://token@github.com/example/repo", "https://github.com/../repo", "https://github.com/example/repo?token=secret", "https://github.com/example/%72epo", "https://evil.example/example/repo", "ext::run", "file:///tmp/repo", "git@evil.example:example/repo", "ssh://git:password@github.com/example/repo"} {
		if p.allowedRemote(value) {
			t.Fatalf("unsafe remote admitted: %s", value)
		}
	}
	for _, key := range []string{"include.path", "includeIf.gitdir:/work.path", "http.https://github.com/.extraheader", "credential.helper", "core.askpass", "core.sshcommand", "protocol.ext.allow"} {
		if p.validateGitConfig(key+"\nforeign-secret\x00") == nil {
			t.Fatalf("unsafe config admitted: %s", key)
		}
	}
}
```

### S023 — `internal/seatprofile/workspace.go` — lines 1–147, segment 1/1

Full-file SHA-256: `bd3643297bf0ed27efd8c1990a185698015a3d1435a5391f4a7837abf095934b`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package seatprofile

import (
	"context"
	"errors"
	"net/url"
	"path/filepath"
	"regexp"
	"strings"
)

var repositoryPath = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$`)

type Workspace struct {
	Path   string `json:"path"`
	Branch string `json:"branch"`
	Head   string `json:"head,omitempty"`
}

// VerifyWorkspace checks the actual checkout and local/worktree Git configuration
// with the same environment used by the child. An optional Head pins launch to a
// reviewed revision; later explicit actions may omit Head but still bind Branch.
func (p Profile) VerifyWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) error {
	if runner == nil || workspace.Branch == "" || workspace.Branch == "main" || workspace.Branch == "master" || !singleLine(workspace.Branch) {
		return errors.New("seatprofile.workspace_branch_invalid")
	}
	if err := validatePath(workspace.Path, true, false, false); err != nil {
		return errors.New("seatprofile.workspace_unsafe")
	}
	git := func(args ...string) (string, error) {
		result := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
		if result.Code != 0 {
			return "", errors.New("seatprofile.workspace_query_failed")
		}
		return string(result.Stdout), nil
	}
	// Audit before status: a local fsmonitor command could otherwise execute
	// while merely checking whether the checkout is clean.
	for _, scope := range []string{"--local", "--worktree"} {
		config, err := git("config", scope, "--no-includes", "--null", "--list")
		if err != nil {
			return err
		}
		if err := p.validateGitConfig(config); err != nil {
			return err
		}
	}
	top, err := git("rev-parse", "--show-toplevel")
	if err != nil || strings.TrimSuffix(top, "\n") != workspace.Path {
		return errors.New("seatprofile.workspace_root_mismatch")
	}
	branch, err := git("symbolic-ref", "--quiet", "--short", "HEAD")
	if err != nil || strings.TrimSuffix(branch, "\n") != workspace.Branch {
		return errors.New("seatprofile.workspace_branch_mismatch")
	}
	registrations, err := git("worktree", "list", "--porcelain", "-z")
	if err != nil {
		return err
	}
	matches := 0
	for _, registration := range strings.Split(registrations, "\x00\x00") {
		fields := strings.Split(registration, "\x00")
		if len(fields) > 0 && fields[0] == "worktree "+workspace.Path {
			registeredBranch := ""
			for _, field := range fields {
				if strings.HasPrefix(field, "branch ") {
					registeredBranch = strings.TrimPrefix(field, "branch ")
				}
			}
			if registeredBranch != "refs/heads/"+workspace.Branch {
				return errors.New("seatprofile.workspace_registration_mismatch")
			}
			matches++
		}
	}
	if matches != 1 {
		return errors.New("seatprofile.workspace_registration_mismatch")
	}
	if workspace.Head != "" {
		head, err := git("rev-parse", "--verify", "HEAD")
		if err != nil || strings.TrimSuffix(head, "\n") != workspace.Head {
			return errors.New("seatprofile.workspace_head_mismatch")
		}
	}
	if clean {
		status, err := git("status", "--porcelain", "--untracked-files=all")
		if err != nil || status != "" {
			return errors.New("seatprofile.workspace_dirty")
		}
	}
	for _, kind := range []string{"GIT_AUTHOR_IDENT", "GIT_COMMITTER_IDENT"} {
		ident, err := git("var", kind)
		if err != nil || !strings.HasPrefix(ident, p.AuthorName+" <"+p.AuthorEmail+"> ") {
			return errors.New("seatprofile.authorship_mismatch")
		}
	}
	return nil
}

func (p Profile) validateGitConfig(config string) error {
	for _, record := range strings.Split(config, "\x00") {
		if record == "" {
			continue
		}
		key, value, _ := strings.Cut(record, "\n")
		key = strings.ToLower(key)
		// Includes and authentication-affecting local values are refused, even if
		// command-scope settings would currently mask them. No value enters errors.
		if strings.HasPrefix(key, "include.") || strings.HasPrefix(key, "includeif.") || strings.HasPrefix(key, "url.") || strings.HasPrefix(key, "credential.") || strings.HasPrefix(key, "http.") || strings.HasPrefix(key, "https.") || strings.HasPrefix(key, "protocol.") || key == "core.sshcommand" || key == "core.gitproxy" || key == "core.askpass" || key == "core.fsmonitor" {
			return errors.New("seatprofile.git_auth_override_refused")
		}
		if strings.HasPrefix(key, "gpg.") || key == "commit.gpgsign" && value != "false" || key == "tag.gpgsign" && value != "false" || strings.HasPrefix(key, "user.signingkey") {
			return errors.New("seatprofile.signing_policy_unsupported")
		}
		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".url") || strings.HasSuffix(key, ".pushurl")) && !p.allowedRemote(value) {
			return errors.New("seatprofile.git_remote_refused")
		}
	}
	return nil
}

func (p Profile) allowedRemote(value string) bool {
	if !singleLine(value) {
		return false
	}
	for _, host := range []string{"github.com", p.SSHRemoteHost} {
		prefix := "git@" + host + ":"
		if strings.HasPrefix(value, prefix) {
			return safeRepositoryPath(strings.TrimPrefix(value, prefix))
		}
	}
	u, err := url.Parse(value)
	if err != nil || u.RawQuery != "" || u.Fragment != "" || u.RawPath != "" || u.Opaque != "" {
		return false
	}
	if u.Scheme == "https" {
		return u.Host == "github.com" && u.User == nil && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
	}
	if u.Scheme == "ssh" {
		return (u.Host == "github.com" || u.Host == p.SSHRemoteHost) && u.User != nil && u.User.String() == "git" && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
	}
	return false
}

func safeRepositoryPath(path string) bool {
	return repositoryPath.MatchString(path) && filepath.Clean(path) == path && !strings.HasPrefix(path, "../") && !strings.HasSuffix(path, "/..") && !strings.HasPrefix(path, "./") && !strings.HasSuffix(path, "/.")
}
```

### S024 — `internal/seatprofile/workspace_identity.go` — lines 1–166, segment 1/1

Full-file SHA-256: `de6be70d93d19ab248f98f23d1b57c1ee91b6e386fe63200a7785954242a4636`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package seatprofile

import (
	"context"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"syscall"
)

type DirectoryIdentity struct {
	Path   string `json:"path"`
	Device uint64 `json:"device"`
	Inode  uint64 `json:"inode"`
}

type WorkspaceSnapshot struct {
	Worktree      DirectoryIdentity `json:"worktree"`
	Repository    DirectoryIdentity `json:"repository"`
	Registration  DirectoryIdentity `json:"registration"`
	Branch        string            `json:"branch"`
	Head          string            `json:"head"`
	StatusDigest  string            `json:"status_digest"`
	RoutingDigest string            `json:"routing_digest"`
}

func (w WorkspaceSnapshot) Digest() string {
	data, _ := json.Marshal(w)
	return digest(data)
}

func (w WorkspaceSnapshot) ReservationKey() string {
	// Worktree directory identity survives a path rename, but a new repository
	// copied into the old path has a different filesystem identity.
	identity := struct {
		Device uint64
		Inode  uint64
	}{w.Worktree.Device, w.Worktree.Inode}
	data, _ := json.Marshal(identity)
	return digest(data)
}

func (p Profile) CaptureWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) (WorkspaceSnapshot, error) {
	if err := p.VerifyWorkspace(ctx, runner, workspace, clean); err != nil {
		return WorkspaceSnapshot{}, err
	}
	read := func() (WorkspaceSnapshot, error) {
		query := func(args ...string) (string, error) {
			r := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
			if r.Code != 0 {
				return "", errors.New("seatprofile.workspace_query_failed")
			}
			return strings.TrimSuffix(string(r.Stdout), "\n"), nil
		}
		work, err := directoryIdentity(workspace.Path)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		common, err := query("rev-parse", "--git-common-dir")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		if !filepath.IsAbs(common) {
			common = filepath.Join(workspace.Path, common)
		}
		repo, err := directoryIdentity(common)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		gitdir, err := query("rev-parse", "--absolute-git-dir")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		registration, err := directoryIdentity(gitdir)
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		branch, err := query("symbolic-ref", "--quiet", "--short", "HEAD")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		head, err := query("rev-parse", "--verify", "HEAD")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		status, err := query("status", "--porcelain", "--untracked-files=all")
		if err != nil {
			return WorkspaceSnapshot{}, err
		}
		if branch != workspace.Branch || (workspace.Head != "" && head != workspace.Head) || (clean && status != "") {
			return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed")
		}
		routes := []string{}
		for _, scope := range []string{"--local", "--worktree"} {
			config, err := query("config", scope, "--no-includes", "--null", "--list")
			if err != nil {
				return WorkspaceSnapshot{}, err
			}
			if err := p.validateGitConfig(config); err != nil {
				return WorkspaceSnapshot{}, err
			}
			for _, record := range strings.Split(config, "\x00") {
				key, _, _ := strings.Cut(record, "\n")
				key = strings.ToLower(key)
				if strings.HasPrefix(key, "remote.") {
					routes = append(routes, scope+"\x00"+record)
				}
			}
		}
		sort.Strings(routes)
		return WorkspaceSnapshot{Worktree: work, Repository: repo, Registration: registration, Branch: branch, Head: head, StatusDigest: digest([]byte(status)), RoutingDigest: digest([]byte(strings.Join(routes, "\x00")))}, nil
	}
	before, err := read()
	if err != nil {
		return WorkspaceSnapshot{}, err
	}
	after, err := read()
	if err != nil || before != after {
		return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed_during_observation")
	}
	return after, nil
}

func directoryIdentity(path string) (DirectoryIdentity, error) {
	if err := validatePath(path, true, false, false); err != nil {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unsafe")
	}
	info, err := os.Stat(path)
	if err != nil {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
	}
	return DirectoryIdentity{Path: path, Device: uint64(stat.Dev), Inode: uint64(stat.Ino)}, nil
}

// OpenDirectory pins the final cwd to a checked descriptor. It does not turn
// same-UID writers into an OS security boundary or lock repository contents.
func (w WorkspaceSnapshot) OpenDirectory() (*os.File, error) {
	for _, expected := range []DirectoryIdentity{w.Worktree, w.Repository, w.Registration} {
		current, err := directoryIdentity(expected.Path)
		if err != nil || current != expected {
			return nil, errors.New("seatprofile.workspace_identity_changed")
		}
	}
	file, err := os.Open(w.Worktree.Path)
	if err != nil {
		return nil, errors.New("seatprofile.workspace_identity_unavailable")
	}
	info, err := file.Stat()
	if err != nil {
		file.Close()
		return nil, errors.New("seatprofile.workspace_identity_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok || !info.IsDir() || uint64(stat.Dev) != w.Worktree.Device || uint64(stat.Ino) != w.Worktree.Inode {
		file.Close()
		return nil, errors.New("seatprofile.workspace_identity_changed")
	}
	return file, nil
}
```

### S025 — `internal/seatprofile/workspace_identity_test.go` — lines 1–56, segment 1/1

Full-file SHA-256: `e513c4cb223ab7592ef250e5d439bdf5abfd8bb7b584f3b247a6297c523f98bf`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestWorkspaceSnapshotRejectsSamePathReplacementIdentity(t *testing.T) {
	l, _ := fixture(t)
	p := l.Profile
	runner := ExecRunner{}
	ctx := context.Background()
	root := filepath.Join(p.Home, "checkout")
	if err := os.Mkdir(root, 0o700); err != nil {
		t.Fatal(err)
	}
	git := func(cwd string, args ...string) {
		t.Helper()
		if r := runner.Run(ctx, p.Git.Path, args, p.Environment(), cwd); r.Code != 0 {
			t.Fatalf("git fixture failed: %v", args)
		}
	}
	git(root, "init", "-b", "principal/test")
	git(root, "commit", "--allow-empty", "-m", "Initial snapshot")
	w := Workspace{Path: root, Branch: "principal/test"}
	before, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil {
		t.Fatal(err)
	}
	again, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil || before != again {
		t.Fatal("stable snapshot changed", err)
	}
	moved := filepath.Join(p.Home, "moved")
	if err := os.Rename(root, moved); err != nil {
		t.Fatal(err)
	}
	git(p.Home, "clone", moved, root)
	git(root, "remote", "remove", "origin")
	after, err := p.CaptureWorkspace(ctx, runner, w, true)
	if err != nil {
		t.Fatal(err)
	}
	if before.Head != after.Head || before.Branch != after.Branch || before.StatusDigest != after.StatusDigest {
		t.Fatal("fixture did not preserve branch/head/status")
	}
	if file, err := before.OpenDirectory(); err == nil {
		file.Close()
		t.Fatal("replaced directory opened by stale snapshot")
	}
	if before.Digest() == after.Digest() || before.ReservationKey() == after.ReservationKey() {
		t.Fatal("replacement checkout inherited original identity")
	}
}
```

### S026 — `internal/terminal/inventory.go` — lines 1–250, segment 1/2

Full-file SHA-256: `9bd1ea106995d0a01d1d09372a08845d27a770490c6dda3eaee2e0cbc52cf421`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminal

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"os/exec"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
)

const separator = "\x1f"

const (
	serverFormat  = "#{pid}" + separator + "#{start_time}"
	sessionFormat = "#{session_id}" + separator + "#{session_name}"
	paneFormat    = "#{session_id}" + separator + "#{session_name}" + separator + "#{window_id}" + separator + "#{pane_id}" + separator + "#{@zeo_seat}" + separator + "#{pane_dead}" + separator + "#{pane_pid}" + separator + separator + "#{pane_tty}" + separator + "#{pane_current_command}" + separator + "#{pane_current_path}" + separator + "#{window_name}"
)

type Runner interface {
	Run(context.Context, string, ...string) ([]byte, error)
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	return exec.CommandContext(ctx, name, args...).Output()
}

type ProcessStartSource interface {
	ProcessStartedAt(context.Context, int) (time.Time, error)
}

func (ExecRunner) ProcessStartedAt(ctx context.Context, pid int) (time.Time, error) {
	if pid < 1 {
		return time.Time{}, errors.New("terminal.process_pid_invalid")
	}
	command := exec.CommandContext(ctx, "/bin/ps", "-p", strconv.Itoa(pid), "-o", "lstart=")
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C", "TZ=UTC"}
	data, err := command.Output()
	if err != nil {
		return time.Time{}, errors.New("terminal.process_start_unavailable")
	}
	started, err := time.Parse(time.ANSIC, strings.Join(strings.Fields(string(data)), " "))
	if err != nil {
		return time.Time{}, errors.New("terminal.process_start_invalid")
	}
	return started.UTC(), nil
}

type Inspector struct {
	Runner              Runner
	Socket              string
	BuildIdentitySource buildidentity.Source
	Now                 func() time.Time
}

func (i Inspector) Inspect(ctx context.Context) (Observation, error) {
	if i.Runner == nil || i.Now == nil {
		return Observation{}, errors.New("terminal.inspector_unavailable")
	}
	if err := validateSocket(i.Socket); err != nil {
		return Observation{}, err
	}
	identitySource := i.BuildIdentitySource
	if identitySource == nil {
		identitySource = buildidentity.ExecutableSource{}
	}
	identity := identitySource.Current()
	if err := identity.Validate(); err != nil {
		return Observation{}, fmt.Errorf("terminal.observing_build_identity_invalid: %w", err)
	}
	serverBytes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "display-message", "-p", serverFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_server_identity_failed: %w", err)
	}
	source, err := parseServerIdentity(i.Socket, serverBytes)
	if err != nil {
		return Observation{}, err
	}
	sessions, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-sessions", "-F", sessionFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_list_sessions_failed: %w", err)
	}
	panes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-panes", "-a", "-F", paneFormat)
	if err != nil {
		return Observation{}, fmt.Errorf("terminal.tmux_list_panes_failed: %w", err)
	}
	processes, ok := i.Runner.(ProcessStartSource)
	if !ok {
		return Observation{}, errors.New("terminal.process_start_source_unavailable")
	}
	enriched, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
	if err != nil {
		return Observation{}, err
	}
	// Bracket the OS queries with the same selected-server snapshot. Metadata
	// changes during collection invalidate the observation, never get blended.
	for _, query := range []struct {
		args   []string
		before []byte
	}{
		{[]string{"display-message", "-p", serverFormat}, serverBytes},
		{[]string{"list-sessions", "-F", sessionFormat}, sessions},
		{[]string{"list-panes", "-a", "-F", paneFormat}, panes},
	} {
		after, err := i.Runner.Run(ctx, "tmux", append([]string{"-S", i.Socket}, query.args...)...)
		if err != nil || !bytes.Equal(query.before, after) {
			return Observation{}, errors.New("terminal.snapshot_changed_during_inspection")
		}
	}
	confirmed, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
	if err != nil || !bytes.Equal(enriched, confirmed) {
		return Observation{}, errors.New("terminal.process_changed_during_inspection")
	}
	return ParseObservation(source, identity.Revision, i.Now().UTC(), sessions, enriched)
}

func enrichProcessStarts(ctx context.Context, source ProcessStartSource, panes []byte, now time.Time) ([]byte, error) {
	lines, err := records(panes)
	if err != nil {
		return nil, err
	}
	for index, line := range lines {
		fields := strings.Split(line, separator)
		if len(fields) != 12 || fields[7] != "" {
			return nil, errors.New("terminal.raw_pane_fields_invalid")
		}
		pid, err := strconv.Atoi(fields[6])
		if err != nil || pid < 1 {
			return nil, errors.New("terminal.process_pid_invalid")
		}
		started, err := source.ProcessStartedAt(ctx, pid)
		if err != nil || started.IsZero() || started.After(now) {
			return nil, errors.New("terminal.process_start_unavailable")
		}
		fields[7] = strconv.FormatInt(started.Unix(), 10)
		lines[index] = strings.Join(fields, separator)
	}
	return []byte(strings.Join(lines, "\n") + "\n"), nil
}

func parseServerIdentity(socket string, data []byte) (ServerIdentity, error) {
	lines, err := records(data)
	if err != nil || len(lines) != 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	fields := strings.Split(lines[0], separator)
	if len(fields) != 2 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	pid, err := strconv.Atoi(fields[0])
	if err != nil || pid < 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	started, err := strconv.ParseInt(fields[1], 10, 64)
	if err != nil || started < 1 {
		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
	}
	source := ServerIdentity{Socket: socket, PID: pid, ServerStartedAt: time.Unix(started, 0).UTC()}
	if err := source.validate(); err != nil {
		return ServerIdentity{}, err
	}
	return source, nil
}

func ParseObservation(source ServerIdentity, observingRuntimeReleaseSHA string, observedAt time.Time, sessionBytes, paneBytes []byte) (Observation, error) {
	if err := source.validate(); err != nil {
		return Observation{}, err
	}
	sessionLines, err := records(sessionBytes)
	if err != nil {
		return Observation{}, err
	}
	paneLines, err := records(paneBytes)
	if err != nil {
		return Observation{}, err
	}
	observation := Observation{Schema: ObservationSchema, ObservingRuntimeReleaseSHA: observingRuntimeReleaseSHA, ObservedAt: observedAt.UTC(), Source: source}
	for _, line := range sessionLines {
		fields := strings.Split(line, separator)
		if len(fields) != 2 {
			return Observation{}, errors.New("terminal.tmux_session_field_count_invalid")
		}
		observation.Sessions = append(observation.Sessions, SessionObservation{SessionID: fields[0], SessionName: fields[1]})
	}
	for _, line := range paneLines {
		fields := strings.Split(line, separator)
		if len(fields) != 12 {
			return Observation{}, errors.New("terminal.tmux_pane_field_count_invalid")
		}
		dead, err := parseBool(fields[5])
		if err != nil {
			return Observation{}, err
		}
		pid, err := strconv.Atoi(fields[6])
		if err != nil {
			return Observation{}, errors.New("terminal.tmux_pane_pid_invalid")
		}
		created, err := strconv.ParseInt(fields[7], 10, 64)
		if err != nil || created < 1 {
			return Observation{}, errors.New("terminal.pane_process_start_invalid")
		}
		observation.Panes = append(observation.Panes, PaneObservation{
			SessionID: fields[0], SessionName: fields[1], WindowID: fields[2], PaneID: fields[3], SeatTag: fields[4], Dead: dead,
			PanePID: pid, PaneProcessStartedAt: time.Unix(created, 0).UTC(), PaneTTY: fields[8], CurrentCommand: fields[9], CurrentPath: fields[10], WindowName: fields[11],
		})
	}
	sort.Slice(observation.Sessions, func(a, b int) bool { return sessionKey(observation.Sessions[a]) < sessionKey(observation.Sessions[b]) })
	sort.Slice(observation.Panes, func(a, b int) bool { return paneKey(observation.Panes[a]) < paneKey(observation.Panes[b]) })
	identity, err := observationIdentityBytes(observation)
	if err != nil {
		return Observation{}, err
	}
	observation.ObservationID, err = derivedID("observation", identity)
	if err != nil {
		return Observation{}, err
	}
	if err := observation.Validate(); err != nil {
		return Observation{}, err
	}
	return observation, nil
}

func records(data []byte) ([]string, error) {
	value := string(data)
	if strings.HasSuffix(value, "\n") {
		value = strings.TrimSuffix(value, "\n")
	}
	if value == "" {
		return nil, errors.New("terminal.tmux_inventory_empty")
	}
	lines := strings.Split(value, "\n")
	for _, line := range lines {
		if line == "" || strings.HasSuffix(line, "\r") {
			return nil, errors.New("terminal.tmux_inventory_record_invalid")
		}
	}
	return lines, nil
}

func parseBool(value string) (bool, error) {
	switch value {
	case "0":
		return false, nil
```

### S026 — `internal/terminal/inventory.go` — lines 251–256, segment 2/2

Full-file SHA-256: `9bd1ea106995d0a01d1d09372a08845d27a770490c6dda3eaee2e0cbc52cf421`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	case "1":
		return true, nil
	default:
		return false, errors.New("terminal.tmux_pane_dead_invalid")
	}
}
```

### S027 — `internal/terminal/live_tmux_test.go` — lines 1–94, segment 1/1

Full-file SHA-256: `9fb10edb7dce7e9a6e613d2ead46e267e1b39e6cb9055949e5ec87679f381853`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminal

import (
	"context"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// Opt-in because this creates and destroys a dedicated tmux server. It never
// uses the ambient socket, user tmux configuration, or existing sessions.
func TestLiveTmuxInventoryAndReplacementRefusal(t *testing.T) {
	if os.Getenv("ZEO_RUN_TMUX_TEST") != "1" {
		t.Skip("set ZEO_RUN_TMUX_TEST=1 for the isolated real tmux canary")
	}
	if _, err := exec.LookPath("tmux"); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	shortRoot, err := os.MkdirTemp("/tmp", "zeo-tmux-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(shortRoot) })
	root, err := filepath.EvalSymlinks(shortRoot)
	if err != nil {
		t.Fatal(err)
	}
	socket := filepath.Join(root, "canary.sock")
	run := func(args ...string) []byte {
		t.Helper()
		command := exec.CommandContext(ctx, "tmux", append([]string{"-S", socket, "-f", "/dev/null"}, args...)...)
		data, err := command.CombinedOutput()
		if err != nil {
			t.Fatalf("isolated tmux operation failed: %v %s", err, data)
		}
		return data
	}
	run("new-session", "-d", "-s", "canary", "-n", "team", "-c", root, "/bin/sleep", "120")
	server := string(run("display-message", "-p", serverFormat))
	t.Cleanup(func() {
		// Cleanup requires the exact server generation this test started.
		command := exec.Command("tmux", "-S", socket, "display-message", "-p", serverFormat)
		current, err := command.Output()
		if err == nil && string(current) == server {
			_ = exec.Command("tmux", "-S", socket, "kill-server").Run()
		}
	})
	for n, seat := range []string{"master", "principal", "sparring", "steward"} {
		pane := "%0"
		if n > 0 {
			pane = strings.TrimSpace(string(run("split-window", "-d", "-t", "canary:team", "-c", root, "-P", "-F", "#{pane_id}", "/bin/sleep", "120")))
		}
		run("set-option", "-p", "-t", pane, "@zeo_seat", seat)
		run("select-layout", "-t", "canary:team", "tiled")
	}
	inspector := Inspector{Runner: ExecRunner{}, Socket: socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: time.Now}
	observation, err := inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, []string{"canary"}, time.Now().UTC(), 30*time.Second)
	if err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 4 {
		t.Fatalf("unexpected entries: %d", len(plan.Entries))
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionAdopt || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown {
			t.Fatalf("incorrect real pane evidence: %+v", entry)
		}
	}
	current, err := inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateCurrent(observation, current, time.Now().UTC()); err != nil {
		t.Fatal(err)
	}
	// Restart one test-owned process in the same pane; historical ADOPT must fail.
	run("respawn-pane", "-k", "-t", "%0", "/bin/sleep", "120")
	current, err = inspector.Inspect(ctx)
	if err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateCurrent(observation, current, time.Now().UTC()); err == nil {
		t.Fatal("restarted process inherited old observation")
	}
}
```

