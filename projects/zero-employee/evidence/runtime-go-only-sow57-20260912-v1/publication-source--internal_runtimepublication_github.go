package runtimepublication

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"strconv"
	"strings"
	"time"
)

const prefix = "/repos/" + Repository

type github struct {
	api, upload          string
	token, settingsToken string
	http                 *http.Client
}

func productionGitHub(token, settings string) (*github, error) {
	if token == "" || strings.ContainsAny(token, "\r\n") {
		return nil, errors.New("publication credential required")
	}
	tr := http.DefaultTransport.(*http.Transport).Clone()
	tr.Proxy = nil
	return &github{api: "https://api.github.com", upload: "https://uploads.github.com", token: token, settingsToken: settings, http: &http.Client{Transport: tr, Timeout: 90 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}}, nil
}
func (g *github) request(ctx context.Context, method, path string, body io.Reader, size int64, settings, upload bool) (*http.Response, error) {
	if !strings.HasPrefix(path, prefix+"/") && path != prefix {
		return nil, errors.New("publication repository boundary refused")
	}
	base := g.api
	token := g.token
	if upload {
		base = g.upload
	}
	if settings {
		token = g.settingsToken
		if token == "" || strings.ContainsAny(token, "\r\n") {
			return nil, errors.New("existing settings read credential required")
		}
	}
	req, err := http.NewRequestWithContext(ctx, method, base+path, body)
	if err != nil {
		return nil, errors.New("publication request invalid")
	}
	req.Header.Set("Authorization", "Bearer "+token)
	req.Header.Set("Accept", "application/vnd.github+json")
	req.Header.Set("X-GitHub-Api-Version", "2026-03-10")
	if body != nil {
		req.Header.Set("Content-Type", "application/json")
		req.ContentLength = size
	}
	if upload {
		req.Header.Set("Content-Type", "application/octet-stream")
	}
	r, err := g.http.Do(req)
	if err != nil {
		return nil, errors.New("publication transport outcome unknown")
	}
	return r, nil
}
func (g *github) json(ctx context.Context, method, path string, body any, out any, settings bool) (int, error) {
	var r io.Reader
	var size int64
	if body != nil {
		b := canonical(body)
		r = bytes.NewReader(b)
		size = int64(len(b))
	}
	resp, err := g.request(ctx, method, path, r, size, settings, false)
	if err != nil {
		return 0, err
	}
	defer resp.Body.Close()
	if resp.StatusCode < 200 || resp.StatusCode >= 300 {
		return resp.StatusCode, fmt.Errorf("publication API status %d", resp.StatusCode)
	}
	b, err := io.ReadAll(io.LimitReader(resp.Body, maxJSON+1))
	if err != nil || len(b) > maxJSON {
		return resp.StatusCode, errors.New("publication API response incomplete or oversized")
	}
	if out != nil {
		if err = uniqueJSON(b); err != nil {
			return resp.StatusCode, err
		}
		if err = json.Unmarshal(b, out); err != nil {
			return resp.StatusCode, errors.New("publication API JSON invalid")
		}
	}
	return resp.StatusCode, nil
}
func uniqueJSON(b []byte) error {
	d := json.NewDecoder(bytes.NewReader(b))
	d.UseNumber()
	var read func() error
	read = func() error {
		t, e := d.Token()
		if e != nil {
			return e
		}
		if delim, ok := t.(json.Delim); ok {
			switch delim {
			case '{':
				seen := map[string]bool{}
				for d.More() {
					k, e := d.Token()
					if e != nil {
						return e
					}
					s, ok := k.(string)
					if !ok || seen[s] {
						return errors.New("duplicate API key")
					}
					seen[s] = true
					if e = read(); e != nil {
						return e
					}
				}
				end, e := d.Token()
				if e != nil || end != json.Delim('}') {
					return errors.New("invalid API object")
				}
			case '[':
				for d.More() {
					if e := read(); e != nil {
						return e
					}
				}
				end, e := d.Token()
				if e != nil || end != json.Delim(']') {
					return errors.New("invalid API array")
				}
			default:
				return errors.New("invalid API delimiter")
			}
		}
		return nil
	}
	if e := read(); e != nil {
		return errors.New("publication API JSON invalid or ambiguous")
	}
	if _, e := d.Token(); e != io.EOF {
		return errors.New("publication API trailing data")
	}
	return nil
}

