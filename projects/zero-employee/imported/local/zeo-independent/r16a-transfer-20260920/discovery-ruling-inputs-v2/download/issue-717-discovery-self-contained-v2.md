
## /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/discovery-ruling-inputs-v2/brief.md

Full-file SHA256 `9f8e0a538fbb87bc6d3b1005b4e11c78a378ed14795d7f6e74f9be47ce146a1f`

```text
0001: # Self-contained response to elder5754268662
0002: 
0003: ## What is proved, and what remains UNKNOWN
0004: 
0005: Qualified controller source at6f26535b (binary54800dd4) compares TWO FRESH observations in one discovery pass: main ref SHA fetched at server_lifecycle.go:213, then each PR fetched at223. It does not compare an old persisted candidate record with a fresh record. At230-231 it returns a global error for invalid head SHA OR PR base SHA differing from that target. Caller191-194 returns before processing any candidate at199-204. Main is appended only at242, after all PRs. Therefore one qualifying stale PR can abort all discovery; this property is directly proved by the code below.
0006: 
0007: The exact App response bytes and offending PR number from the failed pass are NOT RETAINED. The runtime persisted only the reason in held.json; no candidate report was written because it returned before206. Consequently PR131 as the specific live offender is an inference from the independent observations below, not a claim to have recovered the App's exact observations. No replay or new Keychain access performed to manufacture them.
0008: 
0009: Independent retained contributor GETs: current main6f26535b63460b25665f5b4ea17f1dcd72e05b35; PR131 head8305fd3cd3a5dfa47e7385b75e4c9531bc43f132 and base df65a6c714497e45f1b7b7ed8f25824173de0caa; PR132 head58d06c7aed009c90b3fdf3458827a10d5e42e2a1 and base6f26535b. Full records below. Both PRs pass author/prefix/state/repository filters; admitted publisher allows profrod-principal and principal/. Independent repeated September21 reads agreed (prior packet). This isolates the base mismatch in the independent observation, not a logged App comparison.
0010: 
0011: ## Precise proposed predicate, not implemented
0012: 
0013: For each otherwise admitted PR, retain id/head/base/target and a row-local reason. If head invalid or base!=target: append BLOCKED(reason=source_observation_changed or stale_base) row, do not dispatch or attest that PR, continue the loop. Stable candidates retain all existing dispatch/publication validation; main remains a candidate. Transport/auth failures still fail closed. Explicit --pull request validates its requested PR directly or selects from a discovery result without allowing an unrelated blocked row to abort selection. Directly requesting a stale PR still refuses. Regression cases: stale131+stable132+main; stale target request; invalid SHA; target advances between observations; transport401; source changes at effect boundary. This is SOW02 proposal, not a deployed correction.
0014: 
0015: For immediate recovery the elder's proposed owner reconciliation of PR131 is distinct: operator updates its branch onto main or closes it; Codex does neither. After current observations stabilize, only the supported lifecycle retry clears its retained hold, then operator restarts it. No blind restart under unchanged conditions.
0016: 
0017: ## Worker stderr instruction completed
0018: 
0019: worker.stderr is ZERO BYTES (included, SHA256e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855). No diskutil stderr/output around21:30:39Z survives there. external_storage.go:111-117 sets10s timeout, calls cmd.Output(), then discards path, wrapped error and captured result, returning only ci.storage_identity_unavailable on command error or oversized stdout. Exact volume, underlying error and whether timeout occurred are UNKNOWN. Malformed XML would instead return ci.storage_volume_mismatch at119-121; previous generic speculation about malformed output is narrowed accordingly.
0020: 
0021: Proposed SOW02 diagnostic finding beside C1: retain volume path, bounded diagnostic stderr/exit cause and wrapped timeout/error when identity observation fails; no credentials. This is not diagnosed as a capacity problem.
0022: 
0023: Per elder, operator may now independently bootout parked v2 and resume v3 via kickstart after these reads; neither performed by Codex. Subsequent readiness must be regenerated. Controller-discovery change still awaits ruling on these code bytes. All source and compared independent observation records needed for that decision are embedded here; no link to private prior evidence is required.
```

## /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/delivery/server_lifecycle.go

Full-file SHA256 `f5f0fab7cde531bef80c7e6e3bcfe4a4b9a2b4ee0f9c3996fc2b2eceefa1d300`

