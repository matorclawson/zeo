package runtimepublication

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"sync"
	"testing"
	"time"
)

var fixtureNow = time.Date(2026, 9, 12, 20, 0, 0, 0, time.UTC)

func fixture(t *testing.T) (Plan, []byte, string) {
	t.Helper()
	root, e := filepath.EvalSymlinks(t.TempDir())
	if e != nil {
		t.Fatal(e)
	}
	p := Plan{Schema: "zeo.runtime-publication/v1", Repository: Repository, Tag: "v1.2.3", Source: strings.Repeat("a", 40), ExpiresAt: fixtureNow.Add(time.Hour), Build: Build{RunID: 21, Attempt: 1, WorkflowID: 31, WorkflowBlobSHA: strings.Repeat("b", 40), ArtifactID: 41, ArtifactSHA256: strings.Repeat("c", 64)}}
	data := map[string][]byte{}
	// Literal expected observation sets are independent of verifyEvidence.
	for _, platform := range []string{"linux_amd64", "linux_arm64", "darwin_amd64", "darwin_arm64"} {
		data["zeo_1.2.3_"+platform+".tar.gz"] = []byte("received runtime " + platform)
		if strings.HasPrefix(platform, "linux_") {
			data["zeo-ci-policy-tooling_1.2.3_"+platform+".tar.gz"] = []byte("received policy " + platform)
		} else {
			data["zeo-native-controller_1.2.3_"+platform+".tar.gz"] = []byte("received controller " + platform)
			data["zeo_1.2.3_"+platform+".pkg"] = []byte("received installer " + platform)
		}
	}
	ev := func(kind, platform, artifact string, checks []string) []byte {
		sort.Strings(checks)
		return canonical(Evidence{"zeo.runtime-release-evidence/v1", kind, p.Source, "1.2.3", platform, "PASSED", artifact, strings.Repeat("d", 64), checks})
	}
	data["build-qualification.json"] = ev("qualification", "all", p.Build.ArtifactSHA256, []string{"clean-source", "complete-go-gate", "source-build-identity"})
	for _, platform := range []string{"linux_amd64", "linux_arm64", "darwin_amd64", "darwin_arm64"} {
		artifact := digest(data["zeo_1.2.3_"+platform+".tar.gz"])
		checks := []string{"actual-platform-execution", "clean-receiving", "exact-inventory", "source-version", "no-automatic-activation"}
		if strings.HasPrefix(platform, "darwin_") {
			artifact = digest(data["zeo_1.2.3_"+platform+".pkg"])
			checks = append(checks, "actual-installer", "installed-owner-modes", "developer-id", "alias")
			data["signing_"+platform+".json"] = ev("signing", platform, artifact, []string{"developer-id", "installer-certificate", "notarization-accepted", "staple-validated", "gatekeeper", "source-manifest"})
		}
		data["receiving_"+platform+".json"] = ev("receiving", platform, artifact, checks)
	}
	for name, b := range data {
		p.Assets = append(p.Assets, Asset{name, int64(len(b)), digest(b)})
		if e = os.WriteFile(filepath.Join(root, name), b, 0600); e != nil {
			t.Fatal(e)
		}
	}
	sort.Slice(p.Assets, func(i, j int) bool { return p.Assets[i].Name < p.Assets[j].Name })
	return p, canonical(p), root
}

type fakeAPI struct {
	mu         sync.Mutex
	t          *testing.T
	p          Plan
	r          *release
	assets     map[int64][]byte
	writes     []string
	reads      int
	downloads  int
	preflights int
	fault      string
	hook       func(string)
	server     *httptest.Server
}

func newAPI(t *testing.T, p Plan) *fakeAPI {
	f := &fakeAPI{t: t, p: p, assets: map[int64][]byte{}}
	f.server = httptest.NewServer(http.HandlerFunc(f.serve))
	t.Cleanup(f.server.Close)
	return f
}
func (f *fakeAPI) client() *github {
	return &github{api: f.server.URL, upload: f.server.URL, token: "write-test-only", settingsToken: "settings-test-only", http: &http.Client{Transport: observedTransport{f}, Timeout: time.Second * 3, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}}
}

