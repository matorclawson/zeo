package runtimepublication

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"flag"
	"fmt"
	"io"
	"net/url"
	"os"
	"path/filepath"
	"strconv"
	"time"
)

// Receipt is observation, not installation or activation authority.
type Receipt struct {
	Schema     string `json:"schema"`
	PlanSHA256 string `json:"plan_sha256"`
	Source     string `json:"source"`
	Tag        string `json:"tag"`
	ReleaseID  int64  `json:"release_id"`
	Outcome    string `json:"outcome"`
}
type publisher struct {
	github *github
	now    func() time.Time
}
type journal struct {
	dir      string
	sequence int
}

func newJournal(dir string) (*journal, error) {
	if !filepath.IsAbs(dir) || filepath.Clean(dir) != dir {
		return nil, errors.New("absolute new publication journal required")
	}
	parent, e := filepath.EvalSymlinks(filepath.Dir(dir))
	if e != nil || parent != filepath.Dir(dir) {
		return nil, errors.New("canonical journal parent required")
	}
	// Existing directories are never resumed by a mutating operation, even when
	// empty. Unknown outcomes require read-only reconcile and separate recovery.
	if e = os.Mkdir(dir, 0700); e != nil {
		return nil, errors.New("new publication journal required; use reconcile for an earlier attempt")
	}
	if e = syncDirectory(filepath.Dir(dir)); e != nil {
		return nil, e
	}
	return &journal{dir: dir}, nil
}
func syncDirectory(dir string) error {
	f, e := os.Open(dir)
	if e != nil {
		return e
	}
	defer f.Close()
	return f.Sync()
}
func (j *journal) record(step string, id int64, pin string) error {
	j.sequence++
	b := canonical(struct {
		Step       string `json:"step"`
		ReleaseID  int64  `json:"release_id"`
		PlanSHA256 string `json:"plan_sha256"`
	}{step, id, pin})
	f, e := os.OpenFile(filepath.Join(j.dir, fmt.Sprintf("%03d.json", j.sequence)), os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0600)
	if e != nil {
		return e
	}
	_, e = f.Write(b)
	if e == nil {
		e = f.Sync()
	}
	closeErr := f.Close()
	if e == nil {
		e = closeErr
	}
	if e != nil {
		return e
	}
	return syncDirectory(j.dir)
}
func expectedAssets(p Plan, raw []byte) []Asset {
	return append(append([]Asset(nil), p.Assets...), Asset{Name: "runtime-publication.json", Size: int64(len(raw)), SHA256: digest(raw)})
}
func releaseIdentity(r release, p Plan, pin string) error {
	if r.ID <= 0 || r.Tag != p.Tag || r.Name != "ZEO runtime "+p.Tag || r.Body != "Runtime publication plan SHA256: "+pin || r.Prerelease {
		return errors.New("release identity differs from approved publication")
	}
	return nil
}
func (g *github) verifyAssets(ctx context.Context, r release, expected []Asset) error {
	if len(r.Assets) != len(expected) {
		return errors.New("release asset inventory incomplete or unexpected")
	}
	want := map[string]Asset{}
	for _, a := range expected {
		want[a.Name] = a
	}
	ids := map[int64]bool{}
	for _, a := range r.Assets {
		w, ok := want[a.Name]
		if !ok || a.ID <= 0 || ids[a.ID] || a.State != "uploaded" || a.Size != w.Size || a.Digest != "sha256:"+w.SHA256 {
			return errors.New("release asset metadata differs from approved bytes")
		}
		ids[a.ID] = true
		delete(want, a.Name)
		h := sha256.New()
		if e := g.download(ctx, a, h); e != nil {
			return e
		}
		if hex.EncodeToString(h.Sum(nil)) != w.SHA256 {
			return errors.New("independent release asset readback differs from approved bytes")
		}
	}
	return nil
}