```text
0103: 
0104: // TickServerLifecycle is shared by the standing coordinator and the dedicated
0105: // CI service command. Polling reconciles genuine webhook delivery and supported
0106: // manual triggers; no actor acceptance harness participates in normal work.
0107: func TickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
0108: 	if !authorityName(id) {
0109: 		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_policy_invalid")
0110: 	}
0111: 	hold := filepath.Join(root, "server-ci", "held", id+".json")
0112: 	if _, err := os.Stat(hold); err == nil {
0113: 		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_requires_retry")
0114: 	} else if !os.IsNotExist(err) {
0115: 		return ServerLifecycleReport{}, err
0116: 	}
0117: 	report, err := tickServerLifecycle(ctx, root, id)
0118: 	if err != nil && ctx.Err() == nil {
0119: 		if persistErr := queueJSON(hold, map[string]string{"state": "BLOCKED", "reason": err.Error()}, true); persistErr != nil {
0120: 			return report, errors.Join(err, persistErr)
0121: 		}
0122: 	}
0123: 	return report, err
0124: }
0125: 
0126: func RetryServerLifecycle(root, id string) error {
0127: 	if !authorityName(id) {
0128: 		return errors.New("ci.server_lifecycle_policy_invalid")
0129: 	}
0130: 	var p ServerLifecyclePolicy
0131: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
0132: 		return err
0133: 	}
0134: 	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
0135: 		return err
0136: 	}
0137: 	err := os.Remove(filepath.Join(root, "server-ci", "held", id+".json"))
0138: 	if os.IsNotExist(err) {
0139: 		return nil
0140: 	}
0141: 	return err
0142: }
0143: 
0144: func ServerLifecycleIDs(root string) ([]string, error) {
0145: 	entries, err := os.ReadDir(filepath.Join(root, "server-ci", "policies"))
0146: 	if os.IsNotExist(err) {
0147: 		return nil, nil
0148: 	}
0149: 	if err != nil {
0150: 		return nil, err
0151: 	}
0152: 	ids := []string{}
0153: 	for _, entry := range entries {
0154: 		if entry.IsDir() || filepath.Ext(entry.Name()) != ".json" {
0155: 			return nil, errors.New("ci.server_lifecycle_inventory_invalid")
0156: 		}
0157: 		ids = append(ids, entry.Name()[:len(entry.Name())-5])
0158: 	}
0159: 	return ids, nil
0160: }
0161: 
0162: func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
0163: 	report := ServerLifecycleReport{PolicyID: id, At: time.Now().UTC(), Candidates: []ServerLifecycleResult{}}
0164: 	if !authorityName(id) {
0165: 		return report, errors.New("ci.server_lifecycle_policy_invalid")
0166: 	}
0167: 	var policy ServerLifecyclePolicy
0168: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
0169: 		return report, err
0170: 	}
0171: 	if policy.ID != id || policy.validate() != nil {
0172: 		return report, errors.New("ci.server_lifecycle_policy_invalid")
0173: 	}
0174: 	template, publisher, err := serverLifecycleAuthorities(root, policy)
0175: 	if err != nil {
0176: 		return report, err
0177: 	}
0178: 	store := localci.Store{Root: root}
0179: 	// One admitted root owns discovery and initial publication. Separate roots
0180: 	// must not be installed with competing authority for this repository.
0181: 	unlock, err := store.LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
0182: 	if err != nil {
0183: 		return report, err
0184: 	}
0185: 	defer unlock()
0186: 	client, err := OpenServerCIClient(ctx, publisher)
0187: 	if err != nil {
0188: 		return report, err
0189: 	}
0190: 	defer func() { client.Token = "" }()
0191: 	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
0192: 	if err != nil {
0193: 		return report, err
0194: 	}
0195: 	runs, err := localci.ServerPipelines(ctx, template)
0196: 	if err != nil {
0197: 		return report, err
0198: 	}
0199: 	for _, candidate := range candidates {
0200: 		if ctx.Err() != nil {
0201: 			return report, ctx.Err()
0202: 		}
0203: 		result := processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
0204: 		report.Candidates = append(report.Candidates, result)
0205: 	}
0206: 	err = queueJSON(filepath.Join(root, "server-ci", "reports", id+".json"), report, false)
0207: 	return report, err
0208: }
0209: 
0210: func stringRepeatZeroSHA() string { return "0000000000000000000000000000000000000000" }
0211: 
0212: func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy, limit int) ([]serverCandidate, error) {
0213: 	target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
0214: 	if err != nil {
0215: 		return nil, err
0216: 	}
0217: 	ids, code := c.OpenPulls(ctx, p.Repository, p.BaseBranch)
0218: 	if code != "" {
0219: 		return nil, errors.New(code)
0220: 	}
0221: 	candidates := []serverCandidate{}
0222: 	for _, id := range ids {
0223: 		pull, code := c.pull(ctx, p.Repository, id)
0224: 		if code != "" {
0225: 			return nil, errors.New(code)
0226: 		}
0227: 		if pull.Number != id || pull.Merged || pull.Draft || pull.State != "open" || pull.Head.Repo.FullName != p.Repository || pull.Base.Ref != p.BaseBranch || !containsString(p.AuthorLogins, pull.User.Login) || !p.allowsBranch(pull.Head.Ref) {
0228: 			continue
0229: 		}
0230: 		if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
0231: 			return nil, errors.New("ci.github_source_observation_changed")
0232: 		}
0233: 		if len(candidates) >= limit {
0234: 			return nil, errors.New("ci.server_candidate_limit")
0235: 		}
0236: 		candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
0237: 	}
0238: 	parent, err := c.serverParent(ctx, p.Repository, target)
0239: 	if err != nil {
0240: 		return nil, err
0241: 	}
0242: 	candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
0243: 	return candidates, nil
0244: }
```