// Synchronize test observations with the actual HTTP handler. Network I/O is
// not a Go memory-model synchronization primitive for the fixture's counters.
type observedTransport struct{ fixture *fakeAPI }
type observedBody struct {
	io.ReadCloser
	fixture *fakeAPI
}

func (b observedBody) Close() error {
	e := b.ReadCloser.Close()
	b.fixture.mu.Lock()
	b.fixture.mu.Unlock()
	return e
}
func (tr observedTransport) RoundTrip(req *http.Request) (*http.Response, error) {
	tr.fixture.mu.Lock()
	tr.fixture.mu.Unlock()
	r, e := http.DefaultTransport.RoundTrip(req)
	if e == nil {
		r.Body = observedBody{r.Body, tr.fixture}
	}
	return r, e
}
func (f *fakeAPI) serve(w http.ResponseWriter, r *http.Request) {
	f.mu.Lock()
	defer f.mu.Unlock()
	path := strings.TrimPrefix(r.URL.Path, prefix)
	if f.hook != nil {
		f.hook(path)
	}
	if !strings.HasPrefix(r.URL.Path, prefix) {
		f.t.Errorf("escaped repository: %s", r.URL.Path)
		w.WriteHeader(400)
		return
	}
	settings := strings.HasPrefix(path, "/environments/") || path == "/immutable-releases"
	token := "Bearer write-test-only"
	if settings {
		token = "Bearer settings-test-only"
	}
	if r.Header.Get("Authorization") != token {
		f.t.Error("credential crossed API purpose")
	}
	if r.Method != "GET" {
		f.writes = append(f.writes, r.Method+" "+path)
	} else {
		f.reads++
	}
	emit := func(v any) { w.Header().Set("Content-Type", "application/json"); json.NewEncoder(w).Encode(v) }
	switch {
	case path == "/immutable-releases":
		f.preflights++
		if f.fault == "settings-403" {
			w.WriteHeader(403)
			return
		}
		emit(map[string]any{"enabled": f.fault != "mutable"})
	case path == "/environments/"+Environment:
		reviewers := []any{map[string]any{"type": "User", "reviewer": map[string]any{"id": 7}}}
		if f.fault == "unreviewed" {
			reviewers = nil
		}
		emit(map[string]any{"name": Environment, "protection_rules": []any{map[string]any{"type": "required_reviewers", "reviewers": reviewers}}, "deployment_branch_policy": map[string]bool{"custom_branch_policies": true, "protected_branches": false}})
	case strings.HasSuffix(path, "/deployment-branch-policies"):
		branch := "main"
		if f.fault == "branch" {
			branch = "*"
		}
		emit(map[string]any{"total_count": 1, "branch_policies": []any{map[string]string{"name": branch, "type": "branch"}}})
	case path == "":
		emit(repository{FullName: Repository, DefaultBranch: "main"})
	case path == "/git/ref/tags/"+f.p.Tag:
		s := f.p.Source
		if f.fault == "tag" {
			s = strings.Repeat("e", 40)
		}
		emit(ref{"refs/tags/" + f.p.Tag, object{s, "commit"}})
	case path == "/commits/main":
		emit(map[string]string{"sha": f.p.Source})
	case strings.HasPrefix(path, "/compare/"):
		status := "identical"
		if f.fault == "ancestry" {
			status = "diverged"
		}
		emit(map[string]string{"status": status})
	case path == "/git/commits/"+f.p.Source:
		emit(map[string]any{"sha": f.p.Source, "tree": map[string]string{"sha": strings.Repeat("e", 40)}})
	case path == "/git/trees/"+strings.Repeat("e", 40):
		s := f.p.Build.WorkflowBlobSHA
		if f.fault == "workflow" {
			s = strings.Repeat("f", 40)
		}
		emit(map[string]any{"truncated": f.fault == "truncated", "tree": []any{map[string]string{"path": ".github/workflows/publish.yml", "sha": s, "type": "blob"}}})
	case path == "/actions/runs/21":
		attempt := 1
		if f.fault == "rerun" {
			attempt = 2
		}
		emit(run{ID: 21, RunAttempt: attempt, WorkflowID: 31, HeadSHA: f.p.Source, Path: ".github/workflows/publish.yml", Event: "push", Conclusion: "success", Status: "completed", HeadRepository: repository{FullName: Repository}})
	case path == "/actions/artifacts/41":
		emit(map[string]any{"id": 41, "expired": f.fault == "expired-artifact", "digest": "sha256:" + f.p.Build.ArtifactSHA256, "workflow_run": map[string]any{"id": 21, "head_sha": f.p.Source}})
	case path == "/releases" && r.Method == "GET":
		if f.r == nil {
			emit([]release{})
		} else {
			emit([]release{*f.r})
		}
	case path == "/releases" && r.Method == "POST":
		var b map[string]any
		json.NewDecoder(r.Body).Decode(&b)
		if b["draft"] != true || b["make_latest"] != "false" || b["target_commitish"] != f.p.Source {
			f.t.Error("wrong release creation")
		}
		f.r = &release{ID: 51, Tag: f.p.Tag, Name: b["name"].(string), Body: b["body"].(string), Draft: true, Assets: []releaseAsset{}}
		if f.fault == "create-unknown" {
			w.WriteHeader(500)
			return
		}
		w.WriteHeader(201)
		emit(f.r)
	case path == "/releases/51/assets" && r.Method == "POST":
		b, _ := io.ReadAll(r.Body)
		id := int64(len(f.assets) + 100)
		name := r.URL.Query().Get("name")
		a := releaseAsset{ID: id, Name: name, Size: int64(len(b)), Digest: "sha256:" + digest(b), State: "uploaded"}
		f.assets[id] = b
		f.r.Assets = append(f.r.Assets, a)
		if f.fault == "upload-unknown" {
			w.WriteHeader(500)
			return
		}
		w.WriteHeader(201)
		emit(a)
	case path == "/releases/51" && r.Method == "GET":
		emit(f.r)
	case path == "/releases/51" && r.Method == "PATCH":
		var b map[string]any
		json.NewDecoder(r.Body).Decode(&b)
		if len(b) != 2 || b["draft"] != false || b["make_latest"] != "false" {
			f.t.Error("unexpected publication mutation")
		}
		f.r.Draft = false
		f.r.Immutable = f.fault != "final-mutable"
		if f.fault == "publish-unknown" {
			w.WriteHeader(500)
			return
		}
		emit(f.r)
	case strings.HasPrefix(path, "/releases/assets/"):
		id, _ := strconv.ParseInt(strings.TrimPrefix(path, "/releases/assets/"), 10, 64)
		f.downloads++
		if f.fault == "redirect" {
			w.Header().Set("Location", "https://attacker.invalid/credential")
			w.WriteHeader(302)
			return
		}
		b := f.assets[id]
		if f.fault == "readback" {
			b = bytes.Repeat([]byte("x"), len(b))
		}
		w.Write(b)
	default:
		f.t.Errorf("unexpected API method/path %s %s", r.Method, path)
		w.WriteHeader(404)
	}
}
func prepare(t *testing.T, p Plan, dir string) *inputs {
	t.Helper()
	in, e := loadInputs(dir, p)
	if e != nil {
		t.Fatal(e)
	}
	t.Cleanup(in.close)
	return in
}
func statePath(t *testing.T) string {
	t.Helper()
	dir, e := filepath.EvalSymlinks(t.TempDir())
	if e != nil {
		t.Fatal(e)
	}
	return filepath.Join(dir, "attempt")
}
func TestPublishActualHTTPDraftReadbackAndImmutableRelease(t *testing.T) {
	p, raw, dir := fixture(t)
	f := newAPI(t, p)
	state := statePath(t)
	x := publisher{f.client(), func() time.Time { return fixtureNow }}
	got, e := x.publish(context.Background(), p, raw, prepare(t, p, dir), state)
	if e != nil {
		t.Fatal(e)
	}
	if got.Outcome != "PUBLISHED" || got.ReleaseID != 51 || len(f.writes) != 20 || f.downloads != 36 || f.preflights != 2 {
		t.Fatalf("receipt=%+v writes=%d downloads=%d preflights=%d", got, len(f.writes), f.downloads, f.preflights)
	}
	events, e := os.ReadDir(state)
	if e != nil || len(events) != 40 {
		t.Fatalf("durable events=%d err=%v", len(events), e)
	}
	before := len(f.writes)
	x.now = func() time.Time { return fixtureNow.Add(time.Hour * 2) }
	got, e = x.reconcile(context.Background(), p, raw)
	if e != nil || got.Outcome != "PUBLISHED" || len(f.writes) != before {
		t.Fatalf("readonly expired reconcile: %+v %v", got, e)
	}
	if _, e = x.publish(context.Background(), p, raw, prepare(t, p, dir), state); e == nil || len(f.writes) != before {
		t.Fatal("publication replay was admitted")
	}
}
func TestPreflightRefusalsHaveZeroMutations(t *testing.T) {
	for _, fault := range []string{"settings-403", "mutable", "unreviewed", "branch", "tag", "ancestry", "workflow", "truncated", "rerun", "expired-artifact"} {
		t.Run(fault, func(t *testing.T) {
			p, raw, dir := fixture(t)
			f := newAPI(t, p)
			f.fault = fault
			state := statePath(t)
			_, e := (publisher{f.client(), func() time.Time { return fixtureNow }}).publish(context.Background(), p, raw, prepare(t, p, dir), state)
			if e == nil || len(f.writes) != 0 {
				t.Fatalf("refusal=%v writes=%v", e, f.writes)
			}
			if _, e = os.Stat(state); !os.IsNotExist(e) {
				t.Fatal("preflight wrote journal")
			}
		})
	}
}
func TestUncertainWritesNeverRetryOrDelete(t *testing.T) {
	for _, fault := range []string{"create-unknown", "upload-unknown", "publish-unknown"} {
		t.Run(fault, func(t *testing.T) {
			p, raw, dir := fixture(t)
			f := newAPI(t, p)
			f.fault = fault
			x := publisher{f.client(), func() time.Time { return fixtureNow }}
			state := statePath(t)
			_, e := x.publish(context.Background(), p, raw, prepare(t, p, dir), state)
			if e == nil {
				t.Fatal("unknown effect blessed")
			}
			count := len(f.writes)
			f.fault = ""
			got, e := x.reconcile(context.Background(), p, raw)
			if e != nil {
				t.Fatal(e)
			}
			want := "DRAFT_REQUIRES_SEPARATE_RECOVERY"
			if fault == "publish-unknown" {
				want = "PUBLISHED"
			}
			if got.Outcome != want || len(f.writes) != count {
				t.Fatalf("reconciliation mutated or lost outcome: %+v", got)
			}
			if _, e = x.publish(context.Background(), p, raw, prepare(t, p, dir), state); e == nil || len(f.writes) != count {
				t.Fatal("replay mutated")
			}
			if files, e := os.ReadDir(state); e != nil || len(files) == 0 {
				t.Fatal("intent not preserved")
			}
		})
	}
}
func TestBadReadbackAndRedirectPreventPublication(t *testing.T) {
	for _, fault := range []string{"readback", "redirect"} {
		t.Run(fault, func(t *testing.T) {
			p, raw, dir := fixture(t)
			f := newAPI(t, p)
			f.fault = fault
			_, e := (publisher{f.client(), func() time.Time { return fixtureNow }}).publish(context.Background(), p, raw, prepare(t, p, dir), statePath(t))
			if e == nil {
				t.Fatal("bad readback accepted")
			}
			for _, w := range f.writes {
				if strings.HasPrefix(w, "PATCH") {
					t.Fatal("bad draft published")
				}
			}
		})
	}
}
func TestExpirationAfterFinalProviderReadPreventsPatch(t *testing.T) {
	p, raw, dir := fixture(t)
	f := newAPI(t, p)
	now := fixtureNow
	f.hook = func(path string) {
		if path == "/actions/artifacts/41" && f.preflights == 2 {
			now = p.ExpiresAt
		}
	}
	_, e := (publisher{f.client(), func() time.Time { return now }}).publish(context.Background(), p, raw, prepare(t, p, dir), statePath(t))
	if e == nil || !strings.Contains(e.Error(), "expired") {
		t.Fatalf("expected expiry, got %v", e)
	}
	for _, w := range f.writes {
		if strings.HasPrefix(w, "PATCH") {
			t.Fatal("expired publication")
		}
	}
}
func TestFinalImmutabilityFailureIsNotSuccessOrRetry(t *testing.T) {
	p, raw, dir := fixture(t)
	f := newAPI(t, p)
	f.fault = "final-mutable"
	_, e := (publisher{f.client(), func() time.Time { return fixtureNow }}).publish(context.Background(), p, raw, prepare(t, p, dir), statePath(t))
	if e == nil || !strings.Contains(e.Error(), "immutable") {
		t.Fatal(e)
	}
	if len(f.writes) != 20 {
		t.Fatal("retried failed publication")
	}
}
func TestExactInputsRefuseMalformedEvidenceAndFilesystemChanges(t *testing.T) {
	for _, fault := range []string{"extra", "missing", "symlink", "changed", "unqualified", "duplicate", "noncanonical", "wrong-platform", "incomplete"} {
		t.Run(fault, func(t *testing.T) {
			p, _, dir := fixture(t)
			name := "build-qualification.json"
			path := filepath.Join(dir, name)
			switch fault {
			case "extra":
				os.WriteFile(filepath.Join(dir, "extra"), []byte("x"), 0600)
			case "missing":
				os.Remove(path)
			case "symlink":
				os.Remove(path)
				os.Symlink("receiving_linux_amd64.json", path)
			case "changed":
				os.WriteFile(path, []byte("changed"), 0600)
			default:
				b, _ := os.ReadFile(path)
				var ev Evidence
				json.Unmarshal(b, &ev)
				switch fault {
				case "unqualified":
					ev.Outcome = "PENDING"
				case "wrong-platform":
					ev.Platform = "darwin_arm64"
				case "incomplete":
					ev.Checks = ev.Checks[:2]
				}
				b = canonical(ev)
				if fault == "duplicate" {
					b = bytes.Replace(b, []byte(`"kind":"qualification"`), []byte(`"kind":"qualification","kind":"qualification"`), 1)
				}
				if fault == "noncanonical" {
					b = append([]byte(" "), b...)
				}
				os.WriteFile(path, b, 0600)
				for i := range p.Assets {
					if p.Assets[i].Name == name {
						p.Assets[i].Size = int64(len(b))
						p.Assets[i].SHA256 = digest(b)
					}
				}
			}
			if in, e := loadInputs(dir, p); e == nil {
				in.close()
				t.Fatal("invalid input accepted")
			}
		})
	}
}
func TestPlanCanonicalIdentityAndBounds(t *testing.T) {
	p, raw, _ := fixture(t)
	if e := p.Validate(fixtureNow, false); e != nil {
		t.Fatal(e)
	}
	for name, mutate := range map[string]func(*Plan){"repo": func(p *Plan) { p.Repository = "other/repo" }, "tag": func(p *Plan) { p.Tag = "v1.2.3-rc1" }, "source": func(p *Plan) { p.Source = strings.Repeat("0", 40) }, "expiry": func(p *Plan) { p.ExpiresAt = fixtureNow }, "inventory": func(p *Plan) { p.Assets = p.Assets[1:] }, "oversize": func(p *Plan) { p.Assets[0].Size = maxAsset + 1 }, "duplicate": func(p *Plan) { p.Assets[1] = p.Assets[0] }} {
		t.Run(name, func(t *testing.T) {
			var copy Plan
			json.Unmarshal(raw, &copy)
			mutate(&copy)
			if e := copy.Validate(fixtureNow, false); e == nil {
				t.Fatal("bad plan accepted")
			}
		})
	}
	for _, b := range [][]byte{append([]byte(" "), raw...), bytes.Replace(raw, []byte(`"schema":`), []byte(`"unknown":1,"schema":`), 1), append(append([]byte(nil), raw...), []byte("{}")...)} {
		var got Plan
		if e := decodeCanonical(b, &got); e == nil {
			t.Fatal("noncanonical plan accepted")
		}
	}
}
func TestJournalExistingPathAndMissingSettingsRefuseWithoutEffects(t *testing.T) {
	p, raw, dir := fixture(t)
	in := prepare(t, p, dir)
	f := newAPI(t, p)
	x := publisher{f.client(), func() time.Time { return fixtureNow }}
	state := statePath(t)
	os.Mkdir(state, 0700)
	if _, e := x.publish(context.Background(), p, raw, in, state); e == nil || len(f.writes) != 0 {
		t.Fatal("existing state admitted")
	}
	x.github.settingsToken = ""
	if _, e := x.publish(context.Background(), p, raw, in, statePath(t)); e == nil || len(f.writes) != 0 {
		t.Fatal("missing settings authority admitted")
	}
}
func TestOfflineCLIPlanPinNoCredentialOrNetwork(t *testing.T) {
	p, _, dir := fixture(t)
	p.ExpiresAt = time.Now().Add(time.Hour)
	raw := canonical(p)
	plan := filepath.Join(t.TempDir(), "plan.json")
	os.WriteFile(plan, raw, 0600)
	var out bytes.Buffer
	if e := Run(context.Background(), []string{"check", "--plan", plan, "--plan-sha256", digest(raw), "--assets", dir}, &out); e != nil {
		t.Fatal(e)
	}
	if !strings.Contains(out.String(), "inputs verified") {
		t.Fatal(out.String())
	}
	if e := Run(context.Background(), []string{"check", "--plan", plan, "--plan-sha256", strings.Repeat("f", 64), "--assets", dir}, io.Discard); e == nil {
		t.Fatal("wrong pin accepted")
	}
}
func TestProviderErrorsNeverExposeCredentialOrResponseBody(t *testing.T) {
	f := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.WriteHeader(403)
		fmt.Fprint(w, "secret-test-credential")
	}))
	defer f.Close()
	g := &github{api: f.URL, token: "secret-test-credential", http: f.Client()}
	_, e := g.json(context.Background(), "GET", prefix, nil, &repository{}, false)
	if e == nil || strings.Contains(e.Error(), "secret") {
		t.Fatalf("unsafe error: %v", e)
	}
}

func TestPublicationRetainsHeldDescriptorsUntilInputOwnerCloses(t *testing.T) {
	p, raw, dir := fixture(t)
	f := newAPI(t, p)
	in := prepare(t, p, dir)
	got, err := (publisher{f.client(), func() time.Time { return fixtureNow }}).publish(context.Background(), p, raw, in, statePath(t))
	if err != nil || got.Outcome != "PUBLISHED" {
		t.Fatalf("actual HTTP publication failed before descriptor inspection: %+v %v", got, err)
	}
	for _, asset := range p.Assets {
		if _, err := in.files[asset.Name].Stat(); err != nil {
			t.Fatalf("HTTP closed retained input %s: %v", asset.Name, err)
		}
		if err := verifyFile(in.files[asset.Name], asset); err != nil {
			t.Fatalf("retained input no longer independently readable: %v", err)
		}
	}
	in.close()
	for name, file := range in.files {
		if _, err := file.Stat(); err == nil {
			t.Fatalf("input owner did not close %s", name)
		}
	}
}
