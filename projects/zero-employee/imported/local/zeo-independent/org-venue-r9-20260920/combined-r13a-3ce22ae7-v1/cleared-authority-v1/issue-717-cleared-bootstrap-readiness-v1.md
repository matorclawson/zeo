# Issue717 — cleared fifth-bootstrap readiness and N5/N6 follow-through

Ruling5749973255 approves source3ce22ae7 and clears the existing operator-authorize-attest.sh and bootstrap-policy.json byte-for-byte for the R11 operator authority row. Those files are unchanged; their prepared.sha256 verified again. This is not a new qualification or source-push request. Both were already completed by Codex.

Operator note1 is checked from retained local evidence: the current trusted publisher hashes to98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8, and all four named earlier bootstrap scripts pin that same hash (file:line evidence below). This verifies the configured executable and retained script pins; it does not invent a fresh historical execution audit.

N5 is resolved for current ground: the canonical host-side control path is /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config. DOCUMENTS-04 now explicitly re-derives it at creation, and uses /Volumes/ZeoCI20260914/runtime-ci/colima as the root. N6 is recorded for SOW02; no accepted source was edited.

Current main remainsaa59e044. PR137 is OPEN/non-draft at3ce22ae7 and REVIEW_REQUIRED; the only retained review coversda801d11 and is DISMISSED. The fifth policy and dispatch claim are absent. No App success exists. Authority installation must precede the cleared receipt-bound check, then independent GitHub approval of3ce22ae7 and merge. This exact boundary is R11/R14 and reaffirmed by5749973255; Codex has not assumed the operator or reviewer seat.

## Cleared operator command

```sh
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-authorize-attest.sh"
'
```

The script is unchanged from the reviewed222757byte combined packet. It grants one workspace-bound, expiring authority and posts the exact receipt-bound check. It performs no source push, merge, activation or revocation, and refuses blind reruns. Retain the generated attempt transcript; Codex can read it directly here without a pasted relay.

## readiness.json

SHA256 c3568e4bd94335bc0cff972eb30a0f3a9e42724ea76ebe2222860c702f08db4f

````text
readiness.json:1: {
readiness.json:2:   "at": "2026-09-20T13:06:23.447781+00:00",
readiness.json:3:   "publisher_path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64",
readiness.json:4:   "publisher_sha256": "98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8",
readiness.json:5:   "earlier_bootstrap_scripts": [
readiness.json:6:     {
readiness.json:7:       "file": "/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/operator-publish-r8-v2.sh",
readiness.json:8:       "sha256": "e3667f0c7ff3807bb4b56b6c2c611314c93449d4914cfbca56af3ce54bc003da",
readiness.json:9:       "pin_lines": [
readiness.json:10:         {
readiness.json:11:           "line": 23,
readiness.json:12:           "text": "printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\\n' \"$ZEO\" | shasum -a 256 -c -"
readiness.json:13:         }
readiness.json:14:       ]
readiness.json:15:     },
readiness.json:16:     {
readiness.json:17:       "file": "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/post-clock-c76c985e-v1/operator-qualify-publish.sh",
readiness.json:18:       "sha256": "47a79b7b1728dcde8c91e560162e58d32ac1984d6637c51c72ed21ae12f195b8",
readiness.json:19:       "pin_lines": [
readiness.json:20:         {
readiness.json:21:           "line": 45,
readiness.json:22:           "text": "printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\\n' \"$ZEO\" | shasum -a 256 -c -"
readiness.json:23:         }
readiness.json:24:       ]
readiness.json:25:     },
readiness.json:26:     {
readiness.json:27:       "file": "/Users/rodbot/.local/share/zeo-independent/pr135-approved-67d049f9-20260919/operator-qualify-attest.sh",
readiness.json:28:       "sha256": "0ecf912c06fd714a30f2834d825452383f9ba49eea49f62cbd5c187dcbd0c367",
readiness.json:29:       "pin_lines": [
readiness.json:30:         {
readiness.json:31:           "line": 58,
readiness.json:32:           "text": "printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\\n' \"$ZEO\" | shasum -a 256 -c -"
readiness.json:33:         }
readiness.json:34:       ]
readiness.json:35:     },
readiness.json:36:     {
readiness.json:37:       "file": "/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication/operator-publish.sh",
readiness.json:38:       "sha256": "0b504d6801b9c47116b99ff52d23ddca5527e373e291cd4019b10c7484ec26b0",
readiness.json:39:       "pin_lines": [
readiness.json:40:         {
readiness.json:41:           "line": 22,
readiness.json:42:           "text": "printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\\n' \"$ZEO\" | shasum -a 256 -c -"
readiness.json:43:         }
readiness.json:44:       ]
readiness.json:45:     }
readiness.json:46:   ],
readiness.json:47:   "control_port_realpath": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
readiness.json:48:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima",
readiness.json:49:   "control_mode": "0o600",
readiness.json:50:   "fifth_policy_installed": false,
readiness.json:51:   "bootstrap_dispatch_claim_exists": false
readiness.json:52: }
````