// discover includes drafts, which the published-release-by-tag endpoint does
// not promise to expose. A bounded incomplete inventory refuses.
func (g *github) discover(ctx context.Context, p Plan) (release, bool, error) {
	var found release
	seen := false
	for page := 1; page <= 10; page++ {
		var list []release
		if _, e := g.json(ctx, "GET", prefix+"/releases?per_page=100&page="+strconv.Itoa(page), nil, &list, false); e != nil {
			return found, false, e
		}
		for _, r := range list {
			if r.Tag == p.Tag {
				if seen {
					return found, false, errors.New("multiple releases claim publication tag")
				}
				found = r
				seen = true
			}
		}
		if len(list) < 100 {
			return found, seen, nil
		}
	}
	return found, false, errors.New("release inventory exceeds discovery bound")
}
func (x publisher) reconcile(ctx context.Context, p Plan, raw []byte) (Receipt, error) {
	receipt := Receipt{"zeo.runtime-publication-observation/v1", digest(raw), p.Source, p.Tag, 0, "NOT_OBSERVED"}
	if e := x.github.tag(ctx, p); e != nil {
		return receipt, e
	}
	r, found, e := x.github.discover(ctx, p)
	if e != nil || !found {
		return receipt, e
	}
	if e = releaseIdentity(r, p, digest(raw)); e != nil {
		return receipt, e
	}
	receipt.ReleaseID = r.ID
	if r.Draft {
		receipt.Outcome = "DRAFT_REQUIRES_SEPARATE_RECOVERY"
		return receipt, nil
	}
	if !r.Immutable {
		return receipt, errors.New("published release is not immutable")
	}
	if e = x.github.verifyAssets(ctx, r, expectedAssets(p, raw)); e != nil {
		return receipt, e
	}
	receipt.Outcome = "PUBLISHED"
	return receipt, nil
}
func (x publisher) publish(ctx context.Context, p Plan, raw []byte, in *inputs, state string) (Receipt, error) {
	receipt := Receipt{"zeo.runtime-publication-observation/v1", digest(raw), p.Source, p.Tag, 0, "UNKNOWN"}
	pin := digest(raw)
	if e := p.Validate(x.now(), false); e != nil {
		return receipt, e
	}
	if e := x.github.preflight(ctx, p); e != nil {
		return receipt, e
	}
	if _, found, e := x.github.discover(ctx, p); e != nil {
		return receipt, e
	} else if found {
		return receipt, errors.New("release tag already has a release; only reconcile is admitted")
	}
	j, e := newJournal(state)
	if e != nil {
		return receipt, e
	}
	if e = p.Validate(x.now(), false); e != nil {
		return receipt, e
	}
	if e = j.record("create-intent", 0, pin); e != nil {
		return receipt, e
	}
	var r release
	body := map[string]any{"tag_name": p.Tag, "target_commitish": p.Source, "name": "ZEO runtime " + p.Tag, "body": "Runtime publication plan SHA256: " + pin, "draft": true, "prerelease": false, "make_latest": "false"}
	if _, e = x.github.json(ctx, "POST", prefix+"/releases", body, &r, false); e != nil {
		return receipt, e
	}
	if e = releaseIdentity(r, p, pin); e != nil {
		return receipt, e
	}
	receipt.ReleaseID = r.ID
	if !r.Draft || r.Immutable || len(r.Assets) != 0 {
		return receipt, errors.New("fresh empty mutable draft required")
	}
	if e = j.record("draft-observed", r.ID, pin); e != nil {
		return receipt, e
	}
	expected := expectedAssets(p, raw)
	for _, a := range expected {
		var reader io.Reader = bytes.NewReader(raw)
		f := in.files[a.Name]
		if f != nil {
			if e = verifyFile(f, a); e != nil {
				return receipt, e
			}
			// HTTP owns its request body, never the retained input descriptor.
			// SectionReader also uses ReadAt, so transport reads cannot share
			// the seek offset used by our independent post-upload hash.
			reader = io.NewSectionReader(f, 0, a.Size)
		}
		if e = p.Validate(x.now(), false); e != nil {
			return receipt, e
		}
		if e = j.record("upload-intent:"+a.Name, r.ID, pin); e != nil {
			return receipt, e
		}
		response, err := x.github.request(ctx, "POST", prefix+"/releases/"+strconv.FormatInt(r.ID, 10)+"/assets?name="+url.QueryEscape(a.Name), reader, a.Size, false, true)
		if err != nil {
			return receipt, err
		}
		status := response.StatusCode
		payload, readErr := io.ReadAll(io.LimitReader(response.Body, maxJSON+1))
		response.Body.Close()
		if status != 201 || readErr != nil || len(payload) > maxJSON {
			return receipt, errors.New("asset upload outcome unknown; use reconcile")
		}
		var got releaseAsset
		if e = uniqueJSON(payload); e != nil {
			return receipt, e
		}
		if e = decodeAPI(payload, &got); e != nil {
			return receipt, e
		}
		if got.ID <= 0 || got.Name != a.Name || got.Size != a.Size || got.Digest != "sha256:"+a.SHA256 || got.State != "uploaded" {
			return receipt, errors.New("uploaded asset identity mismatch")
		}
		if f != nil {
			if e = verifyFile(f, a); e != nil {
				return receipt, e
			}
		}
		if e = j.record("upload-observed:"+a.Name, r.ID, pin); e != nil {
			return receipt, e
		}
	}
	r, e = x.github.fetchRelease(ctx, r.ID)
	if e != nil {
		return receipt, e
	}
	if e = releaseIdentity(r, p, pin); e != nil {
		return receipt, e
	}
	if !r.Draft {
		return receipt, errors.New("draft state changed before publication")
	}
	if e = x.github.verifyAssets(ctx, r, expected); e != nil {
		return receipt, e
	}
	if e = x.github.preflight(ctx, p); e != nil {
		return receipt, e
	}
	if e = p.Validate(x.now(), false); e != nil {
		return receipt, e
	}
	if e = j.record("publish-intent", r.ID, pin); e != nil {
		return receipt, e
	}
	var published release
	if _, e = x.github.json(ctx, "PATCH", prefix+"/releases/"+strconv.FormatInt(r.ID, 10), map[string]any{"draft": false, "make_latest": "false"}, &published, false); e != nil {
		return receipt, e
	}
	// Ignore write response as proof. A fresh GET plus actual asset downloads is
	// required; a failed read never causes a repeated write or a delete.
	published, e = x.github.fetchRelease(ctx, r.ID)
	if e != nil {
		return receipt, e
	}
	if e = releaseIdentity(published, p, pin); e != nil {
		return receipt, e
	}
	if published.Draft || !published.Immutable {
		return receipt, errors.New("published immutable release not observed")
	}
	if e = x.github.tag(ctx, p); e != nil {
		return receipt, e
	}
	if e = x.github.verifyAssets(ctx, published, expected); e != nil {
		return receipt, e
	}
	if e = j.record("published-readback-verified", r.ID, pin); e != nil {
		return receipt, e
	}
	receipt.Outcome = "PUBLISHED"
	return receipt, nil
}

