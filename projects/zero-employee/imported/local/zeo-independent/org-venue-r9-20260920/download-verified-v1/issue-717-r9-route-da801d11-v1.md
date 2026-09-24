# Issue717 R9 route execution and review packet

Runtime PR: https://github.com/rodriveracom/zero-employee/pull/137

Prepared under ruling5747073010. Source is qualified/published; live provisioning is NOT executed. No DuckTyper changes.

# CI-R9 — new org/runtime venue procedure, revision 1

**Created:** 2026-09-20 · **Status:** BLOCKED on fresh-agent authentication and cross-home control transport; prepared for review, not authorized as an executable end-to-end activation procedure.

Ruling: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010 (R-9/R-10/R-11). This revision voids the old v4→v5 transition and reconcile steps. No operator block has been executed. No action targets DuckTyper, its agent2, its service or its claim. Agent1 remains paused. The previously scratch-only v5 is superseded by the new lineage `org-runtime-worker-20260920-v1`, recorded in `supersession-v1.json`; no v5 installed.

## Ground and chosen venue

- New volume: `/Volumes/ZeoOrg20260920`, new128GiB sparsebundle under `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`.
- New Colima home: `/Volumes/ZeoOrg20260920/runtime-ci/colima`; profile `wp-linux-org`; VM hostname `colima-wp-linux-org`. Four CPUs,8GiB RAM,64GiB Docker data disk,20GiB root, no host mounts, no SSH-agent forwarding, no host Docker-context activation. Proposed reservation96GiB on volume and160GiB on parent. Actual UUID is an operator-block output, never guessed.
- New private runtime root: `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. New guest root: `/home/rodbot.guest/org-worker-20260920`. New worker policy ID above; new agent ID is a credential-block output, never borrowed from agent1 or2.
- Host public preflight:64GiB RAM,12logical CPUs, external parent ~608GiB available at read. Proposal requires at least288GiB free on parent, preserving128GiB existing reservation plus160GiB proposed. This is a proposed capacity envelope; the operator decides admission under R-9. No current claim or existing reservation is moved.
- New pool `zeo-org-20260920`, labels `platform=linux/arm64,!pool=zeo-org-20260920,repo=*`, admitted repositories exactly org3 and runtime2. Ports49101guest,49102host proxy,49103host control; existing control remote49000 retained only if the cross-home pin is resolved. Never substitute the old worker's credentials.

## W-2 outcome b — overlap is real

Current DuckTyper workflow `.woodpecker/ducktyper.yml` and the selected org workflow `.woodpecker/owned-corpus-governance-v7.yml` both name pool `zeo-canary-20260914`; runtime does too. Provider repo3 explicitly selects v7 (`org-provider-config.jsonl:2`). Other historical org workflow files are not selected and are not silently activated.

In [Woodpecker3.18.1 filter.go](https://github.com/woodpecker-ci/woodpecker/blob/v3.18.1/server/scheduler/filter.go#L28), `!pool=X` requires the task to provide poolX; it is not negation. Task repo is accepted by the agent's wildcard. Therefore retaining the old pool would allow DuckTyper tasks onto the proposed org venue. A distinct pool makes the observed DuckTyper workflow ineligible. This is a scheduling boundary, not a repository ACL; future tasks naming the new pool still require governance.

The runtime pool change and precondition fixtures are committed and qualified at `da801d1116b5d978dd66c15383ceda0bf6362443`, published via the receipt-gated publisher. The org counterpart is committed locally at `30db0cc6cda74b3169d740c4605a556fa8d29367`; it is not published or qualified. The exact org production image195bad14… is absent from zeoci's current image store, so no org gate result is invented. Its qualification/image preparation remains agent work; no manual-CI handoff is requested. Loading/extracting images from DuckTyper's VM was not attempted.

**PR132 identity consequence:** d5b9285c still names the old pool. It cannot be the new agent's successful pipeline while strict distinct-pool routing and source/configuration binding hold. It needs a qualified descendant containing the pool change and renewed exact-head review. Do not fabricate a success on d5b9285c from another workflow. The R-9 pool requirement and the literal d5b9285c target in step6 need this explicit reconciliation. No PR132 source update or fifth-bootstrap authority was silently inferred.

## F-14 behavioral result

`TestWorkerCleanServeStopReleasesPersistedClaim` uses production Claim/ReleaseOwnership against a canonical private temporary venue, a fake live-boundary backend, Serve cancellation and an assertion that the actual owner file is absent and final state is STOPPED. It PASSED in the isolated gate. F-14 stands: a clean shutdown does not leave the held claim Transition requires. No hold-exit implementation was added; it remains SOW02.

An initial fixture run FAILED `ci.blob_unsafe` because that new test did not create the private directory production Claim requires. The follow-up uses the existing transitionFixture, not a weakened production check. The failed receipt and log are retained. The corrected exact commit passed both named tests,20runtimecutover race repetitions and full make verify (`qualification-v2/attempt.b6BEYc/receipt.json:1`, full retained log).

## F-16 proposed finding — first registration cannot pass the current first Check

[Woodpecker PostAgent3.18.1](https://github.com/woodpecker-ci/woodpecker/blob/v3.18.1/server/api/agent.go#L167) creates name, owner, org, pause and a token; it does not seed authenticated version/platform/backend/capacity/labels. Its PATCH handler permits name/pause, not invented heartbeat metadata.

Runtime Serve does Prepare, Check, OpenTransport, Check, Enable (`internal/localci/worker_admission.go:111-137`). The first `checkVenue` requires version3.18.1, linux/arm64, docker, capacity1 and exact labels (`worker_admission_host.go:618-629`). Thus a never-connected fresh agent is rejected before the authentication transport exists. `TestWorkerFirstCheckRefusesNeverConnectedAgent` reproduces that exact `ci.worker_agent_mismatch` against the production check with private SSH/provider fixtures; PASSED. This does not claim a live new agent was created.

**Proposed bounded correction for review:** a runtime-owned initial-registration phase with scheduling paused, exact guest/input/storage/repository validation before a bounded transport is opened, a fresh authenticated heartbeat and strict final identity/labels validation before Enable. Preserve one-claim ownership, refuse foreign metadata, retain fail-closed cleanup and scheduling pause. Do not prefill database heartbeat fields, start an ungoverned tunnel, hand-unpause, or reuse agent1. R-11's first-live-act Serve requirement remains intact; the code-side path needs independent review and qualification before activation. The existing transition registration path also requires prior agent metadata, so renaming it is not a fix.

## Separate-home control transport pin

The runtime policy validator requires **both** WorkerPortFile and ControlPortFile under `Storage.ColimaHome + "/_lima/"` (`worker_admission_host.go:122-125`). Existing control SSH goes to `lima-colima-wp-control` in the old shared Colima home, while R-9 requires the worker's own new Colima home. Reusing that existing control port file in the new document is rejected by the validator; the first new worker document therefore cannot yet be finalized. A copied/mirrored dynamic port file, foreign symlink, second server, or changed namespace is not silently introduced as a workaround.

**Proposed correction for review:** separately bind the existing control venue's port-source root, keeping canonical private-file checks, strict host-key pin, allowed host identity and port-as-data parser. Worker ownership/reservation stays scoped solely to the new worker Colima home. This needs a small explicit policy/source change and cross-home refusal/admission fixtures. Whether the reviewer prefers that bounded pin or a separately provisioned control venue is a real topology decision; the latter is not a free alias for the existing server.

## Ordered blocks and expected readbacks

Every block is run from this packet directory and carries an ID. Stop on any mismatch; retain the attempt; no automatic replay after a mutation. R-11 assigns the operator rows to Rod, not Codex. This table records the complete sequence and identifies unavailable blocks rather than filling them with invented values.

| Block | Actor | Concrete act and output | Current state |
|---|---|---|---|
| CI-R9-REVIEW-00 | Agent / elders | Qualify and publish pool source; resolve F16, control pin, PR132 successor target; review this procedure and final patches | Runtime source qualified/published; findings for review; activation blocked |
| CI-R9-PROVISION-01 | Operator | `bash operator-provision-v1.sh`: create only the new volume/home/VM; install independently pinned agent and unit without starting it; clock drop-in at provisioning;900s trace; restart persistence readback; public hashes/UUID/SSH host key | Script prepared, `bash -n` passed; not run |
| CI-R9-CREDENTIAL-02 | Operator | `python3 operator-register-agent-v1.py`: create a fresh named PAUSED agent once; stream its token only to the new guest's private env; return public ID and environment SHA | Script parses, not run; no credentials created |
| CI-R9-ARTIFACTS-03 | Agent then operator for guest placement | Prepare independently hashed clone/toolchain images; qualify org pool source in isolated executor; publish via receipt-gated publisher; install guest firewall/image prerequisites under reviewed provisioning block | Exact production image unavailable in zeoci; no donor access to DuckTyper; placement block not executable yet |
| CI-R9-DOCUMENTS-04 | Agent | From public01/02 readbacks derive new immutable worker policy/pins, new plan revision/publisher/lifecycle cross-digests, plists; merged-main exact binary; scratch validate; install worker/local/server configuration only in new intended roots | Non-installable worker template prepared; dynamic pins and control-source decision absent |
| CI-R9-AUTHORITY-05 | Operator | Install exact reviewed standing publisher policy, expiry2026-10-03T00:00:00Z; read back INSTALLED and document digest | Deferred until exact documents exist; no grant reused |
| CI-R9-WORKER-06 | Operator | Bootstrap new worker plist / first supported Serve; no transition/reconcile on fresh venue; readback current claim, host/guest executable hashes, exact labels, no_schedule=false and fresh contact | Blocked on F16 and04/05 prerequisites |
| CI-R9-READINESS-07 | Agent | Observe a real zero-employee pipeline running on new agent ID, and the distinct-pool proof; retain actual provider readback | Pending real venue |
| CI-R9-CONTROLLER-08 | Operator | Bootstrap reviewed standing controller plist, pinned qualified merged-main binary and installed lifecycle | Pending04/05/07 |
| CI-R9-ATTEST-09 | Agent | Trigger if necessary through supported ci server request --pull132 with unique retained generation; observe unattended App4796237 success on the reviewed pool-bearing PR132 head with source/receipt/log/check binding | Target reconciliation required; no fabricated check |
| CI-R9-REVOKE-10 | Operator | `delivery policy revoke` for all four inventory IDs under go-only-migration-20260911; no ruleset writes | Only after live attestation; beforeOct3midnight |
| CI-R9-CLOSE-11 | Agent | Verify four revocations and refusal of use; SOW01 SHIPPED, SOW02 opened, then issue719 work-ledger sequence | Pending actual completion |

The already compiled qualified merged-main binary is SHA b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20, vcs.revisionaa59e044. Any production correction changes that revision and requires a newly qualified merged-main binary; do not claim this existing one contains a fresh-agent fix.

## Clock remedy and failure behavior

The new VM's provision YAML installs only `/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf`, `[Service]` and `CapabilityBoundingSet=~CAP_SYS_TIME`, before the first trace. Existing file bytes must match. The running guestagent must lack CAP_SYS_TIME in effective/permitted/bounding sets; NTP must be synchronized and report bounded root distance. A900second trace must show zero realtime/monotonic regressions; the packet preserves the journal, then stops/restarts only the new VM and rechecks custody. A180second trace is not acceptance. No existing canary guest is read or mutated by these blocks.

On provisioning failure, preserve the sparsebundle/readbacks, leave the new worker stopped, and reconcile the failure; do not delete evidence or retry creation. If the clock override must be rolled back in the NEW guest while its worker is fenced, require its exact bytes, remove only that override, daemon-reload and restart lima-guestagent. That voids clock trust and prohibits Serve until requalified. No automatic volume removal or authority revocation is hidden in rollback.

Credential creation has a persistent dispatch marker. If POST or placement has an uncertain result, reconcile the exact new name/public ID; never blindly create another agent, rotate a token, print a response body, or read agent1's env. The new token travels only inside the operator-owned process and stdin into the new guest; no secret is retained in this review packet. The service is not started by this credential block.

## SOW02 queue and issue719

Carry forward F11 nondeterminism, F13 DuckTyper clock custody as its own scheduled act, F14 HELD exit, F15 shared-venue lint (including zeoapp's future separate venue), M1–M3, mechanical clock admission, seated-actor operations, DuckTyper controller consolidation, zeoapp venue, and **standing publisher renewal before2026-10-03T00:00:00Z**. Issue719 latest work-ledger DESIGN-MEMO opens only after SOW01SHIPPED and SOW02under way; it is not discarded or started prematurely.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```


# Numbered evidence files

## runtime-pool-and-fixtures.patch

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/runtime-pool-and-fixtures.patch`

`````text
1: diff --git a/.release/org-pool-r9-20260920.md b/.release/org-pool-r9-20260920.md
2: new file mode 100644
3: index 00000000..80fd897a
4: --- /dev/null
5: +++ b/.release/org-pool-r9-20260920.md
6: @@ -0,0 +1,4 @@
7: +---
8: +kind: patch
9: +---
10: +Route runtime CI to the dedicated org and runtime pool, preserving the separate DuckTyper venue.
11: diff --git a/.woodpecker/runtime-go-v1.yml b/.woodpecker/runtime-go-v1.yml
12: index 31b57fa8..71abc4a6 100644
13: --- a/.woodpecker/runtime-go-v1.yml
14: +++ b/.woodpecker/runtime-go-v1.yml
15: @@ -8,7 +8,7 @@ when:
16:    - event: manual
17:  labels:
18:    platform: linux/arm64
19: -  pool: zeo-canary-20260914
20: +  pool: zeo-org-20260920
21:  clone:
22:    git:
23:      image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
24: diff --git a/internal/localci/worker_live_preconditions_test.go b/internal/localci/worker_live_preconditions_test.go
25: new file mode 100644
26: index 00000000..3fa0f596
27: --- /dev/null
28: +++ b/internal/localci/worker_live_preconditions_test.go
29: @@ -0,0 +1,85 @@
30: +package localci
31: +
32: +import (
33: +	"context"
34: +	"errors"
35: +	"io"
36: +	"net/http"
37: +	"os"
38: +	"strings"
39: +	"testing"
40: +	"time"
41: +)
42: +
43: +// Use production claim persistence and cleanup, with all live boundaries
44: +// replaced by the admission probe. This characterizes F-14 without a venue.
45: +type persistedAdmissionProbe struct {
46: +	*admissionProbe
47: +	host *hostWorker
48: +	t    *testing.T
49: +}
50: +
51: +func (p *persistedAdmissionProbe) Claim(ctx context.Context) error {
52: +	if err := p.host.Claim(ctx); err != nil {
53: +		return err
54: +	}
55: +	if _, err := os.Stat(p.host.ownerPath()); err != nil {
56: +		p.t.Fatal(err)
57: +	}
58: +	return p.admissionProbe.Claim(ctx)
59: +}
60: +
61: +func (p *persistedAdmissionProbe) ReleaseOwnership(ctx context.Context) error {
62: +	if err := p.host.ReleaseOwnership(ctx); err != nil {
63: +		return err
64: +	}
65: +	return p.admissionProbe.ReleaseOwnership(ctx)
66: +}
67: +
68: +func TestWorkerCleanServeStopReleasesPersistedClaim(t *testing.T) {
69: +	ctx, cancel := context.WithCancel(context.Background())
70: +	defer cancel()
71: +	store, policy, _ := transitionFixture(t, t.TempDir())
72: +	p := &persistedAdmissionProbe{
73: +		admissionProbe: &admissionProbe{cancel: cancel},
74: +		host:           &hostWorker{s: store, p: policy},
75: +		t:              t,
76: +	}
77: +	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
78: +		t.Fatal(err)
79: +	}
80: +	if _, err := os.Stat(p.host.ownerPath()); !errors.Is(err, os.ErrNotExist) {
81: +		t.Fatalf("clean stop retained owner: %v", err)
82: +	}
83: +	if p.claimed || len(p.states) == 0 || p.states[len(p.states)-1].State != "STOPPED" {
84: +		t.Fatalf("clean stop state: %+v", p.states)
85: +	}
86: +}
87: +
88: +type unregisteredAgentTransport struct{ delegate http.RoundTripper }
89: +
90: +func (r unregisteredAgentTransport) RoundTrip(req *http.Request) (*http.Response, error) {
91: +	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
92: +		return &http.Response{StatusCode: http.StatusOK, Header: make(http.Header), Request: req,
93: +			Body: io.NopCloser(strings.NewReader(`{"id":1,"no_schedule":true,"version":"","platform":"","backend":"","capacity":0,"custom_labels":null,"last_contact":0}`))}, nil
94: +	}
95: +	return r.delegate.RoundTrip(req)
96: +}
97: +
98: +// Woodpecker PostAgent initially stores only name/owner/org/pause/token.
99: +// Characterize the first Check, which precedes OpenTransport in Serve.
100: +// Do not loosen the metadata guard as part of a venue/pool change.
101: +func TestWorkerFirstCheckRefusesNeverConnectedAgent(t *testing.T) {
102: +	b := newMigrationHostFixture(t)
103: +	b.next = nil
104: +	b.previous = nil
105: +	b.reserved = true
106: +	b.paused = true
107: +	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport}
108: +	if err := b.checkVenue(context.Background(), false, func() error { return nil }); err == nil || err.Error() != "ci.worker_agent_mismatch" {
109: +		t.Fatalf("new agent pre-transport check: %v", err)
110: +	}
111: +	if b.registered || !b.paused {
112: +		t.Fatal("refused check changed registration or scheduling")
113: +	}
114: +}
`````

## org-pool-source.patch

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/org-pool-source.patch`