type repository struct {
	FullName      string `json:"full_name"`
	DefaultBranch string `json:"default_branch"`
	Archived      bool   `json:"archived"`
}
type object struct {
	SHA  string `json:"sha"`
	Type string `json:"type"`
}
type ref struct {
	Ref    string `json:"ref"`
	Object object `json:"object"`
}
type run struct {
	ID             int64      `json:"id"`
	RunAttempt     int        `json:"run_attempt"`
	WorkflowID     int64      `json:"workflow_id"`
	HeadSHA        string     `json:"head_sha"`
	Path           string     `json:"path"`
	Event          string     `json:"event"`
	Conclusion     string     `json:"conclusion"`
	Status         string     `json:"status"`
	HeadRepository repository `json:"head_repository"`
}
type buildArtifact struct {
	ID          int64  `json:"id"`
	Expired     bool   `json:"expired"`
	Digest      string `json:"digest"`
	WorkflowRun struct {
		ID      int64  `json:"id"`
		HeadSHA string `json:"head_sha"`
	} `json:"workflow_run"`
}
type releaseAsset struct {
	ID     int64  `json:"id"`
	Name   string `json:"name"`
	Size   int64  `json:"size"`
	Digest string `json:"digest"`
	State  string `json:"state"`
}
type release struct {
	ID         int64          `json:"id"`
	Tag        string         `json:"tag_name"`
	Name       string         `json:"name"`
	Body       string         `json:"body"`
	Draft      bool           `json:"draft"`
	Prerelease bool           `json:"prerelease"`
	Immutable  bool           `json:"immutable"`
	Assets     []releaseAsset `json:"assets"`
}

func decodeAPI(b []byte, out any) error {
	if e := uniqueJSON(b); e != nil {
		return e
	}
	if e := json.Unmarshal(b, out); e != nil {
		return errors.New("publication API JSON invalid")
	}
	return nil
}
func (g *github) treeSHA(ctx context.Context, commit string) (string, error) {
	var c struct {
		SHA  string `json:"sha"`
		Tree struct {
			SHA string `json:"sha"`
		} `json:"tree"`
	}
	if _, e := g.json(ctx, "GET", prefix+"/git/commits/"+commit, nil, &c, false); e != nil {
		return "", e
	}
	if c.SHA != commit || !sourceRE.MatchString(c.Tree.SHA) {
		return "", errors.New("original commit tree identity required")
	}
	return c.Tree.SHA, nil
}