## /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/delivery/server_trigger.go

Full-file SHA256 `0b5a96a7c7859434facef48cebcac643219feb0e498a5038b834ecdd8c8ebd99`

```text
0013: func RequestServerQualification(ctx context.Context, root, id string, pull int, generation string) (ServerLifecycleResult, error) {
0014: 	var result ServerLifecycleResult
0015: 	if !authorityName(id) || !authorityName(generation) || len(generation) > 64 || pull < 0 {
0016: 		return result, errors.New("ci.server_manual_request_invalid")
0017: 	}
0018: 	var policy ServerLifecyclePolicy
0019: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
0020: 		return result, err
0021: 	}
0022: 	if policy.ID != id || policy.validate() != nil {
0023: 		return result, errors.New("ci.server_lifecycle_policy_invalid")
0024: 	}
0025: 	template, publisher, err := serverLifecycleAuthorities(root, policy)
0026: 	if err != nil {
0027: 		return result, err
0028: 	}
0029: 	unlock, err := (localci.Store{Root: root}).LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
0030: 	if err != nil {
0031: 		return result, err
0032: 	}
0033: 	defer unlock()
0034: 	client, err := OpenServerCIClient(ctx, publisher)
0035: 	if err != nil {
0036: 		return result, err
0037: 	}
0038: 	defer func() { client.Token = "" }()
0039: 	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
0040: 	if err != nil {
0041: 		return result, err
0042: 	}
0043: 	runs, err := localci.ServerPipelines(ctx, template)
0044: 	if err != nil {
0045: 		return result, err
0046: 	}
0047: 	for _, candidate := range candidates {
0048: 		if candidate.pull != pull {
0049: 			continue
0050: 		}
0051: 		result = ServerLifecycleResult{PullRequest: pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
0052: 		for _, run := range runs {
0053: 			if serverPipelineMatches(run, candidate, policy.FirstPipeline) && (run.Status == "pending" || run.Status == "running") {
0054: 				return result, errors.New("ci.server_execution_already_pending")
0055: 			}
0056: 		}
0057: 		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, generation)
0058: 		result.Pipeline = number
0059: 		return result, err
0060: 	}
0061: 	return result, errors.New("ci.server_candidate_not_admitted")
0062: }
```

## /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/delivery/server_source.go

Full-file SHA256 `45bb21a768df439abc664598dcaad97c5e5201d61972fc199098957dca89b179`

```text
0030: 
0031: func (c GitHubAppClient) serverTarget(ctx context.Context, repository, branch string) (string, error) {
0032: 	var ref struct {
0033: 		Object struct {
0034: 			SHA string `json:"sha"`
0035: 		} `json:"object"`
0036: 	}
0037: 	if code := c.do(ctx, http.MethodGet, "/repos/"+repository+"/git/ref/heads/"+url.PathEscape(branch), nil, &ref); code != "" {
0038: 		return "", errors.New(code)
0039: 	}
0040: 	if !validSHA(ref.Object.SHA) {
0041: 		return "", errors.New("ci.github_target_invalid")
0042: 	}
0043: 	return ref.Object.SHA, nil
0044: }
0045: 
0046: func (c GitHubAppClient) serverParent(ctx context.Context, repository, head string) (string, error) {
0047: 	var commit struct {
```

## /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/localci/external_storage.go

