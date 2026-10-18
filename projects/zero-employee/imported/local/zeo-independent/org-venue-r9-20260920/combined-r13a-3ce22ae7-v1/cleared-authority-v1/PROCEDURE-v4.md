# CI-R9 — new org/runtime venue procedure, revision 4

**Created:** 2026-09-20 · **Status:** Combined R12/R13a head3ce22ae7 PASSED the full isolated gate, request56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e. R13a supersedes the foreign-home refusal. Source and fifth-bootstrap procedure cleared by ruling5749973255. No authority install, provisioning or activation has run. This revision replaces the route text only; earlier scripts remain retained evidence, not silently updated executable procedures.

Rulings: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010 (R-9/R-10/R-11) and https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148 (R-12–R-15). The latter controls conflicts. R-13a resolves the conflict at https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749873301. This revision voids the old v4→v5 transition and reconcile steps. No operator block has been executed. No action targets DuckTyper, its agent2, its service or its claim. Agent1 remains paused. The previously scratch-only v5 is superseded by the new lineage `org-runtime-worker-20260920-v1`, recorded in `supersession-v1.json`; no v5 installed.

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

**PR132 successor (R-15):** after the combined PR137 is qualified, App-attested and merged, merge main into PR132 without rewriting history. Its only delta beyond approved d5b9285c is that merge. Fresh isolated qualification and receipt-gated publication bind the descendant; it becomes the first unattended standing-controller attestation. Any extra source change reopens review. September27 fallback remains against the current head then.

**Fifth bootstrap (R-14):** ci-fresh-venue-bootstrap-20260920-v1, exact PR137 worktree and combined head, same App4796237/Keychain/R-3 seats, expiry no later than2026-10-03T00:00:00Z. Its reviewed authority installation is an operator row. No bootstrap authority is installed by this document. Revoke all five once the standing controller is live.

**Org counterpart:** local30db0cc6 is deferred until the venue is live. Its absent195bad14 image is no longer represented as a SOW01 blocker; preparation and qualification remain agent work without reading DuckTyper's VM.

## F-14 behavioral result

`TestWorkerCleanServeStopReleasesPersistedClaim` uses production Claim/ReleaseOwnership against a canonical private temporary venue, a fake live-boundary backend, Serve cancellation and an assertion that the actual owner file is absent and final state is STOPPED. It PASSED in the isolated gate. F-14 stands: a clean shutdown does not leave the held claim Transition requires. No hold-exit implementation was added; it remains SOW02.

An initial fixture run FAILED `ci.blob_unsafe` because that new test did not create the private directory production Claim requires. The follow-up uses the existing transitionFixture, not a weakened production check. The failed receipt and log are retained. The corrected exact commit passed both named tests,20runtimecutover race repetitions and full make verify (`qualification-v2/attempt.b6BEYc/receipt.json:1`, full retained log).

## R-12 implementation

The candidate at5052965b implements deferral only for the exact empty paused provider tuple with last_contact zero. It adds no option, persistent mode, or database seed. All other venue checks continue. Pre-transport and proxy use the same check; Enable waits for a fresh paused heartbeat and rechecks before unpausing. Required empty/partial/unpaused/contact fixtures and a full Serve with a real production proxy against a private provider are in the candidate. Candidate5052965b PASSED/0, request6ccad1a5c4c688bad2d44964dfd8804fba83b797ff6074851d5394f419f5df84; receipt and log retained under registration-r12-5052965b-v2/attempt.RqaDfm.

## R13a: read-only cross-home control source

One Woodpecker wp-control server is the org-wide singleton; per-worker VM venues reach it only through the runtime. The new policy sets control_port_source_root to /Volumes/ZeoCI20260914/runtime-ci/colima (the Colima home, not its _lima child) and ControlPortFile to /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config. Storage.ColimaHome remains /Volumes/ZeoOrg20260920/runtime-ci/colima. Reading the singleton's port data grants no claim on its containing home.

The optional field is omitted for historical single-home policies, preserving their serialized bytes/digests. Explicit equal-to-worker roots, missing-root external paths, noncanonical/relative paths, wrong basenames, outside/prefix-collision paths, and identical worker/control files under the explicit form refuse. Host-key and port-as-data protections remain. A full Serve fixture exercises production reservation locks and claims only in the worker home while a foreign control-home owner survives with the complete control tree unchanged.

F17 enters SOW02: separate the singleton's home from the worker-owned home during the reviewed single-controller consolidation. No control relocation is part of this SOW01 procedure.

## Ordered blocks and expected readbacks

Every block is run from this packet directory and carries an ID. Stop on any mismatch; retain the attempt; no automatic replay after a mutation. R-11 assigns the operator rows to Rod, not Codex. This table records the complete sequence and identifies unavailable blocks rather than filling them with invented values.

