// Offline fixture transport only. No networking, authentication or live gh.
package main

import (
	"encoding/json"
	"fmt"
	"net/url"
	"os"
	"strconv"
	"strings"
	"time"
)

type Repo struct {
	Metadata     map[string]any
	Rules        map[string]map[string]any
	Protection   map[string]any
	Signatures   bool
	Organization bool
}
type Call struct {
	Method, Path string
	Payload      any
}
type State struct {
	Repos      map[string]*Repo
	NextID     int
	Role       string
	Calls      []Call
	Fail       string
	ApproverID int
}

func clone(v map[string]any) map[string]any {
	b, _ := json.Marshal(v)
	var out map[string]any
	json.Unmarshal(b, &out)
	return out
}

// Model observed GitHub PR readback defaults, not a payload echo.
func serverRule(v map[string]any, organization bool) map[string]any {
	v = clone(v)
	for _, raw := range v["rules"].([]any) {
		r := raw.(map[string]any)
		if r["type"] == "pull_request" {
			p := r["parameters"].(map[string]any)
			if _, ok := p["required_reviewers"]; !ok {
				p["required_reviewers"] = []any{}
			}
			if _, ok := p["require_extra_approval_for_unattributed_changes"]; !ok {
				p["require_extra_approval_for_unattributed_changes"] = true
			}
			if organization {
				if _, ok := p["dismissal_restriction"]; !ok {
					p["dismissal_restriction"] = map[string]any{"enabled": false, "allowed_actors": []any{}}
				}
			}
		}
	}
	return v
}
func load(p string) *State {
	b, e := os.ReadFile(p)
	if e != nil {
		panic(e)
	}
	s := &State{}
	if e = json.Unmarshal(b, s); e != nil {
		panic(e)
	}
	return s
}
func save(p string, s *State) {
	b, e := json.Marshal(s)
	if e != nil {
		panic(e)
	}
	if e = os.WriteFile(p+".tmp", b, 0600); e != nil {
		panic(e)
	}
	if e = os.Rename(p+".tmp", p); e != nil {
		panic(e)
	}
}
func reply(status int, v any) {
	fmt.Printf("HTTP/2.0 %d\nContent-Type: application/json\n\n", status)
	if v != nil {
		json.NewEncoder(os.Stdout).Encode(v)
	}
	if status >= 400 {
		os.Exit(1)
	}
}
func rawProtection(body map[string]any) map[string]any {
	p := clone(body)
	for _, k := range []string{"enforce_admins", "required_linear_history", "allow_force_pushes", "allow_deletions", "block_creations", "required_conversation_resolution", "lock_branch", "allow_fork_syncing"} {
		if v, ok := p[k]; ok {
			p[k] = map[string]any{"enabled": v}
		}
	}
	expand := func(v any) any {
		if v == nil {
			return nil
		}
		m := v.(map[string]any)
		for _, k := range []string{"users", "teams", "apps"} {
			a := []any{}
			key := "slug"
			if k == "users" {
				key = "login"
			}
			for _, s := range m[k].([]any) {
				a = append(a, map[string]any{key: s})
			}
			m[k] = a
		}
		return m
	}
	if r, ok := p["restrictions"]; ok {
		p["restrictions"] = expand(r)
	}
	if r, ok := p["required_pull_request_reviews"].(map[string]any); ok {
		for _, k := range []string{"dismissal_restrictions", "bypass_pull_request_allowances"} {
			if v, ok := r[k]; ok {
				r[k] = expand(v)
			}
		}
	}
	return p
}
func seed(path, manifest string) {
	b, e := os.ReadFile(manifest)
	if e != nil {
		panic(e)
	}
	var m struct {
		Repositories []struct {
			Repo    string         `json:"repo"`
			ID      int            `json:"repo_id"`
			Branch  string         `json:"default_branch"`
			Quality map[string]any `json:"desired_quality_template"`
		}
	}
	if e = json.Unmarshal(b, &m); e != nil {
		panic(e)
	}
	s := &State{Repos: map[string]*Repo{}, NextID: 2000, Role: "admin", ApproverID: 777777}
	for i, row := range m.Repositories {
		rule := map[string]any{"id": 1000 + i, "name": "legacy branch policy", "source_type": "Repository", "source": row.Repo, "target": "branch", "enforcement": "active", "bypass_actors": []any{}, "conditions": map[string]any{"ref_name": map[string]any{"include": []any{"refs/heads/*"}, "exclude": []any{}}}, "rules": []any{map[string]any{"type": "non_fast_forward"}}}
		checks := []any{}
		for _, rv := range row.Quality["rules"].([]any) {
			rr := rv.(map[string]any)
			if rr["type"] != "required_status_checks" {
				continue
			}
			for _, cv := range rr["parameters"].(map[string]any)["required_status_checks"].([]any) {
				c := cv.(map[string]any)
				if c["context"] != "council/approve" {
					checks = append(checks, map[string]any{"context": c["context"], "app_id": c["integration_id"]})
				}
			}
		}
		var legacyChecks any
		if len(checks) > 0 {
			legacyChecks = map[string]any{"strict": true, "checks": checks}
		}
		body := map[string]any{"required_status_checks": legacyChecks, "enforce_admins": true, "required_pull_request_reviews": map[string]any{"dismiss_stale_reviews": true, "require_code_owner_reviews": true, "required_approving_review_count": 1, "require_last_push_approval": false}, "restrictions": nil, "required_linear_history": false, "allow_force_pushes": false, "allow_deletions": false, "block_creations": false, "required_conversation_resolution": false, "lock_branch": false, "allow_fork_syncing": false}
		s.Repos[row.Repo] = &Repo{Metadata: map[string]any{"id": row.ID, "full_name": row.Repo, "default_branch": row.Branch, "permissions": map[string]any{"admin": true}, "archived": false, "disabled": false, "allow_merge_commit": true, "allow_squash_merge": true, "allow_rebase_merge": true, "allow_auto_merge": false, "delete_branch_on_merge": false}, Rules: map[string]map[string]any{strconv.Itoa(1000 + i): rule}, Protection: rawProtection(body), Signatures: true, Organization: strings.HasPrefix(row.Repo, "zeroemployeeorg/") || strings.HasPrefix(row.Repo, "profrodai/")}
	}
	save(path, s)
}
func main() {
	if len(os.Args) > 1 && os.Args[1] == "seed" {
		seed(os.Args[2], os.Args[3])
		return
	}
	file := os.Getenv("FAKE_RULES_STATE")
	if file == "" {
		panic("offline transport requires its own fixture state")
	}
	s := load(file)
	method, path, input := "GET", "", ""
	for i := 1; i < len(os.Args); i++ {
		switch os.Args[i] {
		case "api", "--include":
		case "--hostname":
			i++
			if os.Args[i] != "github.com" {
				panic("unexpected hostname")
			}
		case "--method":
			i++
			method = os.Args[i]
		case "--input":
			i++
			input = os.Args[i]
		case "-H":
			i++
		default:
			if !strings.HasPrefix(os.Args[i], "-") {
				path = os.Args[i]
			}
		}
	}
	u, e := url.Parse("https://fixture.invalid/" + path)
	if e != nil {
		panic(e)
	}
	p := strings.TrimPrefix(u.Path, "/")
	var body map[string]any
	if input != "" {
		b, e := os.ReadFile(input)
		if e != nil {
			panic(e)
		}
		if e = json.Unmarshal(b, &body); e != nil {
			panic(e)
		}
	}
	s.Calls = append(s.Calls, Call{method, p, body})
	if p == "user" {
		save(file, s)
		reply(200, map[string]any{"login": "operator-fixture"})
		return
	}
	if p == "apps/mator-approver" && method == "GET" {
		save(file, s)
		reply(200, map[string]any{"slug": "mator-approver", "id": s.ApproverID})
		return
	}
	parts := strings.Split(p, "/")
	if len(parts) < 3 || parts[0] != "repos" {
		save(file, s)
		reply(404, map[string]any{"message": "offline endpoint absent"})
		return
	}
	repoName := parts[1] + "/" + parts[2]
	r := s.Repos[repoName]
	if r == nil {
		save(file, s)
		reply(404, map[string]any{"message": "fixture repository absent"})
		return
	}
	tail := strings.Join(parts[3:], "/")
	if method != "GET" && s.Fail == method+" "+p {
		s.Fail = ""
		save(file, s)
		reply(500, map[string]any{"message": "injected request failure"})
		return
	}
	switch {
	case tail == "" && method == "GET":
		save(file, s)
		reply(200, r.Metadata)
	case strings.HasPrefix(tail, "pulls/") && method == "GET":
		save(file, s)
		reply(200, map[string]any{"merged": true, "merge_commit_sha": strings.Repeat("a", 40), "merged_by": map[string]any{"login": "mator-merger[bot]"}, "merged_at": time.Now().UTC().Format(time.RFC3339)})
	case tail == "collaborators/matorclawson/permission" && method == "GET":
		save(file, s)
		reply(200, map[string]any{"role_name": s.Role, "permission": s.Role, "user": map[string]any{"permissions": map[string]any{"admin": s.Role == "admin"}}})
	case tail == "collaborators/matorclawson" && method == "PUT":
		v := body["permission"].(string)
		if v == "push" {
			v = "write"
		}
		s.Role = v
		save(file, s)
		reply(204, nil)
	case tail == "collaborators" && method == "GET":
		save(file, s)
		reply(200, []any{map[string]any{"login": "matorclawson"}})
	case tail == "branches" && method == "GET":
		save(file, s)
		reply(200, []any{map[string]any{"name": "main"}, map[string]any{"name": "release/x"}})
	case strings.HasPrefix(tail, "rules/branches/") && method == "GET":
		save(file, s)
		reply(200, []any{})
	case tail == "branches/main/protection/required_signatures":
		if r.Protection == nil {
			save(file, s)
			reply(404, map[string]any{"message": "no protection"})
			return
		}
		if method == "POST" {
			r.Signatures = true
		}
		save(file, s)
		reply(200, map[string]any{"enabled": r.Signatures})
	case strings.HasPrefix(tail, "branches/") && strings.HasSuffix(tail, "/protection"):
		if tail != "branches/main/protection" {
			save(file, s)
			reply(404, map[string]any{"message": "no classic feature protection"})
			return
		}
		if method == "DELETE" {
			r.Protection = nil
			r.Signatures = false
			save(file, s)
			reply(204, nil)
			return
		}
		if method == "PUT" {
			r.Protection = rawProtection(body)
		}
		save(file, s)
		if r.Protection == nil {
			reply(404, map[string]any{"message": "no classic protection"})
		} else {
			reply(200, r.Protection)
		}
	case tail == "rulesets" && method == "GET":
		a := []any{}
		for _, v := range r.Rules {
			a = append(a, v)
		}
		save(file, s)
		reply(200, a)
	case tail == "rulesets" && method == "POST":
		id := s.NextID
		s.NextID++
		v := serverRule(body, r.Organization)
		v["id"] = id
		v["source_type"] = "Repository"
		v["source"] = repoName
		r.Rules[strconv.Itoa(id)] = v
		save(file, s)
		reply(201, v)
	case strings.HasPrefix(tail, "rulesets/"):
		id := strings.TrimPrefix(tail, "rulesets/")
		v := r.Rules[id]
		if v == nil {
			save(file, s)
			reply(404, map[string]any{"message": "fixture ruleset absent"})
			return
		}
		if method == "DELETE" {
			delete(r.Rules, id)
			save(file, s)
			reply(204, nil)
			return
		}
		if method == "PUT" {
			v = serverRule(body, r.Organization)
			n, _ := strconv.Atoi(id)
			v["id"] = n
			v["source_type"] = "Repository"
			v["source"] = repoName
			r.Rules[id] = v
		}
		save(file, s)
		reply(200, v)
	default:
		save(file, s)
		reply(404, map[string]any{"message": "unsupported offline endpoint"})
	}
}