Full-file SHA256 `ba0a207cd36c288ed9b3dc55f1136af8aa30607efc3511986340184072f3ae37`

```text
0104: func validateVolume(path, uuid string, reserve uint64) error {
0105: 	if runtime.GOOS != "darwin" {
0106: 		return errors.New("ci.storage_platform_unsupported")
0107: 	}
0108: 	if info, err := os.Lstat(path); err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
0109: 		return errors.New("ci.storage_mount_unavailable")
0110: 	}
0111: 	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
0112: 	defer cancel()
0113: 	cmd := exec.CommandContext(ctx, "/usr/sbin/diskutil", "info", "-plist", path)
0114: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
0115: 	raw, err := cmd.Output()
0116: 	if err != nil || len(raw) > 1<<20 {
0117: 		return errors.New("ci.storage_identity_unavailable")
0118: 	}
0119: 	values, err := volumeStrings(raw)
0120: 	if err != nil || values["MountPoint"] != path || !strings.EqualFold(values["VolumeUUID"], uuid) {
0121: 		return errors.New("ci.storage_volume_mismatch")
0122: 	}
0123: 	var stat unix.Statfs_t
0124: 	if err := unix.Statfs(path, &stat); err != nil || stat.Bsize <= 0 {
0125: 		return errors.New("ci.storage_measurement_unavailable")
0126: 	}
0127: 	unit := uint64(stat.Bsize)
0128: 	if uint64(stat.Blocks) > math.MaxUint64/unit || uint64(stat.Bavail) > math.MaxUint64/unit {
0129: 		return errors.New("ci.storage_measurement_overflow")
0130: 	}
0131: 	return storageCapacity(uint64(stat.Blocks)*unit, uint64(stat.Bavail)*unit, reserve)
0132: }
0133: 
0134: func (s ExternalStorage) validateLive() error {
0135: 	if err := s.validate(); err != nil {
0136: 		return err
0137: 	}
0138: 	// No MkdirAll occurs before these checks: a missing mount stays missing.
0139: 	if err := validateVolume(s.MountPoint, s.VolumeUUID, s.ReservedBytes); err != nil {
0140: 		return err
0141: 	}
0142: 	if err := validateVolume(s.ParentMountPoint, s.ParentVolumeUUID, s.ParentReservedBytes); err != nil {
0143: 		return err
0144: 	}
0145: 	if err := seatprofile.ValidatePrivateDirectory(s.ColimaHome); err != nil {
0146: 		return errors.New("ci.storage_root_unsafe")
```

## /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/pr131.json

Full-file SHA256 `b4fcd7c54a9f99abb7424c4277d5e9f6057b8f1ef08f49dd8754ae211f6c88eb`

```text
0001: {"base":{"ref":"main","sha":"df65a6c714497e45f1b7b7ed8f25824173de0caa"},"draft":false,"head":{"ref":"principal/sow43-delivery-20260916","repo":{"full_name":"rodriveracom/zero-employee"},"sha":"8305fd3cd3a5dfa47e7385b75e4c9531bc43f132"},"merged":false,"number":131,"state":"open","user":{"login":"profrod-principal"}}
```

## /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/pr132.json

Full-file SHA256 `2abcfa1751726e85d843e1db0039c0af80488009f4718b804e2baeda3bfc6749`

```text
0001: {"base":{"ref":"main","sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35"},"draft":false,"head":{"ref":"principal/ducktyper-ci-bounds-20260919","repo":{"full_name":"rodriveracom/zero-employee"},"sha":"58d06c7aed009c90b3fdf3458827a10d5e42e2a1"},"merged":false,"number":132,"state":"open","user":{"login":"profrod-principal"}}
```

## /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/main-ref.json

Full-file SHA256 `66bc0404cb81c3b76f427fe29d6266c2d67f2bf26d395babd0410bbff991c5c9`

```text
0001: {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/6f26535b63460b25665f5b4ea17f1dcd72e05b35"}}
```

## /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/held.json

Full-file SHA256 `811586c87874bacd3ce19a60bcabb06bbb775664130195baac4bdd981e944438`

```text
0001: {"reason":"ci.github_source_observation_changed","state":"BLOCKED"}
```

## /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/discovery-ruling-inputs-v2/worker.stderr

Full-file SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/delivery-authority/policies/org-runtime-publisher-20260920-v1.json

Full-file SHA256 `645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603`

```text
0001: {"id":"org-runtime-publisher-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T16:18:36Z","expires_at":"2026-10-20T16:18:36Z"}
```