## main.json

SHA256 6a442d8fba61bd3f060bfa3bba12c188da69b1b8ca0be5ba92ffca1858f5230f

````text
main.json:1: {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/aa59e0440963e09e66784baf53d285c1fe13b36d"}}
````

## pr137.json

SHA256 8bcb3eb038c7dc447a86a35367fdd8cb08e20e0ae8825f0dd6a70e78e820b36e

````text
pr137.json:1: {"headRefOid":"3ce22ae73ad5207f599b7a7284351188c9877416","isDraft":false,"reviewDecision":"REVIEW_REQUIRED","state":"OPEN","statusCheckRollup":[{"__typename":"StatusContext","context":"ci/woodpecker/pr/runtime-go-v1","startedAt":"2026-09-20T12:54:08Z","state":"PENDING","targetUrl":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/45/1"}]}
````

## reviews.json

SHA256 fa9cad7e17b53f2b8a4945688084dd79997171aff72bb7815be1afd57df3a546

````text
reviews.json:1: [{"id":5260482829,"node_id":"PRR_kwDOTyiKvc8AAAABOYyZDQ","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"body":"","state":"DISMISSED","html_url":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260482829","pull_request_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137","author_association":"OWNER","_links":{"html":{"href":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260482829"},"pull_request":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137"}},"submitted_at":"2026-09-20T11:40:35Z","commit_id":"da801d1116b5d978dd66c15383ceda0bf6362443"}]
````

## PROCEDURE-v4.md

SHA256 5544f4643ee87695b8c7db225cc27b0d720bd8d0bc3906240a7724ab0a186a79

````text
PROCEDURE-v4.md:1: # CI-R9 — new org/runtime venue procedure, revision 4
PROCEDURE-v4.md:2: 
PROCEDURE-v4.md:3: **Created:** 2026-09-20 · **Status:** Combined R12/R13a head3ce22ae7 PASSED the full isolated gate, request56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e. R13a supersedes the foreign-home refusal. Source and fifth-bootstrap procedure cleared by ruling5749973255. No authority install, provisioning or activation has run. This revision replaces the route text only; earlier scripts remain retained evidence, not silently updated executable procedures.
PROCEDURE-v4.md:4: 
PROCEDURE-v4.md:5: Rulings: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5747073010 (R-9/R-10/R-11) and https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148 (R-12–R-15). The latter controls conflicts. R-13a resolves the conflict at https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749873301. This revision voids the old v4→v5 transition and reconcile steps. No operator block has been executed. No action targets DuckTyper, its agent2, its service or its claim. Agent1 remains paused. The previously scratch-only v5 is superseded by the new lineage `org-runtime-worker-20260920-v1`, recorded in `supersession-v1.json`; no v5 installed.
PROCEDURE-v4.md:6: 
PROCEDURE-v4.md:7: ## Ground and chosen venue
PROCEDURE-v4.md:8: 
PROCEDURE-v4.md:9: - New volume: `/Volumes/ZeoOrg20260920`, new128GiB sparsebundle under `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`.
PROCEDURE-v4.md:10: - New Colima home: `/Volumes/ZeoOrg20260920/runtime-ci/colima`; profile `wp-linux-org`; VM hostname `colima-wp-linux-org`. Four CPUs,8GiB RAM,64GiB Docker data disk,20GiB root, no host mounts, no SSH-agent forwarding, no host Docker-context activation. Proposed reservation96GiB on volume and160GiB on parent. Actual UUID is an operator-block output, never guessed.
PROCEDURE-v4.md:11: - New private runtime root: `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. New guest root: `/home/rodbot.guest/org-worker-20260920`. New worker policy ID above; new agent ID is a credential-block output, never borrowed from agent1 or2.
PROCEDURE-v4.md:12: - Host public preflight:64GiB RAM,12logical CPUs, external parent ~608GiB available at read. Proposal requires at least288GiB free on parent, preserving128GiB existing reservation plus160GiB proposed. This is a proposed capacity envelope; the operator decides admission under R-9. No current claim or existing reservation is moved.
PROCEDURE-v4.md:13: - New pool `zeo-org-20260920`, labels `platform=linux/arm64,!pool=zeo-org-20260920,repo=*`, admitted repositories exactly org3 and runtime2. Ports49101guest,49102host proxy,49103host control; existing control remote49000 retained only if the cross-home pin is resolved. Never substitute the old worker's credentials.
PROCEDURE-v4.md:14: 
PROCEDURE-v4.md:15: ## W-2 outcome b — overlap is real
PROCEDURE-v4.md:16: 
PROCEDURE-v4.md:17: Current DuckTyper workflow `.woodpecker/ducktyper.yml` and the selected org workflow `.woodpecker/owned-corpus-governance-v7.yml` both name pool `zeo-canary-20260914`; runtime does too. Provider repo3 explicitly selects v7 (`org-provider-config.jsonl:2`). Other historical org workflow files are not selected and are not silently activated.
PROCEDURE-v4.md:18: 
PROCEDURE-v4.md:19: In [Woodpecker3.18.1 filter.go](https://github.com/woodpecker-ci/woodpecker/blob/v3.18.1/server/scheduler/filter.go#L28), `!pool=X` requires the task to provide poolX; it is not negation. Task repo is accepted by the agent's wildcard. Therefore retaining the old pool would allow DuckTyper tasks onto the proposed org venue. A distinct pool makes the observed DuckTyper workflow ineligible. This is a scheduling boundary, not a repository ACL; future tasks naming the new pool still require governance.
PROCEDURE-v4.md:20: 
PROCEDURE-v4.md:21: The runtime pool change and precondition fixtures are committed and qualified at `da801d1116b5d978dd66c15383ceda0bf6362443`, published via the receipt-gated publisher. The org counterpart is committed locally at `30db0cc6cda74b3169d740c4605a556fa8d29367`; it is not published or qualified. The exact org production image195bad14… is absent from zeoci's current image store, so no org gate result is invented. Its qualification/image preparation remains agent work; no manual-CI handoff is requested. Loading/extracting images from DuckTyper's VM was not attempted.
PROCEDURE-v4.md:22: 
PROCEDURE-v4.md:23: **PR132 successor (R-15):** after the combined PR137 is qualified, App-attested and merged, merge main into PR132 without rewriting history. Its only delta beyond approved d5b9285c is that merge. Fresh isolated qualification and receipt-gated publication bind the descendant; it becomes the first unattended standing-controller attestation. Any extra source change reopens review. September27 fallback remains against the current head then.
PROCEDURE-v4.md:24: 
PROCEDURE-v4.md:25: **Fifth bootstrap (R-14):** ci-fresh-venue-bootstrap-20260920-v1, exact PR137 worktree and combined head, same App4796237/Keychain/R-3 seats, expiry no later than2026-10-03T00:00:00Z. Its reviewed authority installation is an operator row. No bootstrap authority is installed by this document. Revoke all five once the standing controller is live.
PROCEDURE-v4.md:26: 
PROCEDURE-v4.md:27: **Org counterpart:** local30db0cc6 is deferred until the venue is live. Its absent195bad14 image is no longer represented as a SOW01 blocker; preparation and qualification remain agent work without reading DuckTyper's VM.
PROCEDURE-v4.md:28: 
PROCEDURE-v4.md:29: ## F-14 behavioral result
PROCEDURE-v4.md:30: 
PROCEDURE-v4.md:31: `TestWorkerCleanServeStopReleasesPersistedClaim` uses production Claim/ReleaseOwnership against a canonical private temporary venue, a fake live-boundary backend, Serve cancellation and an assertion that the actual owner file is absent and final state is STOPPED. It PASSED in the isolated gate. F-14 stands: a clean shutdown does not leave the held claim Transition requires. No hold-exit implementation was added; it remains SOW02.
PROCEDURE-v4.md:32: 
PROCEDURE-v4.md:33: An initial fixture run FAILED `ci.blob_unsafe` because that new test did not create the private directory production Claim requires. The follow-up uses the existing transitionFixture, not a weakened production check. The failed receipt and log are retained. The corrected exact commit passed both named tests,20runtimecutover race repetitions and full make verify (`qualification-v2/attempt.b6BEYc/receipt.json:1`, full retained log).
PROCEDURE-v4.md:34: 
PROCEDURE-v4.md:35: ## R-12 implementation
PROCEDURE-v4.md:36: 
PROCEDURE-v4.md:37: The candidate at5052965b implements deferral only for the exact empty paused provider tuple with last_contact zero. It adds no option, persistent mode, or database seed. All other venue checks continue. Pre-transport and proxy use the same check; Enable waits for a fresh paused heartbeat and rechecks before unpausing. Required empty/partial/unpaused/contact fixtures and a full Serve with a real production proxy against a private provider are in the candidate. Candidate5052965b PASSED/0, request6ccad1a5c4c688bad2d44964dfd8804fba83b797ff6074851d5394f419f5df84; receipt and log retained under registration-r12-5052965b-v2/attempt.RqaDfm.
PROCEDURE-v4.md:38: 
PROCEDURE-v4.md:39: ## R13a: read-only cross-home control source
PROCEDURE-v4.md:40: 
PROCEDURE-v4.md:41: One Woodpecker wp-control server is the org-wide singleton; per-worker VM venues reach it only through the runtime. The new policy sets control_port_source_root to /Volumes/ZeoCI20260914/runtime-ci/colima (the Colima home, not its _lima child) and ControlPortFile to /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config. Storage.ColimaHome remains /Volumes/ZeoOrg20260920/runtime-ci/colima. Reading the singleton's port data grants no claim on its containing home.
PROCEDURE-v4.md:42: 
PROCEDURE-v4.md:43: The optional field is omitted for historical single-home policies, preserving their serialized bytes/digests. Explicit equal-to-worker roots, missing-root external paths, noncanonical/relative paths, wrong basenames, outside/prefix-collision paths, and identical worker/control files under the explicit form refuse. Host-key and port-as-data protections remain. A full Serve fixture exercises production reservation locks and claims only in the worker home while a foreign control-home owner survives with the complete control tree unchanged.
PROCEDURE-v4.md:44: 
PROCEDURE-v4.md:45: F17 enters SOW02: separate the singleton's home from the worker-owned home during the reviewed single-controller consolidation. No control relocation is part of this SOW01 procedure.
PROCEDURE-v4.md:46: 
PROCEDURE-v4.md:47: ## Ordered blocks and expected readbacks
PROCEDURE-v4.md:48: 
PROCEDURE-v4.md:49: Every block is run from this packet directory and carries an ID. Stop on any mismatch; retain the attempt; no automatic replay after a mutation. R-11 assigns the operator rows to Rod, not Codex. This table records the complete sequence and identifies unavailable blocks rather than filling them with invented values.
PROCEDURE-v4.md:50: 
PROCEDURE-v4.md:51: | Block | Actor | Concrete act and output | Current state |
PROCEDURE-v4.md:52: |---|---|---|---|
PROCEDURE-v4.md:53: | CI-R9-REVIEW-00 | Agent / elders, operator authority row | Qualify and publish combined R-12/R-13a PR137; full isolated gate, receipt publication, fifth bootstrap App check, exact-head review and merge | Combined3ce22ae7 qualified; fifth bootstrap procedure prepared, not run |
PROCEDURE-v4.md:54: | CI-R9-PROVISION-01 | Operator | `bash operator-provision-v1.sh`: create only the new volume/home/VM; install independently pinned agent and unit without starting it; clock drop-in at provisioning;900s trace; restart persistence readback; public hashes/UUID/SSH host key | Script prepared, `bash -n` passed; not run |
PROCEDURE-v4.md:55: | CI-R9-CREDENTIAL-02 | Operator | `python3 operator-register-agent-v1.py`: create a fresh named PAUSED agent once; stream its token only to the new guest's private env; return public ID and environment SHA | Script parses, not run; no credentials created |
PROCEDURE-v4.md:56: | CI-R9-ARTIFACTS-03 | Agent then operator for guest placement | Prepare independently hashed clone/toolchain images; qualify org pool source in isolated executor; publish via receipt-gated publisher; install guest firewall/image prerequisites under reviewed provisioning block | Exact production image unavailable in zeoci; no donor access to DuckTyper; placement block not executable yet |
PROCEDURE-v4.md:57: | CI-R9-DOCUMENTS-04 | Agent | From public01/02 readbacks derive new immutable worker policy/pins, new plan revision/publisher/lifecycle cross-digests, plists; merged-main exact binary; scratch validate; install worker/local/server configuration only in new intended roots | Non-installable worker template prepared; dynamic pins and dynamic pins await actual provisioned venue; control-source root resolved by R13a |
PROCEDURE-v4.md:58: | CI-R9-AUTHORITY-05 | Operator | Install exact reviewed standing publisher policy, expiry exactly30days from actual installation; read back INSTALLED and document digest | Deferred until exact documents exist; no grant reused |
PROCEDURE-v4.md:59: | CI-R9-WORKER-06 | Operator | Bootstrap new worker plist / first supported Serve; no transition/reconcile on fresh venue; readback current claim, host/guest executable hashes, exact labels, no_schedule=false and fresh contact | Pending merged-main binary and04/05 prerequisites |
PROCEDURE-v4.md:60: | CI-R9-READINESS-07 | Agent | Observe a real zero-employee pipeline running on new agent ID, and the distinct-pool proof; retain actual provider readback | Pending real venue |
PROCEDURE-v4.md:61: | CI-R9-CONTROLLER-08 | Operator | Bootstrap reviewed standing controller plist, pinned qualified merged-main binary and installed lifecycle | Pending04/05/07 |
PROCEDURE-v4.md:62: | CI-R9-ATTEST-09 | Agent | Trigger if necessary through supported ci server request --pull132 with unique retained generation; observe unattended App4796237 success on the reviewed pool-bearing PR132 head with source/receipt/log/check binding | R-15 merge descendant required; no fabricated check |
PROCEDURE-v4.md:63: | CI-R9-REVOKE-10 | Operator | `delivery policy revoke` for all five inventory IDs (the four retained IDs plus ci-fresh-venue-bootstrap-20260920-v1) under go-only-migration-20260911; no ruleset writes | Only after live attestation; beforeOct3midnight |
PROCEDURE-v4.md:64: | CI-R9-CLOSE-11 | Agent | Verify five revocations and refusal of use; SOW01 SHIPPED, SOW02 opened, then issue719 work-ledger sequence | Pending actual completion |
PROCEDURE-v4.md:65: 
PROCEDURE-v4.md:66: The already compiled qualified merged-main binary is SHA b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20, vcs.revisionaa59e044. Any production correction changes that revision and requires a newly qualified merged-main binary; do not claim this existing one contains a fresh-agent fix.
PROCEDURE-v4.md:67: 
PROCEDURE-v4.md:68: ## Clock remedy and failure behavior
PROCEDURE-v4.md:69: 
PROCEDURE-v4.md:70: The new VM's provision YAML installs only `/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf`, `[Service]` and `CapabilityBoundingSet=~CAP_SYS_TIME`, before the first trace. Existing file bytes must match. The running guestagent must lack CAP_SYS_TIME in effective/permitted/bounding sets; NTP must be synchronized and report bounded root distance. A900second trace must show zero realtime/monotonic regressions; the packet preserves the journal, then stops/restarts only the new VM and rechecks custody. A180second trace is not acceptance. No existing canary guest is read or mutated by these blocks.
PROCEDURE-v4.md:71: 
PROCEDURE-v4.md:72: On provisioning failure, preserve the sparsebundle/readbacks, leave the new worker stopped, and reconcile the failure; do not delete evidence or retry creation. If the clock override must be rolled back in the NEW guest while its worker is fenced, require its exact bytes, remove only that override, daemon-reload and restart lima-guestagent. That voids clock trust and prohibits Serve until requalified. No automatic volume removal or authority revocation is hidden in rollback.
PROCEDURE-v4.md:73: 
PROCEDURE-v4.md:74: Credential creation has a persistent dispatch marker. If POST or placement has an uncertain result, reconcile the exact new name/public ID; never blindly create another agent, rotate a token, print a response body, or read agent1's env. The new token travels only inside the operator-owned process and stdin into the new guest; no secret is retained in this review packet. The service is not started by this credential block.
PROCEDURE-v4.md:75: 
PROCEDURE-v4.md:76: ## SOW02 queue and issue719
PROCEDURE-v4.md:77: 
PROCEDURE-v4.md:78: Carry forward F11 nondeterminism, F13 DuckTyper clock custody as its own scheduled act, F14 HELD exit, F17 singleton home separation, F15 shared-venue lint (including zeoapp's future separate venue), M1–M3, mechanical clock admission, seated-actor operations, DuckTyper controller consolidation, zeoapp venue, and **standing publisher renewal scheduled at SOW02 opening, before its actual install timestamp plus30days; bootstrap expiry remains no later than2026-10-03T00:00:00Z**. Issue719 latest work-ledger DESIGN-MEMO opens only after SOW01SHIPPED and SOW02under way; it is not discarded or started prematurely.
PROCEDURE-v4.md:79: 
PROCEDURE-v4.md:80: ```text
PROCEDURE-v4.md:81: git rev-parse HEAD
PROCEDURE-v4.md:82: eab2b32b1b46989eee514de90f52275e72d21145
PROCEDURE-v4.md:83: git status --short
PROCEDURE-v4.md:84: (no output)
PROCEDURE-v4.md:85: ```
PROCEDURE-v4.md:86: 
PROCEDURE-v4.md:87: ## N5 and N6 follow-through
PROCEDURE-v4.md:88: 
PROCEDURE-v4.md:89: N5: DOCUMENTS-04 must derive the control path with realpath/EvalSymlinks at document creation, not copy a guessed path. The retained current resolution is /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config. Its control_port_source_root is /Volumes/ZeoCI20260914/runtime-ci/colima; re-resolve at creation and refuse drift. This was a host-side read of port-source metadata only, not a guest operation.
PROCEDURE-v4.md:90: 
PROCEDURE-v4.md:91: N6: add to SOW02 the consolidation of checkVenue(storageCheck), enable(check), and reserve(validateStorage) into one liveBoundary wired at one production location; no such refactor belongs to this accepted head.
PROCEDURE-v4.md:92: 
PROCEDURE-v4.md:93: R11 authority row remains pending. The approved bootstrap files are unchanged and their existing prepared.sha256 verifies. GitHub approval must name3ce22ae7, separately from the elder source disposition.
````

## bootstrap-policy.json

SHA256 712f9f97b29b67254a12e85907739e2199a71362ecb1e0eb2f037de5e56a99ab

````text
bootstrap-policy.json:1: {
bootstrap-policy.json:2:   "id": "ci-fresh-venue-bootstrap-20260920-v1",
bootstrap-policy.json:3:   "repository": "rodriveracom/zero-employee",
bootstrap-policy.json:4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920",
bootstrap-policy.json:5:   "base_branch": "main",
bootstrap-policy.json:6:   "author_logins": [
bootstrap-policy.json:7:     "profrod-principal",
bootstrap-policy.json:8:     "matorclawson"
bootstrap-policy.json:9:   ],
bootstrap-policy.json:10:   "reviewer_logins": [
bootstrap-policy.json:11:     "rodriveracom"
bootstrap-policy.json:12:   ],
bootstrap-policy.json:13:   "branch_prefixes": [
bootstrap-policy.json:14:     "principal/",
bootstrap-policy.json:15:     "codex/"
bootstrap-policy.json:16:   ],
bootstrap-policy.json:17:   "paths": [
bootstrap-policy.json:18:     "**"
bootstrap-policy.json:19:   ],
bootstrap-policy.json:20:   "identity": {
bootstrap-policy.json:21:     "app_id": "4796237",
bootstrap-policy.json:22:     "installation_id": 158299297,
bootstrap-policy.json:23:     "slug": "zeo-delivery",
bootstrap-policy.json:24:     "api_base_url": "https://api.github.com",
bootstrap-policy.json:25:     "expected_integration_id": 4796237
bootstrap-policy.json:26:   },
bootstrap-policy.json:27:   "keychain_service": "zeo-delivery",
bootstrap-policy.json:28:   "keychain_account": "app-4796237",
bootstrap-policy.json:29:   "ruleset_id": 21196807,
bootstrap-policy.json:30:   "required_checks": [
bootstrap-policy.json:31:     "ci/zeo/runtime"
bootstrap-policy.json:32:   ],
bootstrap-policy.json:33:   "check_publisher_id": 4796237,
bootstrap-policy.json:34:   "check_publishers": {
bootstrap-policy.json:35:     "ci/zeo/runtime": 4796237
bootstrap-policy.json:36:   },
bootstrap-policy.json:37:   "bypass_evidence_scope": "delivery_actor",
bootstrap-policy.json:38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749873301",
bootstrap-policy.json:39:   "issued_at": "2026-09-20T12:49:10Z",
bootstrap-policy.json:40:   "expires_at": "2026-10-03T00:00:00Z"
bootstrap-policy.json:41: }
````

## operator-authorize-attest.sh

SHA256 80b70eaf82ab1a7233b27e964b9cfc6ad9983d0812d80b17c9991cbe7cdc2a77

````text
operator-authorize-attest.sh:1: #!/bin/bash
operator-authorize-attest.sh:2: set -Eeuo pipefail
operator-authorize-attest.sh:3: umask 077
operator-authorize-attest.sh:4: stage=preflight
operator-authorize-attest.sh:5: trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records; reconcile before retry." >&2' ERR
operator-authorize-attest.sh:6: unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
operator-authorize-attest.sh:7: export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
operator-authorize-attest.sh:8: PACKET=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap
operator-authorize-attest.sh:9: WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920
operator-authorize-attest.sh:10: ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
operator-authorize-attest.sh:11: ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
operator-authorize-attest.sh:12: GH=/opt/homebrew/bin/gh
operator-authorize-attest.sh:13: SHA=3ce22ae73ad5207f599b7a7284351188c9877416
operator-authorize-attest.sh:14: BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
operator-authorize-attest.sh:15: REQUEST=56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e
operator-authorize-attest.sh:16: PLAN=ci-fresh-venue-3ce22ae7-v1
operator-authorize-attest.sh:17: DIGEST=6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0
operator-authorize-attest.sh:18: POLICY=ci-fresh-venue-bootstrap-20260920-v1
operator-authorize-attest.sh:19: BRANCH=principal/org-pool-r9-20260920
operator-authorize-attest.sh:20: REF=refs/heads/$BRANCH
operator-authorize-attest.sh:21: shasum -a 256 -c "$PACKET/prepared.sha256"
operator-authorize-attest.sh:22: printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
operator-authorize-attest.sh:23: test ! -e "$PACKET/publication-claim"
operator-authorize-attest.sh:24: RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
operator-authorize-attest.sh:25: exec > >(tee "$RUN/transcript.log") 2>&1
operator-authorize-attest.sh:26: check_main() {
operator-authorize-attest.sh:27:  "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
operator-authorize-attest.sh:28:  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
operator-authorize-attest.sh:29: }
operator-authorize-attest.sh:30: check_pr() {
operator-authorize-attest.sh:31:  "$GH" pr view 137 --repo rodriveracom/zero-employee --json number,url,state,isDraft,headRefOid,baseRefOid,author > "$RUN/pr-$1.json"
operator-authorize-attest.sh:32:  jq -e --arg sha "$SHA" --arg base "$BASE" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha and .baseRefOid==$base and .author.login=="matorclawson"' "$RUN/pr-$1.json" >/dev/null
operator-authorize-attest.sh:33:  "$GH" api "repos/rodriveracom/zero-employee/git/ref/heads/$BRANCH" > "$RUN/ref-$1.json"
operator-authorize-attest.sh:34:  jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-$1.json" >/dev/null
operator-authorize-attest.sh:35: }
operator-authorize-attest.sh:36: PR=137
operator-authorize-attest.sh:37: URL=https://github.com/rodriveracom/zero-employee/pull/137
operator-authorize-attest.sh:38: echo "[1/4] Verify identity, already-published exact source, receipt, main and unused authority. Records: $RUN"
operator-authorize-attest.sh:39: "$GH" api user > "$RUN/identity.json"
operator-authorize-attest.sh:40: jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
operator-authorize-attest.sh:41: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
operator-authorize-attest.sh:42: test -z "$(git -C "$WORK" status --porcelain)"
operator-authorize-attest.sh:43: git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
operator-authorize-attest.sh:44: check_main before
operator-authorize-attest.sh:45: check_pr before
operator-authorize-attest.sh:46: test ! -e "$ROOT/delivery-authority/policies/$POLICY.json"
operator-authorize-attest.sh:47: test ! -e "$ROOT/delivery-authority/revocations/$POLICY.json"
operator-authorize-attest.sh:48: "$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
operator-authorize-attest.sh:49: jq -e --arg sha "$SHA" --arg base "$BASE" --arg req "$REQUEST" --arg digest "$DIGEST" --arg plan "$PLAN" '.state=="PASSED" and .exit_code==0 and .request.id==$req and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_id==$plan and .plan_digest==$digest and .request.plan_digest==$digest' "$RUN/receipt.json" >/dev/null
operator-authorize-attest.sh:50: python3 - "$ROOT" "$RUN/receipt.json" "$PACKET/bootstrap-policy.json" "$WORK" <<'VERIFY'
operator-authorize-attest.sh:51: import pathlib,json,hashlib,datetime,sys
operator-authorize-attest.sh:52: r=json.loads(pathlib.Path(sys.argv[2]).read_text());d=pathlib.Path(sys.argv[1])/'local-ci/requests'/r['request']['id']
operator-authorize-attest.sh:53: b=(d/'output.log').read_bytes();assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
operator-authorize-attest.sh:54: assert hashlib.sha256((d/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
operator-authorize-attest.sh:55: p=json.loads(pathlib.Path(sys.argv[3]).read_text());now=datetime.datetime.now(datetime.timezone.utc)
operator-authorize-attest.sh:56: start=datetime.datetime.fromisoformat(p['issued_at'].replace('Z','+00:00'));end=datetime.datetime.fromisoformat(p['expires_at'].replace('Z','+00:00'))
operator-authorize-attest.sh:57: assert start<=now<end and end-start<=datetime.timedelta(days=14)
operator-authorize-attest.sh:58: assert p['expires_at']=='2026-10-03T00:00:00Z' and p['repository_path']==sys.argv[4]
operator-authorize-attest.sh:59: assert p['id']=='ci-fresh-venue-bootstrap-20260920-v1' and p['check_publisher_id']==4796237
operator-authorize-attest.sh:60: VERIFY
operator-authorize-attest.sh:61: mkdir "$PACKET/publication-claim"
operator-authorize-attest.sh:62: printf '%s\n' "$RUN" > "$PACKET/publication-claim/records"
operator-authorize-attest.sh:63: stage=bootstrap-install
operator-authorize-attest.sh:64: echo '[2/4] Install the fifth authorized workspace-bound bootstrap policy.'
operator-authorize-attest.sh:65: "$ZEO" delivery policy install --runtime-root "$ROOT" --file "$PACKET/bootstrap-policy.json" | tee "$RUN/policy-install.json"
operator-authorize-attest.sh:66: stage=app-attestation
operator-authorize-attest.sh:67: check_main before-app
operator-authorize-attest.sh:68: check_pr before-app
operator-authorize-attest.sh:69: echo '[3/4] Post the receipt-bound App check on the already-published head.'
operator-authorize-attest.sh:70: "$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request "$PR" | tee "$RUN/app-publication.json"
operator-authorize-attest.sh:71: stage=readback
operator-authorize-attest.sh:72: echo '[4/4] Independent App check and PR readback.'
operator-authorize-attest.sh:73: "$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
operator-authorize-attest.sh:74: jq -e --arg sha "$SHA" '[.check_runs[]|select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")]|length>0' "$RUN/check-runs.json"
operator-authorize-attest.sh:75: check_main final
operator-authorize-attest.sh:76: "$GH" pr view "$PR" --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid,reviewDecision > "$RUN/pr-final.json"
operator-authorize-attest.sh:77: jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
operator-authorize-attest.sh:78: echo "COMPLETE: $URL head $SHA. Retain $RUN. Independent approval and merge remain."
operator-authorize-attest.sh:79: echo "No source push, merge or controller/worker activation. Revoke $POLICY when standing controller is live, before 2026-10-03T00:00:00Z."
````

## prepared.sha256

SHA256 af7d109cd7ba4c15fd713816a63c104ae17f501e5a06c71a6d0f61de7e8436dc

````text
prepared.sha256:1: 712f9f97b29b67254a12e85907739e2199a71362ecb1e0eb2f037de5e56a99ab  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap/bootstrap-policy.json
prepared.sha256:2: 80b70eaf82ab1a7233b27e964b9cfc6ad9983d0812d80b17c9991cbe7cdc2a77  /Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap/operator-authorize-attest.sh
````

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