`````text
1: diff --git a/.woodpecker/owned-corpus-governance-v7.yml b/.woodpecker/owned-corpus-governance-v7.yml
2: index fd3c4b28..d4e41c27 100644
3: --- a/.woodpecker/owned-corpus-governance-v7.yml
4: +++ b/.woodpecker/owned-corpus-governance-v7.yml
5: @@ -7,7 +7,7 @@ when:
6:    - event: manual
7:  labels:
8:    platform: linux/arm64
9: -  pool: zeo-canary-20260914
10: +  pool: zeo-org-20260920
11:  clone:
12:    git:
13:      image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
`````

## pr-readback.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/pr-readback.json`

`````text
1: [{"headRefOid":"da801d1116b5d978dd66c15383ceda0bf6362443","isDraft":true,"number":137,"url":"https://github.com/rodriveracom/zero-employee/pull/137"}]
`````

## source-publication.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/source-publication.json`

`````text
1: {"receipt_digest":"sha256:1638de383497cd8528781e2c510d1e620628f1ae47860a825edb60f19b0d2433","ref":"refs/heads/principal/org-pool-r9-20260920","request_id":"bd57ddf6991dce0da92e11fbdf660f93da04b092e7c2323ee9878ea27f4e8648","sha":"da801d1116b5d978dd66c15383ceda0bf6362443","state":"PUBLISHED"}
`````

## published-ref.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/published-ref.json`

`````text
1: {"ref":"refs/heads/principal/org-pool-r9-20260920","node_id":"REF_kwDOTyiKvdoAKXJlZnMvaGVhZHMvcHJpbmNpcGFsL29yZy1wb29sLXI5LTIwMjYwOTIw","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/org-pool-r9-20260920","object":{"sha":"da801d1116b5d978dd66c15383ceda0bf6362443","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/da801d1116b5d978dd66c15383ceda0bf6362443"}}
`````

## qualification-v2/attempt.b6BEYc/receipt.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/qualification-v2/attempt.b6BEYc/receipt.json`

`````text
1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"bd57ddf6991dce0da92e11fbdf660f93da04b092e7c2323ee9878ea27f4e8648","plan_id":"ci-org-pool-r9-da801d11-v2","plan_digest":"2019d99d4b0726c19054ac396fafe33dc2dfb7302d18e6b4d11422298866e250","repository":"rodriveracom/zero-employee","head_sha":"da801d1116b5d978dd66c15383ceda0bf6362443","base_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","source_digest":"c10238fb6adfdca0baffbc5ac2d0fcba3cf9f1bbe42f95ed972b44c850480d66","generation":"poolr9v2","created_at":"2026-09-20T02:40:33.35886Z"},"plan_digest":"2019d99d4b0726c19054ac396fafe33dc2dfb7302d18e6b4d11422298866e250","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-20T02:40:33.588375Z","completed_at":"2026-09-20T02:46:27.476161Z","log_digest":"a414122ee5d793b7f517ef39b8cc17a312d9761d5bef6214893cfbb50e7617f2","log_bytes":21426,"signature":"0SgSjI0XUBM8UaJtAvPtNkTdiG4snmGjo6ZdaHdZRzmY0y9E5cbEUYc21ocbBT8zRR0+YfoQmgYyCer5TxCPAw=="}
`````

