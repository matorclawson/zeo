package delivery

import (
	"context"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strconv"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/localci"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

// ServerLifecyclePolicy is private installed authority. Candidate configuration
// cannot select its own observer, publisher, source bounds or trusted template.
type ServerLifecyclePolicy struct {
	Schema               string `json:"schema"`
	ID                   string `json:"id"`
	TemplatePlanID       string `json:"template_plan_id"`
	TemplateDigest       string `json:"template_digest"`
	PublisherPolicyID    string `json:"publisher_policy_id"`
	PublisherDigest      string `json:"publisher_digest"`
	FirstPipeline        int64  `json:"first_pipeline"`
	MaxCandidates        int    `json:"max_candidates"`
	MaxSourceBytes       int64  `json:"max_source_bytes"`
	MaxRequests          int    `json:"max_requests"`
	MaxStoredSourceBytes int64  `json:"max_stored_source_bytes"`
	FetchTimeoutSeconds  int    `json:"fetch_timeout_seconds"`
}

func (p ServerLifecyclePolicy) validate() error {
	if p.MaxRequests < 1 || p.MaxRequests > 10000 || p.MaxSourceBytes > 256<<20 || p.MaxStoredSourceBytes < p.MaxSourceBytes || p.MaxStoredSourceBytes > 4<<30 {
		return errors.New("ci.server_lifecycle_storage_bounds_invalid")
	}
	if p.Schema != "zeo.server-lifecycle-policy/v1" || !authorityName(p.ID) || !authorityName(p.TemplatePlanID) || !authorityName(p.PublisherPolicyID) || !validDigest("sha256:"+p.TemplateDigest) || !validDigest("sha256:"+p.PublisherDigest) || p.FirstPipeline < 1 || p.MaxCandidates < 1 || p.MaxCandidates > 25 || p.MaxSourceBytes < 1 || p.MaxSourceBytes > 1<<30 || p.FetchTimeoutSeconds < 1 || p.FetchTimeoutSeconds > 600 {
		return errors.New("ci.server_lifecycle_policy_invalid")
	}
	return nil
}

func InstallServerLifecycle(root string, p ServerLifecyclePolicy) error {
	if err := seatprofile.ValidatePrivateDirectory(root); err != nil {
		return err
	}
	if err := p.validate(); err != nil {
		return err
	}
	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
		return err
	}
	return queueJSON(filepath.Join(root, "server-ci", "policies", p.ID+".json"), p, true)
}

func serverLifecycleAuthorities(root string, p ServerLifecyclePolicy) (localci.Plan, DeliveryPolicy, error) {
	plan, err := (localci.Store{Root: root}).Plan(p.TemplatePlanID)
	if err != nil {
		return plan, DeliveryPolicy{}, err
	}
	publisher, err := (DeliveryAuthorityStore{Root: root}).Policy(p.PublisherPolicyID)
	if err != nil {
		return plan, publisher, err
	}
	if plan.Server == nil || plan.Server.Source == nil || localci.Digest(plan) != p.TemplateDigest || localci.Digest(publisher) != p.PublisherDigest || publisher.Repository != plan.Repository || publisher.RepositoryPath != plan.RepositoryPath || publisher.BaseBranch != plan.Server.Source.TargetBranch {
		return plan, publisher, errors.New("ci.server_lifecycle_authority_mismatch")
	}
	return plan, publisher, nil
}

type ServerLifecycleResult struct {
	PullRequest int    `json:"pull_request"`
	Head        string `json:"head"`
	Base        string `json:"base"`
	Pipeline    int64  `json:"pipeline,omitempty"`
	RequestID   string `json:"request_id,omitempty"`
	State       string `json:"state"`
	Reason      string `json:"reason,omitempty"`
}
type ServerLifecycleReport struct {
	PolicyID   string                  `json:"policy_id"`
	At         time.Time               `json:"at"`
	Candidates []ServerLifecycleResult `json:"candidates"`
}
type serverCandidate struct {
	pull               int
	head, base, branch string
}

func serverPipelineMatches(run localci.ServerPipeline, c serverCandidate, first int64) bool {
	if run.Number < first || run.Commit != c.head {
		return false
	}
	if run.Event == "push" || run.Event == "manual" {
		return run.Ref == "refs/heads/"+c.branch
	}
	// Woodpecker's GitHub webhook reports the merge ref even when the
	// pinned clone plugin checks out the exact PR head with merging disabled.
	// Commit equality above and independent source/log checks still bind head.
	prefix := "refs/pull/" + strconv.Itoa(c.pull) + "/"
	return c.pull > 0 && run.Event == "pull_request" && (run.Ref == prefix+"head" || run.Ref == prefix+"merge")
}