func (g *github) settings(ctx context.Context) error {
	var immutable struct {
		Enabled bool `json:"enabled"`
	}
	if _, e := g.json(ctx, "GET", prefix+"/immutable-releases", nil, &immutable, true); e != nil {
		return e
	}
	if !immutable.Enabled {
		return errors.New("release immutability must already be enabled")
	}
	var env struct {
		Name            string `json:"name"`
		ProtectionRules []struct {
			Type      string            `json:"type"`
			Reviewers []json.RawMessage `json:"reviewers"`
		} `json:"protection_rules"`
		Policy struct {
			Protected bool `json:"protected_branches"`
			Custom    bool `json:"custom_branch_policies"`
		} `json:"deployment_branch_policy"`
	}
	if _, e := g.json(ctx, "GET", prefix+"/environments/"+Environment, nil, &env, true); e != nil {
		return e
	}
	review := false
	for _, r := range env.ProtectionRules {
		if r.Type == "required_reviewers" && len(r.Reviewers) > 0 {
			review = true
		}
	}
	if env.Name != Environment || !review || !env.Policy.Custom || env.Policy.Protected {
		return errors.New("reviewed runtime-release environment with exact main policy required")
	}
	var branches struct {
		Total    int `json:"total_count"`
		Branches []struct {
			Name string `json:"name"`
			Type string `json:"type"`
		} `json:"branch_policies"`
	}
	if _, e := g.json(ctx, "GET", prefix+"/environments/"+Environment+"/deployment-branch-policies", nil, &branches, true); e != nil {
		return e
	}
	if branches.Total != 1 || len(branches.Branches) != 1 || branches.Branches[0].Name != "main" || branches.Branches[0].Type != "branch" {
		return errors.New("publication environment must admit only main")
	}
	return nil
}
func (g *github) tag(ctx context.Context, p Plan) error {
	var r ref
	if _, e := g.json(ctx, "GET", prefix+"/git/ref/tags/"+p.Tag, nil, &r, false); e != nil {
		return e
	}
	if r.Ref != "refs/tags/"+p.Tag {
		return errors.New("publication tag identity mismatch")
	}
	// Existing lightweight and one-level annotated tags are supported. Never create
	// or rewrite one; reject unexpected object kinds and nested tag ambiguity.
	if r.Object.Type == "tag" {
		var annotated struct {
			Object object `json:"object"`
		}
		if !sourceRE.MatchString(r.Object.SHA) {
			return errors.New("invalid tag object")
		}
		if _, e := g.json(ctx, "GET", prefix+"/git/tags/"+r.Object.SHA, nil, &annotated, false); e != nil {
			return e
		}
		r.Object = annotated.Object
	}
	if r.Object.Type != "commit" || r.Object.SHA != p.Source {
		return errors.New("publication tag source mismatch")
	}
	return nil
}
func (g *github) preflight(ctx context.Context, p Plan) error {
	if err := g.settings(ctx); err != nil {
		return err
	}
	var repo repository
	if _, e := g.json(ctx, "GET", prefix, nil, &repo, false); e != nil {
		return e
	}
	if repo.FullName != Repository || repo.DefaultBranch != "main" || repo.Archived {
		return errors.New("publication repository unavailable")
	}
	if err := g.tag(ctx, p); err != nil {
		return err
	}
	var head struct {
		SHA string `json:"sha"`
	}
	if _, e := g.json(ctx, "GET", prefix+"/commits/main", nil, &head, false); e != nil {
		return e
	}
	if !sourceRE.MatchString(head.SHA) {
		return errors.New("invalid default source")
	}
	var comparison struct {
		Status string `json:"status"`
	}
	if _, e := g.json(ctx, "GET", prefix+"/compare/"+p.Source+"..."+head.SHA, nil, &comparison, false); e != nil {
		return e
	}
	if comparison.Status != "identical" && comparison.Status != "ahead" {
		return errors.New("release source is not accepted main ancestry")
	}
	// Exact workflow tree equality prevents requiring workflow-write authority.
	var sourceTree, headTree struct {
		Tree []struct {
			Path string `json:"path"`
			SHA  string `json:"sha"`
			Type string `json:"type"`
		} `json:"tree"`
		Truncated bool `json:"truncated"`
	}
	st, e := g.treeSHA(ctx, p.Source)
	if e != nil {
		return e
	}
	ht, e := g.treeSHA(ctx, head.SHA)
	if e != nil {
		return e
	}
	if _, e := g.json(ctx, "GET", prefix+"/git/trees/"+st+"?recursive=1", nil, &sourceTree, false); e != nil {
		return e
	}
	if _, e := g.json(ctx, "GET", prefix+"/git/trees/"+ht+"?recursive=1", nil, &headTree, false); e != nil {
		return e
	}
	if sourceTree.Truncated || headTree.Truncated {
		return errors.New("complete workflow tree required")
	}
	workflowMap := func(t []struct {
		Path string `json:"path"`
		SHA  string `json:"sha"`
		Type string `json:"type"`
	}) map[string]string {
		m := map[string]string{}
		for _, x := range t {
			if strings.HasPrefix(x.Path, ".github/workflows/") && x.Type == "blob" {
				m[x.Path] = x.SHA
			}
		}
		return m
	}
	sm, hm := workflowMap(sourceTree.Tree), workflowMap(headTree.Tree)
	if !bytes.Equal(canonical(sm), canonical(hm)) || sm[".github/workflows/publish.yml"] != p.Build.WorkflowBlobSHA {
		return errors.New("release workflow source differs from admitted main")
	}
	var r run
	if _, e := g.json(ctx, "GET", prefix+"/actions/runs/"+strconv.FormatInt(p.Build.RunID, 10), nil, &r, false); e != nil {
		return e
	}
	if r.ID != p.Build.RunID || r.RunAttempt != p.Build.Attempt || r.WorkflowID != p.Build.WorkflowID || r.HeadSHA != p.Source || r.Path != ".github/workflows/publish.yml" || r.HeadRepository.FullName != Repository || r.Status != "completed" || r.Conclusion != "success" || (r.Event != "push" && r.Event != "workflow_dispatch") {
		return errors.New("release producer is not the exact successful attempt")
	}
	var a buildArtifact
	if _, e := g.json(ctx, "GET", prefix+"/actions/artifacts/"+strconv.FormatInt(p.Build.ArtifactID, 10), nil, &a, false); e != nil {
		return e
	}
	if a.ID != p.Build.ArtifactID || a.Expired || a.Digest != "sha256:"+p.Build.ArtifactSHA256 || a.WorkflowRun.ID != p.Build.RunID || a.WorkflowRun.HeadSHA != p.Source {
		return errors.New("release build artifact identity mismatch or expired")
	}
	return nil
}
func (g *github) byTag(ctx context.Context, p Plan) (release, bool, error) {
	var r release
	status, e := g.json(ctx, "GET", prefix+"/releases/tags/"+p.Tag, nil, &r, false)
	if status == 404 {
		return r, false, nil
	}
	return r, e == nil, e
}
func (g *github) fetchRelease(ctx context.Context, id int64) (release, error) {
	var r release
	_, e := g.json(ctx, "GET", prefix+"/releases/"+strconv.FormatInt(id, 10), nil, &r, false)
	return r, e
}
func (g *github) download(ctx context.Context, a releaseAsset, w io.Writer) error {
	path := prefix + "/releases/assets/" + strconv.FormatInt(a.ID, 10)
	req, e := http.NewRequestWithContext(ctx, "GET", g.api+path, nil)
	if e != nil {
		return e
	}
	req.Header.Set("Authorization", "Bearer "+g.token)
	req.Header.Set("Accept", "application/octet-stream")
	req.Header.Set("X-GitHub-Api-Version", "2026-03-10")
	r, e := g.http.Do(req)
	if e != nil {
		return errors.New("release asset download failed")
	}
	if r.StatusCode == 302 {
		location := r.Header.Get("Location")
		r.Body.Close()
		u, err := url.Parse(location)
		if err != nil || u.Scheme != "https" || u.Host != "release-assets.githubusercontent.com" || u.User != nil || u.Fragment != "" {
			return errors.New("release asset redirect refused")
		}
		req, e = http.NewRequestWithContext(ctx, "GET", location, nil)
		if e != nil {
			return e
		}
		r, e = g.http.Do(req)
		if e != nil {
			return errors.New("release asset download failed")
		}
	}
	defer r.Body.Close()
	if r.StatusCode != 200 {
		return errors.New("release asset download status refused")
	}
	n, e := io.Copy(w, io.LimitReader(r.Body, a.Size+1))
	if e != nil || n != a.Size {
		return errors.New("release asset byte length mismatch")
	}
	return nil
}