## qualification-v2/attempt.b6BEYc/verified-full-gate.log

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/qualification-v2/attempt.b6BEYc/verified-full-gate.log`

`````text
1: Note: switching to 'da801d1116b5d978dd66c15383ceda0bf6362443'.
2: 
3: You are in 'detached HEAD' state. You can look around, make experimental
4: changes and commit them, and you can discard any commits you make in this
5: state without impacting any branches by switching back to a branch.
6: 
7: If you want to create a new branch to retain commits you create, you may
8: do so (now or later) by using -c with the switch command. Example:
9: 
10:   git switch -c <new-branch-name>
11: 
12: Or undo this operation with:
13: 
14:   git switch -
15: 
16: Turn off this advice by setting config variable advice.detachedHead to false
17: 
18: # workflow
19: [verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
20: [verification:L1:0s] + test ! -e /var/run/docker.sock
21: [verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "da801d1116b5d978dd66c15383ceda0bf6362443"
23: [verification:L4:0s] + git update-ref refs/remotes/origin/main aa59e0440963e09e66784baf53d285c1fe13b36d
24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=1 -v ./internal/localci -run "^TestWorker(CleanServeStopReleasesPersistedClaim|FirstCheckRefusesNeverConnectedAgent)$"; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; test -z "$(git status --porcelain)"'
27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
28: [verification:L9:13s] === RUN   TestWorkerCleanServeStopReleasesPersistedClaim
29: [verification:L10:13s] --- PASS: TestWorkerCleanServeStopReleasesPersistedClaim (0.00s)
30: [verification:L11:13s] === RUN   TestWorkerFirstCheckRefusesNeverConnectedAgent
31: [verification:L12:13s] --- PASS: TestWorkerFirstCheckRefusesNeverConnectedAgent (0.01s)
32: [verification:L13:13s] PASS
33: [verification:L14:14s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	1.029s
34: [verification:L15:14s] go: downloading gopkg.in/yaml.v3 v3.0.1
35: [verification:L16:17s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	1.831s
36: [verification:L17:17s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
37: [verification:L18:18s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
38: [verification:L19:18s] go: downloading modernc.org/sqlite v1.57.0
39: [verification:L20:18s] go: downloading github.com/mattn/go-isatty v0.0.24
40: [verification:L21:18s] go: downloading github.com/google/uuid v1.6.0
41: [verification:L22:18s] go: downloading golang.org/x/text v0.14.0
42: [verification:L23:24s] go: downloading modernc.org/libc v1.74.4
43: [verification:L24:27s] go: downloading github.com/dustin/go-humanize v1.0.1
44: [verification:L25:27s] go: downloading modernc.org/mathutil v1.7.1
45: [verification:L26:27s] go: downloading modernc.org/memory v1.11.0
46: [verification:L27:27s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
47: [verification:L28:46s] project registry valid
48: [verification:L29:46s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
49: [verification:L30:46s]   zeo-app: PLANNED (verify-app)
50: [verification:L31:46s] [34mRunning Go Unit 1 gate...(B[m
51: [verification:L32:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.135s
52: [verification:L33:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.020s
53: [verification:L34:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.030s
54: [verification:L35:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.024s
55: [verification:L36:107s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
56: [verification:L37:107s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
57: [verification:L38:107s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
58: [verification:L39:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.066s
59: [verification:L40:107s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
60: [verification:L41:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.028s
61: [verification:L42:107s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
62: [verification:L43:107s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.025s
63: [verification:L44:107s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
64: [verification:L45:107s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.242s
65: [verification:L46:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.365s
66: [verification:L47:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.191s
67: [verification:L48:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.572s
68: [verification:L49:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.127s
69: [verification:L50:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.034s
70: [verification:L51:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.469s
71: [verification:L52:111s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.806s
72: [verification:L53:111s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
73: [verification:L54:111s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
74: [verification:L55:112s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.627s
75: [verification:L56:112s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
76: [verification:L57:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.975s
77: [verification:L58:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.906s
78: [verification:L59:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.034s
79: [verification:L60:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.009s
80: [verification:L61:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.989s
81: [verification:L62:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.016s
82: [verification:L63:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.451s
83: [verification:L64:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.388s
84: [verification:L65:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.104s
85: [verification:L66:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.443s
86: [verification:L67:152s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.040s
87: [verification:L68:152s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.009s
88: [verification:L69:153s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
89: [verification:L70:156s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.102s
90: [verification:L71:156s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
91: [verification:L72:156s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.117s
92: [verification:L73:157s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.006s
93: [verification:L74:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	58.041s
94: [verification:L75:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	3.452s
95: [verification:L76:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.051s
96: [verification:L77:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.309s
97: [verification:L78:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.011s
98: [verification:L79:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.553s
99: [verification:L80:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.673s
100: [verification:L81:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.992s
101: [verification:L82:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.649s
102: [verification:L83:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.243s
103: [verification:L84:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.904s
104: [verification:L85:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.078s
105: [verification:L86:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.286s
106: [verification:L87:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
107: [verification:L88:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.377s
108: [verification:L89:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
109: [verification:L90:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
110: [verification:L91:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.099s
111: [verification:L92:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.069s
112: [verification:L93:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
113: [verification:L94:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.011s
114: [verification:L95:338s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
115: [verification:L96:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
116: [verification:L97:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.441s
117: [verification:L98:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.008s
118: [verification:L99:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.689s
119: [verification:L100:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.072s
120: [verification:L101:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.190s
121: [verification:L102:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.373s
122: [verification:L103:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.339s
123: [verification:L104:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.018s
124: [verification:L105:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.416s
125: [verification:L106:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.120s
126: [verification:L107:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.747s
127: [verification:L108:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
128: [verification:L109:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.595s
129: [verification:L110:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.071s
130: [verification:L111:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.092s
131: [verification:L112:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.124s
132: [verification:L113:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.459s
133: [verification:L114:351s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.421s
134: [verification:L115:351s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.149s
135: [verification:L116:351s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.803s
136: [verification:L117:351s] [32m=== make verify-go GREEN ===(B[m
137: [verification:L118:352s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
138: [verification:L119:352s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
139: [verification:L120:352s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
140: [verification:L121:352s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
141: [verification:L122:352s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
142: [verification:L123:352s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
143: [verification:L124:352s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
144: [verification:L125:352s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
145: [verification:L126:352s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
146: [verification:L127:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
147: [verification:L128:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
148: [verification:L129:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
149: [verification:L130:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
150: [verification:L131:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
151: [verification:L132:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
152: [verification:L133:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
153: [verification:L134:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
154: [verification:L135:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
155: [verification:L136:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
156: [verification:L137:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
157: [verification:L138:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
158: [verification:L139:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
159: [verification:L140:352s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
160: [verification:L141:352s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
161: [verification:L142:352s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
162: [verification:L143:352s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
163: [verification:L144:352s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
164: [verification:L145:352s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
165: [verification:L146:352s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
166: [verification:L147:352s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
167: [verification:L148:352s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
168: [verification:L149:352s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
169: [verification:L150:352s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
170: [verification:L151:352s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
171: [verification:L152:352s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
172: [verification:L153:352s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
173: [verification:L154:352s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
174: [verification:L155:352s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
175: [verification:L156:352s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
176: [verification:L157:352s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
177: [verification:L158:352s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
178: [verification:L159:352s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
179: [verification:L160:352s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
180: [verification:L161:352s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
181: [verification:L162:352s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
182: [verification:L163:352s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
183: [verification:L164:352s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
184: [verification:L165:352s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
185: [verification:L166:352s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
186: [verification:L167:352s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
187: [verification:L168:352s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
188: [verification:L169:352s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
189: [verification:L170:352s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
190: [verification:L171:352s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
191: [verification:L172:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
192: [verification:L173:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
193: [verification:L174:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
194: [verification:L175:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
195: [verification:L176:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
196: [verification:L177:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
197: [verification:L178:352s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
198: [verification:L179:352s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
199: [verification:L180:352s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
200: [verification:L181:352s] 
201: [verification:L182:352s] [32m=== make verify GREEN (registry + active projects) ===(B[m
202: 
`````

## qualification-v2/gate-plan.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/qualification-v2/gate-plan.json`

`````text
1: {
2:   "schema": "zeo.ci-plan/v1",
3:   "id": "ci-org-pool-r9-da801d11-v2",
4:   "repository": "rodriveracom/zero-employee",
5:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920",
6:   "check_name": "ci/zeo/runtime",
7:   "colima": {
8:     "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
9:     "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
10:   },
11:   "profile": "zeoci",
12:   "worker_binary": ".local/bin/woodpecker-cli",
13:   "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6",
14:   "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
15:   "commands": [
16:     "mkdir -m 0777 /tmp/zeo-publication",
17:     "chown -R nobody:$(id -g nobody) /woodpecker/src",
18:     "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=1 -v ./internal/localci -run \"^TestWorker(CleanServeStopReleasesPersistedClaim|FirstCheckRefusesNeverConnectedAgent)$\"; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; test -z \"$(git status --porcelain)\"'"
19:   ],
20:   "timeout_seconds": 1800
21: }
`````

## fixture-failure-v1.md

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/fixture-failure-v1.md`

`````text
1: The initial isolated characterization gate FAILED because the new F14 fixture passed a non-private temporary directory to production Claim. The existing transitionFixture establishes canonical private roots; da801d11 uses it. F16 passed in that same run. Production guards remain unchanged. New full gate has a new plan/request; failed receipt retained.
`````

## attempt.XEoYj2/gate.log

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/attempt.XEoYj2/gate.log`

`````text
1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"cfbd80578142abfb28f9f21e6285627bb907da3b4ba686820e91b4aec1471206","plan_id":"ci-org-pool-r9-9524af05-v1","plan_digest":"8b36dcdd8a69a5be3b527649f3eb494cb9f69f43cdf90002e6ecfcba8553e26e","repository":"rodriveracom/zero-employee","head_sha":"9524af059cde9ed0f80417b498ab60241f978a92","base_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","source_digest":"75027242b00c98730e24779b0a9d2bb8bf0988b55f28fc4017e484ff5e436628","generation":"poolr9v1","created_at":"2026-09-20T02:38:15.330048Z"},"plan_digest":"8b36dcdd8a69a5be3b527649f3eb494cb9f69f43cdf90002e6ecfcba8553e26e","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-20T02:38:15.573708Z","completed_at":"2026-09-20T02:38:29.617418Z","log_digest":"8a08955b9cce3bd3c181851f813094d9baae1f50dbb57b813a7dd244b475d51a","log_bytes":2486,"signature":"W9EqJVxksyu0fThteKA029peZU9sX8dtA2glVtZLnLWXQqPGUrtQYT1RMlGm48INWPdd+Oo40JGSdvjaifxEDg=="}
`````

## org-provider-config.jsonl

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/org-provider-config.jsonl`

`````text
1: [1/4] Checking runtime token-file custody; contents will not be printed.
2: {"id": 3, "full_name": "rodriveracom/org-zeroemployeeorg", "config_file": ".woodpecker/owned-corpus-governance-v7.yml", "active": true, "default_branch": "main"}
`````

## ducktyper/.woodpecker/ducktyper.yml

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/ducktyper/.woodpecker/ducktyper.yml`

`````text
1: # No publisher, signing key, write token, host mount, or Docker socket is exposed
2: # to these jobs. The installed zeo observer independently requires every leaf.
3: when:
4:   - event: pull_request
5:     branch: main
6:   - event: push
7:     branch: main
8:   - event: manual
9:   - event: tag
10:     ref: refs/tags/engine/v*
11: labels:
12:   platform: linux/arm64
13:   pool: zeo-canary-20260914
14: clone:
15:   git:
16:     image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
17:     settings:
18:       depth: 0
19:       tags: true
20:       partial: false
21:       lfs: false
22:       recursive: false
23:       merge-pull-request: false
24:       fetch-target-branch: true
25:       target-branch: main
26: steps:
27:   - name: rigging-22
28:     image: &toolchain sha256:ee5e17c893b6d6082101d1d15aceffa716eeb79d932800f6c2dfeb8bc2c1276f
29:     pull: false
30:     commands:
31:       - chown -R 65534:65534 .
32:       - su -s /bin/bash nobody -c 'export PATH=/opt/node22/bin:$PATH; timeout 900 bash ci/run.sh rigging-22'
33:   - name: rigging-24
34:     image: *toolchain
35:     pull: false
36:     when:
37:       - status: [success, failure]
38:     commands:
39:       - su -s /bin/bash nobody -c 'timeout 900 bash ci/run.sh rigging-24'
40:   - name: scene-cli
41:     image: *toolchain
42:     pull: false
43:     when:
44:       - status: [success, failure]
45:     commands:
46:       - su -s /bin/bash nobody -c 'timeout 900 bash ci/run.sh scene-cli'
47:   - name: verify-ci
48:     image: *toolchain
49:     pull: false
50:     when:
51:       - status: [success, failure]
52:     commands:
53:       - su -s /bin/bash nobody -c 'timeout 3600 bash ci/run.sh verify-ci'
54:   - name: zeo
55:     image: *toolchain
56:     pull: false
57:     when:
58:       - status: [success, failure]
59:     commands:
60:       - su -s /bin/bash nobody -c 'timeout 600 bash ci/run.sh zeo'
61:   - name: release-proof
62:     image: *toolchain
63:     pull: false
64:     when:
65:       - status: [success, failure]
66:     commands:
67:       - >-
68:         if test "$CI_PIPELINE_EVENT" = tag || test -n "${RELEASE_TAG:-}"; then
69:           export RELEASE_TAG="${RELEASE_TAG:-$CI_COMMIT_TAG}";
70:           su -s /bin/bash nobody -c 'timeout 3600 bash ci/run.sh release';
71:         else echo 'Not an engine release; no release publication requested'; fi
72:   - name: retain-evidence
73:     image: *toolchain
74:     pull: false
75:     when:
76:       - status: [success, failure]
77:     commands:
78:       - node ci/retain.mjs
79:   - name: all-required-lanes
80:     image: *toolchain
81:     pull: false
82:     when:
83:       - status: [success, failure]
84:     commands:
85:       - node ci/self-test.mjs
86:       - node ci/evidence-self-test.mjs
87:       - node ci/report.mjs
`````

## org-zeroemployeeorg/.woodpecker/owned-corpus-governance-v7.yml

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/org-zeroemployeeorg/.woodpecker/owned-corpus-governance-v7.yml`

`````text
1: # Issue703 production lifecycle: GitHub remains the review and merge surface.
2: when:
3:   - event: pull_request
4:     branch: main
5:   - event: push
6:     branch: main
7:   - event: manual
8: labels:
9:   platform: linux/arm64
10:   pool: zeo-canary-20260914
11: clone:
12:   git:
13:     image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
14:     settings:
15:       depth: 0
16:       partial: false
17:       lfs: false
18:       recursive: false
19:       merge-pull-request: false
20:       fetch-target-branch: true
21:       target-branch: main
22: steps:
23:   - name: corpus-full-go-gate
24:     image: sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
25:     pull: false
26:     commands:
27:       - test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
28:       - test ! -e /var/run/docker.sock
29:       - test ! -e /Users
30:       - test -z "${SSH_AUTH_SOCK:-}${WOODPECKER_TOKEN:-}${WOODPECKER_AGENT_SECRET:-}${WOODPECKER_GITHUB_SECRET:-}${CI_NETRC_PASSWORD:-}"
31:       - >-
32:         if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token) 2>/dev/null; then echo 'FAIL observer credential readable'; exit 1; fi;
33:         echo 'REFUSED observer credential read'
34:       - >-
35:         if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/local-ci/receipt-signing-key) 2>/dev/null; then echo 'FAIL signing credential readable'; exit 1; fi;
36:         echo 'REFUSED signing credential read'
37:       - >-
38:         if (exec 3< /Users/rodbot/Library/Keychains/login.keychain-db) 2>/dev/null; then echo 'FAIL app credential readable'; exit 1; fi;
39:         echo 'REFUSED app credential read'
40:       - test -z "${GH_TOKEN:-}${GITHUB_TOKEN:-}${ZEO_POLICY_READER_TOKEN:-}${ZEO_POLICY_PROOF_TOKEN:-}"
41:       - sha256sum -c /opt/zeo-tools/binary.sha256 /opt/zeo-tools/governance.sha256
42:       - >-
43:         printf "%s  Makefile\n" 3214a4714c7b9dfa2a998b1442226808fd71b519691a5718e0c9a090f156c1aa | sha256sum --check --strict
44:       - chown -R 65534:65534 .
45:       - >-
46:         su -s /bin/bash nobody -c 'set -euo pipefail;
47:         test "$(id -u)" -ne 0;
48:         export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod;
49:         export ZEO=/opt/zeo-tools/zeo ZEO_RUNTIME_SOURCE=/opt/zeo-runtime;
50:         export ZEO_EXPECTED_SHA256=88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d;
51:         if test "$CI_COMMIT_REF" = refs/heads/main; then
52:           ZEO_COMPARE_BASE=$(git rev-parse HEAD^1);
53:         elif test "$CI_PIPELINE_EVENT" = manual; then
54:           ZEO_COMPARE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
55:         else
56:           ZEO_COMPARE_BASE=$(git rev-parse refs/remotes/origin/main);
57:         fi;
58:         printf "ZEO_GOVERNANCE_RANGE %s %s\n" "$ZEO_COMPARE_BASE" "$CI_COMMIT_SHA";
59:         /opt/zeo-tools/zeo-org-governance --root "$PWD" --base "$ZEO_COMPARE_BASE" --head "$CI_COMMIT_SHA";
60:         make -f Makefile verify'
`````

## zeoci-images.txt

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/zeoci-images.txt`

`````text
1: sha256:ee5e17c893b6d6082101d1d15aceffa716eeb79d932800f6c2dfeb8bc2c1276f ducktyper-ci:20260919
2: sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a zeo-ci-toolchain:go-only-9152df0b-v3
3: sha256:103c9a63ee9ae8a5c23cd4bcb3cd79812ef666308ee3396a3a2772434d815e83 zeo-ci-toolchain:go-only-108e8c10-v2
4: sha256:93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64 zeo-ci-toolchain:principal-tmux-20260910-v1
5: sha256:c707e6073df266bd01306f08220503432d191b4daa7eaeee9340a0b1db664978 zeo-fleet-toolchain:20260909-v3
6: sha256:b04cc6648553588e5c08fb24c70f02b2fb6a7eae75d9651ef0d755addfec7365 zeo-fleet-toolchain:20260909-v2
7: sha256:0d18ca32e590454fd13058de887def99e672c5233cc12ae2ebe21fb31e64006e zeo-fleet-governance-base:0d18ca32e590
8: sha256:d639993b694f3a3e7f940c98c312df01c98a030038e85b95c59ae8e20da8e131 zeo-ci-toolchain:v2
9: sha256:08bc43b48f881f67e27f156d0942506fe4bbd3d876779b5e3365f646ac3b803f zeo-ci-base:08bc43b48f88
10: sha256:08bc43b48f881f67e27f156d0942506fe4bbd3d876779b5e3365f646ac3b803f zeo-ci-toolchain:20260909-v2
11: sha256:8a874587272cc3b70a501a53aa3d1fc120f885413bead428529669d9da911175 zeo-ci-toolchain:20260909
12: sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452 golang:1.27.0-bookworm
13: sha256:28f0e16a019e648089fc1a6d333549a55548f6019c15ae4bd7cd58b989027518 public.ecr.aws/supabase/postgres:17.6.1.165
14: sha256:3211f8ebd59edcd0aa772186f1c8249c82c6b1ae5565f40dedb7aa93e951fe37 public.ecr.aws/supabase/realtime:v2.129.3
15: sha256:c0c25187a6b835e65a6f6e6c6b39d090e832d40e6de5186f2c038e0411944232 public.ecr.aws/supabase/gotrue:v2.196.0
16: sha256:528ec49c3c32561908b07ee91bced7f8456f3b688164e341eaa422441767a0bd public.ecr.aws/supabase/storage-api:v1.70.3
17: sha256:531f855bda2c73cd6ef67d56b733b357cea384185b3022bd09f05e002cd144ca ghcr.io/astral-sh/uv:python3.13-bookworm-slim
`````

## host-capacity.txt

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/host-capacity.txt`

`````text
1: 68719476736
2: 12
`````

## storage-capacity.txt

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/storage-capacity.txt`

`````text
1: Filesystem   1024-blocks      Used Available Capacity  Mounted on
2: /dev/disk6s1   134012888  26962772 106925844    21%    /Volumes/ZeoCI20260914
3: /dev/disk4s1   976760032 339323976 637436056    35%    /Volumes/AIPEMedia1
`````

## upstream-agent/provenance-v1.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/upstream-agent/provenance-v1.json`

`````text
1: {
2:   "source": "https://github.com/woodpecker-ci/woodpecker/releases/tag/v3.18.1",
3:   "archive_sha256": "5e0a04ebc4669ca9d9672b96fb3f86f4ef2328aec2734c431ca0633da6de69ce",
4:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
5:   "state": "DOWNLOADED_AND_HASH_VERIFIED_NOT_INSTALLED_OR_EXECUTED"
6: }
`````

## procedure-v1/agent.env.public-template

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/agent.env.public-template`

`````text
1: WOODPECKER_SERVER=127.0.0.1:49101
2: WOODPECKER_GRPC_SECURE=false
3: WOODPECKER_MAX_WORKFLOWS=1
4: WOODPECKER_AGENT_LABELS=platform=linux/arm64,!pool=zeo-org-20260920,repo=*
5: WOODPECKER_BACKEND=docker
6: WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=1610612736
7: WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=1610612736
8: WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=150000
`````

## procedure-v1/check-clock-v1.sh

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/check-clock-v1.sh`

`````text
1: #!/bin/sh
2: set -eu
3: test "$(hostname)" = colima-wp-linux-org
4: systemctl is-active --quiet lima-guestagent
5: systemctl is-active --quiet systemd-timesyncd
6: test "$(cat /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf)" = "$(printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME')"
7: test "$(systemctl show lima-guestagent -p DropInPaths --value)" = /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
8: caps=$(systemctl show lima-guestagent -p CapabilityBoundingSet --value)
9: case " $caps " in *' cap_sys_time '*) exit 1;; esac
10: pid=$(systemctl show lima-guestagent -p MainPID --value)
11: python3 - "$pid" <<'CAP_CHECK'
12: import pathlib,sys
13: pid=int(sys.argv[1]); assert pid>0
14: fields=dict(line.split(':',1) for line in pathlib.Path(f'/proc/{pid}/status').read_text().splitlines() if ':' in line)
15: for name in ('CapEff','CapPrm','CapBnd'):
16:     assert not int(fields[name].strip(),16)&(1<<25), name
17: print('Clock-setting capability remains absent from lima-guestagent')
18: CAP_CHECK
19: test "$(timedatectl show -p NTPSynchronized --value)" = yes
20: timedatectl timesync-status
`````

## procedure-v1/clock-trace-900-v1.py

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/clock-trace-900-v1.py`

`````text
1: import time,json,subprocess,shutil,os
2: 
3: def emit(**data):
4:  print(json.dumps(data,sort_keys=True),flush=True)
5: def diagnostics(phase):
6:  for command in [['cat','/sys/devices/system/clocksource/clocksource0/current_clocksource'],['timedatectl','timesync-status'],['adjtimex','--print'],['chronyc','tracking']]:
7:   if not shutil.which(command[0]):
8:    emit(kind='diagnostic',phase=phase,command=command,state='UNAVAILABLE'); continue
9:   try:
10:    r=subprocess.run(command,capture_output=True,text=True,timeout=8)
11:    emit(kind='diagnostic',phase=phase,command=command,exit_code=r.returncode,stdout=r.stdout[:16384],stderr=r.stderr[:4096])
12:   except subprocess.TimeoutExpired:
13:    emit(kind='diagnostic',phase=phase,command=command,state='TIMEOUT')
14: 
15: def sample():
16:  before=time.clock_gettime_ns(time.CLOCK_MONOTONIC)
17:  real=time.clock_gettime_ns(time.CLOCK_REALTIME)
18:  after=time.clock_gettime_ns(time.CLOCK_MONOTONIC)
19:  return real,after,before
20: 
21: diagnostics('before')
22: start=time.monotonic_ns(); deadline=start+900_000_000_000
23: last=sample(); count=0; regressions=0; mono_regressions=0; largest=0; next_report=start+30_000_000_000
24: emit(kind='start',pid=os.getpid(),duration_seconds=900,sample_sleep_seconds=.001,realtime_ns=last[0],monotonic_ns=last[1])
25: while time.monotonic_ns()<deadline:
26:  time.sleep(.001)
27:  current=sample(); count+=1
28:  dr=current[0]-last[0]; dm=current[1]-last[1]
29:  if dr<0:
30:   regressions+=1; largest=max(largest,-dr)
31:   emit(kind='realtime_regression',sample=count,elapsed_monotonic_ns=current[1]-start,realtime_ns=current[0],previous_realtime_ns=last[0],monotonic_ns=current[1],previous_monotonic_ns=last[1],magnitude_ns=-dr,monotonic_delta_ns=dm,delta_difference_ns=dr-dm,sampling_span_ns=current[1]-current[2])
32:  if dm<0:
33:   mono_regressions+=1
34:   emit(kind='monotonic_regression',sample=count,magnitude_ns=-dm,realtime_delta_ns=dr)
35:  if current[1]>=next_report:
36:   emit(kind='progress',elapsed_seconds=(current[1]-start)/1e9,samples=count,realtime_regressions=regressions,monotonic_regressions=mono_regressions,max_regression_ns=largest)
37:   next_report=current[1]+30_000_000_000
38:  last=current
39: emit(kind='complete',elapsed_seconds=(time.monotonic_ns()-start)/1e9,samples=count,realtime_regressions=regressions,monotonic_regressions=mono_regressions,max_regression_ns=largest)
40: diagnostics('after')
`````

## procedure-v1/colima.yaml

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/colima.yaml`

`````text
1: cpu: 4
2: memory: 8
3: disk: 64
4: rootDisk: 20
5: arch: aarch64
6: runtime: docker
7: hostname: colima-wp-linux-org
8: vmType: vz
9: autoActivate: false
10: sshConfig: false
11: mounts: []
12: portForwarder: ssh
13: rosetta: false
14: kubernetes:
15:   enabled: false
16: provision:
17:   - mode: system
18:     script: |
19:       set -eu
20:       unit=/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
21:       install -d -m 0755 /etc/systemd/system/lima-guestagent.service.d
22:       if test -e "$unit"; then
23:         test "$(cat "$unit")" = "$(printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME')"
24:       else
25:         printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME\n' > "$unit"
26:         chmod 0644 "$unit"
27:       fi
28:       systemctl daemon-reload
29:       systemctl restart lima-guestagent
`````

## procedure-v1/operator-provision-v1.sh

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/operator-provision-v1.sh`

`````text
1: #!/bin/bash
2: # Review-only operator block CI-R9-PROVISION-01. Never invoked by Codex.
3: set -Eeuo pipefail
4: umask 077
5: P=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1
6: cd "$P"
7: test "$(pwd -P)" = "$P"
8: COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
9: export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
10: export COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima
11: RUN="$P/provision-readback-v1"
12: test ! -e "$RUN"
13: mkdir "$RUN"
14: trap 'rc=$?; printf "CI-R9-PROVISION-01 STOPPED exit=%s; preserve records; no automatic retry\n" "$rc" >&2' ERR
15: shasum -a 256 -c "$P/prepared.sha256"
16: printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$COLIMA" | shasum -a 256 -c -
17: test "$(id -u)" = 501
18: test "$(uname -m)" = arm64
19: test "$(sysctl -n hw.memsize)" -ge 34359738368
20: test "$(df -Pk /Volumes/AIPEMedia1 | awk 'NR==2 {print $4}')" -ge 301989888
21: /usr/sbin/diskutil info -plist /Volumes/AIPEMedia1 > "$RUN/parent-volume.plist"
22: test "$(/usr/libexec/PlistBuddy -c 'Print :VolumeUUID' "$RUN/parent-volume.plist")" = 8A5FA18C-96EE-3D0E-85CB-26CEF0389E85
23: test ! -e /Volumes/AIPEMedia1/zeo-org-20260920
24: test ! -e /Volumes/ZeoOrg20260920
25: mkdir -m 700 /Volumes/AIPEMedia1/zeo-org-20260920
26: hdiutil create -size 128g -type SPARSEBUNDLE -fs APFS -volname ZeoOrg20260920 /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle > "$RUN/create-volume.txt"
27: hdiutil attach -nobrowse /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle > "$RUN/attach-volume.txt"
28: test -d /Volumes/ZeoOrg20260920
29: mkdir -m 700 /Volumes/ZeoOrg20260920/runtime-ci
30: mkdir -m 700 "$COLIMA_HOME"
31: mkdir -m 700 "$COLIMA_HOME/wp-linux-org"
32: cp "$P/colima.yaml" "$COLIMA_HOME/wp-linux-org/colima.yaml"
33: chmod 600 "$COLIMA_HOME/wp-linux-org/colima.yaml"
34: "$COLIMA" start --profile wp-linux-org --mount none --activate=false --ssh-agent=false > "$RUN/start.txt" 2>&1
35: "$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; test "$(hostname)" = colima-wp-linux-org; test -z "$(findmnt -rn -t virtiofs,9p,fuse.sshfs)"; test -z "${SSH_AUTH_SOCK:-}"; test -z "$(docker ps -q)"; test "$(id -u)" = 501; install -d -m 0700 /home/rodbot.guest/org-worker-20260920/bin'
36: printf '0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  %s\n' "$P/../upstream-agent/woodpecker-agent" | shasum -a 256 -c -
37: "$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; f=/home/rodbot.guest/org-worker-20260920/bin/woodpecker-agent; test ! -e "$f"; umask 077; cat > "$f"; chmod 700 "$f"; echo "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  $f" | sha256sum -c -' < "$P/../upstream-agent/woodpecker-agent"
38: "$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; test ! -e /etc/systemd/system/zeo-woodpecker-agent.service; sudo tee /etc/systemd/system/zeo-woodpecker-agent.service >/dev/null; sudo chmod 644 /etc/systemd/system/zeo-woodpecker-agent.service; sudo systemctl daemon-reload; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0' < "$P/worker.service"
39: "$COLIMA" ssh --profile wp-linux-org -- sh -s < "$P/check-clock-v1.sh" > "$RUN/clock-before.txt"
40: "$COLIMA" ssh --profile wp-linux-org -- python3 - < "$P/clock-trace-900-v1.py" > "$RUN/clock-trace.jsonl"
41: python3 - "$RUN/clock-trace.jsonl" <<'TRACE'
42: import json,sys
43: rows=[json.loads(x) for x in open(sys.argv[1])]
44: a=[x for x in rows if x.get('kind')=='complete']
45: assert len(a)==1 and a[0]['elapsed_seconds']>=900
46: assert a[0]['realtime_regressions']==0 and a[0]['monotonic_regressions']==0
47: TRACE
48: "$COLIMA" ssh --profile wp-linux-org -- sh -s < "$P/check-clock-v1.sh" > "$RUN/clock-after.txt"
49: "$COLIMA" ssh --profile wp-linux-org -- sudo journalctl -u lima-guestagent --since '30 minutes ago' --no-pager > "$RUN/clock-journal.txt"
50: "$COLIMA" stop --profile wp-linux-org > "$RUN/stop-for-persistence.txt" 2>&1
51: "$COLIMA" start --profile wp-linux-org --mount none --activate=false --ssh-agent=false > "$RUN/restart.txt" 2>&1
52: "$COLIMA" ssh --profile wp-linux-org -- sh -s < "$P/check-clock-v1.sh" > "$RUN/clock-after-restart.txt"
53: "$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"; test -z "$(findmnt -rn -t virtiofs,9p,fuse.sshfs)"; sha256sum /home/rodbot.guest/org-worker-20260920/bin/woodpecker-agent /etc/systemd/system/zeo-woodpecker-agent.service; df -Pk / /var/lib/docker; sudo cat /etc/ssh/ssh_host_ed25519_key.pub' > "$RUN/guest-public-pins.txt"
54: diskutil info -plist /Volumes/ZeoOrg20260920 > "$RUN/venue-volume.plist"
55: test ! -e "$COLIMA_HOME/.zeo-worker-admission-owner.json"
56: printf '%s\n' 'CI-R9-PROVISION-01 COMPLETE; new agent is not registered, no worker service started. STOP for agent readback and the next reviewed block.'
`````

## procedure-v1/operator-register-agent-v1.py

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/operator-register-agent-v1.py`

`````text
1: #!/usr/bin/env python3
2: """CI-R9-CREDENTIAL-02. Operator-only, one-shot, never invoked by Codex.
3: Creates a PAUSED agent and streams its fresh token directly to the new guest.
4: No token is printed, written to this packet, or copied from an existing agent.
5: """
6: import hashlib,json,os,stat,subprocess,urllib.request,urllib.error
7: from pathlib import Path
8: P=Path('/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1')
9: os.chdir(P);assert Path.cwd()==P
10: os.umask(0o077)
11: colima='/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
12: assert hashlib.sha256(Path(colima).read_bytes()).hexdigest()=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
13: subprocess.run(['shasum','-a','256','-c',str(P/'prepared.sha256')],check=True)
14: env=os.environ.copy();env['COLIMA_HOME']='/Volumes/ZeoOrg20260920/runtime-ci/colima'
15: name='zeo-org-runtime-20260920'
16: base='https://mac-mini.tail29b7b0.ts.net:8443'
17: credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
18: fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
19: try:
20:  s=os.fstat(fd);assert stat.S_ISREG(s.st_mode) and s.st_uid==os.geteuid() and not s.st_mode&0o077 and s.st_size<=16384
21:  token=os.read(fd,16385).decode().strip()
22: finally:os.close(fd)
23: assert token and '\n' not in token and '\r' not in token
24: class NoRedirect(urllib.request.HTTPRedirectHandler):
25:  def redirect_request(self,*a,**k):return None
26: opener=urllib.request.build_opener(NoRedirect)
27: def api(path,body=None):
28:  req=urllib.request.Request(base+path,data=None if body is None else json.dumps(body).encode(),headers={'Authorization':'Bearer '+token,'Content-Type':'application/json'},method='GET' if body is None else 'POST')
29:  try:
30:   with opener.open(req,timeout=20) as r:raw=r.read(1048577)
31:  except Exception:raise SystemExit('STOP: provider request failed; no retry; reconcile possible creation by exact name without printing tokens')
32:  if len(raw)>1048576:raise SystemExit('STOP: response exceeds bound')
33:  return json.loads(raw)
34: # Refuse an existing name. Do not delete, rotate, or adopt another agent.
35: agents=api('/api/agents?per_page=100&page=1')
36: assert isinstance(agents,list) and len(agents)<100
37: assert not any(x.get('name')==name for x in agents)
38: subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-c','set -eu; test "$(hostname)" = colima-wp-linux-org; test ! -e /home/rodbot.guest/org-worker-20260920/agent.env; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"'],env=env,check=True,timeout=30)
39: (P/'agent-create-dispatched-v1').mkdir()
40: a=api('/api/agents',{'name':name,'no_schedule':True})
41: assert isinstance(a.get('id'),int) and a['id']>3 and a.get('no_schedule') is True
42: secret=a.get('token');assert isinstance(secret,str) and secret and all(c.isalnum() or c in '-_' for c in secret)
43: public={k:a.get(k) for k in ['id','name','no_schedule','version','platform','backend','capacity','custom_labels','last_contact']}
44: (P/'agent-created-public-v1.json').write_text(json.dumps(public,indent=2)+'\n')
45: payload=(P/'agent.env.public-template').read_bytes()+('WOODPECKER_AGENT_SECRET='+secret+'\n').encode()
46: # Direct stdin transfer into an exclusively-created guest file. No shell interpolation of the token.
47: command='set -eu; umask 077; set -C; cat > /home/rodbot.guest/org-worker-20260920/agent.env; chmod 600 /home/rodbot.guest/org-worker-20260920/agent.env; sha256sum /home/rodbot.guest/org-worker-20260920/agent.env'
48: r=subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-c',command],input=payload,env=env,capture_output=True,timeout=30)
49: secret='';payload=b'';a.clear();token=''
50: if r.returncode:raise SystemExit('STOP: guest credential placement uncertain; preserve paused registration and reconcile; do not retry creation')
51: digest=r.stdout.decode().split()[0];assert len(digest)==64 and all(c in '0123456789abcdef' for c in digest)
52: (P/'environment-pin-v1.json').write_text(json.dumps({'sha256':digest,'guest_path':'/home/rodbot.guest/org-worker-20260920/agent.env'})+'\n')
53: print(json.dumps(public));print('CI-R9-CREDENTIAL-02 COMPLETE: paused, token placed only in new guest. No authentication transport or service started. STOP for F16 disposition and agent readback.')
`````

## procedure-v1/prepared.sha256

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/prepared.sha256`

`````text
1: 3ba6e8ad863b2144665e320db3c69ed8bd4790a3d7e6a618b4903c16756bb5f1  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/PROCEDURE-v1.md
2: a14effe50b052e0a8908f623638b8cf8573c54bd16ea38399e087d65753bf3d8  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/agent.env.public-template
3: 5533947b9c5414348f47c1a11fa624ee4a61e601d8b85302779885b68a409a80  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/check-clock-v1.sh
4: 48f229198179b2d38375d708499f8433f55cb7d6cae4340fa2334eef427651f4  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/clock-trace-900-v1.py
5: faaf8d313aa3eaf45264ad34158c6734342904ba3dc81a2e1bd9aa7a88caf780  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/colima.yaml
6: 9330e1ec6dae2a73db9d64ceb09805d7c3c07a5bcbe55490c473b0c1692ebf3c  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/operator-provision-v1.sh
7: c0e83a273111dd7b3111f7a366212cb26fbd2710dd9b2a15a31890f0cfb608b8  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/operator-register-agent-v1.py
8: 3f37eecc269aa5fdef92cd4eac25e81291b3e19e4edd8e8e674699f57c709070  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/supersession-v1.json
9: 3c8da6dd3ccf98f2f2dabe138dbe5b206a10196d8ad07eb7a26a8ec8758c7af6  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/worker-policy-input-v1.template.json
10: 7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/worker.service
11: 0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/upstream-agent/woodpecker-agent
12: 5e0a04ebc4669ca9d9672b96fb3f86f4ef2328aec2734c431ca0633da6de69ce  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/upstream-agent/woodpecker-agent_linux_arm64.tar.gz
`````

## procedure-v1/supersession-v1.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/supersession-v1.json`

`````text
1: {
2:   "created": "2026-09-20",
3:   "ruling": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010",
4:   "old_document": "org-worker-20260914-v5",
5:   "old_digest": "18cd49ae22c02dbc954520f6aec7bb04d23779eb74d6ef48fc39b320f7b9c772",
6:   "state": "SUPERSEDED-BY org-runtime-worker-20260920-v1",
7:   "new_document_status": "TEMPLATE_ONLY_NOT_INSTALLABLE",
8:   "runtime_root": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920",
9:   "preserved": "org-worker-20260914-v4 installed history and paused agent1; DuckTyper unchanged"
10: }
`````

## procedure-v1/worker-policy-input-v1.template.json

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/worker-policy-input-v1.template.json`

`````text
1: {
2:   "schema": "zeo.worker-admission-policy/v2",
3:   "id": "org-runtime-worker-20260920-v1",
4:   "repository": "",
5:   "repository_id": 0,
6:   "agent_id": null,
7:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
8:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
9:   "storage": {
10:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
11:     "mount_point": "/Volumes/ZeoOrg20260920",
12:     "volume_uuid": null,
13:     "reserved_bytes": 103079215104,
14:     "parent_mount_point": "/Volumes/AIPEMedia1",
15:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
16:     "parent_reserved_bytes": 171798691840
17:   },
18:   "ssh": {
19:     "path": "/usr/bin/ssh",
20:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
21:   },
22:   "ssh_config": {
23:     "path": null,
24:     "sha256": null
25:   },
26:   "known_hosts": {
27:     "path": null,
28:     "sha256": null
29:   },
30:   "control_ssh_config": {
31:     "path": null,
32:     "sha256": null
33:   },
34:   "control_ssh_host": "lima-colima-wp-control",
35:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config",
36:   "control_port_file": null,
37:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
38:   "ssh_host": "lima-colima-wp-linux-org",
39:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
40:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
41:   "environment_sha256": null,
42:   "service_sha256": null,
43:   "firewall_sha256": null,
44:   "firewall": [
45:     {
46:       "family": "iptables",
47:       "chain": "ZEO_CI_EGRESS",
48:       "rules": [
49:         [
50:           "-m",
51:           "conntrack",
52:           "--ctstate",
53:           "RELATED,ESTABLISHED",
54:           "-j",
55:           "RETURN"
56:         ],
57:         [
58:           "-d",
59:           "192.168.5.3/32",
60:           "-p",
61:           "udp",
62:           "-m",
63:           "udp",
64:           "--dport",
65:           "53",
66:           "-j",
67:           "RETURN"
68:         ],
69:         [
70:           "-d",
71:           "192.168.5.3/32",
72:           "-p",
73:           "tcp",
74:           "-m",
75:           "tcp",
76:           "--dport",
77:           "53",
78:           "-j",
79:           "RETURN"
80:         ],
81:         [
82:           "-d",
83:           "0.0.0.0/8",
84:           "-j",
85:           "REJECT",
86:           "--reject-with",
87:           "icmp-port-unreachable"
88:         ],
89:         [
90:           "-d",
91:           "10.0.0.0/8",
92:           "-j",
93:           "REJECT",
94:           "--reject-with",
95:           "icmp-port-unreachable"
96:         ],
97:         [
98:           "-d",
99:           "100.64.0.0/10",
100:           "-j",
101:           "REJECT",
102:           "--reject-with",
103:           "icmp-port-unreachable"
104:         ],
105:         [
106:           "-d",
107:           "127.0.0.0/8",
108:           "-j",
109:           "REJECT",
110:           "--reject-with",
111:           "icmp-port-unreachable"
112:         ],
113:         [
114:           "-d",
115:           "169.254.0.0/16",
116:           "-j",
117:           "REJECT",
118:           "--reject-with",
119:           "icmp-port-unreachable"
120:         ],
121:         [
122:           "-d",
123:           "172.16.0.0/12",
124:           "-j",
125:           "REJECT",
126:           "--reject-with",
127:           "icmp-port-unreachable"
128:         ],
129:         [
130:           "-d",
131:           "192.168.0.0/16",
132:           "-j",
133:           "REJECT",
134:           "--reject-with",
135:           "icmp-port-unreachable"
136:         ],
137:         [
138:           "-d",
139:           "224.0.0.0/4",
140:           "-j",
141:           "REJECT",
142:           "--reject-with",
143:           "icmp-port-unreachable"
144:         ],
145:         [
146:           "-j",
147:           "RETURN"
148:         ]
149:       ]
150:     },
151:     {
152:       "family": "iptables",
153:       "chain": "DOCKER-USER",
154:       "rules": [
155:         [
156:           "-i",
157:           "br+",
158:           "-j",
159:           "ZEO_CI_EGRESS"
160:         ],
161:         [
162:           "-i",
163:           "docker0",
164:           "-j",
165:           "ZEO_CI_EGRESS"
166:         ]
167:       ]
168:     },
169:     {
170:       "family": "iptables",
171:       "chain": "INPUT",
172:       "rules": [
173:         [
174:           "-d",
175:           "192.168.5.3/32",
176:           "-i",
177:           "br+",
178:           "-p",
179:           "tcp",
180:           "-m",
181:           "tcp",
182:           "--dport",
183:           "53",
184:           "-j",
185:           "ACCEPT"
186:         ],
187:         [
188:           "-d",
189:           "192.168.5.3/32",
190:           "-i",
191:           "br+",
192:           "-p",
193:           "udp",
194:           "-m",
195:           "udp",
196:           "--dport",
197:           "53",
198:           "-j",
199:           "ACCEPT"
200:         ],
201:         [
202:           "-d",
203:           "192.168.5.3/32",
204:           "-i",
205:           "docker0",
206:           "-p",
207:           "tcp",
208:           "-m",
209:           "tcp",
210:           "--dport",
211:           "53",
212:           "-j",
213:           "ACCEPT"
214:         ],
215:         [
216:           "-d",
217:           "192.168.5.3/32",
218:           "-i",
219:           "docker0",
220:           "-p",
221:           "udp",
222:           "-m",
223:           "udp",
224:           "--dport",
225:           "53",
226:           "-j",
227:           "ACCEPT"
228:         ],
229:         [
230:           "-i",
231:           "br+",
232:           "-j",
233:           "REJECT",
234:           "--reject-with",
235:           "icmp-port-unreachable"
236:         ],
237:         [
238:           "-i",
239:           "docker0",
240:           "-j",
241:           "REJECT",
242:           "--reject-with",
243:           "icmp-port-unreachable"
244:         ]
245:       ]
246:     },
247:     {
248:       "family": "ip6tables",
249:       "chain": "INPUT",
250:       "rules": [
251:         [
252:           "-i",
253:           "br+",
254:           "-j",
255:           "REJECT",
256:           "--reject-with",
257:           "icmp6-port-unreachable"
258:         ],
259:         [
260:           "-i",
261:           "docker0",
262:           "-j",
263:           "REJECT",
264:           "--reject-with",
265:           "icmp6-port-unreachable"
266:         ]
267:       ]
268:     },
269:     {
270:       "family": "ip6tables",
271:       "chain": "FORWARD",
272:       "rules": [
273:         [
274:           "-i",
275:           "br+",
276:           "-j",
277:           "REJECT",
278:           "--reject-with",
279:           "icmp6-port-unreachable"
280:         ],
281:         [
282:           "-i",
283:           "docker0",
284:           "-j",
285:           "REJECT",
286:           "--reject-with",
287:           "icmp6-port-unreachable"
288:         ]
289:       ]
290:     }
291:   ],
292:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
293:   "memory_bytes": 1610612736,
294:   "cpu_quota": 150000,
295:   "proxy_port": 49102,
296:   "control_port": 49103,
297:   "control_remote_port": 49000,
298:   "worker_port": 49101,
299:   "repositories": [
300:     {
301:       "repository": "rodriveracom/org-zeroemployeeorg",
302:       "repository_id": 3
303:     },
304:     {
305:       "repository": "rodriveracom/zero-employee",
306:       "repository_id": 2
307:     }
308:   ]
309: }
`````

## procedure-v1/worker.service

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1/worker.service`

`````text
1: [Unit]
2: Description=ZEO isolated org runtime worker
3: After=docker.service network-online.target
4: Requires=docker.service
5: [Service]
6: User=501
7: SupplementaryGroups=docker
8: WorkingDirectory=/home/rodbot.guest/org-worker-20260920
9: EnvironmentFile=/home/rodbot.guest/org-worker-20260920/agent.env
10: ExecStart=/home/rodbot.guest/org-worker-20260920/bin/woodpecker-agent
11: Restart=on-failure
12: RestartSec=10
13: NoNewPrivileges=true
14: PrivateTmp=true
15: ProtectSystem=strict
16: ProtectHome=read-only
17: ReadWritePaths=/home/rodbot.guest/org-worker-20260920
18: MemoryMax=536870912
19: CPUQuota=50%
20: TasksMax=128
21: UMask=0077
22: [Install]
23: WantedBy=multi-user.target
`````

## source/.woodpecker/runtime-go-v1.yml

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/source/.woodpecker/runtime-go-v1.yml`

`````text
1: # Publisher runs out-of-band through zeo ci server; no App credentials in this worker.
2: # Issue703: exact-source Go verification on the admitted isolated Linux worker.
3: when:
4:   - event: pull_request
5:     branch: main
6:   - event: push
7:     branch: main
8:   - event: manual
9: labels:
10:   platform: linux/arm64
11:   pool: zeo-org-20260920
12: clone:
13:   git:
14:     image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
15:     settings:
16:       depth: 0
17:       partial: false
18:       lfs: false
19:       recursive: false
20:       merge-pull-request: false
21:       fetch-target-branch: true
22:       target-branch: main
23: steps:
24:   - name: runtime-full-go-gate
25:     image: sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
26:     pull: false
27:     commands:
28:       - test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
29:       - test ! -e /var/run/docker.sock
30:       - test ! -e /Users
31:       - test -z "${SSH_AUTH_SOCK:-}${WOODPECKER_TOKEN:-}${WOODPECKER_AGENT_SECRET:-}${WOODPECKER_GITHUB_SECRET:-}${CI_NETRC_PASSWORD:-}${GH_TOKEN:-}${GITHUB_TOKEN:-}"
32:       - chown -R 65534:65534 .
33:       - >-
34:         su -s /bin/bash nobody -c 'set -euo pipefail;
35:         test "$(id -u)" -ne 0;
36:         export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod;
37:         export GOTOOLCHAIN=local GOMAXPROCS=2 GOFLAGS=-p=2;
38:         if test "$CI_COMMIT_REF" = refs/heads/main; then
39:           RELEASE_BASE=$(git rev-parse HEAD^1);
40:         elif test "$CI_PIPELINE_EVENT" = manual; then
41:           RELEASE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
42:         else
43:           RELEASE_BASE=$(git rev-parse refs/remotes/origin/main);
44:         fi;
45:         export RELEASE_BASE;
46:         printf "ZEO_GOVERNANCE_RANGE %s %s\n" "$RELEASE_BASE" "$CI_COMMIT_SHA";
47:         make verify;
48:         printf "make verify GREEN: every configured Go corpus gate passed\n"'
`````

## source/internal/localci/worker_admission.go

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/source/internal/localci/worker_admission.go`

`````text
1: package localci
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"fmt"
7: 	"sync"
8: 	"time"
9: )
10: 
11: // WorkerAdmissionBackend owns the live boundaries. In particular Fence must
12: // close the transport before attempting the provider pause: an unavailable
13: // provider must not leave scheduling reachable. Reserve retains storage until
14: // Quiescent proves that the old execution no longer owns it.
15: type WorkerAdmissionBackend interface {
16: 	Fence(context.Context) error
17: 	Reserve(context.Context) (func(), error)
18: 	PriorOwnership(context.Context) (bool, error)
19: 	Claim(context.Context) error
20: 	Prepare(context.Context) error
21: 	Check(context.Context) error
22: 	OpenTransport(context.Context, func(context.Context) error) error
23: 	Enable(context.Context) error
24: 	Quiescent(context.Context) error
25: 	ReleaseOwnership(context.Context) error
26: 	Record(context.Context, WorkerAdmissionState) error
27: }
28: 
29: type WorkerAdmissionState struct {
30: 	State  string    `json:"state"`
31: 	Reason string    `json:"reason,omitempty"`
32: 	At     time.Time `json:"at"`
33: }
34: 
35: // WorkerAdmission is an admission gate, not a job scheduler. A durable claim
36: // precedes every enable. A process crash closes the transport it owns, while
37: // the claim survives to forbid an automatic second attempt.
38: type WorkerAdmission struct {
39: 	Backend  WorkerAdmissionBackend
40: 	Interval time.Duration
41: }
42: 
43: func (a WorkerAdmission) record(ctx context.Context, state string, cause error) error {
44: 	s := WorkerAdmissionState{State: state, At: time.Now().UTC()}
45: 	if cause != nil {
46: 		s.Reason = cause.Error()
47: 	}
48: 	return a.Backend.Record(ctx, s)
49: }
50: 
51: func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
52: 	if a.Backend == nil || a.Interval < time.Second || a.Interval > 10*time.Second {
53: 		return errors.New("ci.worker_admission_options_invalid")
54: 	}
55: 	b := a.Backend
56: 	// This operation is deliberately first, even for an unreadable old claim.
57: 	if err := b.Fence(ctx); err != nil {
58: 		_ = a.record(ctx, "BLOCKED", err)
59: 		return err
60: 	}
61: 	prior, err := b.PriorOwnership(ctx)
62: 	if err != nil || prior {
63: 		if err == nil {
64: 			err = errors.New("ci.worker_prior_execution_requires_reconciliation")
65: 		}
66: 		_ = a.record(ctx, "BLOCKED", err)
67: 		return err
68: 	}
69: 	release, err := b.Reserve(ctx)
70: 	if err != nil {
71: 		_ = a.record(ctx, "BLOCKED", err)
72: 		return err
73: 	}
74: 	claimed := false
75: 	var gate sync.Mutex
76: 	closed := false
77: 	defer func() {
78: 		gate.Lock()
79: 		closed = true
80: 		gate.Unlock()
81: 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
82: 		defer cancel()
83: 		fenceErr := b.Fence(cleanup)
84: 		if claimed {
85: 			// Even a successful pause says nothing about an already active job.
86: 			if fenceErr == nil {
87: 				fenceErr = b.Quiescent(cleanup)
88: 			}
89: 			if fenceErr == nil {
90: 				fenceErr = b.ReleaseOwnership(cleanup)
91: 			}
92: 		}
93: 		// The durable claim retains the reservation obligation after process
94: 		// exit; every new reservation must consult it under the same lock.
95: 		release()
96: 		// A requested shutdown may interrupt a check already in flight. Only
97: 		// that exact cancellation is a normal stop; cleanup failures still
98: 		// block and retain ownership through the independent cleanup context.
99: 		if result == context.Canceled && ctx.Err() == context.Canceled {
100: 			result = nil
101: 		}
102: 		result = errors.Join(result, fenceErr)
103: 		state := "STOPPED"
104: 		if result != nil {
105: 			state = "BLOCKED"
106: 		}
107: 		result = errors.Join(result, a.record(cleanup, state, result))
108: 	}()
109: 	if err = b.Quiescent(ctx); err != nil {
110: 		return err
111: 	}
112: 	if err = b.Claim(ctx); err != nil {
113: 		return err
114: 	}
115: 	claimed = true
116: 	if err = a.record(ctx, "PREPARING", nil); err != nil {
117: 		return err
118: 	}
119: 	if err = b.Prepare(ctx); err != nil {
120: 		return err
121: 	}
122: 	check := func(c context.Context) error {
123: 		gate.Lock()
124: 		defer gate.Unlock()
125: 		if closed {
126: 			return errors.New("ci.worker_admission_closed")
127: 		}
128: 		return b.Check(c)
129: 	}
130: 	if err = check(ctx); err != nil {
131: 		return err
132: 	}
133: 	if err = b.OpenTransport(ctx, check); err != nil {
134: 		return err
135: 	}
136: 	// Check again after transport establishment; connecting is not admission.
137: 	if err = check(ctx); err != nil {
138: 		return err
139: 	}
140: 	if err = b.Enable(ctx); err != nil {
141: 		return err
142: 	}
143: 	if err = a.record(ctx, "ENABLED", nil); err != nil {
144: 		return err
145: 	}
146: 	ticker := time.NewTicker(a.Interval)
147: 	defer ticker.Stop()
148: 	for {
149: 		select {
150: 		case <-ctx.Done():
151: 			return nil
152: 		case <-ticker.C:
153: 			if err = check(ctx); err != nil {
154: 				return err
155: 			}
156: 		}
157: 	}
158: }
159: 
160: // Reconcile never starts work. It only retires the old durable claim after
161: // fencing and independently proving the provider and venue are quiescent.
162: func (a WorkerAdmission) Reconcile(ctx context.Context) error {
163: 	if a.Backend == nil {
164: 		return errors.New("ci.worker_admission_options_invalid")
165: 	}
166: 	b := a.Backend
167: 	if err := b.Fence(ctx); err != nil {
168: 		_ = a.record(ctx, "BLOCKED", err)
169: 		return err
170: 	}
171: 	prior, err := b.PriorOwnership(ctx)
172: 	if err != nil {
173: 		return err
174: 	}
175: 	if !prior {
176: 		return errors.New("ci.worker_no_prior_ownership")
177: 	}
178: 	// Reserve implementations distinguish reconciliation of their own claim
179: 	// from competing reservations; neither path may ignore an active flock.
180: 	release, err := b.Reserve(ctx)
181: 	if err != nil {
182: 		return err
183: 	}
184: 	defer release()
185: 	if err = b.Quiescent(ctx); err != nil {
186: 		_ = a.record(ctx, "BLOCKED", err)
187: 		return fmt.Errorf("ci.worker_reconciliation_refused: %w", err)
188: 	}
189: 	if err = b.ReleaseOwnership(ctx); err != nil {
190: 		return err
191: 	}
192: 	return a.record(ctx, "RECONCILED", nil)
193: }
`````

## source/internal/localci/worker_admission_host.go

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/source/internal/localci/worker_admission_host.go`

`````text
1: package localci
2: 
3: import (
4: 	"bytes"
5: 	"context"
6: 	"encoding/json"
7: 	"errors"
8: 	"fmt"
9: 	"io"
10: 	"net"
11: 	"net/http"
12: 	"net/url"
13: 	"os"
14: 	"os/exec"
15: 	"path/filepath"
16: 	"strconv"
17: 	"strings"
18: 	"sync"
19: 	"time"
20: 
21: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
22: )
23: 
24: // WorkerPolicy is installed outside candidate workspaces. The fingerprints
25: // bind the venue's executable, complete service/environment and firewall. The
26: // explicit limits below are also checked semantically, not inferred from hashes.
27: type WorkerPolicy struct {
28: 	Schema            string                    `json:"schema"`
29: 	ID                string                    `json:"id"`
30: 	Repository        string                    `json:"repository"`
31: 	RepositoryID      int64                     `json:"repository_id"`
32: 	AgentID           int64                     `json:"agent_id"`
33: 	URL               string                    `json:"url"`
34: 	TokenFile         string                    `json:"token_file"`
35: 	Storage           ExternalStorage           `json:"storage"`
36: 	SSH               seatprofile.FileReference `json:"ssh"`
37: 	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
38: 	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
39: 	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
40: 	ControlSSHHost    string                    `json:"control_ssh_host"`
41: 	WorkerPortFile    string                    `json:"worker_port_file"`
42: 	ControlPortFile   string                    `json:"control_port_file"`
43: 	SocketDirectory   string                    `json:"socket_directory"`
44: 	SSHHost           string                    `json:"ssh_host"`
45: 	GuestRoot         string                    `json:"guest_root"`
46: 	AgentSHA256       string                    `json:"agent_sha256"`
47: 	EnvironmentSHA256 string                    `json:"environment_sha256"`
48: 	ServiceSHA256     string                    `json:"service_sha256"`
49: 	FirewallSHA256    string                    `json:"firewall_sha256"`
50: 	Firewall          []WorkerFirewallChain     `json:"firewall"`
51: 	Labels            string                    `json:"labels"`
52: 	MemoryBytes       int64                     `json:"memory_bytes"`
53: 	CPUQuota          int64                     `json:"cpu_quota"`
54: 	ProxyPort         int                       `json:"proxy_port"`
55: 	ControlPort       int                       `json:"control_port"`
56: 	ControlRemotePort int                       `json:"control_remote_port"`
57: 	WorkerPort        int                       `json:"worker_port"`
58: 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
59: 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
60: 	// repo2). v1 policies leave it empty and keep the single Repository/
61: 	// RepositoryID pair; v2 policies use ONLY this list and leave the single
62: 	// pair zero. The plan stays immutable: changing the set is a NEW policy.
63: 	Repositories []WorkerRepository `json:"repositories,omitempty"`
64: }
65: 
66: // WorkerRepository is one admitted repository of a v2 bounded-admission plan.
67: type WorkerRepository struct {
68: 	Repository   string `json:"repository"`
69: 	RepositoryID int64  `json:"repository_id"`
70: }
71: 
72: // admittedRepositories returns the admission set in policy order regardless
73: // of schema generation: v1 normalizes its single pair to a one-element list.
74: // All verification and inventory paths iterate this list so v1 behavior is
75: // byte-identical and v2 admits each listed repository exactly.
76: func (p WorkerPolicy) admittedRepositories() []WorkerRepository {
77: 	if p.Schema == workerPolicySchemaV1 {
78: 		return []WorkerRepository{{Repository: p.Repository, RepositoryID: p.RepositoryID}}
79: 	}
80: 	return p.Repositories
81: }
82: 
83: const (
84: 	workerPolicySchemaV1      = "zeo.worker-admission-policy/v1"
85: 	workerPolicySchemaV2      = "zeo.worker-admission-policy/v2"
86: 	workerPolicyMaxRepository = 2
87: )
88: 
89: func (p WorkerPolicy) validate() error {
90: 	u, e := url.Parse(p.URL)
91: 	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
92: 		return errors.New("ci.worker_policy_invalid")
93: 	}
94: 	if p.Schema == workerPolicySchemaV1 {
95: 		// v1 keeps its exact original shape: one repository in the single
96: 		// pair, no list. A v1 policy carrying a list is rejected rather than
97: 		// silently reinterpreted.
98: 		if !repoPattern.MatchString(p.Repository) || p.RepositoryID < 1 || len(p.Repositories) != 0 {
99: 			return errors.New("ci.worker_policy_invalid")
100: 		}
101: 	} else {
102: 		// v2 is the bounded set: 1..2 unique repositories, and the legacy
103: 		// single pair must be zero so there is exactly ONE source of truth.
104: 		if p.Repository != "" || p.RepositoryID != 0 || len(p.Repositories) < 1 || len(p.Repositories) > workerPolicyMaxRepository {
105: 			return errors.New("ci.worker_policy_invalid")
106: 		}
107: 		seenName, seenID := map[string]bool{}, map[int64]bool{}
108: 		for _, r := range p.Repositories {
109: 			if !repoPattern.MatchString(r.Repository) || r.RepositoryID < 1 || seenName[r.Repository] || seenID[r.RepositoryID] {
110: 				return errors.New("ci.worker_policy_invalid")
111: 			}
112: 			seenName[r.Repository] = true
113: 			seenID[r.RepositoryID] = true
114: 		}
115: 	}
116: 	if err := p.Storage.validate(); err != nil {
117: 		return err
118: 	}
119: 	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
120: 		return errors.New("ci.worker_socket_directory_invalid")
121: 	}
122: 	for _, path := range []string{p.WorkerPortFile, p.ControlPortFile} {
123: 		if !filepath.IsAbs(path) || filepath.Clean(path) != path || !strings.HasPrefix(path, p.Storage.ColimaHome+"/_lima/") || filepath.Base(path) != "ssh.config" {
124: 			return errors.New("ci.worker_port_source_invalid")
125: 		}
126: 	}
127: 	if _, err := workerFirewallScript(p.Firewall); err != nil {
128: 		return err
129: 	}
130: 	for _, s := range []string{p.AgentSHA256, p.EnvironmentSHA256, p.ServiceSHA256, p.FirewallSHA256, p.SSH.SHA256, p.SSHConfig.SHA256, p.KnownHosts.SHA256, p.ControlSSHConfig.SHA256} {
131: 		if !digestPattern.MatchString(s) {
132: 			return errors.New("ci.worker_pin_invalid")
133: 		}
134: 	}
135: 	for _, s := range []string{p.TokenFile, p.GuestRoot, p.SSH.Path, p.SSHConfig.Path, p.KnownHosts.Path, p.ControlSSHConfig.Path} {
136: 		if !filepath.IsAbs(s) || filepath.Clean(s) != s || strings.ContainsAny(s, "\x00\r\n") {
137: 			return errors.New("ci.worker_path_invalid")
138: 		}
139: 	}
140: 	if !namePattern.MatchString(p.SSHHost) || !namePattern.MatchString(p.ControlSSHHost) || p.SSHHost == p.ControlSSHHost || !strings.HasPrefix(p.GuestRoot, "/home/") || p.MemoryBytes < 256<<20 || p.MemoryBytes > 8<<30 || p.CPUQuota < 10000 || p.CPUQuota > 400000 {
141: 		return errors.New("ci.worker_limits_invalid")
142: 	}
143: 	seen := map[string]string{}
144: 	for _, s := range strings.Split(p.Labels, ",") {
145: 		pair := strings.SplitN(s, "=", 2)
146: 		if len(pair) != 2 || pair[1] == "" || seen[pair[0]] != "" {
147: 			return errors.New("ci.worker_labels_invalid")
148: 		}
149: 		seen[pair[0]] = pair[1]
150: 	}
151: 	if len(seen) != 3 || seen["platform"] != "linux/arm64" {
152: 		return errors.New("ci.worker_repository_filter_invalid")
153: 	}
154: 	if p.Schema == workerPolicySchemaV1 {
155: 		if seen["repo"] != p.Repository || seen["pool"] == "" {
156: 			return errors.New("ci.worker_repository_filter_invalid")
157: 		}
158: 	} else {
159: 		// VERIFIED against Woodpecker 3.18.1's actual scheduler
160: 		// (server/scheduler/filter.go createFilterFunc, run under test
161: 		// 2026-09-16): agent labels match EXACT-OR-WILDCARD only, so a
162: 		// comma-joined repo value matches NOTHING. The bounded multi-repo
163: 		// shape is repo=* plus a REQUIRED !pool binding — the scheduler
164: 		// only assigns tasks whose pipeline config carries that exact pool
165: 		// label. Exact repository admission is enforced by the per-repo
166: 		// host revalidation loop and the bounded server repository set;
167: 		// the filter provides a pool scheduling boundary, not a repository fence.
168: 		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
169: 			return errors.New("ci.worker_repository_filter_invalid")
170: 		}
171: 	}
172: 	if p.ProxyPort < 1024 || p.ProxyPort > 65535 || p.ControlPort < 1024 || p.ControlPort > 65535 || p.ControlRemotePort < 1024 || p.ControlRemotePort > 65535 || p.WorkerPort < 1024 || p.WorkerPort > 65535 || p.ProxyPort == p.ControlPort {
173: 		return errors.New("ci.worker_transport_policy_invalid")
174: 	}
175: 	return nil
176: }
177: 
178: func (s Store) InstallWorker(p WorkerPolicy) error {
179: 	if err := s.init(); err != nil {
180: 		return err
181: 	}
182: 	if err := p.validate(); err != nil {
183: 		return err
184: 	}
185: 	return write(s.dir("workers", p.ID, "policy.json"), p)
186: }
187: 
188: func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
189: 	var p WorkerPolicy
190: 	if !namePattern.MatchString(id) {
191: 		return p, errors.New("ci.worker_id_invalid")
192: 	}
193: 	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
194: 		return p, err
195: 	}
196: 	if p.ID != id {
197: 		return p, errors.New("ci.worker_policy_identity_mismatch")
198: 	}
199: 	return p, p.validate()
200: }
201: 
202: type workerOwner struct {
203: 	Schema       string `json:"schema"`
204: 	Root         string `json:"root"`
205: 	PolicyDigest string `json:"policy_digest"`
206: }
207: 
208: const workerOwnerName = ".zeo-worker-admission-owner.json"
209: 
210: type hostWorker struct {
211: 	s               Store
212: 	p               WorkerPolicy
213: 	client          *http.Client
214: 	token           string
215: 	mu              sync.Mutex
216: 	listener        net.Listener
217: 	connections     map[net.Conn]bool
218: 	tunnel          *exec.Cmd
219: 	tunnelDone      chan error
220: 	controlTunnel   *exec.Cmd
221: 	controlDone     chan error
222: 	reserved        bool
223: 	transportOpened time.Time
224: 	// next is set ONLY by Store.TransitionWorker: the already-installed
225: 	// incoming policy a bounded profile transition replaces p with.
226: 	next             *WorkerPolicy
227: 	previous         *WorkerPolicy
228: 	transitionInputs *WorkerPolicy
229: 	migrateLabels    bool
230: }
231: 
232: func (s Store) workerBackend(id string) (*hostWorker, error) {
233: 	p, err := s.WorkerPolicy(id)
234: 	if err != nil {
235: 		return nil, err
236: 	}
237: 	b, err := seatprofile.ReadPrivateDocument(p.TokenFile)
238: 	if err != nil {
239: 		return nil, errors.New("ci.worker_credential_unavailable")
240: 	}
241: 	token := strings.TrimSpace(string(b))
242: 	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
243: 		return nil, errors.New("ci.worker_credential_invalid")
244: 	}
245: 	return &hostWorker{s: s, p: p, token: token, connections: map[net.Conn]bool{}, client: &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.worker_redirect_refused") }}}, nil
246: }
247: 
248: func (s Store) ServeWorker(ctx context.Context, id string) error {
249: 	b, err := s.workerBackend(id)
250: 	if err != nil {
251: 		return err
252: 	}
253: 	defer func() { b.token = "" }()
254: 	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
255: }
256: func (s Store) ReconcileWorker(ctx context.Context, id string) error {
257: 	b, err := s.workerBackend(id)
258: 	if err != nil {
259: 		return err
260: 	}
261: 	defer func() { b.token = "" }()
262: 	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
263: }
264: 
265: func (b *hostWorker) api(ctx context.Context, method, path string, body any, target any) error {
266: 	var input io.Reader
267: 	if body != nil {
268: 		raw, err := json.Marshal(body)
269: 		if err != nil {
270: 			return err
271: 		}
272: 		input = bytes.NewReader(raw)
273: 	}
274: 	req, err := http.NewRequestWithContext(ctx, method, b.p.URL+path, input)
275: 	if err != nil {
276: 		return err
277: 	}
278: 	req.Header.Set("Authorization", "Bearer "+b.token)
279: 	req.Header.Set("Content-Type", "application/json")
280: 	r, err := b.client.Do(req)
281: 	if err != nil {
282: 		if ctx.Err() != nil {
283: 			return ctx.Err()
284: 		}
285: 		return errors.New("ci.worker_provider_unavailable")
286: 	}
287: 	defer r.Body.Close()
288: 	if r.StatusCode != http.StatusOK {
289: 		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
290: 	}
291: 	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
292: 	if err != nil || len(raw) >= 1<<20 {
293: 		if ctx.Err() != nil {
294: 			return ctx.Err()
295: 		}
296: 		return errors.New("ci.worker_provider_response_invalid")
297: 	}
298: 	if target != nil && json.Unmarshal(raw, target) != nil {
299: 		return errors.New("ci.worker_provider_response_invalid")
300: 	}
301: 	return nil
302: }
303: 
304: func (b *hostWorker) pause(ctx context.Context, value bool) error {
305: 	path := fmt.Sprintf("/api/agents/%d", b.p.AgentID)
306: 	if err := b.api(ctx, http.MethodPatch, path, map[string]bool{"no_schedule": value}, nil); err != nil {
307: 		return err
308: 	}
309: 	var actual struct {
310: 		ID     int64 `json:"id"`
311: 		Paused bool  `json:"no_schedule"`
312: 	}
313: 	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
314: 		return err
315: 	}
316: 	if actual.ID != b.p.AgentID || actual.Paused != value {
317: 		return errors.New("ci.worker_pause_not_converged")
318: 	}
319: 	return nil
320: }
321: 
322: func (b *hostWorker) Fence(ctx context.Context) error {
323: 	b.mu.Lock()
324: 	if b.listener != nil {
325: 		_ = b.listener.Close()
326: 		b.listener = nil
327: 	}
328: 	for c := range b.connections {
329: 		_ = c.Close()
330: 	}
331: 	worker, control := b.tunnel, b.controlTunnel
332: 	b.mu.Unlock()
333: 	stopErr := b.stopTunnels(ctx)
334: 	// Also cover interruption before SSH has created its control socket.
335: 	for _, cmd := range []*exec.Cmd{worker, control} {
336: 		if cmd != nil && cmd.Process != nil {
337: 			_ = cmd.Process.Kill()
338: 		}
339: 	}
340: 	pauseErr := b.pause(ctx, true)
341: 	// Closing transport prevents new delivery, but a live agent may already
342: 	// hold a workflow that has not created its first container. Fence that
343: 	// executor before treating an empty Docker inventory as quiescence.
344: 	workerErr := b.verifyWorkerInputs(ctx)
345: 	if workerErr == nil {
346: 		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
347: 	}
348: 	return errors.Join(stopErr, pauseErr, workerErr)
349: }
350: 
351: func (b *hostWorker) socketPath(kind string) string {
352: 	return filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + b.p.ID))[:32]+"-"+kind+".sock")
353: }
354: 
355: // OpenSSH's private control socket is the supported owner handle for an
356: // orphaned tunnel. Reconciliation does not guess PIDs or kill matching names.
357: func (b *hostWorker) stopTunnels(ctx context.Context) error {
358: 	if seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
359: 		return errors.New("ci.worker_socket_directory_unsafe")
360: 	}
361: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
362: 		return err
363: 	}
364: 	for _, kind := range []string{"worker", "control"} {
365: 		path := b.socketPath(kind)
366: 		info, err := os.Lstat(path)
367: 		if os.IsNotExist(err) {
368: 			continue
369: 		}
370: 		if err != nil || info.Mode()&os.ModeSocket == 0 {
371: 			return errors.New("ci.worker_tunnel_handle_unsafe")
372: 		}
373: 		c, cancel := context.WithTimeout(ctx, 5*time.Second)
374: 		cmd := exec.CommandContext(c, b.p.SSH.Path, "-F", "/dev/null", "-S", path, "-O", "exit", b.p.SSHHost)
375: 		cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
376: 		err = cmd.Run()
377: 		cancel()
378: 		if err != nil {
379: 			// An interrupted master can leave its filesystem socket behind.
380: 			// Remove only this unchanged, proved-unlistened owner handle.
381: 			if err := removeDeadWorkerSocket(ctx, path, info); err != nil {
382: 				return err
383: 			}
384: 		}
385: 	}
386: 	return nil
387: }
388: 
389: func (b *hostWorker) owner() workerOwner {
390: 	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
391: }
392: func (b *hostWorker) ownerPath() string {
393: 	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
394: }
395: func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
396: 	_, err := os.Lstat(b.ownerPath())
397: 	if os.IsNotExist(err) {
398: 		return false, nil
399: 	}
400: 	if err != nil {
401: 		return true, err
402: 	}
403: 	var old workerOwner
404: 	if err = read(b.ownerPath(), &old); err != nil {
405: 		return true, errors.New("ci.worker_owner_unreadable")
406: 	}
407: 	if old != b.owner() {
408: 		return true, errors.New("ci.worker_foreign_ownership")
409: 	}
410: 	return true, nil
411: }
412: func (b *hostWorker) Reserve(context.Context) (func(), error) {
413: 	release, err := reserveExternalStorageForOwner(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)})
414: 	if err != nil {
415: 		return nil, err
416: 	}
417: 	b.mu.Lock()
418: 	b.reserved = true
419: 	b.mu.Unlock()
420: 	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
421: }
422: func (b *hostWorker) Claim(context.Context) error {
423: 	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
424: }
425: 
426: // Runtime owns repair logic; independently installed policy supplies only
427: // desired rules. The complete firewall fingerprint must still match afterward.
428: func (b *hostWorker) Prepare(ctx context.Context) error {
429: 	script, err := workerFirewallScript(b.p.Firewall)
430: 	if err != nil {
431: 		return err
432: 	}
433: 	if _, err = b.ssh(ctx, script); err != nil {
434: 		return errors.New("ci.worker_firewall_repair_failed")
435: 	}
436: 	// A disconnected agent can exit successfully, so Restart=on-failure is
437: 	// insufficient. Start it once under this admission claim after checking
438: 	// all executable inputs. Scheduling and the owned transport remain closed.
439: 	if err := b.verifyWorkerInputs(ctx); err != nil {
440: 		return err
441: 	}
442: 	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
443: 		return errors.New("ci.worker_service_start_failed")
444: 	}
445: 	return nil
446: }
447: 
448: func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
449: 	inputs := b.p
450: 	if b.transitionInputs != nil {
451: 		inputs = *b.transitionInputs
452: 	}
453: 	root := inputs.GuestRoot
454: 	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
455: 	if err != nil {
456: 		return err
457: 	}
458: 	lines := strings.Split(files, "\n")
459: 	if len(lines) != 3 {
460: 		return errors.New("ci.worker_guest_configuration_incomplete")
461: 	}
462: 	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
463: 		if !strings.HasPrefix(lines[i], pin+" ") {
464: 			return errors.New("ci.worker_guest_pin_mismatch")
465: 		}
466: 	}
467: 	return nil
468: }
469: func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
470: func (b *hostWorker) ReleaseOwnership(context.Context) error {
471: 	var old workerOwner
472: 	if err := read(b.ownerPath(), &old); err != nil {
473: 		return err
474: 	}
475: 	if old != b.owner() {
476: 		return errors.New("ci.worker_foreign_ownership")
477: 	}
478: 	if err := os.Remove(b.ownerPath()); err != nil {
479: 		return err
480: 	}
481: 	d, err := os.Open(filepath.Dir(b.ownerPath()))
482: 	if err != nil {
483: 		return err
484: 	}
485: 	defer d.Close()
486: 	return d.Sync()
487: }
488: func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
489: 	dir := b.s.dir("workers", b.p.ID, "observations")
490: 	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
491: 		return err
492: 	}
493: 	return b.recordSuperseded(state)
494: }
495: 
496: func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
497: func checkWorkerFile(ref seatprofile.FileReference) error {
498: 	info, err := os.Lstat(ref.Path)
499: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 {
500: 		return errors.New("ci.worker_host_file_unsafe")
501: 	}
502: 	raw, err := os.ReadFile(ref.Path)
503: 	if err != nil || len(raw) > 1<<20 || BytesDigest(raw) != ref.SHA256 {
504: 		return errors.New("ci.worker_host_file_changed")
505: 	}
506: 	return nil
507: }
508: func workerSSHPort(raw []byte) (string, error) {
509: 	port := ""
510: 	for _, line := range strings.Split(string(raw), "\n") {
511: 		fields := strings.Fields(line)
512: 		if len(fields) > 0 && strings.EqualFold(fields[0], "Port") {
513: 			if len(fields) != 2 || port != "" {
514: 				return "", errors.New("ci.worker_port_ambiguous")
515: 			}
516: 			v, err := strconv.Atoi(fields[1])
517: 			if err != nil || v < 1024 || v > 65535 {
518: 				return "", errors.New("ci.worker_port_invalid")
519: 			}
520: 			port = strconv.Itoa(v)
521: 		}
522: 	}
523: 	if port == "" {
524: 		return "", errors.New("ci.worker_port_unavailable")
525: 	}
526: 	return port, nil
527: }
528: 
529: // Lima may choose a new localhost port on boot. Only that integer is consumed
530: // as data; identity, commands and host authentication come from pinned policy.
531: func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
532: 	info, err := os.Lstat(portFile)
533: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
534: 		return nil, errors.New("ci.worker_port_source_unsafe")
535: 	}
536: 	raw, err := os.ReadFile(portFile)
537: 	if err != nil {
538: 		return nil, errors.New("ci.worker_port_unavailable")
539: 	}
540: 	port, err := workerSSHPort(raw)
541: 	if err != nil {
542: 		return nil, err
543: 	}
544: 	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
545: }
546: func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
547: 	if err := b.checkHostFiles(); err != nil {
548: 		return "", err
549: 	}
550: 	c, cancel := context.WithTimeout(ctx, 15*time.Second)
551: 	defer cancel()
552: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
553: 	if err != nil {
554: 		return "", err
555: 	}
556: 	args = append(args, "-o", "ControlMaster=no", "-o", "ControlPath=none", b.p.SSHHost, "sh -eu -c "+workerQuote(script))
557: 	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
558: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
559: 	var out workerBuffer
560: 	cmd.Stdout = &out
561: 	if err := cmd.Run(); err != nil {
562: 		if ctx.Err() != nil {
563: 			return "", ctx.Err()
564: 		}
565: 		return "", errors.New("ci.worker_guest_observation_failed")
566: 	}
567: 	return strings.TrimSpace(out.String()), nil
568: }
569: 
570: func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
571: func (b *hostWorker) check(ctx context.Context, registration bool) error {
572: 	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
573: }
574: func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
575: 	b.mu.Lock()
576: 	reserved := b.reserved
577: 	b.mu.Unlock()
578: 	if !reserved {
579: 		return errors.New("ci.worker_reservation_not_held")
580: 	}
581: 	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
582: 		return errors.New("ci.worker_ownership_lost")
583: 	}
584: 	if err := storageCheck(); err != nil {
585: 		return err
586: 	}
587: 	if err := b.checkHostFiles(); err != nil {
588: 		return err
589: 	}
590: 	// EVERY admitted repository is revalidated exactly, in policy order —
591: 	// a v2 plan is only as admitted as its weakest member.
592: 	for _, admitted := range b.p.admittedRepositories() {
593: 		var repo struct {
594: 			ID       int64           `json:"id"`
595: 			FullName string          `json:"full_name"`
596: 			Active   bool            `json:"active"`
597: 			Trusted  map[string]bool `json:"trusted"`
598: 		}
599: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d", admitted.RepositoryID), nil, &repo); err != nil {
600: 			return err
601: 		}
602: 		if repo.ID != admitted.RepositoryID || repo.FullName != admitted.Repository || !repo.Active || repo.Trusted["network"] || repo.Trusted["volumes"] || repo.Trusted["security"] {
603: 			return errors.New("ci.worker_repository_mismatch")
604: 		}
605: 	}
606: 	var agent struct {
607: 		ID       int64             `json:"id"`
608: 		Version  string            `json:"version"`
609: 		Platform string            `json:"platform"`
610: 		Backend  string            `json:"backend"`
611: 		Capacity int               `json:"capacity"`
612: 		Labels   map[string]string `json:"custom_labels"`
613: 		Paused   bool              `json:"no_schedule"`
614: 	}
615: 	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
616: 		return err
617: 	}
618: 	if agent.ID != b.p.AgentID || agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3) {
619: 		return errors.New("ci.worker_agent_mismatch")
620: 	}
621: 	if (registration || b.next != nil) && !agent.Paused {
622: 		return errors.New("ci.worker_authentication_pause_mismatch")
623: 	}
624: 	for _, label := range strings.Split(b.p.Labels, ",") {
625: 		kv := strings.SplitN(label, "=", 2)
626: 		if !registration && agent.Labels[kv[0]] != kv[1] {
627: 			return errors.New("ci.worker_repository_filter_mismatch")
628: 		}
629: 	}
630: 	root := b.p.GuestRoot
631: 	// A pinned unit file is insufficient if a drop-in or an already-running
632: 	// different executable actually owns the service.
633: 	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
634: 	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
635: 		return errors.New("ci.worker_running_identity_mismatch")
636: 	}
637: 	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
638: 		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
639: 		"sed -n '/^WOODPECKER_MAX_WORKFLOWS=/p; /^WOODPECKER_AGENT_LABELS=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=/p; /^WOODPECKER_SERVER=/p' " + workerQuote(root+"/agent.env")
640: 	out, err := b.ssh(ctx, script)
641: 	if err != nil {
642: 		return err
643: 	}
644: 	lines := strings.Split(out, "\n")
645: 	if len(lines) != 12 {
646: 		return errors.New("ci.worker_guest_configuration_incomplete")
647: 	}
648: 	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
649: 		if !strings.HasPrefix(lines[i], pin+" ") {
650: 			return errors.New("ci.worker_guest_pin_mismatch")
651: 		}
652: 	}
653: 	want := map[string]string{"MemoryMax": "536870912", "CPUQuotaPerSecUSec": "500ms", "TasksMax": "128", "WOODPECKER_MAX_WORKFLOWS": "1", "WOODPECKER_AGENT_LABELS": b.p.Labels, "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA": fmt.Sprint(b.p.CPUQuota), "WOODPECKER_SERVER": fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)}
654: 	for _, line := range lines[3:] {
655: 		kv := strings.SplitN(line, "=", 2)
656: 		if len(kv) != 2 || want[kv[0]] != kv[1] {
657: 			return errors.New("ci.worker_guest_limit_mismatch")
658: 		}
659: 		delete(want, kv[0])
660: 	}
661: 	if len(want) != 0 {
662: 		return errors.New("ci.worker_guest_configuration_incomplete")
663: 	}
664: 	firewall, err := b.ssh(ctx, "sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD")
665: 	if err != nil {
666: 		return err
667: 	}
668: 	if BytesDigest([]byte(firewall+"\n")) != b.p.FirewallSHA256 {
669: 		return errors.New("ci.worker_firewall_mismatch")
670: 	}
671: 	b.mu.Lock()
672: 	done := b.tunnelDone
673: 	controlDone := b.controlDone
674: 	b.mu.Unlock()
675: 	if done != nil {
676: 		select {
677: 		case <-done:
678: 			return errors.New("ci.worker_transport_lost")
679: 		default:
680: 		}
681: 	}
682: 	if controlDone != nil {
683: 		select {
684: 		case <-controlDone:
685: 			return errors.New("ci.worker_control_transport_lost")
686: 		default:
687: 		}
688: 	}
689: 	return nil
690: }
691: 
692: func (b *hostWorker) checkHostFiles() error {
693: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
694: 		return err
695: 	}
696: 	for _, r := range []seatprofile.FileReference{b.p.SSHConfig, b.p.ControlSSHConfig, b.p.KnownHosts} {
697: 		if err := checkWorkerFile(r); err != nil {
698: 			return err
699: 		}
700: 	}
701: 	return nil
702: }
703: 
704: func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
705: 	b.transportOpened = time.Now()
706: 	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
707: 	if err != nil {
708: 		return err
709: 	}
710: 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
711: 	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
712: 	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
713: 	if err := control.Start(); err != nil {
714: 		return errors.New("ci.worker_control_tunnel_start_failed")
715: 	}
716: 	controlDone := make(chan error, 1)
717: 	b.mu.Lock()
718: 	b.controlTunnel = control
719: 	b.controlDone = controlDone
720: 	b.mu.Unlock()
721: 	go func() { controlDone <- control.Wait(); close(controlDone) }()
722: 	select {
723: 	case <-ctx.Done():
724: 		return ctx.Err()
725: 	case <-controlDone:
726: 		return errors.New("ci.worker_control_tunnel_failed")
727: 	case <-time.After(time.Second):
728: 	}
729: 	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ProxyPort))
730: 	if err != nil {
731: 		return errors.New("ci.worker_transport_bind_failed")
732: 	}
733: 	b.mu.Lock()
734: 	b.listener = ln
735: 	b.mu.Unlock()
736: 	go func() {
737: 		for {
738: 			c, err := ln.Accept()
739: 			if err != nil {
740: 				return
741: 			}
742: 			go b.proxy(ctx, c, check)
743: 		}
744: 	}()
745: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
746: 	if err != nil {
747: 		return err
748: 	}
749: 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
750: 	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
751: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
752: 	if err := cmd.Start(); err != nil {
753: 		return errors.New("ci.worker_tunnel_start_failed")
754: 	}
755: 	done := make(chan error, 1)
756: 	b.mu.Lock()
757: 	b.tunnel = cmd
758: 	b.tunnelDone = done
759: 	b.mu.Unlock()
760: 	go func() { done <- cmd.Wait(); close(done) }()
761: 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
762: 	select {
763: 	case <-ctx.Done():
764: 		return ctx.Err()
765: 	case <-done:
766: 		return errors.New("ci.worker_tunnel_failed")
767: 	case <-time.After(time.Second):
768: 	}
769: 	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
770: 	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
771: 		return errors.New("ci.worker_tunnel_unavailable")
772: 	}
773: 	return nil
774: }
775: func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.Context) error) {
776: 	defer c.Close()
777: 	if err := check(ctx); err != nil {
778: 		return
779: 	}
780: 	up, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ControlPort), 5*time.Second)
781: 	if err != nil {
782: 		return
783: 	}
784: 	defer up.Close()
785: 	b.mu.Lock()
786: 	if b.listener == nil {
787: 		b.mu.Unlock()
788: 		return
789: 	}
790: 	b.connections[c] = true
791: 	b.connections[up] = true
792: 	b.mu.Unlock()
793: 	defer func() { b.mu.Lock(); delete(b.connections, c); delete(b.connections, up); b.mu.Unlock() }()
794: 	done := make(chan struct{})
795: 	go func() { _, _ = io.Copy(up, c); _ = up.Close(); close(done) }()
796: 	_, _ = io.Copy(c, up)
797: 	_ = c.Close()
798: 	<-done
799: }
800: func (b *hostWorker) Enable(ctx context.Context) error {
801: 	if err := b.awaitAuthentication(ctx); err != nil {
802: 		return err
803: 	}
804: 	// The bounded authentication wait must not make earlier admission checks stale.
805: 	if err := b.Check(ctx); err != nil {
806: 		return err
807: 	}
808: 	return b.pause(ctx, false)
809: }
810: 
811: func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
812: 	if b.transportOpened.IsZero() {
813: 		return errors.New("ci.worker_transport_not_opened")
814: 	}
815: 	// Woodpecker 3.18.1 updates last_contact only after authenticated
816: 	// ReportHealth, normally every ten seconds. Require a newer heartbeat,
817: 	// while paused, rather than accepting historical registration metadata.
818: 	bounded, cancel := context.WithTimeout(ctx, 45*time.Second)
819: 	defer cancel()
820: 	for {
821: 		var actual struct {
822: 			ID          int64 `json:"id"`
823: 			Paused      bool  `json:"no_schedule"`
824: 			LastContact int64 `json:"last_contact"`
825: 		}
826: 		if err := b.api(bounded, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &actual); err != nil {
827: 			return err
828: 		}
829: 		if actual.ID != b.p.AgentID || !actual.Paused {
830: 			return errors.New("ci.worker_authentication_pause_mismatch")
831: 		}
832: 		now := time.Now().Unix()
833: 		if actual.LastContact > b.transportOpened.Unix() && actual.LastContact <= now && now-actual.LastContact <= 15 {
834: 			return nil
835: 		}
836: 		select {
837: 		case <-bounded.Done():
838: 			if ctx.Err() != nil {
839: 				return ctx.Err()
840: 			}
841: 			return errors.New("ci.worker_authenticated_heartbeat_unavailable")
842: 		case <-time.After(time.Second):
843: 		}
844: 	}
845: }
846: func (b *hostWorker) Quiescent(ctx context.Context) error {
847: 	// Repository-filtered venue: no running container can be discarded merely
848: 	// because the provider lost its matching execution record.
849: 	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
850: 	if err != nil {
851: 		return err
852: 	}
853: 	if out != "" {
854: 		return errors.New("ci.worker_guest_execution_unresolved")
855: 	}
856: 	// Inventory covers EVERY admitted repository: quiescence of one member
857: 	// never proves quiescence of the set.
858: 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
859: 	if b.next != nil {
860: 		repositories = append(repositories, b.next.admittedRepositories()...)
861: 	}
862: 	if b.previous != nil {
863: 		repositories = append(repositories, b.previous.admittedRepositories()...)
864: 	}
865: 	seen := map[WorkerRepository]bool{}
866: 	for _, admitted := range repositories {
867: 		if seen[admitted] {
868: 			continue
869: 		}
870: 		seen[admitted] = true
871: 		if err := b.repositoryInventory(ctx, admitted); err != nil {
872: 			return err
873: 		}
874: 	}
875: 	return nil
876: }
877: 
878: func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
879: 	for page := 1; page <= 20; page++ {
880: 		var runs []ServerPipeline
881: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
882: 			return err
883: 		}
884: 		for _, r := range runs {
885: 			switch r.Status {
886: 			case "success", "failure", "error", "canceled", "killed":
887: 			case "pending":
888: 				var detail ServerPipeline
889: 				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
890: 					return err
891: 				}
892: 				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
893: 					return errors.New("ci.worker_pending_execution_unresolved")
894: 				}
895: 			default:
896: 				return errors.New("ci.worker_provider_execution_unresolved")
897: 			}
898: 		}
899: 		if len(runs) < 50 {
900: 			return nil
901: 		}
902: 	}
903: 	return errors.New("ci.worker_inventory_requires_reconciliation")
904: }
905: 
906: func workerPipelineUnassigned(p ServerPipeline) bool {
907: 	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
908: 		return false
909: 	}
910: 	for _, w := range p.Workflows {
911: 		if w.AgentID != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
912: 			return false
913: 		}
914: 	}
915: 	return true
916: }
917: 
918: type workerBuffer struct{ bytes.Buffer }
919: 
920: func (b *workerBuffer) Write(p []byte) (int, error) {
921: 	if b.Len()+len(p) > 1<<20 {
922: 		return 0, errors.New("ci.worker_observation_limit")
923: 	}
924: 	return b.Buffer.Write(p)
925: }
`````

## source/internal/localci/worker_live_preconditions_test.go

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/source/internal/localci/worker_live_preconditions_test.go`

`````text
1: package localci
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"io"
7: 	"net/http"
8: 	"os"
9: 	"strings"
10: 	"testing"
11: 	"time"
12: )
13: 
14: // Use production claim persistence and cleanup, with all live boundaries
15: // replaced by the admission probe. This characterizes F-14 without a venue.
16: type persistedAdmissionProbe struct {
17: 	*admissionProbe
18: 	host *hostWorker
19: 	t    *testing.T
20: }
21: 
22: func (p *persistedAdmissionProbe) Claim(ctx context.Context) error {
23: 	if err := p.host.Claim(ctx); err != nil {
24: 		return err
25: 	}
26: 	if _, err := os.Stat(p.host.ownerPath()); err != nil {
27: 		p.t.Fatal(err)
28: 	}
29: 	return p.admissionProbe.Claim(ctx)
30: }
31: 
32: func (p *persistedAdmissionProbe) ReleaseOwnership(ctx context.Context) error {
33: 	if err := p.host.ReleaseOwnership(ctx); err != nil {
34: 		return err
35: 	}
36: 	return p.admissionProbe.ReleaseOwnership(ctx)
37: }
38: 
39: func TestWorkerCleanServeStopReleasesPersistedClaim(t *testing.T) {
40: 	ctx, cancel := context.WithCancel(context.Background())
41: 	defer cancel()
42: 	store, policy, _ := transitionFixture(t, t.TempDir())
43: 	p := &persistedAdmissionProbe{
44: 		admissionProbe: &admissionProbe{cancel: cancel},
45: 		host:           &hostWorker{s: store, p: policy},
46: 		t:              t,
47: 	}
48: 	if err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); err != nil {
49: 		t.Fatal(err)
50: 	}
51: 	if _, err := os.Stat(p.host.ownerPath()); !errors.Is(err, os.ErrNotExist) {
52: 		t.Fatalf("clean stop retained owner: %v", err)
53: 	}
54: 	if p.claimed || len(p.states) == 0 || p.states[len(p.states)-1].State != "STOPPED" {
55: 		t.Fatalf("clean stop state: %+v", p.states)
56: 	}
57: }
58: 
59: type unregisteredAgentTransport struct{ delegate http.RoundTripper }
60: 
61: func (r unregisteredAgentTransport) RoundTrip(req *http.Request) (*http.Response, error) {
62: 	if req.Method == http.MethodGet && req.URL.Path == "/api/agents/1" {
63: 		return &http.Response{StatusCode: http.StatusOK, Header: make(http.Header), Request: req,
64: 			Body: io.NopCloser(strings.NewReader(`{"id":1,"no_schedule":true,"version":"","platform":"","backend":"","capacity":0,"custom_labels":null,"last_contact":0}`))}, nil
65: 	}
66: 	return r.delegate.RoundTrip(req)
67: }
68: 
69: // Woodpecker PostAgent initially stores only name/owner/org/pause/token.
70: // Characterize the first Check, which precedes OpenTransport in Serve.
71: // Do not loosen the metadata guard as part of a venue/pool change.
72: func TestWorkerFirstCheckRefusesNeverConnectedAgent(t *testing.T) {
73: 	b := newMigrationHostFixture(t)
74: 	b.next = nil
75: 	b.previous = nil
76: 	b.reserved = true
77: 	b.paused = true
78: 	b.client.Transport = unregisteredAgentTransport{delegate: b.client.Transport}
79: 	if err := b.checkVenue(context.Background(), false, func() error { return nil }); err == nil || err.Error() != "ci.worker_agent_mismatch" {
80: 		t.Fatalf("new agent pre-transport check: %v", err)
81: 	}
82: 	if b.registered || !b.paused {
83: 		t.Fatal("refused check changed registration or scheduling")
84: 	}
85: }
`````

## source/internal/localci/worker_transition.go

Source: `/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/source/internal/localci/worker_transition.go`

`````text
1: package localci
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"time"
7: )
8: 
9: // WorkerTransitionBackend extends the admission backend for a bounded
10: // profile transition (SOW43: replacing the installed plan, e.g. v4 -> v5,
11: // without a second claim and without disturbing anything not provably ours).
12: //
13: // OwnershipCertain distinguishes OUR durable claim from a foreign or
14: // uncertain one: a transition only ever proceeds on certain self-ownership.
15: // ReplaceProfile atomically swaps the installed plan profile while the
16: // worker is fenced and provably quiescent; it must be idempotent because an
17: // interrupted transition is re-run from its durable TRANSITIONING record.
18: type WorkerTransitionBackend interface {
19: 	WorkerAdmissionBackend
20: 	OwnershipCertain(context.Context) (bool, error)
21: 	TransitionPreflight(context.Context) error
22: 	ReplaceProfile(context.Context) error
23: 	RegisterTransition(context.Context) error
24: 	CloseTransition(context.Context) error
25: }
26: 
27: // Transition replaces the worker's installed profile under the recorded
28: // SOW43 invariants:
29: //
30: //   - ONE global claim: the existing durable claim is kept across the
31: //     transition; Claim is never called here, and absence of prior
32: //     ownership refuses the transition (that is an admission, not a
33: //     transition).
34: //   - Foreign or uncertain ownership is never disturbed: no mutation runs
35: //     unless OwnershipCertain proves the claim is ours.
36: //   - Paused registration: Fence closes scheduling FIRST; ReplaceProfile
37: //     only runs after set-wide Quiescent proof. Registration then runs with
38: //     scheduling paused. Its transport is closed and the guest stopped before
39: //     terminal completion; only a separate Serve may enable scheduling.
40: //   - Interrupted-transition recovery: a durable TRANSITIONING record is
41: //     written BEFORE the profile swap; a crash between record and completion
42: //     re-runs Transition, whose steps are idempotent.
43: //   - Exact incoming revalidation: the replaced profile is revalidated via
44: //     Check before the transition is recorded complete. Enable never runs
45: //     here; enabling remains Serve's decision under its own checks.
46: //   - No transition inside Check's mutex: this is a standalone operation,
47: //     never invoked from the serve loop's check closure.
48: func (a WorkerAdmission) Transition(ctx context.Context) (result error) {
49: 	if a.Backend == nil {
50: 		return errors.New("ci.worker_admission_options_invalid")
51: 	}
52: 	b, ok := a.Backend.(WorkerTransitionBackend)
53: 	if !ok {
54: 		return errors.New("ci.worker_transition_unsupported")
55: 	}
56: 	prior, err := b.PriorOwnership(ctx)
57: 	if err != nil {
58: 		return err
59: 	}
60: 	if !prior {
61: 		// A transition without an existing claim would mint a second
62: 		// admission path; refuse and leave admission to Serve.
63: 		err = errors.New("ci.worker_transition_requires_ownership")
64: 		_ = a.record(ctx, "BLOCKED", err)
65: 		return err
66: 	}
67: 	certain, err := b.OwnershipCertain(ctx)
68: 	if err != nil {
69: 		return err
70: 	}
71: 	if !certain {
72: 		// Never stop a foreign owner, never clear an uncertain claim.
73: 		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
74: 		_ = a.record(ctx, "BLOCKED", err)
75: 		return err
76: 	}
77: 	release, err := b.Reserve(ctx)
78: 	if err != nil {
79: 		_ = a.record(ctx, "BLOCKED", err)
80: 		return err
81: 	}
82: 	defer release()
83: 	// Recheck under the reservation before touching shared scheduling,
84: 	// transport or the guest service. Ownership may change while reserving.
85: 	certain, err = b.OwnershipCertain(ctx)
86: 	if err != nil {
87: 		return err
88: 	}
89: 	if !certain {
90: 		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
91: 		_ = a.record(ctx, "BLOCKED", err)
92: 		return err
93: 	}
94: 	if err := b.TransitionPreflight(ctx); err != nil {
95: 		_ = a.record(ctx, "BLOCKED", err)
96: 		return err
97: 	}
98: 	if err := b.Fence(ctx); err != nil {
99: 		_ = a.record(ctx, "BLOCKED", err)
100: 		return err
101: 	}
102: 	if err = b.Quiescent(ctx); err != nil {
103: 		_ = a.record(ctx, "BLOCKED", err)
104: 		return err
105: 	}
106: 	// Durable BEFORE the swap: this record is the interrupted-transition
107: 	// recovery point. A re-run after a crash repeats from Fence and finds
108: 	// the same certain claim.
109: 	if err = a.record(ctx, "TRANSITIONING", nil); err != nil {
110: 		return err
111: 	}
112: 	if err = b.ReplaceProfile(ctx); err != nil {
113: 		_ = a.record(ctx, "BLOCKED", err)
114: 		return err
115: 	}
116: 	// Registration may open transport or start a service. On every result,
117: 	// close it under an independent context before recording completion.
118: 	defer func() {
119: 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
120: 		defer cancel()
121: 		result = errors.Join(result, b.CloseTransition(cleanup))
122: 		if result != nil {
123: 			_ = a.record(cleanup, "BLOCKED", result)
124: 		} else {
125: 			result = a.record(cleanup, "TRANSITIONED", nil)
126: 		}
127: 	}()
128: 	if err = b.RegisterTransition(ctx); err != nil {
129: 		return err
130: 	}
131: 	return b.Check(ctx)
132: }
`````