// TickServerLifecycle is shared by the standing coordinator and the dedicated
// CI service command. Polling reconciles genuine webhook delivery and supported
// manual triggers; no actor acceptance harness participates in normal work.
func TickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
	if !authorityName(id) {
		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_policy_invalid")
	}
	hold := filepath.Join(root, "server-ci", "held", id+".json")
	if _, err := os.Stat(hold); err == nil {
		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_requires_retry")
	} else if !os.IsNotExist(err) {
		return ServerLifecycleReport{}, err
	}
	report, err := tickServerLifecycle(ctx, root, id)
	if err != nil && ctx.Err() == nil {
		if persistErr := queueJSON(hold, map[string]string{"state": "BLOCKED", "reason": err.Error()}, true); persistErr != nil {
			return report, errors.Join(err, persistErr)
		}
	}
	return report, err
}

func RetryServerLifecycle(root, id string) error {
	if !authorityName(id) {
		return errors.New("ci.server_lifecycle_policy_invalid")
	}
	var p ServerLifecyclePolicy
	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
		return err
	}
	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
		return err
	}
	err := os.Remove(filepath.Join(root, "server-ci", "held", id+".json"))
	if os.IsNotExist(err) {
		return nil
	}
	return err
}

func ServerLifecycleIDs(root string) ([]string, error) {
	entries, err := os.ReadDir(filepath.Join(root, "server-ci", "policies"))
	if os.IsNotExist(err) {
		return nil, nil
	}
	if err != nil {
		return nil, err
	}
	ids := []string{}
	for _, entry := range entries {
		if entry.IsDir() || filepath.Ext(entry.Name()) != ".json" {
			return nil, errors.New("ci.server_lifecycle_inventory_invalid")
		}
		ids = append(ids, entry.Name()[:len(entry.Name())-5])
	}
	return ids, nil
}

func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
	report := ServerLifecycleReport{PolicyID: id, At: time.Now().UTC(), Candidates: []ServerLifecycleResult{}}
	if !authorityName(id) {
		return report, errors.New("ci.server_lifecycle_policy_invalid")
	}
	var policy ServerLifecyclePolicy
	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
		return report, err
	}
	if policy.ID != id || policy.validate() != nil {
		return report, errors.New("ci.server_lifecycle_policy_invalid")
	}
	template, publisher, err := serverLifecycleAuthorities(root, policy)
	if err != nil {
		return report, err
	}
	store := localci.Store{Root: root}
	// One admitted root owns discovery and initial publication. Separate roots
	// must not be installed with competing authority for this repository.
	unlock, err := store.LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
	if err != nil {
		return report, err
	}
	defer unlock()
	client, err := OpenServerCIClient(ctx, publisher)
	if err != nil {
		return report, err
	}
	defer func() { client.Token = "" }()
	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
	if err != nil {
		return report, err
	}
	runs, err := localci.ServerPipelines(ctx, template)
	if err != nil {
		return report, err
	}
	for _, candidate := range candidates {
		if ctx.Err() != nil {
			return report, ctx.Err()
		}
		result := processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
		report.Candidates = append(report.Candidates, result)
	}
	err = queueJSON(filepath.Join(root, "server-ci", "reports", id+".json"), report, false)
	return report, err
}

func stringRepeatZeroSHA() string { return "0000000000000000000000000000000000000000" }

func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy, limit int) ([]serverCandidate, error) {
	target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
	if err != nil {
		return nil, err
	}
	ids, code := c.OpenPulls(ctx, p.Repository, p.BaseBranch)
	if code != "" {
		return nil, errors.New(code)
	}
	candidates := []serverCandidate{}
	for _, id := range ids {
		pull, code := c.pull(ctx, p.Repository, id)
		if code != "" {
			return nil, errors.New(code)
		}
		if pull.Number != id || pull.Merged || pull.Draft || pull.State != "open" || pull.Head.Repo.FullName != p.Repository || pull.Base.Ref != p.BaseBranch || !containsString(p.AuthorLogins, pull.User.Login) || !p.allowsBranch(pull.Head.Ref) {
			continue
		}
		if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
			return nil, errors.New("ci.github_source_observation_changed")
		}
		if len(candidates) >= limit {
			return nil, errors.New("ci.server_candidate_limit")
		}
		candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
	}
	parent, err := c.serverParent(ctx, p.Repository, target)
	if err != nil {
		return nil, err
	}
	candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
	return candidates, nil
}

func processServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, publisher DeliveryPolicy, client GitHubAppClient, candidate serverCandidate, runs []localci.ServerPipeline) ServerLifecycleResult {
	result := ServerLifecycleResult{PullRequest: candidate.pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
	var admittedPlan localci.Plan
	var admittedRequest localci.Request
	fail := func(err error) ServerLifecycleResult {
		result.State = "BLOCKED"
		result.Reason = err.Error()
		if ctx.Err() == nil {
			pendingPlan, pendingRequest := admittedPlan, admittedRequest
			if pendingRequest.ID == "" {
				// A refusal before source storage must also invalidate an old
				// success. This is pending metadata, never an admitted receipt.
				pendingPlan = template
				server, source := *template.Server, *template.Server.Source
				source.PullRequest = candidate.pull
				server.Source, server.BaseSHA = &source, candidate.base
				pendingPlan.Server = &server
				pendingRequest = localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
			}
			if pendingErr := client.serverPending(ctx, localci.Store{Root: root}, pendingPlan, pendingRequest); pendingErr != nil {
				result.Reason = errors.Join(err, pendingErr).Error()
			}
		}
		return result
	}
	var selected localci.ServerPipeline
	for _, run := range runs {
		if serverPipelineMatches(run, candidate, policy.FirstPipeline) && run.Number > selected.Number {
			selected = run
		}
	}
	changedBase := false
	if selected.Number > 0 {
		requests, err := (localci.Store{Root: root}).Requests()
		if err != nil {
			return fail(err)
		}
		for _, request := range requests {
			if request.Repository != template.Repository || request.HeadSHA != candidate.head || request.BaseSHA == candidate.base {
				continue
			}
			prior, err := (localci.Store{Root: root}).Plan(request.PlanID)
			if err != nil {
				return fail(err)
			}
			if prior.Server != nil && prior.Server.Source != nil && prior.Server.Source.PullRequest == candidate.pull && prior.Server.Source.PipelineNumber == selected.Number {
				changedBase = true
			}
		}
	}
	if selected.Number == 0 || changedBase {
		// A normal main push is the admission event for main; absence cannot be
		// replaced with an invented historical execution at service installation.
		if candidate.pull == 0 {
			result.Reason = "ci.server_main_execution_pending"
			return result
		}
		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, "automatic")
		if err != nil {
			return fail(err)
		}
		result.Pipeline = number
		result.Reason = "ci.server_execution_pending"
		return result
	}

	result.Pipeline = selected.Number
	plan := template
	server := *template.Server
	source := *template.Server.Source
	server.Source = &source
	plan.Server = &server
	source.PullRequest = candidate.pull
	source.PipelineNumber = selected.Number
	server.BaseSHA = candidate.base
	server.Event = selected.Event
	server.Ref = selected.Ref
	plan.ID = "server-" + localci.Digest(struct {
		Policy, Head, Base string
		Pipeline           int64
	}{localci.Digest(policy), candidate.head, candidate.base, selected.Number})[:40]
	store := localci.Store{Root: root}
	if err := store.Install(plan); err != nil {
		return fail(err)
	}
	// Freeze a source tuple before execution finishes, so a previous receipt
	// cannot win the publication boundary while a new qualification is pending.
	key := localci.Request{PlanID: plan.ID, PlanDigest: localci.Digest(plan), Repository: plan.Repository, HeadSHA: candidate.head, BaseSHA: candidate.base, Generation: "server"}
	request, err := store.Request(key.Key())
	if err != nil {
		requests, err := store.Requests()
		if err != nil {
			return fail(err)
		}
		if len(requests) >= policy.MaxRequests {
			return fail(errors.New("ci.server_request_capacity_refused"))
		}
		var used int64
		for _, prior := range requests {
			size, err := store.SourceSize(prior.ID)
			if err != nil {
				return fail(err)
			}
			used += size
		}
		if used > policy.MaxStoredSourceBytes-policy.MaxSourceBytes {
			return fail(errors.New("ci.server_source_capacity_refused"))
		}
		bundle, cleanup, err := FreezeFleetSource(ctx, client, root, plan.Repository, candidate.head, candidate.base, policy.MaxSourceBytes, policy.FetchTimeoutSeconds)
		if err != nil {
			return fail(err)
		}
		defer cleanup()
		file, err := os.Open(bundle)
		if err != nil {
			return fail(err)
		}
		request, err = store.PrepareFrozen(ctx, plan.ID, candidate.head, candidate.base, "server", file, policy.MaxSourceBytes)
		file.Close()
		if err != nil {
			return fail(err)
		}
	}
	result.RequestID = request.ID
	admittedPlan, admittedRequest = plan, request
	if err := client.validateServerSource(ctx, plan, request); err != nil {
		return fail(err)
	}
	if selected.Status == "pending" || selected.Status == "running" {
		if err := client.serverPending(ctx, store, plan, request); err != nil {
			return fail(err)
		}
		result.Reason = "ci.server_execution_pending"
		return result
	}
	if selected.Status != "success" && selected.Status != "failure" {
		return fail(fmt.Errorf("ci.server_execution_%s", selected.Status))
	}
	receipt, err := store.ObserveServer(ctx, request.ID, server.CredentialFile, selected.Number)
	if err != nil {
		return fail(err)
	}
	// Re-observe even after a known publication: evidence alteration or target
	// movement is never hidden by a local success marker.
	publication, err := PublishCIReceipt(ctx, store, publisher, request.ID)
	if err != nil {
		return fail(err)
	}
	if err := RecordCIPublication(root, request.ID, publication); err != nil {
		return fail(err)
	}
	result.State = receipt.State
	return result
}