| Block | Actor | Concrete act and output | Current state |
|---|---|---|---|
| CI-R9-REVIEW-00 | Agent / elders, operator authority row | Qualify and publish combined R-12/R-13a PR137; full isolated gate, receipt publication, fifth bootstrap App check, exact-head review and merge | Combined3ce22ae7 qualified; fifth bootstrap procedure prepared, not run |
| CI-R9-PROVISION-01 | Operator | `bash operator-provision-v1.sh`: create only the new volume/home/VM; install independently pinned agent and unit without starting it; clock drop-in at provisioning;900s trace; restart persistence readback; public hashes/UUID/SSH host key | Script prepared, `bash -n` passed; not run |
| CI-R9-CREDENTIAL-02 | Operator | `python3 operator-register-agent-v1.py`: create a fresh named PAUSED agent once; stream its token only to the new guest's private env; return public ID and environment SHA | Script parses, not run; no credentials created |
| CI-R9-ARTIFACTS-03 | Agent then operator for guest placement | Prepare independently hashed clone/toolchain images; qualify org pool source in isolated executor; publish via receipt-gated publisher; install guest firewall/image prerequisites under reviewed provisioning block | Exact production image unavailable in zeoci; no donor access to DuckTyper; placement block not executable yet |
| CI-R9-DOCUMENTS-04 | Agent | From public01/02 readbacks derive new immutable worker policy/pins, new plan revision/publisher/lifecycle cross-digests, plists; merged-main exact binary; scratch validate; install worker/local/server configuration only in new intended roots | Non-installable worker template prepared; dynamic pins and dynamic pins await actual provisioned venue; control-source root resolved by R13a |
| CI-R9-AUTHORITY-05 | Operator | Install exact reviewed standing publisher policy, expiry exactly30days from actual installation; read back INSTALLED and document digest | Deferred until exact documents exist; no grant reused |
| CI-R9-WORKER-06 | Operator | Bootstrap new worker plist / first supported Serve; no transition/reconcile on fresh venue; readback current claim, host/guest executable hashes, exact labels, no_schedule=false and fresh contact | Pending merged-main binary and04/05 prerequisites |
| CI-R9-READINESS-07 | Agent | Observe a real zero-employee pipeline running on new agent ID, and the distinct-pool proof; retain actual provider readback | Pending real venue |
| CI-R9-CONTROLLER-08 | Operator | Bootstrap reviewed standing controller plist, pinned qualified merged-main binary and installed lifecycle | Pending04/05/07 |
| CI-R9-ATTEST-09 | Agent | Trigger if necessary through supported ci server request --pull132 with unique retained generation; observe unattended App4796237 success on the reviewed pool-bearing PR132 head with source/receipt/log/check binding | R-15 merge descendant required; no fabricated check |
| CI-R9-REVOKE-10 | Operator | `delivery policy revoke` for all five inventory IDs (the four retained IDs plus ci-fresh-venue-bootstrap-20260920-v1) under go-only-migration-20260911; no ruleset writes | Only after live attestation; beforeOct3midnight |
| CI-R9-CLOSE-11 | Agent | Verify five revocations and refusal of use; SOW01 SHIPPED, SOW02 opened, then issue719 work-ledger sequence | Pending actual completion |

The already compiled qualified merged-main binary is SHA b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20, vcs.revisionaa59e044. Any production correction changes that revision and requires a newly qualified merged-main binary; do not claim this existing one contains a fresh-agent fix.

## Clock remedy and failure behavior

The new VM's provision YAML installs only `/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf`, `[Service]` and `CapabilityBoundingSet=~CAP_SYS_TIME`, before the first trace. Existing file bytes must match. The running guestagent must lack CAP_SYS_TIME in effective/permitted/bounding sets; NTP must be synchronized and report bounded root distance. A900second trace must show zero realtime/monotonic regressions; the packet preserves the journal, then stops/restarts only the new VM and rechecks custody. A180second trace is not acceptance. No existing canary guest is read or mutated by these blocks.

On provisioning failure, preserve the sparsebundle/readbacks, leave the new worker stopped, and reconcile the failure; do not delete evidence or retry creation. If the clock override must be rolled back in the NEW guest while its worker is fenced, require its exact bytes, remove only that override, daemon-reload and restart lima-guestagent. That voids clock trust and prohibits Serve until requalified. No automatic volume removal or authority revocation is hidden in rollback.

Credential creation has a persistent dispatch marker. If POST or placement has an uncertain result, reconcile the exact new name/public ID; never blindly create another agent, rotate a token, print a response body, or read agent1's env. The new token travels only inside the operator-owned process and stdin into the new guest; no secret is retained in this review packet. The service is not started by this credential block.

## SOW02 queue and issue719

Carry forward F11 nondeterminism, F13 DuckTyper clock custody as its own scheduled act, F14 HELD exit, F17 singleton home separation, F15 shared-venue lint (including zeoapp's future separate venue), M1–M3, mechanical clock admission, seated-actor operations, DuckTyper controller consolidation, zeoapp venue, and **standing publisher renewal scheduled at SOW02 opening, before its actual install timestamp plus30days; bootstrap expiry remains no later than2026-10-03T00:00:00Z**. Issue719 latest work-ledger DESIGN-MEMO opens only after SOW01SHIPPED and SOW02under way; it is not discarded or started prematurely.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```

## N5 and N6 follow-through

N5: DOCUMENTS-04 must derive the control path with realpath/EvalSymlinks at document creation, not copy a guessed path. The retained current resolution is /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config. Its control_port_source_root is /Volumes/ZeoCI20260914/runtime-ci/colima; re-resolve at creation and refuse drift. This was a host-side read of port-source metadata only, not a guest operation.

N6: add to SOW02 the consolidation of checkVenue(storageCheck), enable(check), and reserve(validateStorage) into one liveBoundary wired at one production location; no such refactor belongs to this accepted head.

R11 authority row remains pending. The approved bootstrap files are unchanged and their existing prepared.sha256 verifies. GitHub approval must name3ce22ae7, separately from the elder source disposition.