// Run exposes one narrow existing-binary surface. Check is offline; reconcile
// never sends a provider mutation, including after expiration or a lost reply.
func Run(ctx context.Context, args []string, out io.Writer) error {
	if len(args) == 0 {
		return errors.New("runtime-publication check, publish, or reconcile required")
	}
	mode := args[0]
	if mode != "check" && mode != "publish" && mode != "reconcile" {
		return errors.New("invalid runtime-publication operation")
	}
	fs := flag.NewFlagSet("runtime-publication", flag.ContinueOnError)
	fs.SetOutput(io.Discard)
	path := fs.String("plan", "", "")
	pin := fs.String("plan-sha256", "", "")
	assets := fs.String("assets", "", "")
	state := fs.String("state", "", "")
	if e := fs.Parse(args[1:]); e != nil || fs.NArg() != 0 {
		return errors.New("invalid runtime-publication arguments")
	}
	p, raw, e := loadPlan(*path, *pin, time.Now(), mode == "reconcile")
	if e != nil {
		return e
	}
	if mode == "reconcile" && (*assets != "" || *state != "") {
		return errors.New("reconcile takes only the original pinned plan")
	}
	if mode != "reconcile" {
		in, err := loadInputs(*assets, p)
		if err != nil {
			return err
		}
		defer in.close()
		if mode == "check" {
			if *state != "" {
				return errors.New("offline check does not create a journal")
			}
			_, e = fmt.Fprintln(out, "publication inputs verified; provider authority and platform evidence remain independently admitted")
			return e
		}
		g, err := productionGitHub(os.Getenv("ZEO_RUNTIME_PUBLICATION_TOKEN"), os.Getenv("ZEO_RUNTIME_PUBLICATION_SETTINGS_TOKEN"))
		if err != nil {
			return err
		}
		r, err := (publisher{g, time.Now}).publish(ctx, p, raw, in, *state)
		if err != nil {
			return err
		}
		_, e = out.Write(canonical(r))
		return e
	}
	g, e := productionGitHub(os.Getenv("ZEO_RUNTIME_PUBLICATION_TOKEN"), "")
	if e != nil {
		return e
	}
	r, e := (publisher{g, time.Now}).reconcile(ctx, p, raw)
	if e != nil {
		return e
	}
	_, e = out.Write(canonical(r))
	return e
}
