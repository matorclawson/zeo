# Issue 717: merged-main qualification and live-procedure reconciliation

2026-09-20. REVIEW REQUIRED; live activation is blocked by an actual foreign owner. This packet supersedes assumptions that org-worker-v4 currently owns the shared venue. It does not authorize disturbing DuckTyper.

## Rulings carried forward

Elder [5746672688](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5746672688) requires the live migration to be a separate procedure reviewed before execution. Elder [5746881316](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5746881316) approves PR132 source d5b9285c, selects the standing controller for its first unattended attestation, and preserves operator ownership of live activation, authority expansion, rulesets and revocation. Routine isolated qualification, plan registration, PR updates and receipt-gated branch publication are agent-owned. No terminal work is being handed back to the operator in this packet.

The dated fifth-bootstrap fallback is unavailable until 2026-09-27 and must expire by 2026-10-03T00:00:00Z. No fifth bootstrap installed. Independent GitHub approval remains required.

## Completed evidence

Merged main aa59e0440963e09e66784baf53d285c1fe13b36d passed twenty isolated race repetitions of the runtimecutover regression, full make verify, and a Darwin/arm64 build. Request 45a86e3240e33b01a976106d123226e46fd9079b7b0f9be4cc96f6f6b7b861bc; signed receipt PASSED/0. Full log 23,501 bytes, SHA256 6a038f40202b5581bdfdd45491e1fb648180e7b9b6542155d3d93c9f68064c3d. Source and log hashes were independently checked by the qualification script; receipt was read through the previously trusted binary (`attempt.xBsEQq/receipt.json:1`, `qualify.sh`).

Extracted binary SHA256 b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20 matches the signed log. Inspection reports vcs.revision=aa59e0440963e09e66784baf53d285c1fe13b36d and vcs.modified=false (`qualified/build-info.txt`, `qualified/sha256.txt`). No candidate Go build or test executed on the host.

Both worker documents and the plan/publisher/lifecycle documents passed the merged-main binary's actual typed validators in an offline, private scratch root. The CLI writes only review copies there: no actor, service, receipt-signing key, provider request or live-root installation. The first validation also detected the ownership mismatch; that assertion failure is retained, not presented as a passing live preflight (`document-validation.log`, `worker-owner-before.json:4`).

Prepared worker-v5 policy changes only the previously bounded ID/schema/repository set/labels/environment fields relative to installed v4. Its complete incoming environment hash is 8fa3f5a075add9c7348a6cc62677d902566df7d61787abe3432b783d0962055e, computed inside the guest without returning any credential bytes. This corrects the historical v5 draft's stale outgoing hash (`worker-readonly.txt:9`, `documents/worker-v5.json`).

Controller documents retain App4796237, installation158299297, existing Keychain reference, ruleset21196807, seats, pool and source protections. Plan base is current main; the existing workflow's SHA256 is unchanged. Proposed standing publisher expiry is conservatively 2026-10-03T00:00:00Z, requiring explicit renewal thereafter. Lifecycle digests are validated against the exact documents. Prepared worker/controller plists pin the qualified binary; both pass plutil lint, neither is installed (`documents/`, `document-validation.log`, `launchd-validation.txt:1`).

PR132 description now reflects source approval and the standing-controller route. Its head remains d5b9285caadd490269af2c8bd6b7fbbbfee8d72b, base aa59e044, OPEN, REVIEW_REQUIRED. No new-head App success is claimed (`pr132-readback.json:1`, `pr132-body.md`).

## F-12: the actual storage owner is the running DuckTyper worker

The owner record at /Volumes/ZeoCI20260914/runtime-ci/colima/.zeo-worker-admission-owner.json names digest 928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449. It exactly matches installed ducktyper-worker-20260919-v2, agent2. Launchd reports that worker running, PID18058 at observation. org-worker-v4, agent1, is stopped and has digest b2b6ce85aaf5ef04b3d0f2c0f78c99530eb62db86504596a8fda53e1ebd623f0. Provider readback also shows agent2 no_schedule=false with fresh last_contact while agent1 remains paused (`provider-readonly.txt:8`). All these policies share the same Colima home (`worker-owner-before.json:1`, `installed-worker-digests.json`, both launchd readbacks).

Therefore the elder's assumed v4→v5 transition currently fails its required ownership predicate. Source explicitly forbids touching foreign ownership before transition (`source-snapshot/internal/localci/worker_transition.go:61`, `worker_transition_host.go:52`). This is a functioning safeguard, not a transient error. No transition, reconcile, fence, stop, claim deletion, owner rewrite, no_schedule mutation or launchctl mutation was attempted.

A routine stop/reconcile of DuckTyper would not make the existing transition legal: clean reconciliation releases the claim; transition explicitly refuses absence of prior ownership (`worker_admission.go:160`, `worker_transition.go:64`). Nor can DuckTyper's claim be relabeled into org-v4: the policies differ in agent identity and guest root, outside the bounded transition (`worker_transition_host.go:74`). Merged-main lacks DuckTyper's selected-service schema until PR132, so it must not be used as a substitute for the running DuckTyper binary to reconcile that service.

**Disposition requested on 717:** reconcile the four-head venue ruling with this live owner. Preserve DuckTyper's running ownership until a reviewed supported disposition exists. The alternatives needing a concrete bounded scope are a separately provisioned org/runtime venue, or an explicitly reviewed retirement/cold-admission path that handles the no-prior-owner state without manufacturing a v4 claim. Neither is silently equivalent to the approved v4→v5 migration. Do not weaken the existing foreign-owner/no-owner guards. I will prepare and execute the agent-owned parts of the selected route; any delegation of the live act must be explicit in that ruling.

## F-13: live canary clock custody differs from zeoci

The successful qualification ran on zeoci, where the retained 900-second evidence and pre/post capability/NTP checks passed. The intended live canary is colima-wp-linux-canary. It has cap_sys_time in lima-guestagent's bounding set, no clock-custody drop-in, and its journal records SyncTime events with ~100ms drift. NTP reports synchronized; this alone does not remove the second clock setter (`worker-clock-readonly.txt:1`).

A read-only 180.0009-second sample of 113,748 intervals found ZERO realtime or monotonic regressions. Thus backward steps in this live VM are UNKNOWN; the packet does not transfer zeoci's observed ~200ms regression claim to this VM. It establishes missing custody, with recent SyncTime activity (`worker-clock-trace.jsonl:11`).

Proposed remedy, after venue ownership and quiescence are reviewed: the same bounded guest systemd override used for zeoci, on the actual selected live worker guest. This is a guest Lima service capability restriction, not a GitHub ruleset change and not a host-wide NTP change. Exact file /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf:

```ini
[Service]
CapabilityBoundingSet=~CAP_SYS_TIME
```

For the observed absent-file case, the reviewed guest operation is:

```sh
set -eu
unit=/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
test ! -e "$unit"
sudo install -d -m 0755 /etc/systemd/system/lima-guestagent.service.d
printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME\n' | sudo tee "$unit" >/dev/null
sudo chmod 0644 "$unit"
sudo systemctl daemon-reload
sudo systemctl restart lima-guestagent
```

Rollback is bounded to exactly this newly created file, only after its bytes still match, with the worker kept fenced; restoring CAP_SYS_TIME invalidates clock trust:

```sh
set -eu
unit=/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
test "$(cat "$unit")" = "$(printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME')"
sudo rm -- "$unit"
sudo systemctl daemon-reload
sudo systemctl restart lima-guestagent
```

Falsification before scheduling: run the retained 900-second trace on the selected guest (not the 180-second diagnostic); require zero realtime/monotonic regressions, synchronized NTP with bounded root distance, and CAP_SYS_TIME absent from the running guestagent's CapEff, CapPrm and CapBnd, before and after. Preserve journal and timestamps; any regression or restored capability rejects trust. Recheck after a reviewed VM/service restart before relying on persistence. There is no claim of post-remedy live evidence, because no remedy was applied here.

## Conditional live sequence after F-12 disposition and procedure approval

These are exact command contracts for review, NOT an executable procedure against today's foreign owner. Preparation is not activation. The owner/venue disposition must be incorporated into a revised executable procedure before it can be run.

```sh
BIN=/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/zeo-darwin-arm64
DOC=/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents
WR=/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1
CR=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
```

1. Verify identity, main revision, binary/manifest, selected venue ownership, capacity reservations, clock custody, stopped selected agent and no active containers/jobs across all admitted repositories. Existing DuckTyper activity must be resolved by the reviewed disposition, never ignored because org agent1 is stopped.
2. Only if the exact v4 ownership and venue invariants hold, install the prepared v5 into WR and run the supported transition:

```sh
"$BIN" ci worker install --runtime-root "$WR" --file "$DOC/worker-v5.json"
"$BIN" ci worker transition --runtime-root "$WR" --plan org-worker-20260914-v4 --next org-worker-20260914-v5 --migrate-labels
```

3. Require incoming TRANSITIONED and outgoing SUPERSEDED with exact incoming digest18cd49ae22c02dbc954520f6aec7bb04d23779eb74d6ef48fc39b320f7b9c772. The transition retains its incoming claim. The acceptance document specifies a subsequent supported reconcile/serve; directly starting Serve with that retained claim would refuse. Reconcile incoming under its own policy, preserving its quiescence proof, then start the prepared worker plist through the supported launchd lifecycle:

```sh
"$BIN" ci worker reconcile --runtime-root "$WR" --plan org-worker-20260914-v5
```

4. Readback must prove the host worker process uses the pinned binary, guest agent executable hash0ba05b5f…, labels platform=linux/arm64,!pool=zeo-canary-20260914,repo=*, no_schedule=false and fresh last_contact. No manual unpause. Observe a real zero-employee pipeline running before claiming worker readiness.
5. Create a clean controller worktree at /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller from current merged main (refuse any existing conflicting path); install the exact reviewed plan/publisher/lifecycle in dependency order, then the prepared controller plist. These CLI commands were validated only in scratch, not run against CR:

```sh
"$BIN" ci local install --runtime-root "$CR" --file "$DOC/server-plan.json"
"$BIN" delivery policy install --runtime-root "$CR" --file "$DOC/publisher-policy.json"
"$BIN" ci server install --runtime-root "$CR" --file "$DOC/lifecycle-policy.json"
```

6. Observe standing lifecycle discovery/qualification of exact PR132 headd5b9285c and App4796237 posting ci/zeo/runtime success unattended. A PID or pending check is insufficient. A provider manual trigger, if needed, uses supported ci server request --pull132 with a unique retained generation; no handcrafted check or bootstrap substitution. Preserve actual source/receipt/log/check binding and independent readback.
7. After the controller is proven live, revoke each of the four policies listed in bootstrap-inventory.json using delivery policy revoke in /Users/rodbot/.local/share/zeo/go-only-migration-20260911; read back the four revocation files and refusal of further policy use. Earliest governing deadline is 2026-10-03T00:00:00Z. Three legacy files carry later timestamps on October3; do not use those later times to extend the elder deadline. No revocation performed.
8. Only then record SOW01 SHIPPED and open SOW02. F11, clock-admission custody, M1–M3, seated actor operations, and four-head consolidation remain explicit carryovers. PR132 merge still requires GitHub independent approval and the valid exact-head check. No merge inferred from source review.

Partial failure: retain records, keep scheduling fenced, inspect owner/intent/phase before any retry. After a labels swap, the supported same-pair recovery can complete under incoming ownership; there is no automatic reverse migration or manual environment/owner rollback. Stopping a running admitted service uses its own supported cleanup, not another policy's binary. Restoring old plists without old-policy identity/environment proof is not rollback.

## Issue719 sequencing

Issue719 was read, including the later work-ledger SOW01 rev1 DESIGN-MEMO ruling. It opens after ci-orchestration SOW01 SHIPPED and SOW02 is under way. It is not the earlier generic roborev feature list: append-only runtime-owned records, socket verbs, rebuildable indexes and GitHub mirrors are the current design direction; A3/A8 fold into the projection. No premature implementation or SHIPPED claim. The user's instruction to handle719 next remains active.

## Current boundary

The only unresolved external decisions are the actual shared-venue disposition and review/delegation of the live procedure required by the elders. Qualification, document preparation/validation, PR132 update, evidence publication and issue reporting are completed by the agent. The worker/controller is NOT live, SOW01 is NOT shipped, and issue719's opening condition is NOT met. No ruleset change, fifth bootstrap, live authority installation, activation, revocation or foreign-owner mutation occurred.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```


# Retained evidence, numbered by source-file line


## gate-plan.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/gate-plan.json`

`````text
1: {
2:   "schema": "zeo.ci-plan/v1",
3:   "id": "ci-controller-main-aa59e044-v1",
4:   "repository": "rodriveracom/zero-employee",
5:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-standing-controller-20260920",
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
18:     "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=true -o bin/zeo-darwin-arm64 ./cmd/zeo; sha256sum bin/zeo-darwin-arm64; go version -m bin/zeo-darwin-arm64; test -z \"$(git status --porcelain)\"'"
19:   ],
20:   "timeout_seconds": 1800
21: }
`````

## qualify.sh

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualify.sh`

`````text
1: #!/bin/bash
2: set -Eeuo pipefail
3: umask 077
4: stage=preflight
5: trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records. Do not rerun before reconciliation." >&2' ERR
6: unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
7: export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
8: PACKET=/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920
9: WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-standing-controller-20260920
10: ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
11: ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
12: GH=/opt/homebrew/bin/gh
13: COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
14: SHA=aa59e0440963e09e66784baf53d285c1fe13b36d
15: OLD=aa59e0440963e09e66784baf53d285c1fe13b36d
16: BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
17: PLAN=ci-controller-main-aa59e044-v1
18: test ! -e "$PACKET/dispatch-claim"
19: RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
20: exec > >(tee "$RUN/transcript.log") 2>&1
21: check_main() {
22:   "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
23:   jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
24: }
25: stage=clock-preflight
26: printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$COLIMA" | shasum -a 256 -c -
27: shasum -a 256 -c "$PACKET/prepared.sha256"
28: python3 - "$PACKET/clock-evidence.json" <<'CLOCK_EVIDENCE'
29: import hashlib,json,pathlib,sys
30: m=json.loads(pathlib.Path(sys.argv[1]).read_text())
31: for name,digest in m['sha256'].items():
32:     assert hashlib.sha256(pathlib.Path(name).read_bytes()).hexdigest()==digest, name
33: records=[json.loads(line) for line in pathlib.Path(m['trace']).read_text().splitlines()]
34: complete=[r for r in records if r.get('kind')=='complete']
35: assert len(complete)==1 and complete[0]['elapsed_seconds']>=900
36: assert complete[0]['realtime_regressions']==0 and complete[0]['monotonic_regressions']==0
37: print('Retained 900-second stability evidence verified; current guest checks follow')
38: CLOCK_EVIDENCE
39: /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-preflight.txt"
40: stage=preflight
41: echo "[1/4] Checking identity, exact source and main. Records: $RUN"
42: "$GH" api user > "$RUN/identity.json"
43: jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
44: printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
45: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
46: test -z "$(git -C "$WORK" status --porcelain)"
47: git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
48: git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
49: check_main before
50: stage=capacity
51: echo '[2/4] Checking staging; archive and retire only the previous completed worker gate if needed.'
52: python3 "$PACKET/archive-completed-worker.py"
53: /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -c 'set -eu; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; test -z "$(docker ps -q)"' | tee "$RUN/capacity.txt"
54: # Exclusive per-candidate dispatch claim persists on failure; reconciliation precedes any retry.
55: mkdir "$PACKET/dispatch-claim"
56: printf '%s\n' "$RUN" > "$PACKET/dispatch-claim/records"
57: stage=install-prepare
58: echo '[3/4] Installing exact plan and preparing retained request...'
59: "$ZEO" ci local install --runtime-root "$ROOT" --file "$PACKET/gate-plan.json" > "$RUN/plan-install.json"
60: DIGEST=$(jq -er .plan_digest "$RUN/plan-install.json")
61: "$ZEO" ci local prepare --runtime-root "$ROOT" --plan "$PLAN" --head "$SHA" --base "$BASE" --generation mainbuild1 > "$RUN/request.json"
62: REQUEST=$(jq -er .id "$RUN/request.json")
63: echo "Request: $REQUEST; plan digest: $DIGEST"
64: stage=full-isolated-gate
65: echo '[4/4] Running repeated isolated cutover regression, then full make verify. Output follows; up to 30 minutes.'
66: "$ZEO" ci local run --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/gate.log" 2>&1 &
67: job=$!
68: tail -f "$RUN/gate.log" &
69: viewer=$!
70: ( while kill -0 "$job" 2>/dev/null; do sleep 20; if kill -0 "$job" 2>/dev/null; then echo "Gate still running. Request $REQUEST; retained log $RUN/gate.log"; fi; done ) &
71: heartbeat=$!
72: set +e
73: wait "$job"
74: rc=$?
75: set -e
76: kill "$heartbeat" 2>/dev/null || true
77: wait "$heartbeat" 2>/dev/null || true
78: kill "$viewer" 2>/dev/null || true
79: wait "$viewer" 2>/dev/null || true
80: tail -n 25 "$RUN/gate.log"
81: echo "ISOLATED_CONTROLLER_EXIT=$rc"
82: test "$rc" = 0
83: "$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
84: jq -e --arg sha "$SHA" --arg base "$BASE" --arg digest "$DIGEST" '.state=="PASSED" and .exit_code==0 and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_digest==$digest' "$RUN/receipt.json"
85: python3 - "$ROOT" "$REQUEST" "$RUN/receipt.json" "$RUN/verified-full-gate.log" <<'LOG_CHECK'
86: import hashlib,json,pathlib,sys
87: r=json.loads(pathlib.Path(sys.argv[3]).read_text())
88: b=(pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'output.log').read_bytes()
89: assert hashlib.sha256((pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
90: assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
91: pathlib.Path(sys.argv[4]).write_bytes(b)
92: LOG_CHECK
93: /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-after-gate.txt"
94: check_main after-gate
95: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
96: test -z "$(git -C "$WORK" status --porcelain)"
97: echo "QUALIFICATION COMPLETE: $SHA request $REQUEST. Retain $RUN."
98: echo 'No source publication, bootstrap policy install, PR, merge, worker transition, controller activation or revocation. Stop here for receipt reconciliation.'
`````

## attempt.xBsEQq/receipt.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/receipt.json`

`````text
1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"45a86e3240e33b01a976106d123226e46fd9079b7b0f9be4cc96f6f6b7b861bc","plan_id":"ci-controller-main-aa59e044-v1","plan_digest":"771da4851e5bdc15b97a489643b5243e34533ddff803aedca893711041328f27","repository":"rodriveracom/zero-employee","head_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","base_sha":"aa59e0440963e09e66784baf53d285c1fe13b36d","source_digest":"b76d05371b10a990040e5c07c840e6ec8db50f43edbdd7556e1ecb3a9cf53ee3","generation":"mainbuild1","created_at":"2026-09-20T02:02:02.485618Z"},"plan_digest":"771da4851e5bdc15b97a489643b5243e34533ddff803aedca893711041328f27","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-20T02:02:02.71387Z","completed_at":"2026-09-20T02:08:06.115554Z","log_digest":"6a038f40202b5581bdfdd45491e1fb648180e7b9b6542155d3d93c9f68064c3d","log_bytes":23501,"signature":"7mpXq8c5Xp9iybrkX3e5Ec6nVlK5LeHbmHPKqCowxV54bUKAInpexZqTs1jFNRZLOpyneBaa7IGjrlxdZo34BQ=="}
`````

## attempt.xBsEQq/verified-full-gate.log

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/verified-full-gate.log`

`````text
1: Note: switching to 'aa59e0440963e09e66784baf53d285c1fe13b36d'.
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
22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "aa59e0440963e09e66784baf53d285c1fe13b36d"
23: [verification:L4:0s] + git update-ref refs/remotes/origin/main aa59e0440963e09e66784baf53d285c1fe13b36d
24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=aa59e0440963e09e66784baf53d285c1fe13b36d; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -buildvcs=true -o bin/zeo-darwin-arm64 ./cmd/zeo; sha256sum bin/zeo-darwin-arm64; go version -m bin/zeo-darwin-arm64; test -z "$(git status --porcelain)"'
27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
28: [verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
29: [verification:L10:11s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	1.860s
30: [verification:L11:11s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
31: [verification:L12:12s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
32: [verification:L13:12s] go: downloading modernc.org/sqlite v1.57.0
33: [verification:L14:12s] go: downloading github.com/mattn/go-isatty v0.0.24
34: [verification:L15:12s] go: downloading github.com/google/uuid v1.6.0
35: [verification:L16:12s] go: downloading golang.org/x/text v0.14.0
36: [verification:L17:18s] go: downloading modernc.org/libc v1.74.4
37: [verification:L18:21s] go: downloading github.com/dustin/go-humanize v1.0.1
38: [verification:L19:21s] go: downloading modernc.org/mathutil v1.7.1
39: [verification:L20:21s] go: downloading modernc.org/memory v1.11.0
40: [verification:L21:21s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
41: [verification:L22:39s] project registry valid
42: [verification:L23:39s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
43: [verification:L24:39s]   zeo-app: PLANNED (verify-app)
44: [verification:L25:39s] [34mRunning Go Unit 1 gate...(B[m
45: [verification:L26:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.309s
46: [verification:L27:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.018s
47: [verification:L28:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.022s
48: [verification:L29:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.016s
49: [verification:L30:101s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
50: [verification:L31:101s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
51: [verification:L32:101s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
52: [verification:L33:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.057s
53: [verification:L34:101s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
54: [verification:L35:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.009s
55: [verification:L36:101s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
56: [verification:L37:101s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.024s
57: [verification:L38:101s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
58: [verification:L39:101s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.228s
59: [verification:L40:101s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.327s
60: [verification:L41:101s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.124s
61: [verification:L42:101s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.574s
62: [verification:L43:101s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.111s
63: [verification:L44:101s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.032s
64: [verification:L45:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.358s
65: [verification:L46:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.775s
66: [verification:L47:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.006s
67: [verification:L48:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
68: [verification:L49:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.584s
69: [verification:L50:107s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
70: [verification:L51:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	37.129s
71: [verification:L52:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.537s
72: [verification:L53:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.019s
73: [verification:L54:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.013s
74: [verification:L55:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.021s
75: [verification:L56:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.008s
76: [verification:L57:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.493s
77: [verification:L58:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.154s
78: [verification:L59:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.737s
79: [verification:L60:146s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.037s
80: [verification:L61:146s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.028s
81: [verification:L62:146s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.009s
82: [verification:L63:147s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
83: [verification:L64:149s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.801s
84: [verification:L65:149s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.034s
85: [verification:L66:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.087s
86: [verification:L67:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.008s
87: [verification:L68:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	56.835s
88: [verification:L69:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	3.353s
89: [verification:L70:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.059s
90: [verification:L71:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.292s
91: [verification:L72:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.014s
92: [verification:L73:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.018s
93: [verification:L74:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.449s
94: [verification:L75:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.926s
95: [verification:L76:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.652s
96: [verification:L77:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.242s
97: [verification:L78:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.920s
98: [verification:L79:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.082s
99: [verification:L80:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.286s
100: [verification:L81:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
101: [verification:L82:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.378s
102: [verification:L83:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.017s
103: [verification:L84:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
104: [verification:L85:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.086s
105: [verification:L86:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.079s
106: [verification:L87:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
107: [verification:L88:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
108: [verification:L89:331s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
109: [verification:L90:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
110: [verification:L91:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.462s
111: [verification:L92:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
112: [verification:L93:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.679s
113: [verification:L94:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.060s
114: [verification:L95:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.186s
115: [verification:L96:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.467s
116: [verification:L97:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.350s
117: [verification:L98:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.150s
118: [verification:L99:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.338s
119: [verification:L100:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.120s
120: [verification:L101:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.716s
121: [verification:L102:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.021s
122: [verification:L103:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.607s
123: [verification:L104:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.064s
124: [verification:L105:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.084s
125: [verification:L106:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.030s
126: [verification:L107:331s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.460s
127: [verification:L108:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.445s
128: [verification:L109:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.169s
129: [verification:L110:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.765s
130: [verification:L111:344s] [32m=== make verify-go GREEN ===(B[m
131: [verification:L112:344s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
132: [verification:L113:344s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
133: [verification:L114:344s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
134: [verification:L115:344s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
135: [verification:L116:344s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
136: [verification:L117:344s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
137: [verification:L118:344s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
138: [verification:L119:344s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
139: [verification:L120:344s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
140: [verification:L121:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
141: [verification:L122:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
142: [verification:L123:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
143: [verification:L124:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
144: [verification:L125:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
145: [verification:L126:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
146: [verification:L127:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
147: [verification:L128:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
148: [verification:L129:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
149: [verification:L130:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
150: [verification:L131:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
151: [verification:L132:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
152: [verification:L133:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
153: [verification:L134:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
154: [verification:L135:344s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
155: [verification:L136:344s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
156: [verification:L137:344s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
157: [verification:L138:344s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
158: [verification:L139:344s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
159: [verification:L140:344s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
160: [verification:L141:344s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
161: [verification:L142:344s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
162: [verification:L143:344s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
163: [verification:L144:344s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
164: [verification:L145:344s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
165: [verification:L146:344s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
166: [verification:L147:344s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
167: [verification:L148:344s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
168: [verification:L149:344s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
169: [verification:L150:344s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
170: [verification:L151:344s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
171: [verification:L152:344s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
172: [verification:L153:344s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
173: [verification:L154:344s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
174: [verification:L155:344s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
175: [verification:L156:344s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
176: [verification:L157:344s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
177: [verification:L158:344s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
178: [verification:L159:344s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
179: [verification:L160:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
180: [verification:L161:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
181: [verification:L162:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
182: [verification:L163:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
183: [verification:L164:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
184: [verification:L165:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
185: [verification:L166:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
186: [verification:L167:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
187: [verification:L168:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
188: [verification:L169:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
189: [verification:L170:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
190: [verification:L171:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
191: [verification:L172:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
192: [verification:L173:344s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
193: [verification:L174:344s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
194: [verification:L175:345s] 
195: [verification:L176:345s] [32m=== make verify GREEN (registry + active projects) ===(B[m
196: [verification:L177:345s] go: downloading github.com/ncruces/go-strftime v1.0.0
197: [verification:L178:361s] b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20  bin/zeo-darwin-arm64
198: [verification:L179:362s] bin/zeo-darwin-arm64: go1.27.0
199: [verification:L180:362s] 	path	github.com/zeroemployeeorg/zero-employee/cmd/zeo
200: [verification:L181:362s] 	mod	github.com/zeroemployeeorg/zero-employee	v0.0.0-20260920011943-aa59e0440963	
201: [verification:L182:362s] 	dep	github.com/dustin/go-humanize	v1.0.1	h1:GzkhY7T5VNhEkwH0PVJgjz+fX1rhBrR7pRT3mDkpeCY=
202: [verification:L183:362s] 	dep	github.com/google/uuid	v1.6.0	h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
203: [verification:L184:362s] 	dep	github.com/mattn/go-isatty	v0.0.24	h1:tGZZoVgT/KiqK1c8ocVLeDS8BSWMRd47J3Lbz7vsReI=
204: [verification:L185:362s] 	dep	github.com/ncruces/go-strftime	v1.0.0	h1:HMFp8mLCTPp341M/ZnA4qaf7ZlsbTc+miZjCLOFAw7w=
205: [verification:L186:362s] 	dep	github.com/pelletier/go-toml/v2	v2.2.3	h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
206: [verification:L187:362s] 	dep	github.com/remyoudompheng/bigfft	v0.0.0-20230129092748-24d4a6f8daec	h1:W09IVJc94icq4NjY3clb7Lk8O1qJ8BdBEF8z0ibU0rE=
207: [verification:L188:362s] 	dep	github.com/santhosh-tekuri/jsonschema/v6	v6.0.3	h1:1EYB5IzjZawrrnELUi78f9fPu57HuXjmddZPjrls/28=
208: [verification:L189:362s] 	dep	golang.org/x/sys	v0.47.0	h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
209: [verification:L190:362s] 	dep	golang.org/x/text	v0.14.0	h1:ScX5w1eTa3QqT8oi6+ziP7dTV1S2+ALU0bI+0zXKWiQ=
210: [verification:L191:362s] 	dep	gopkg.in/yaml.v3	v3.0.1	h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
211: [verification:L192:362s] 	dep	modernc.org/libc	v1.74.4	h1:fX1Omw4o2/1C2iRkkIsrQTasJQldLhRmuPreXLoWs9k=
212: [verification:L193:362s] 	dep	modernc.org/mathutil	v1.7.1	h1:GCZVGXdaN8gTqB1Mf/usp1Y/hSqgI2vAGGP4jZMCxOU=
213: [verification:L194:362s] 	dep	modernc.org/memory	v1.11.0	h1:o4QC8aMQzmcwCK3t3Ux/ZHmwFPzE6hf2Y5LbkRs+hbI=
214: [verification:L195:362s] 	dep	modernc.org/sqlite	v1.57.0	h1:qNQP6xnx5M0ISNtlnxoOX0+cD5bJ0/gr9aMmndFczzg=
215: [verification:L196:362s] 	build	-buildmode=exe
216: [verification:L197:362s] 	build	-compiler=gc
217: [verification:L198:362s] 	build	CGO_ENABLED=0
218: [verification:L199:362s] 	build	GOARCH=arm64
219: [verification:L200:362s] 	build	GOOS=darwin
220: [verification:L201:362s] 	build	GOARM64=v8.0
221: [verification:L202:362s] 	build	vcs=git
222: [verification:L203:362s] 	build	vcs.revision=aa59e0440963e09e66784baf53d285c1fe13b36d
223: [verification:L204:362s] 	build	vcs.time=2026-09-20T01:19:43Z
224: [verification:L205:362s] 	build	vcs.modified=false
225: 
`````

## attempt.xBsEQq/clock-preflight.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/clock-preflight.txt`

`````text
1: Clock-setting capability remains absent from lima-guestagent
2:        Server: 91.189.91.157 (ntp.ubuntu.com)
3: Poll interval: 34min 8s (min: 32s; max 34min 8s)
4:          Leap: normal
5:       Version: 4
6:       Stratum: 2
7:     Reference: 8E036402
8:     Precision: 1us (-24)
9: Root distance: 25.916ms (max: 5s)
10:        Offset: -81.620ms
11:         Delay: 84.642ms
12:        Jitter: 92.793ms
13:  Packet count: 1698
14:     Frequency: -0.543ppm
`````

## attempt.xBsEQq/clock-after-gate.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/clock-after-gate.txt`

`````text
1: Clock-setting capability remains absent from lima-guestagent
2:        Server: 91.189.91.157 (ntp.ubuntu.com)
3: Poll interval: 34min 8s (min: 32s; max 34min 8s)
4:          Leap: normal
5:       Version: 4
6:       Stratum: 2
7:     Reference: 8E036402
8:     Precision: 1us (-24)
9: Root distance: 25.916ms (max: 5s)
10:        Offset: -81.620ms
11:         Delay: 84.642ms
12:        Jitter: 92.793ms
13:  Packet count: 1698
14:     Frequency: -0.543ppm
`````

## qualified/build-info.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/build-info.txt`

`````text
1: /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/zeo-darwin-arm64: go1.27.0
2: 	path	github.com/zeroemployeeorg/zero-employee/cmd/zeo
3: 	mod	github.com/zeroemployeeorg/zero-employee	v0.0.0-20260920011943-aa59e0440963	
4: 	dep	github.com/dustin/go-humanize	v1.0.1	h1:GzkhY7T5VNhEkwH0PVJgjz+fX1rhBrR7pRT3mDkpeCY=
5: 	dep	github.com/google/uuid	v1.6.0	h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
6: 	dep	github.com/mattn/go-isatty	v0.0.24	h1:tGZZoVgT/KiqK1c8ocVLeDS8BSWMRd47J3Lbz7vsReI=
7: 	dep	github.com/ncruces/go-strftime	v1.0.0	h1:HMFp8mLCTPp341M/ZnA4qaf7ZlsbTc+miZjCLOFAw7w=
8: 	dep	github.com/pelletier/go-toml/v2	v2.2.3	h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
9: 	dep	github.com/remyoudompheng/bigfft	v0.0.0-20230129092748-24d4a6f8daec	h1:W09IVJc94icq4NjY3clb7Lk8O1qJ8BdBEF8z0ibU0rE=
10: 	dep	github.com/santhosh-tekuri/jsonschema/v6	v6.0.3	h1:1EYB5IzjZawrrnELUi78f9fPu57HuXjmddZPjrls/28=
11: 	dep	golang.org/x/sys	v0.47.0	h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
12: 	dep	golang.org/x/text	v0.14.0	h1:ScX5w1eTa3QqT8oi6+ziP7dTV1S2+ALU0bI+0zXKWiQ=
13: 	dep	gopkg.in/yaml.v3	v3.0.1	h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
14: 	dep	modernc.org/libc	v1.74.4	h1:fX1Omw4o2/1C2iRkkIsrQTasJQldLhRmuPreXLoWs9k=
15: 	dep	modernc.org/mathutil	v1.7.1	h1:GCZVGXdaN8gTqB1Mf/usp1Y/hSqgI2vAGGP4jZMCxOU=
16: 	dep	modernc.org/memory	v1.11.0	h1:o4QC8aMQzmcwCK3t3Ux/ZHmwFPzE6hf2Y5LbkRs+hbI=
17: 	dep	modernc.org/sqlite	v1.57.0	h1:qNQP6xnx5M0ISNtlnxoOX0+cD5bJ0/gr9aMmndFczzg=
18: 	build	-buildmode=exe
19: 	build	-compiler=gc
20: 	build	CGO_ENABLED=0
21: 	build	GOARCH=arm64
22: 	build	GOOS=darwin
23: 	build	GOARM64=v8.0
24: 	build	vcs=git
25: 	build	vcs.revision=aa59e0440963e09e66784baf53d285c1fe13b36d
26: 	build	vcs.time=2026-09-20T01:19:43Z
27: 	build	vcs.modified=false
`````

## qualified/sha256.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/sha256.txt`

`````text
1: b35fa3487c81c6dc5c4321da7aad84aaab6544f3fa408011e693c1e24c43ff20  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/zeo-darwin-arm64
`````

## document-validation.log

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/document-validation.log`

`````text
1: COMMAND ['ci', 'worker', 'install', '--file', '/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker-v4.json']
2: {"id":"org-worker-20260914-v4","policy_digest":"b2b6ce85aaf5ef04b3d0f2c0f78c99530eb62db86504596a8fda53e1ebd623f0","state":"CONFIGURED"}
3: COMMAND ['ci', 'worker', 'install', '--file', '/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker-v5.json']
4: {"id":"org-worker-20260914-v5","policy_digest":"18cd49ae22c02dbc954520f6aec7bb04d23779eb74d6ef48fc39b320f7b9c772","state":"CONFIGURED"}
5: COMMAND ['ci', 'local', 'install', '--file', '/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/server-plan.json']
6: {"id":"zero-employee-server-20260919-v1","plan_digest":"6ea683aecfe04da3d3c58b538d24835080c40dca50643681616292097964108a","state":"CONFIGURED"}
7: COMMAND ['delivery', 'policy', 'install', '--file', '/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/publisher-policy.json']
8: {"policy_id":"zero-employee-publisher-20260919-v1","state":"INSTALLED"}
9: COMMAND ['ci', 'server', 'install', '--file', '/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/lifecycle-policy.json']
10: {"id":"zero-employee-production-20260919-v1","state":"CONFIGURED"}
`````

## worker-owner-before.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-owner-before.json`

`````text
1: {
2:   "schema": "zeo.worker-admission-owner/v1",
3:   "root": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1",
4:   "policy_digest": "928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449"
5: }
`````

## installed-worker-digests.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/installed-worker-digests.json`

`````text
1: [
2:   {
3:     "id": "ducktyper-worker-20260919-v1",
4:     "digest": "18c639a17b61f71b7f96a1c92090d4a28d5c6ef0a5bdcd929449de441a57a02a",
5:     "agent_id": 2,
6:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
7:     "service_name": "zeo-woodpecker-agent-ducktyper.service",
8:     "repository": "rodriveracom/ducktyper",
9:     "guest_root": "/home/rodbot.guest/ducktyper-agent"
10:   },
11:   {
12:     "id": "ducktyper-worker-20260919-v2",
13:     "digest": "928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449",
14:     "agent_id": 2,
15:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
16:     "service_name": "zeo-woodpecker-agent-ducktyper.service",
17:     "repository": "rodriveracom/ducktyper",
18:     "guest_root": "/home/rodbot.guest/ducktyper-agent"
19:   },
20:   {
21:     "id": "org-worker-20260914-v3",
22:     "digest": "a913ee63fb17d2fa7e327aef3507c03fc5f4a4cb5519d04cbe2f859d13592e8d",
23:     "agent_id": 1,
24:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
25:     "service_name": "zeo-woodpecker-agent.service",
26:     "repository": "rodriveracom/org-zeroemployeeorg",
27:     "guest_root": "/home/rodbot.guest/woodpecker-agent"
28:   },
29:   {
30:     "id": "org-worker-20260914-v4",
31:     "digest": "b2b6ce85aaf5ef04b3d0f2c0f78c99530eb62db86504596a8fda53e1ebd623f0",
32:     "agent_id": 1,
33:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
34:     "service_name": "zeo-woodpecker-agent.service",
35:     "repository": "rodriveracom/org-zeroemployeeorg",
36:     "guest_root": "/home/rodbot.guest/woodpecker-agent"
37:   },
38:   {
39:     "id": "zeoapp-worker-20260919-v1",
40:     "digest": "7423ba362db3848b12ca43840ec22d2819176c1b5b3f57bd9699322b87254d3d",
41:     "agent_id": 3,
42:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
43:     "service_name": "zeo-woodpecker-agent-zeoapp.service",
44:     "repository": "rodriveracom/zeoapp",
45:     "guest_root": "/home/rodbot.guest/zeoapp-agent"
46:   }
47: ]
`````

## worker-readonly.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-readonly.txt`

`````text
1: MainPID=0
2: ActiveState=inactive
3: DropInPaths=
4: containers
5: 0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  /home/rodbot.guest/woodpecker-agent/bin/woodpecker-agent
6: 240785d03f34ffe3e047c543ab7bfdcd9a78aeb6db3c6225502cb12664d3d865  /home/rodbot.guest/woodpecker-agent/agent.env
7: a890afbbe2bca8f04890b40eef53e3bf80f2b6cdaa0d51ff3b711ea5dc4bd012  /etc/systemd/system/zeo-woodpecker-agent.service
8: incoming_environment_sha256
9: 8fa3f5a075add9c7348a6cc62677d902566df7d61787abe3432b783d0962055e  -
`````

## worker-clock-readonly.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-clock-readonly.txt`

`````text
1: colima-wp-linux-canary
2: MainPID=1057
3: CapabilityBoundingSet=cap_chown cap_dac_override cap_dac_read_search cap_fowner cap_fsetid cap_kill cap_setgid cap_setuid cap_setpcap cap_linux_immutable cap_net_bind_service cap_net_broadcast cap_net_admin cap_net_raw cap_ipc_lock cap_ipc_owner cap_sys_module cap_sys_rawio cap_sys_chroot cap_sys_ptrace cap_sys_pacct cap_sys_admin cap_sys_boot cap_sys_nice cap_sys_resource cap_sys_time cap_sys_tty_config cap_mknod cap_lease cap_audit_write cap_audit_control cap_setfcap cap_mac_override cap_mac_admin cap_syslog cap_wake_alarm cap_block_suspend cap_audit_read cap_perfmon cap_bpf cap_checkpoint_restore
4: DropInPaths=
5: NTPSynchronized=yes
6:        Server: 185.125.190.57 (ntp.ubuntu.com)
7: Poll interval: 1min 4s (min: 32s; max 34min 8s)
8:          Leap: normal
9:       Version: 4
10:       Stratum: 2
11:     Reference: 1D586304
12:     Precision: 1us (-25)
13: Root distance: 3.486ms (max: 5s)
14:        Offset: -37.040ms
15:         Delay: 5.542ms
16:        Jitter: 78.628ms
17:  Packet count: 4653
18:     Frequency: +210.623ppm
19: Sep 20 03:04:56 colima-wp-linux-canary lima-guestagent[1057]: time="2026-09-20T03:04:56+01:00" level=info msg="SyncTime: system time synchronized with host (drift was 101.129398ms)"
20: Sep 20 03:05:36 colima-wp-linux-canary lima-guestagent[1057]: time="2026-09-20T03:05:36+01:00" level=info msg="SyncTime: system time synchronized with host (drift was 104.604886ms)"
21: Sep 20 03:08:06 colima-wp-linux-canary lima-guestagent[1057]: time="2026-09-20T03:08:06+01:00" level=info msg="SyncTime: system time synchronized with host (drift was 100.008019ms)"
`````

## worker-clock-trace.py

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-clock-trace.py`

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
22: start=time.monotonic_ns(); deadline=start+180_000_000_000
23: last=sample(); count=0; regressions=0; mono_regressions=0; largest=0; next_report=start+30_000_000_000
24: emit(kind='start',pid=os.getpid(),duration_seconds=180,sample_sleep_seconds=.001,realtime_ns=last[0],monotonic_ns=last[1])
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

## worker-clock-trace.jsonl

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-clock-trace.jsonl`

`````text
1: {"command": ["cat", "/sys/devices/system/clocksource/clocksource0/current_clocksource"], "exit_code": 0, "kind": "diagnostic", "phase": "before", "stderr": "", "stdout": "arch_sys_counter\n"}
2: {"command": ["timedatectl", "timesync-status"], "exit_code": 0, "kind": "diagnostic", "phase": "before", "stderr": "", "stdout": "       Server: 185.125.190.57 (ntp.ubuntu.com)\nPoll interval: 2min 8s (min: 32s; max 34min 8s)\n         Leap: normal\n      Version: 4\n      Stratum: 2\n    Reference: 1D586304\n    Precision: 1us (-25)\nRoot distance: 3.547ms (max: 5s)\n       Offset: -14.297ms\n        Delay: 4.301ms\n       Jitter: 61.426ms\n Packet count: 4654\n    Frequency: +154.774ppm\n"}
3: {"command": ["adjtimex", "--print"], "kind": "diagnostic", "phase": "before", "state": "UNAVAILABLE"}
4: {"command": ["chronyc", "tracking"], "kind": "diagnostic", "phase": "before", "state": "UNAVAILABLE"}
5: {"duration_seconds": 180, "kind": "start", "monotonic_ns": 486563617888438, "pid": 2680866, "realtime_ns": 1789870184234695262, "sample_sleep_seconds": 0.001}
6: {"elapsed_seconds": 30.001063341, "kind": "progress", "max_regression_ns": 0, "monotonic_regressions": 0, "realtime_regressions": 0, "samples": 18918}
7: {"elapsed_seconds": 60.001363211, "kind": "progress", "max_regression_ns": 0, "monotonic_regressions": 0, "realtime_regressions": 0, "samples": 37865}
8: {"elapsed_seconds": 90.002612086, "kind": "progress", "max_regression_ns": 0, "monotonic_regressions": 0, "realtime_regressions": 0, "samples": 56865}
9: {"elapsed_seconds": 120.003465316, "kind": "progress", "max_regression_ns": 0, "monotonic_regressions": 0, "realtime_regressions": 0, "samples": 75851}
10: {"elapsed_seconds": 150.003846547, "kind": "progress", "max_regression_ns": 0, "monotonic_regressions": 0, "realtime_regressions": 0, "samples": 94789}
11: {"elapsed_seconds": 180.000919045, "kind": "complete", "max_regression_ns": 0, "monotonic_regressions": 0, "realtime_regressions": 0, "samples": 113748}
12: {"command": ["cat", "/sys/devices/system/clocksource/clocksource0/current_clocksource"], "exit_code": 0, "kind": "diagnostic", "phase": "after", "stderr": "", "stdout": "arch_sys_counter\n"}
13: {"command": ["timedatectl", "timesync-status"], "exit_code": 0, "kind": "diagnostic", "phase": "after", "stderr": "", "stdout": "       Server: 185.125.190.57 (ntp.ubuntu.com)\nPoll interval: 4min 16s (min: 32s; max 34min 8s)\n         Leap: normal\n      Version: 4\n      Stratum: 2\n    Reference: 1D586304\n    Precision: 1us (-25)\nRoot distance: 3.425ms (max: 5s)\n       Offset: -9.188ms\n        Delay: 26.799ms\n       Jitter: 61.307ms\n Packet count: 4655\n"}
14: {"command": ["adjtimex", "--print"], "kind": "diagnostic", "phase": "after", "state": "UNAVAILABLE"}
15: {"command": ["chronyc", "tracking"], "kind": "diagnostic", "phase": "after", "state": "UNAVAILABLE"}
`````

## provider-readonly.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/provider-readonly.txt`

`````text
1: [1/4] Checking runtime token-file custody; contents will not be printed.
2: [2/4] GET repository 2; verifying exact repository identity.
3: {"repository": {"id": 2, "full_name": "rodriveracom/zero-employee", "active": true, "config_file": "", "default_branch": "main"}}
4: [3/4] GET agent 1; observing identity and scheduling state.
5: {"agent": {"id": 1, "name": "", "platform": "linux/arm64", "backend": "docker", "capacity": 1, "version": "3.18.1", "no_schedule": true, "custom_labels": {"platform": "linux/arm64", "pool": "zeo-canary-20260914", "repo": "rodriveracom/org-zeroemployeeorg"}, "last_contact": 1789683766}}
6: [4/4] COMPLETE_READ_ONLY — no installation, dispatch or credential output.
7: {"observed_at": "2026-09-20T02:15:46.461868+00:00", "repository": {"id": 2, "full_name": "rodriveracom/zero-employee", "active": true, "config_file": "", "default_branch": "main"}, "agent": {"id": 1, "name": "", "platform": "linux/arm64", "backend": "docker", "capacity": 1, "version": "3.18.1", "no_schedule": true, "custom_labels": {"platform": "linux/arm64", "pool": "zeo-canary-20260914", "repo": "rodriveracom/org-zeroemployeeorg"}, "last_contact": 1789683766}, "scope": "metadata only; no claim of effective token scope or installed worker binary hash"}
8: {"ducktyper_agent": {"id": 2, "name": "", "platform": "linux/arm64", "backend": "docker", "capacity": 1, "version": "3.18.1", "no_schedule": false, "custom_labels": {"platform": "linux/arm64", "pool": "zeo-canary-20260914", "repo": "rodriveracom/ducktyper"}, "last_contact": 1789870539}}
`````

## bootstrap-inventory.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/bootstrap-inventory.json`

`````text
1: [
2:   {
3:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
4:     "id": "ci-pr133-bootstrap-20260919-v1",
5:     "expires_at": "2026-10-03T20:04:02Z",
6:     "revocation_present": false
7:   },
8:   {
9:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
10:     "id": "ci-woodpecker-gate-bootstrap-20260919-v1",
11:     "expires_at": "2026-10-03T16:44:31Z",
12:     "revocation_present": false
13:   },
14:   {
15:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
16:     "id": "ci-worker-v2-bootstrap-20260919-v1",
17:     "expires_at": "2026-10-03T20:26:35Z",
18:     "revocation_present": false
19:   },
20:   {
21:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
22:     "id": "ci-worker-v2-migration-bootstrap-20260920-v1",
23:     "expires_at": "2026-10-03T00:00:00Z",
24:     "revocation_present": false
25:   }
26: ]
`````

## pr132-readback.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/pr132-readback.json`

`````text
1: {"baseRefOid":"aa59e0440963e09e66784baf53d285c1fe13b36d","body":"DuckTyper needs bounded source/evidence budgets, a separate worker service, and terminal GitHub check results for blocked or canceled qualifications. This PR adds those explicit policies while preserving historical defaults, receipt identities and verified-evidence requirements.\n\nReconciled with merged PR136/main `aa59e0440963e09e66784baf53d285c1fe13b36d` by merge commit `d5b9285caadd490269af2c8bd6b7fbbbfee8d72b`, now published. The merge preserves configurable service selection and worker-v2 migration/recovery checks. The migration stopped-service guard now targets the selected unit, with a full named-service host-transition regression. No history rewrite or production guard relaxation.\n\nValidation: 20 isolated race-enabled cutover regression repetitions and full `make verify` PASSED/0 at exact d5b9285c, request `e4321a7f4415f12b7171bf6f80fbace1b3883b5b7cdf775784162c6d45179ff0`, plan digest `786d2d85d357f71474460e4afcdb214c7458d7090cadd8ff2d26a03f993e547e`. Trusted receipt reader and actual source bundle/log independently verified; log20,926bytes SHA256 `ce4b07c2c78578789f078c4fe9fee7e5b14def687db6f53252e3862c47e253bc`. Source was fast-forward published through the receipt-gated trusted publisher. Clock checks passed before/after.\n\nGitHub App attestation for this head remains pending the PR132 route ruling on org issue717: PR132 is outside the four named R8 bootstrap items. No additional bootstrap authority has been installed or inferred. Independent review is required; prior dismissed reviews do not approve this head. DuckTyper protection cutover and live worker/controller acceptance remain separate outstanding work.\n\nComplete downloadable flat source/reconciliation evidence is linked on https://github.com/rodriveracom/org-zeroemployeeorg/issues/717 .\n","headRefOid":"d5b9285caadd490269af2c8bd6b7fbbbfee8d72b","number":132,"reviewDecision":"REVIEW_REQUIRED","state":"OPEN","statusCheckRollup":[{"__typename":"StatusContext","context":"ci/woodpecker/pr/runtime-go-v1","startedAt":"2026-09-20T01:38:52Z","state":"PENDING","targetUrl":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/42/1"}],"title":"Support bounded DuckTyper worker and trusted CI evidence"}
`````

## pr132-body.md

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/pr132-body.md`

`````text
1: DuckTyper needs bounded source/evidence budgets, a separate worker service, and terminal GitHub check results for blocked or canceled qualifications. This PR adds those explicit policies while preserving historical defaults, receipt identities and verified-evidence requirements.
2: 
3: Reconciled with merged PR136/main `aa59e0440963e09e66784baf53d285c1fe13b36d` by merge commit `d5b9285caadd490269af2c8bd6b7fbbbfee8d72b`, now published. The merge preserves configurable service selection and worker-v2 migration/recovery checks. The migration stopped-service guard now targets the selected unit, with a full named-service host-transition regression. No history rewrite or production guard relaxation.
4: 
5: Validation: 20 isolated race-enabled cutover regression repetitions and full `make verify` PASSED/0 at exact d5b9285c, request `e4321a7f4415f12b7171bf6f80fbace1b3883b5b7cdf775784162c6d45179ff0`, plan digest `786d2d85d357f71474460e4afcdb214c7458d7090cadd8ff2d26a03f993e547e`. Trusted receipt reader and actual source bundle/log independently verified; log20,926bytes SHA256 `ce4b07c2c78578789f078c4fe9fee7e5b14def687db6f53252e3862c47e253bc`. Source was fast-forward published through the receipt-gated trusted publisher. Clock checks passed before/after.
6: 
7: Source review of exact `d5b9285c` is approved by [elder ruling on org issue717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5746881316); this is not a GitHub approval. The ruling selects the standing controller: this PR must become its first unattended App attestation. A fifth workspace-bound bootstrap route is available only if the controller is not live by 2026-09-27, with expiry no later than 2026-10-03T00:00:00Z. No fifth authority is installed. GitHub App attestation and independent GitHub approval remain pending.
8: 
9: Live-controller preflight has qualified merged main `aa59e044` in isolation. It also identified the shared storage claim as belonging to the running DuckTyper worker, rather than org-worker-v4, and found Lima clock-setting capability still present in the live canary VM. These require reconciliation in the separately reviewed live procedure; no foreign ownership was changed and no activation is claimed. DuckTyper protection cutover and controller consolidation remain separate outstanding work.
10: 
11: Complete downloadable flat source/reconciliation evidence is linked on https://github.com/rodriveracom/org-zeroemployeeorg/issues/717 .
`````

## launchd-validation.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/launchd-validation.txt`

`````text
1: Both prepared plists pass plutil -lint. Neither is installed or bootstrapped.
`````

## documents/controller.plist

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/controller.plist`

`````text
1: <?xml version="1.0" encoding="UTF-8"?>
2: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
3: <plist version="1.0">
4: <dict>
5: 	<key>EnvironmentVariables</key>
6: 	<dict>
7: 		<key>HOME</key>
8: 		<string>/Users/rodbot</string>
9: 		<key>LC_ALL</key>
10: 		<string>C</string>
11: 		<key>PATH</key>
12: 		<string>/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
13: 	</dict>
14: 	<key>ExitTimeOut</key>
15: 	<integer>40</integer>
16: 	<key>KeepAlive</key>
17: 	<dict>
18: 		<key>SuccessfulExit</key>
19: 		<false/>
20: 	</dict>
21: 	<key>Label</key>
22: 	<string>org.zeroemployee.zeo.ci.server.runtime.20260919</string>
23: 	<key>ProgramArguments</key>
24: 	<array>
25: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/zeo-darwin-arm64</string>
26: 		<string>ci</string>
27: 		<string>server</string>
28: 		<string>serve</string>
29: 		<string>--runtime-root</string>
30: 		<string>/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime</string>
31: 		<string>--policy</string>
32: 		<string>zero-employee-production-20260919-v1</string>
33: 		<string>--interval</string>
34: 		<string>60</string>
35: 	</array>
36: 	<key>RunAtLoad</key>
37: 	<true/>
38: 	<key>StandardErrorPath</key>
39: 	<string>/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-launchd.stderr</string>
40: 	<key>StandardOutPath</key>
41: 	<string>/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-launchd.stdout</string>
42: 	<key>ThrottleInterval</key>
43: 	<integer>15</integer>
44: </dict>
45: </plist>
`````

## documents/lifecycle-policy.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/lifecycle-policy.json`

`````text
1: {
2:   "schema": "zeo.server-lifecycle-policy/v1",
3:   "id": "zero-employee-production-20260919-v1",
4:   "template_plan_id": "zero-employee-server-20260919-v1",
5:   "template_digest": "6ea683aecfe04da3d3c58b538d24835080c40dca50643681616292097964108a",
6:   "publisher_policy_id": "zero-employee-publisher-20260919-v1",
7:   "publisher_digest": "5358409bdbf17d269d5611387f1c06c0eb373a4baa8d624e4e0e3c1c90ef4857",
8:   "first_pipeline": 1,
9:   "max_candidates": 8,
10:   "max_source_bytes": 268435456,
11:   "max_requests": 64,
12:   "max_stored_source_bytes": 4294967296,
13:   "fetch_timeout_seconds": 300
14: }
`````

## documents/publisher-policy.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/publisher-policy.json`

`````text
1: {
2:   "id": "zero-employee-publisher-20260919-v1",
3:   "repository": "rodriveracom/zero-employee",
4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
5:   "base_branch": "main",
6:   "author_logins": [
7:     "profrod-principal",
8:     "matorclawson"
9:   ],
10:   "reviewer_logins": [
11:     "rodriveracom"
12:   ],
13:   "branch_prefixes": [
14:     "principal/",
15:     "codex/"
16:   ],
17:   "paths": [
18:     "**"
19:   ],
20:   "identity": {
21:     "app_id": "4796237",
22:     "installation_id": 158299297,
23:     "slug": "zeo-delivery",
24:     "api_base_url": "https://api.github.com",
25:     "expected_integration_id": 4796237
26:   },
27:   "keychain_service": "zeo-delivery",
28:   "keychain_account": "app-4796237",
29:   "ruleset_id": 21196807,
30:   "required_checks": [
31:     "ci/zeo/runtime"
32:   ],
33:   "check_publisher_id": 4796237,
34:   "check_publishers": {
35:     "ci/zeo/runtime": 4796237
36:   },
37:   "bypass_evidence_scope": "delivery_actor",
38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5743043513",
39:   "issued_at": "2026-09-20T02:10:08Z",
40:   "expires_at": "2026-10-03T00:00:00Z"
41: }
`````

## documents/server-plan.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/server-plan.json`

`````text
1: {
2:   "schema": "zeo.ci-plan/v1",
3:   "id": "zero-employee-server-20260919-v1",
4:   "repository": "rodriveracom/zero-employee",
5:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
6:   "check_name": "ci/zeo/runtime",
7:   "colima": {
8:     "path": "",
9:     "sha256": ""
10:   },
11:   "profile": "",
12:   "worker_binary": "",
13:   "worker_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
14:   "image": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
15:   "commands": null,
16:   "timeout_seconds": 7200,
17:   "server": {
18:     "source": {
19:       "pipeline_number": 0,
20:       "target_branch": "main",
21:       "pull_request": 0,
22:       "range_leaf": "runtime-full-go-gate"
23:     },
24:     "credential_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
25:     "url": "https://mac-mini.tail29b7b0.ts.net:8443",
26:     "repository_id": 2,
27:     "agent_id": 1,
28:     "version": "3.18.1",
29:     "workflow": "runtime-go-v1",
30:     "configuration_sha256": "0121b0b6e309a7d989ec91cb035bca9870fac8afafee6d59cd2197b9575f86cc",
31:     "base_sha": "aa59e0440963e09e66784baf53d285c1fe13b36d",
32:     "event": "push",
33:     "ref": "refs/heads/main",
34:     "required_leaves": [
35:       "git",
36:       "runtime-full-go-gate"
37:     ]
38:   }
39: }
`````

## documents/worker-v4.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker-v4.json`

`````text
1: {
2:   "schema": "zeo.worker-admission-policy/v1",
3:   "id": "org-worker-20260914-v4",
4:   "repository": "rodriveracom/org-zeroemployeeorg",
5:   "repository_id": 3,
6:   "agent_id": 1,
7:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
8:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
9:   "storage": {
10:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
11:     "mount_point": "/Volumes/ZeoCI20260914",
12:     "volume_uuid": "0CACC66A-796E-415E-9DA4-96EABE85136E",
13:     "reserved_bytes": 77309411328,
14:     "parent_mount_point": "/Volumes/AIPEMedia1",
15:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
16:     "parent_reserved_bytes": 137438953472
17:   },
18:   "ssh": {
19:     "path": "/usr/bin/ssh",
20:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
21:   },
22:   "ssh_config": {
23:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-linux-canary.conf",
24:     "sha256": "78ca6d55f0cc7b69dbb960284abc05a6be6f53c69bfd5d90b6992dac8623aef0"
25:   },
26:   "known_hosts": {
27:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/known_hosts",
28:     "sha256": "d7d8904c7679a5ed983e54e27db341e5afbe4d3c81edca3f4dc87eee61f0ac2b"
29:   },
30:   "control_ssh_config": {
31:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
32:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
33:   },
34:   "control_ssh_host": "lima-colima-wp-control",
35:   "worker_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-linux-canary/ssh.config",
36:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
37:   "socket_directory": "/Users/rodbot/.local/share/zeo/wps",
38:   "ssh_host": "lima-colima-wp-linux-canary",
39:   "guest_root": "/home/rodbot.guest/woodpecker-agent",
40:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
41:   "environment_sha256": "240785d03f34ffe3e047c543ab7bfdcd9a78aeb6db3c6225502cb12664d3d865",
42:   "service_sha256": "a890afbbe2bca8f04890b40eef53e3bf80f2b6cdaa0d51ff3b711ea5dc4bd012",
43:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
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
292:   "labels": "platform=linux/arm64,pool=zeo-canary-20260914,repo=rodriveracom/org-zeroemployeeorg",
293:   "memory_bytes": 1610612736,
294:   "cpu_quota": 150000,
295:   "proxy_port": 49002,
296:   "control_port": 49003,
297:   "control_remote_port": 49000,
298:   "worker_port": 49001
299: }
`````

## documents/worker-v5.json

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker-v5.json`

`````text
1: {
2:   "schema": "zeo.worker-admission-policy/v2",
3:   "id": "org-worker-20260914-v5",
4:   "repository": "",
5:   "repository_id": 0,
6:   "agent_id": 1,
7:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
8:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
9:   "storage": {
10:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
11:     "mount_point": "/Volumes/ZeoCI20260914",
12:     "volume_uuid": "0CACC66A-796E-415E-9DA4-96EABE85136E",
13:     "reserved_bytes": 77309411328,
14:     "parent_mount_point": "/Volumes/AIPEMedia1",
15:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
16:     "parent_reserved_bytes": 137438953472
17:   },
18:   "ssh": {
19:     "path": "/usr/bin/ssh",
20:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
21:   },
22:   "ssh_config": {
23:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-linux-canary.conf",
24:     "sha256": "78ca6d55f0cc7b69dbb960284abc05a6be6f53c69bfd5d90b6992dac8623aef0"
25:   },
26:   "known_hosts": {
27:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/known_hosts",
28:     "sha256": "d7d8904c7679a5ed983e54e27db341e5afbe4d3c81edca3f4dc87eee61f0ac2b"
29:   },
30:   "control_ssh_config": {
31:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
32:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
33:   },
34:   "control_ssh_host": "lima-colima-wp-control",
35:   "worker_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-linux-canary/ssh.config",
36:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
37:   "socket_directory": "/Users/rodbot/.local/share/zeo/wps",
38:   "ssh_host": "lima-colima-wp-linux-canary",
39:   "guest_root": "/home/rodbot.guest/woodpecker-agent",
40:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
41:   "environment_sha256": "8fa3f5a075add9c7348a6cc62677d902566df7d61787abe3432b783d0962055e",
42:   "service_sha256": "a890afbbe2bca8f04890b40eef53e3bf80f2b6cdaa0d51ff3b711ea5dc4bd012",
43:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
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
292:   "labels": "platform=linux/arm64,!pool=zeo-canary-20260914,repo=*",
293:   "memory_bytes": 1610612736,
294:   "cpu_quota": 150000,
295:   "proxy_port": 49002,
296:   "control_port": 49003,
297:   "control_remote_port": 49000,
298:   "worker_port": 49001,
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

## documents/worker.plist

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker.plist`

`````text
1: <?xml version="1.0" encoding="UTF-8"?>
2: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
3: <plist version="1.0">
4: <dict>
5: 	<key>EnvironmentVariables</key>
6: 	<dict>
7: 		<key>HOME</key>
8: 		<string>/Users/rodbot</string>
9: 		<key>LC_ALL</key>
10: 		<string>C</string>
11: 		<key>PATH</key>
12: 		<string>/usr/bin:/bin:/usr/sbin:/sbin</string>
13: 	</dict>
14: 	<key>ExitTimeOut</key>
15: 	<integer>40</integer>
16: 	<key>KeepAlive</key>
17: 	<dict>
18: 		<key>SuccessfulExit</key>
19: 		<false/>
20: 	</dict>
21: 	<key>Label</key>
22: 	<string>org.zeroemployee.zeo.ci.worker.canary.20260914</string>
23: 	<key>LowPriorityIO</key>
24: 	<true/>
25: 	<key>ProcessType</key>
26: 	<string>Background</string>
27: 	<key>ProgramArguments</key>
28: 	<array>
29: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/zeo-darwin-arm64</string>
30: 		<string>ci</string>
31: 		<string>worker</string>
32: 		<string>serve</string>
33: 		<string>--runtime-root</string>
34: 		<string>/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1</string>
35: 		<string>--plan</string>
36: 		<string>org-worker-20260914-v5</string>
37: 		<string>--resting-exit</string>
38: 	</array>
39: 	<key>RunAtLoad</key>
40: 	<true/>
41: 	<key>StandardErrorPath</key>
42: 	<string>/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-launchd-v10.stderr</string>
43: 	<key>StandardOutPath</key>
44: 	<string>/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-launchd-v10.stdout</string>
45: 	<key>ThrottleInterval</key>
46: 	<integer>10</integer>
47: </dict>
48: </plist>
`````

## org.zeroemployee.zeo.ci.worker.canary.20260914.readback.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/org.zeroemployee.zeo.ci.worker.canary.20260914.readback.txt`

`````text
1: gui/501/org.zeroemployee.zeo.ci.worker.canary.20260914 = {
2: 	active count = 0
3: 	path = /Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.ci.worker.canary.20260914.plist
4: 	type = LaunchAgent
5: 	state = not running
6: 
7: 	program = /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/qualified-build-admission-v6/zeo-darwin-arm64
8: 	arguments = {
9: 		/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/qualified-build-admission-v6/zeo-darwin-arm64
10: 		ci
11: 		worker
12: 		serve
13: 		--runtime-root
14: 		/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1
15: 		--plan
16: 		org-worker-20260914-v4
17: 		--resting-exit
18: 	}
19: 
20: 	stdout path = /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-launchd-v10.stdout
21: 	stderr path = /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-launchd-v10.stderr
22: 	inherited environment = {
23: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
24: 	}
25: 
26: 	default environment = {
27: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
28: 	}
29: 
30: 	environment = {
31: 		OSLogRateLimit => 64
32: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
33: 		LC_ALL => C
34: 		HOME => /Users/rodbot
35: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.canary.20260914
36: 	}
37: 
38: 	domain = gui/501 [100037]
39: 	asid = 100037
40: 	minimum runtime = 10
41: 	exit timeout = 40
42: 	runs = 11
43: 	last exit code = 0
44: 
45: 	semaphores = {
46: 		successful exit => 0
47: 	}
48: 
49: 	resource coalition = {
50: 		ID = 200564
51: 		type = resource
52: 		state = active
53: 		active count = 1
54: 		name = org.zeroemployee.zeo.ci.worker.canary.20260914
55: 	}
56: 
57: 	jetsam coalition = {
58: 		ID = 200565
59: 		type = jetsam
60: 		state = active
61: 		active count = 1
62: 		name = org.zeroemployee.zeo.ci.worker.canary.20260914
63: 	}
64: 
65: 	spawn type = background (5)
66: 	jetsam priority = 40
67: 	jetsam memory limit (active) = (unlimited)
68: 	jetsam memory limit (inactive) = (unlimited)
69: 	jetsamproperties category = daemon
70: 	jetsam thread limit = 32
71: 	cpumon = default
72: 
73: 	properties = runatload | low priority i/o | inferred program
74: }
`````

## org.zeroemployee.zeo.ci.worker.ducktyper.20260919.readback.txt

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.readback.txt`

`````text
1: gui/501/org.zeroemployee.zeo.ci.worker.ducktyper.20260919 = {
2: 	active count = 1
3: 	path = /Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.plist
4: 	type = LaunchAgent
5: 	state = running
6: 
7: 	program = /Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64
8: 	arguments = {
9: 		/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64
10: 		ci
11: 		worker
12: 		serve
13: 		--runtime-root
14: 		/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1
15: 		--plan
16: 		ducktyper-worker-20260919-v2
17: 		--resting-exit
18: 	}
19: 
20: 	stdout path = /Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/worker-launchd.stdout
21: 	stderr path = /Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/worker-launchd.stderr
22: 	inherited environment = {
23: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
24: 	}
25: 
26: 	default environment = {
27: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
28: 	}
29: 
30: 	environment = {
31: 		OSLogRateLimit => 64
32: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
33: 		LC_ALL => C
34: 		HOME => /Users/rodbot
35: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.ducktyper.20260919
36: 	}
37: 
38: 	domain = gui/501 [100037]
39: 	asid = 100037
40: 	minimum runtime = 15
41: 	exit timeout = 45
42: 	runs = 2
43: 	pid = 18058
44: 	immediate reason = non-ipc demand
45: 	forks = 20220
46: 	execs = 1
47: 	initialized = 1
48: 	trampolined = 1
49: 	started suspended = 0
50: 	proxy started suspended = 0
51: 	checked allocations = 0 (queried = 1)
52: 	checked allocations reason = no host
53: 	checked allocations flags = 0x0
54: 	last exit code = 0
55: 
56: 	semaphores = {
57: 		successful exit => 0
58: 	}
59: 
60: 	resource coalition = {
61: 		ID = 254739
62: 		type = resource
63: 		state = active
64: 		active count = 1
65: 		name = org.zeroemployee.zeo.ci.worker.ducktyper.20260919
66: 	}
67: 
68: 	jetsam coalition = {
69: 		ID = 254740
70: 		type = jetsam
71: 		state = active
72: 		active count = 1
73: 		name = org.zeroemployee.zeo.ci.worker.ducktyper.20260919
74: 	}
75: 
76: 	spawn type = daemon (3)
77: 	jetsam priority = 40
78: 	jetsam memory limit (active) = (unlimited)
79: 	jetsam memory limit (inactive) = (unlimited)
80: 	jetsamproperties category = daemon
81: 	jetsam thread limit = 32
82: 	cpumon = default
83: 
84: 	properties = runatload | inferred program
85: }
`````

## source-snapshot/.woodpecker/runtime-go-v1.yml

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/.woodpecker/runtime-go-v1.yml`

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
11:   pool: zeo-canary-20260914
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

## source-snapshot/cmd/zeo/ci_server.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/cmd/zeo/ci_server.go`

`````text
1: package main
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"flag"
7: 	"os"
8: 	"os/signal"
9: 	"syscall"
10: 	"time"
11: 
12: 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
13: )
14: 
15: func serverCICommand(args []string) error {
16: 	if len(args) == 0 {
17: 		return errors.New("usage: zeo ci server <install|tick|serve> --runtime-root ROOT --policy ID")
18: 	}
19: 	flags := flag.NewFlagSet("ci server", flag.ContinueOnError)
20: 	root := flags.String("runtime-root", "", "private CI runtime root")
21: 	id := flags.String("policy", "", "installed lifecycle policy ID")
22: 	file := flags.String("file", "", "private lifecycle policy JSON")
23: 	interval := flags.Int("interval", 15, "seconds between lifecycle reconciliations")
24: 	pull := flags.Int("pull", -1, "current PR number; zero requests current main")
25: 	generation := flags.String("generation", "", "explicit manual attempt name")
26: 	if err := flags.Parse(args[1:]); err != nil {
27: 		return err
28: 	}
29: 	if flags.NArg() != 0 || *root == "" || *interval < 5 || *interval > 300 {
30: 		return errors.New("ci.server_options_invalid")
31: 	}
32: 	if args[0] == "install" {
33: 		var p delivery.ServerLifecyclePolicy
34: 		if err := readSingleJSON(*file, &p); err != nil {
35: 			return err
36: 		}
37: 		if err := delivery.InstallServerLifecycle(*root, p); err != nil {
38: 			return err
39: 		}
40: 		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED"})
41: 	}
42: 	if args[0] == "retry" {
43: 		return delivery.RetryServerLifecycle(*root, *id)
44: 	}
45: 	if args[0] == "request" {
46: 		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
47: 		defer cancel()
48: 		result, err := delivery.RequestServerQualification(ctx, *root, *id, *pull, *generation)
49: 		if err != nil {
50: 			return err
51: 		}
52: 		return writeBufferedJSON(result)
53: 	}
54: 	if args[0] != "tick" && args[0] != "serve" {
55: 		return errors.New("ci.server_command_invalid")
56: 	}
57: 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
58: 	defer cancel()
59: 	for {
60: 		report, err := delivery.TickServerLifecycle(ctx, *root, *id)
61: 		if ctx.Err() != nil {
62: 			return nil
63: 		}
64: 		if err != nil {
65: 			if args[0] == "serve" {
66: 				return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "policy_id": *id})
67: 			}
68: 			return err
69: 		}
70: 		if err := writeBufferedJSON(report); err != nil {
71: 			return err
72: 		}
73: 		if args[0] == "tick" {
74: 			return nil
75: 		}
76: 		select {
77: 		case <-ctx.Done():
78: 			return nil
79: 		case <-time.After(time.Duration(*interval) * time.Second):
80: 		}
81: 	}
82: }
`````

## source-snapshot/cmd/zeo/ci_worker.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/cmd/zeo/ci_worker.go`

`````text
1: package main
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"flag"
7: 	"os"
8: 	"os/signal"
9: 	"syscall"
10: 
11: 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
12: )
13: 
14: func workerCICommand(args []string) error {
15: 	if len(args) == 0 {
16: 		return errors.New("usage: zeo ci worker <install|serve|reconcile|transition> --runtime-root ROOT --plan ID")
17: 	}
18: 	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
19: 	root := f.String("runtime-root", "", "private host runtime root")
20: 	id := f.String("plan", "", "installed worker policy ID")
21: 	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
22: 	file := f.String("file", "", "private worker policy for installation")
23: 	migrateLabels := f.Bool("migrate-labels", false, "transition: atomically migrate the pinned guest labels and authenticate while paused")
24: 	restingExit := f.Bool("resting-exit", false, "serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite")
25: 	if err := f.Parse(args[1:]); err != nil {
26: 		return err
27: 	}
28: 	if f.NArg() != 0 || *root == "" {
29: 		return errors.New("ci.worker_options_invalid")
30: 	}
31: 	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
32: 		return errors.New("ci.worker_options_invalid")
33: 	}
34: 	if (*next != "") != (args[0] == "transition") {
35: 		return errors.New("ci.worker_options_invalid")
36: 	}
37: 	s := localci.Store{Root: *root}
38: 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
39: 	defer cancel()
40: 	switch args[0] {
41: 	case "install":
42: 		var p localci.WorkerPolicy
43: 		if err := readSingleJSON(*file, &p); err != nil {
44: 			return err
45: 		}
46: 		if err := s.InstallWorker(p); err != nil {
47: 			return err
48: 		}
49: 		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED", "policy_digest": localci.Digest(p)})
50: 	case "serve":
51: 		err := s.ServeWorker(ctx, *id)
52: 		if err != nil && *restingExit {
53: 			return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "plan_id": *id})
54: 		}
55: 		return err
56: 	case "reconcile":
57: 		return s.ReconcileWorker(ctx, *id)
58: 	case "transition":
59: 		if *migrateLabels {
60: 			return s.TransitionWorkerLabels(ctx, *id, *next)
61: 		}
62: 		return s.TransitionWorker(ctx, *id, *next)
63: 	default:
64: 		return errors.New("ci.worker_command_invalid")
65: 	}
66: }
`````

## source-snapshot/docs/acceptance/worker-v2-migration-20260920/review.md

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/docs/acceptance/worker-v2-migration-20260920/review.md`

`````text
1: # Worker v2 migration, fourth R-8 work item
2: 
3: Base: merged PR135, 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2.
4: Authority: org issue717 comment5745752401 (2026-09-19), W-1/W-2/W-3
5: and four-work-item ruling. W-1 is first commit f60685ea.
6: 
7: This supersedes the implementation gap in the slice1 review, not its activation
8: hold. Qualification and independent review are pending. No live migration,
9: installation, source publication, controller activation or revocation is authorized
10: by this document. An exact-source isolated receipt is still required.
11: 
12: ## Behavior and custody
13: 
14: An ordinary transition rejects differing labels or guest pins with
15: `ci.worker_transition_migration_required` before Fence. The explicit
16: `--migrate-labels` path permits only admission membership, policy identity and
17: one exact labels line with its complete environment digest to change. It rejects
18: changes to credential references, binary/unit/firewall pins, transport or resource
19: limits. Both immutable policies must already exist.
20: 
21: Under the venue reservation and certain existing ownership: verify old inputs,
22: fence, inventory the union of old/new repositories and prove no active guest
23: container, record TRANSITIONING, persist an immutable old/new-policy intent,
24: replace the guest environment atomically, and rewrite the same owner record.
25: GNU/Linux shell/coreutils and awk perform the guest replacement; no retired
26: interpreter dependency is introduced. No environment content leaves the guest.
27: Exact source/target whole-file hashes reject unplanned bytes and normalization.
28: Guest temp files retain private permissions; an abrupt kill can leave a private
29: temp file in the same guest directory. They are not adopted or deleted by recovery.
30: 
31: Registration starts only while provider scheduling is paused. The intermediate
32: check permits stale provider labels only until a fresh authenticated heartbeat;
33: all other identity, repository, resource, executable, environment, service and
34: firewall checks remain. The final ordinary Check requires exact incoming labels
35: and pause. An independent cleanup context fences and stops the worker before
36: recording completion. The claim remains incoming; no Enable occurs.
37: 
38: The successful outgoing chain receives SUPERSEDED with a SUPERSEDED-BY link.
39: `repo=*` plus `!pool` remains a pool scheduling boundary: another repository on
40: the same operator-managed server can consume executor time if it names that pool.
41: Repository admission and attestation remain separately bounded.
42: 
43: ## Recovery and limits
44: 
45: A lost reply after guest replacement keeps old ownership and immutable intent.
46: Explicit rerun of the same transition recognizes only the exact incoming bytes
47: with matching intent. After an owner swap, Store reconstructs the incoming
48: backend while retaining the original policy for recovery and union inventory.
49: Unknown input bytes, missing/mismatched intent, foreign ownership, active work,
50: registration failure or lost pause refuse. Failures retain custody. There is
51: no automatic rollback or retry; reconcile the recorded phase first.
52: 
53: The one-shot command leaves the guest stopped. Later reconcile/serve is a
54: separate operator act under the merged, qualified binary and reviewed policies.
55: Physical SSH/provider/VM behavior and real credential custody still require
56: operator acceptance; fixture results cannot establish those live properties.
57: 
58: ## Validation status
59: 
60: Source formatting and whitespace checks are available on the host. The final
61: shell implementation and all new behavioral tests require the isolated Linux
62: full gate. Status: NOT YET EXECUTED / UNKNOWN.
63: 
64: During development, fixture tests for an earlier discarded interpreter-based
65: implementation were executed on the host. That did not follow CONTRIBUTING.md's
66: isolated-candidate rule and is not qualification evidence. The interpreter path
67: was removed; no further candidate execution is planned on the host.
68: 
69: Tests exercise actual guest rename with child process death before/after rename,
70: whole-file pin and link/permission refusal, and host methods through a pinned
71: fixture SSH executable and TLS provider. Only physical transport and live storage
72: reservation are adapted. Cases cover lost guest reply, owner-swap recovery,
73: wrong intent, foreign owner, active incoming repository, stale labels and transport
74: failure; generic tests cover cancellation and cleanup refusal. The Linux-specific
75: cases explicitly skip other operating systems and must run in the Linux gate.
`````

## source-snapshot/internal/delivery/authority_store.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/delivery/authority_store.go`

`````text
1: package delivery
2: 
3: import (
4: 	"context"
5: 	"crypto/sha256"
6: 	"encoding/hex"
7: 	"encoding/json"
8: 	"errors"
9: 	"os"
10: 	"path/filepath"
11: 	"strings"
12: 	"time"
13: 
14: 	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
15: )
16: 
17: // Installed locally by the Operator or an explicitly delegated Principal, never
18: // by the runtime socket or a transaction caller. Same-UID file access is trusted;
19: // this is durable delegated authority, not a sandbox or an identity assertion.
20: type DeliveryPolicy struct {
21: 	CIPolicyAdmission   *runtimecutover.PinnedFile `json:"ci_policy_admission,omitempty"`
22: 	ID                  string                     `json:"id"`
23: 	Repository          string                     `json:"repository"`
24: 	RepositoryPath      string                     `json:"repository_path"`
25: 	BaseBranch          string                     `json:"base_branch"`
26: 	AuthorLogins        []string                   `json:"author_logins"`
27: 	ReviewerLogins      []string                   `json:"reviewer_logins"`
28: 	BranchPrefixes      []string                   `json:"branch_prefixes"`
29: 	Paths               []string                   `json:"paths"`
30: 	Identity            AppIdentity                `json:"identity"`
31: 	KeychainService     string                     `json:"keychain_service"`
32: 	KeychainAccount     string                     `json:"keychain_account"`
33: 	RulesetID           int64                      `json:"ruleset_id"`
34: 	RequiredChecks      []string                   `json:"required_checks"`
35: 	CheckPublisherID    int64                      `json:"check_publisher_id"`
36: 	CheckPublishers     map[string]int64           `json:"check_publishers,omitempty"`
37: 	BypassEvidenceScope string                     `json:"bypass_evidence_scope,omitempty"`
38: 	EvidenceURL         string                     `json:"evidence_url"`
39: 	IssuedAt            time.Time                  `json:"issued_at"`
40: 	ExpiresAt           time.Time                  `json:"expires_at"`
41: }
42: 
43: func authorityName(s string) bool {
44: 	return s != "" && s != "." && s != ".." && !strings.ContainsAny(s, "/\\\x00\n\r")
45: }
46: func (p DeliveryPolicy) Validate() error {
47: 	if err := validateCIPolicyAdmissionPin(p.CIPolicyAdmission); err != nil {
48: 		return err
49: 	}
50: 	if p.BypassEvidenceScope != "" && p.BypassEvidenceScope != "delivery_actor" {
51: 		return errors.New("delivery.bypass_scope_invalid")
52: 	}
53: 	if !authorityName(p.ID) || len(strings.Split(p.Repository, "/")) != 2 || !filepath.IsAbs(p.RepositoryPath) || !authorityName(p.BaseBranch) || len(p.AuthorLogins) == 0 || len(p.ReviewerLogins) == 0 || len(p.BranchPrefixes) == 0 || len(p.Paths) == 0 || p.Identity.Validate() != nil || p.Identity.APIBaseURL != "https://api.github.com" || p.KeychainService == "" || p.KeychainAccount == "" || p.RulesetID <= 0 || len(p.RequiredChecks) == 0 || p.CheckPublisherID <= 0 || p.EvidenceURL == "" || p.IssuedAt.IsZero() || !p.ExpiresAt.After(p.IssuedAt) {
54: 		return errors.New("delivery.policy_invalid")
55: 	}
56: 	if err := validateCheckPublishers(p.RequiredChecks, p.CheckPublisherID, p.CheckPublishers); err != nil {
57: 		return err
58: 	}
59: 	for _, part := range strings.Split(p.Repository, "/") {
60: 		if !authorityName(part) {
61: 			return errors.New("delivery.repository_invalid")
62: 		}
63: 	}
64: 	if p.governancePolicy().Validate() != nil {
65: 		return errors.New("delivery.governance_policy_invalid")
66: 	}
67: 	for _, path := range p.Paths {
68: 		if !validDeliveryPathPattern(path) {
69: 			return errors.New("delivery.path_scope_invalid")
70: 		}
71: 	}
72: 	return nil
73: }
74: func validDeliveryPathPattern(p string) bool {
75: 	if p == "**" {
76: 		return true
77: 	}
78: 	raw := strings.TrimSuffix(p, "/**")
79: 	return raw != "" && !filepath.IsAbs(raw) && filepath.ToSlash(filepath.Clean(raw)) == raw && raw != ".." && !strings.HasPrefix(raw, "../") && !strings.ContainsAny(raw, "*?\\\x00\n\r")
80: }
81: func deliveryPathAllowed(patterns []string, path string) bool {
82: 	if !validDeliveryPathPattern(path) || strings.Contains(path, "*") {
83: 		return false
84: 	}
85: 	for _, p := range patterns {
86: 		if p == "**" || p == path || strings.HasSuffix(p, "/**") && strings.HasPrefix(path, strings.TrimSuffix(p, "**")) {
87: 			return true
88: 		}
89: 	}
90: 	return false
91: }
92: 
93: type DeliveryAuthorityStore struct {
94: 	Root string
95: 	Now  func() time.Time
96: }
97: 
98: func (s DeliveryAuthorityStore) now() time.Time {
99: 	if s.Now != nil {
100: 		return s.Now().UTC()
101: 	}
102: 	return time.Now().UTC()
103: }
104: func (s DeliveryAuthorityStore) path(parts ...string) string {
105: 	return filepath.Join(append([]string{s.Root, "delivery-authority"}, parts...)...)
106: }
107: func (s DeliveryAuthorityStore) Install(p DeliveryPolicy) error {
108: 	if err := p.Validate(); err != nil {
109: 		return err
110: 	}
111: 	if p.IssuedAt.After(s.now()) || !p.ExpiresAt.After(s.now()) {
112: 		return errors.New("delivery.policy_expired")
113: 	}
114: 	return queueJSON(s.path("policies", p.ID+".json"), p, true)
115: }
116: func (s DeliveryAuthorityStore) Policy(id string) (DeliveryPolicy, error) {
117: 	var p DeliveryPolicy
118: 	if !authorityName(id) {
119: 		return p, errors.New("delivery.policy_invalid")
120: 	}
121: 	if _, err := os.Stat(s.path("revocations", id+".json")); err == nil {
122: 		return p, errors.New("delivery.policy_revoked")
123: 	} else if !errors.Is(err, os.ErrNotExist) {
124: 		return p, err
125: 	}
126: 	if err := readEffectJSON(s.path("policies", id+".json"), &p); err != nil {
127: 		return p, errors.New("delivery.policy_unavailable")
128: 	}
129: 	if p.ID != id || p.Validate() != nil {
130: 		return p, errors.New("delivery.policy_invalid")
131: 	}
132: 	if p.IssuedAt.After(s.now()) || !p.ExpiresAt.After(s.now()) {
133: 		return p, errors.New("delivery.policy_expired")
134: 	}
135: 	return p, nil
136: }
137: func (s DeliveryAuthorityStore) Revoke(id string) error {
138: 	if !authorityName(id) {
139: 		return errors.New("delivery.policy_invalid")
140: 	}
141: 	return queueJSON(s.path("revocations", id+".json"), map[string]string{"id": id, "state": "REVOKED"}, true)
142: }
143: func (s DeliveryAuthorityStore) PolicyIDs() ([]string, error) {
144: 	entries, err := os.ReadDir(s.path("policies"))
145: 	if errors.Is(err, os.ErrNotExist) {
146: 		return []string{}, nil
147: 	}
148: 	if err != nil {
149: 		return nil, err
150: 	}
151: 	ids := []string{}
152: 	for _, entry := range entries {
153: 		if strings.HasSuffix(entry.Name(), ".json") {
154: 			ids = append(ids, strings.TrimSuffix(entry.Name(), ".json"))
155: 		}
156: 	}
157: 	return ids, nil
158: }
159: func (s DeliveryAuthorityStore) Policies() ([]DeliveryPolicy, error) {
160: 	ids, err := s.PolicyIDs()
161: 	if err != nil {
162: 		return nil, err
163: 	}
164: 	out := []DeliveryPolicy{}
165: 	for _, id := range ids {
166: 		p, err := s.Policy(id)
167: 		if err == nil {
168: 			out = append(out, p)
169: 		} else if err.Error() != "delivery.policy_revoked" && err.Error() != "delivery.policy_expired" {
170: 			// An incomplete inventory cannot select a different publisher silently.
171: 			return nil, errors.New("delivery.policy_inventory_unreadable")
172: 		}
173: 	}
174: 	return out, nil
175: }
176: 
177: type DeliveryReleaseRecord struct {
178: 	PolicyID               string              `json:"policy_id"`
179: 	TransactionDigest      string              `json:"transaction_digest"`
180: 	AuthorizationReceiptID string              `json:"authorization_receipt_id"`
181: 	IssuedAt               time.Time           `json:"issued_at"`
182: 	Transaction            DeliveryTransaction `json:"transaction"`
183: }
184: 
185: func transactionDigest(t DeliveryTransaction) string {
186: 	b, _ := json.Marshal(t)
187: 	h := sha256.Sum256(b)
188: 	return hex.EncodeToString(h[:])
189: }
190: func (s DeliveryAuthorityStore) Authorize(policyID string, t DeliveryTransaction) (DeliveryReleaseRecord, error) {
191: 	p, err := s.Policy(policyID)
192: 	if err != nil {
193: 		return DeliveryReleaseRecord{}, err
194: 	}
195: 	if err := s.covers(p, t); err != nil {
196: 		return DeliveryReleaseRecord{}, err
197: 	}
198: 	r := DeliveryReleaseRecord{PolicyID: policyID, TransactionDigest: transactionDigest(t), AuthorizationReceiptID: t.Authorization.MergeReceipt.ReceiptID, IssuedAt: s.now(), Transaction: t}
199: 	path := s.path("releases", r.TransactionDigest+".json")
200: 	var old DeliveryReleaseRecord
201: 	if err := readEffectJSON(path, &old); err == nil {
202: 		if old.PolicyID != r.PolicyID || old.TransactionDigest != r.TransactionDigest {
203: 			return r, errors.New("delivery.release_conflict")
204: 		}
205: 		return old, nil
206: 	} else if !errors.Is(err, os.ErrNotExist) {
207: 		return r, err
208: 	}
209: 	return r, queueJSON(path, r, true)
210: }
211: func (s DeliveryAuthorityStore) covers(p DeliveryPolicy, t DeliveryTransaction) error {
212: 	if err := t.Validate(); err != nil {
213: 		return err
214: 	}
215: 	if t.RuntimeRoot != s.Root || t.GovernanceRoot != filepath.Join(s.Root, "governance") || t.RepositoryPath != p.RepositoryPath || t.Merge.Repository != p.Repository || t.Merge.BaseBranch != p.BaseBranch || t.Identity != p.Identity || t.KeychainService != p.KeychainService || t.KeychainAccount != p.KeychainAccount || t.RequiredCheckPublisherID != p.CheckPublisherID || !samePublishers(t.RequiredCheckPublishers, p.CheckPublishers) || !sameStringSet(t.RequiredCheckNames, p.RequiredChecks) {
216: 		return errors.New("delivery.policy_binding_mismatch")
217: 	}
218: 	if !containsString(p.AuthorLogins, t.Authorization.Session.Author.GitHubLogin) || !containsString(p.ReviewerLogins, t.Authorization.Session.Reviewer.GitHubLogin) {
219: 		return errors.New("delivery.policy_actor_mismatch")
220: 	}
221: 	allowed := false
222: 	for _, prefix := range p.BranchPrefixes {
223: 		if strings.HasPrefix(t.Authorization.Session.Branch, prefix) {
224: 			allowed = true
225: 		}
226: 	}
227: 	if !allowed {
228: 		return errors.New("delivery.policy_branch_mismatch")
229: 	}
230: 	for _, path := range t.Lease.Paths {
231: 		if !deliveryPathAllowed(p.Paths, path) {
232: 			return errors.New("delivery.policy_path_mismatch")
233: 		}
234: 	}
235: 	if t.Release.Consumed || t.Release.IssuedAt.After(s.now()) || !t.Release.ExpiresAt.After(s.now()) || t.Release.ExpiresAt.After(p.ExpiresAt) || !t.Lease.ExpiresAt.After(s.now()) || t.Lease.ExpiresAt.After(p.ExpiresAt) {
236: 		return errors.New("delivery.release_expired")
237: 	}
238: 	return nil
239: }
240: func containsString(values []string, want string) bool {
241: 	for _, v := range values {
242: 		if v == want {
243: 			return true
244: 		}
245: 	}
246: 	return false
247: }
248: func (s DeliveryAuthorityStore) Validate(t DeliveryTransaction) error {
249: 	var r DeliveryReleaseRecord
250: 	id := transactionDigest(t)
251: 	if err := readEffectJSON(s.path("releases", id+".json"), &r); err != nil {
252: 		return errors.New("delivery_authority_unavailable")
253: 	}
254: 	if r.TransactionDigest != id || transactionDigest(r.Transaction) != id || r.AuthorizationReceiptID != t.Authorization.MergeReceipt.ReceiptID {
255: 		return errors.New("delivery.release_corrupt")
256: 	}
257: 	p, err := s.Policy(r.PolicyID)
258: 	if err != nil {
259: 		return err
260: 	}
261: 	return s.covers(p, t)
262: }
263: 
264: // Claim is permanent and keyed by authorization, not a caller's consumed bit.
265: // The exact transaction may resume; a second transaction cannot reuse release.
266: func (s DeliveryAuthorityStore) Claim(t DeliveryTransaction) error {
267: 	if err := s.Validate(t); err != nil {
268: 		return err
269: 	}
270: 	return queueJSON(s.path("consumed", t.Authorization.MergeReceipt.ReceiptID+".json"), map[string]string{"transaction_digest": transactionDigest(t)}, true)
271: }
272: func (s DeliveryAuthorityStore) Execute(ctx context.Context, t DeliveryTransaction) (map[string]any, error) {
273: 	if err := t.Validate(); err != nil {
274: 		return nil, err
275: 	}
276: 	if t.RuntimeRoot != s.Root {
277: 		return nil, errors.New("delivery.queue_runtime_root_mismatch")
278: 	}
279: 	// Historical submitted effects reconcile without minting fresh authority. A
280: 	// revoked/expired policy can prevent new effects but cannot erase old ones.
281: 	id := t.Authorization.MergeReceipt.ReceiptID + "-" + t.Prepare.Receipt.ReceiptID
282: 	effect, err := (DeliveryEffectStore{Root: s.Root}).Status(id)
283: 	recovering := err == nil && (effect.State == EffectSubmissionUncertain || effect.State == EffectMergeObserved)
284: 	if recovering {
285: 		var claim map[string]string
286: 		if readEffectJSON(s.path("consumed", t.Authorization.MergeReceipt.ReceiptID+".json"), &claim) != nil || claim["transaction_digest"] != transactionDigest(t) {
287: 			return nil, errors.New("delivery.recovery_authority_missing")
288: 		}
289: 	} else if err := s.Claim(t); err != nil {
290: 		return nil, err
291: 	}
292: 	p, err := s.PolicyForTransaction(t)
293: 	if err != nil && !recovering {
294: 		return nil, err
295: 	}
296: 	return executeTransaction(ctx, t, &p)
297: }
298: 
299: func (s DeliveryAuthorityStore) PolicyForTransaction(t DeliveryTransaction) (DeliveryPolicy, error) {
300: 	var r DeliveryReleaseRecord
301: 	if err := readEffectJSON(s.path("releases", transactionDigest(t)+".json"), &r); err != nil {
302: 		return DeliveryPolicy{}, err
303: 	}
304: 	return s.Policy(r.PolicyID)
305: }
`````

## source-snapshot/internal/delivery/server_lifecycle.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/delivery/server_lifecycle.go`

`````text
1: package delivery
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"fmt"
7: 	"os"
8: 	"path/filepath"
9: 	"strconv"
10: 	"time"
11: 
12: 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
13: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
14: )
15: 
16: // ServerLifecyclePolicy is private installed authority. Candidate configuration
17: // cannot select its own observer, publisher, source bounds or trusted template.
18: type ServerLifecyclePolicy struct {
19: 	Schema               string `json:"schema"`
20: 	ID                   string `json:"id"`
21: 	TemplatePlanID       string `json:"template_plan_id"`
22: 	TemplateDigest       string `json:"template_digest"`
23: 	PublisherPolicyID    string `json:"publisher_policy_id"`
24: 	PublisherDigest      string `json:"publisher_digest"`
25: 	FirstPipeline        int64  `json:"first_pipeline"`
26: 	MaxCandidates        int    `json:"max_candidates"`
27: 	MaxSourceBytes       int64  `json:"max_source_bytes"`
28: 	MaxRequests          int    `json:"max_requests"`
29: 	MaxStoredSourceBytes int64  `json:"max_stored_source_bytes"`
30: 	FetchTimeoutSeconds  int    `json:"fetch_timeout_seconds"`
31: }
32: 
33: func (p ServerLifecyclePolicy) validate() error {
34: 	if p.MaxRequests < 1 || p.MaxRequests > 10000 || p.MaxSourceBytes > 256<<20 || p.MaxStoredSourceBytes < p.MaxSourceBytes || p.MaxStoredSourceBytes > 4<<30 {
35: 		return errors.New("ci.server_lifecycle_storage_bounds_invalid")
36: 	}
37: 	if p.Schema != "zeo.server-lifecycle-policy/v1" || !authorityName(p.ID) || !authorityName(p.TemplatePlanID) || !authorityName(p.PublisherPolicyID) || !validDigest("sha256:"+p.TemplateDigest) || !validDigest("sha256:"+p.PublisherDigest) || p.FirstPipeline < 1 || p.MaxCandidates < 1 || p.MaxCandidates > 25 || p.MaxSourceBytes < 1 || p.MaxSourceBytes > 1<<30 || p.FetchTimeoutSeconds < 1 || p.FetchTimeoutSeconds > 600 {
38: 		return errors.New("ci.server_lifecycle_policy_invalid")
39: 	}
40: 	return nil
41: }
42: 
43: func InstallServerLifecycle(root string, p ServerLifecyclePolicy) error {
44: 	if err := seatprofile.ValidatePrivateDirectory(root); err != nil {
45: 		return err
46: 	}
47: 	if err := p.validate(); err != nil {
48: 		return err
49: 	}
50: 	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
51: 		return err
52: 	}
53: 	return queueJSON(filepath.Join(root, "server-ci", "policies", p.ID+".json"), p, true)
54: }
55: 
56: func serverLifecycleAuthorities(root string, p ServerLifecyclePolicy) (localci.Plan, DeliveryPolicy, error) {
57: 	plan, err := (localci.Store{Root: root}).Plan(p.TemplatePlanID)
58: 	if err != nil {
59: 		return plan, DeliveryPolicy{}, err
60: 	}
61: 	publisher, err := (DeliveryAuthorityStore{Root: root}).Policy(p.PublisherPolicyID)
62: 	if err != nil {
63: 		return plan, publisher, err
64: 	}
65: 	if plan.Server == nil || plan.Server.Source == nil || localci.Digest(plan) != p.TemplateDigest || localci.Digest(publisher) != p.PublisherDigest || publisher.Repository != plan.Repository || publisher.RepositoryPath != plan.RepositoryPath || publisher.BaseBranch != plan.Server.Source.TargetBranch {
66: 		return plan, publisher, errors.New("ci.server_lifecycle_authority_mismatch")
67: 	}
68: 	return plan, publisher, nil
69: }
70: 
71: type ServerLifecycleResult struct {
72: 	PullRequest int    `json:"pull_request"`
73: 	Head        string `json:"head"`
74: 	Base        string `json:"base"`
75: 	Pipeline    int64  `json:"pipeline,omitempty"`
76: 	RequestID   string `json:"request_id,omitempty"`
77: 	State       string `json:"state"`
78: 	Reason      string `json:"reason,omitempty"`
79: }
80: type ServerLifecycleReport struct {
81: 	PolicyID   string                  `json:"policy_id"`
82: 	At         time.Time               `json:"at"`
83: 	Candidates []ServerLifecycleResult `json:"candidates"`
84: }
85: type serverCandidate struct {
86: 	pull               int
87: 	head, base, branch string
88: }
89: 
90: func serverPipelineMatches(run localci.ServerPipeline, c serverCandidate, first int64) bool {
91: 	if run.Number < first || run.Commit != c.head {
92: 		return false
93: 	}
94: 	if run.Event == "push" || run.Event == "manual" {
95: 		return run.Ref == "refs/heads/"+c.branch
96: 	}
97: 	// Woodpecker's GitHub webhook reports the merge ref even when the
98: 	// pinned clone plugin checks out the exact PR head with merging disabled.
99: 	// Commit equality above and independent source/log checks still bind head.
100: 	prefix := "refs/pull/" + strconv.Itoa(c.pull) + "/"
101: 	return c.pull > 0 && run.Event == "pull_request" && (run.Ref == prefix+"head" || run.Ref == prefix+"merge")
102: }
103: 
104: // TickServerLifecycle is shared by the standing coordinator and the dedicated
105: // CI service command. Polling reconciles genuine webhook delivery and supported
106: // manual triggers; no actor acceptance harness participates in normal work.
107: func TickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
108: 	if !authorityName(id) {
109: 		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_policy_invalid")
110: 	}
111: 	hold := filepath.Join(root, "server-ci", "held", id+".json")
112: 	if _, err := os.Stat(hold); err == nil {
113: 		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_requires_retry")
114: 	} else if !os.IsNotExist(err) {
115: 		return ServerLifecycleReport{}, err
116: 	}
117: 	report, err := tickServerLifecycle(ctx, root, id)
118: 	if err != nil && ctx.Err() == nil {
119: 		if persistErr := queueJSON(hold, map[string]string{"state": "BLOCKED", "reason": err.Error()}, true); persistErr != nil {
120: 			return report, errors.Join(err, persistErr)
121: 		}
122: 	}
123: 	return report, err
124: }
125: 
126: func RetryServerLifecycle(root, id string) error {
127: 	if !authorityName(id) {
128: 		return errors.New("ci.server_lifecycle_policy_invalid")
129: 	}
130: 	var p ServerLifecyclePolicy
131: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
132: 		return err
133: 	}
134: 	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
135: 		return err
136: 	}
137: 	err := os.Remove(filepath.Join(root, "server-ci", "held", id+".json"))
138: 	if os.IsNotExist(err) {
139: 		return nil
140: 	}
141: 	return err
142: }
143: 
144: func ServerLifecycleIDs(root string) ([]string, error) {
145: 	entries, err := os.ReadDir(filepath.Join(root, "server-ci", "policies"))
146: 	if os.IsNotExist(err) {
147: 		return nil, nil
148: 	}
149: 	if err != nil {
150: 		return nil, err
151: 	}
152: 	ids := []string{}
153: 	for _, entry := range entries {
154: 		if entry.IsDir() || filepath.Ext(entry.Name()) != ".json" {
155: 			return nil, errors.New("ci.server_lifecycle_inventory_invalid")
156: 		}
157: 		ids = append(ids, entry.Name()[:len(entry.Name())-5])
158: 	}
159: 	return ids, nil
160: }
161: 
162: func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
163: 	report := ServerLifecycleReport{PolicyID: id, At: time.Now().UTC(), Candidates: []ServerLifecycleResult{}}
164: 	if !authorityName(id) {
165: 		return report, errors.New("ci.server_lifecycle_policy_invalid")
166: 	}
167: 	var policy ServerLifecyclePolicy
168: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
169: 		return report, err
170: 	}
171: 	if policy.ID != id || policy.validate() != nil {
172: 		return report, errors.New("ci.server_lifecycle_policy_invalid")
173: 	}
174: 	template, publisher, err := serverLifecycleAuthorities(root, policy)
175: 	if err != nil {
176: 		return report, err
177: 	}
178: 	store := localci.Store{Root: root}
179: 	// One admitted root owns discovery and initial publication. Separate roots
180: 	// must not be installed with competing authority for this repository.
181: 	unlock, err := store.LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
182: 	if err != nil {
183: 		return report, err
184: 	}
185: 	defer unlock()
186: 	client, err := OpenServerCIClient(ctx, publisher)
187: 	if err != nil {
188: 		return report, err
189: 	}
190: 	defer func() { client.Token = "" }()
191: 	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
192: 	if err != nil {
193: 		return report, err
194: 	}
195: 	runs, err := localci.ServerPipelines(ctx, template)
196: 	if err != nil {
197: 		return report, err
198: 	}
199: 	for _, candidate := range candidates {
200: 		if ctx.Err() != nil {
201: 			return report, ctx.Err()
202: 		}
203: 		result := processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
204: 		report.Candidates = append(report.Candidates, result)
205: 	}
206: 	err = queueJSON(filepath.Join(root, "server-ci", "reports", id+".json"), report, false)
207: 	return report, err
208: }
209: 
210: func stringRepeatZeroSHA() string { return "0000000000000000000000000000000000000000" }
211: 
212: func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy, limit int) ([]serverCandidate, error) {
213: 	target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
214: 	if err != nil {
215: 		return nil, err
216: 	}
217: 	ids, code := c.OpenPulls(ctx, p.Repository, p.BaseBranch)
218: 	if code != "" {
219: 		return nil, errors.New(code)
220: 	}
221: 	candidates := []serverCandidate{}
222: 	for _, id := range ids {
223: 		pull, code := c.pull(ctx, p.Repository, id)
224: 		if code != "" {
225: 			return nil, errors.New(code)
226: 		}
227: 		if pull.Number != id || pull.Merged || pull.Draft || pull.State != "open" || pull.Head.Repo.FullName != p.Repository || pull.Base.Ref != p.BaseBranch || !containsString(p.AuthorLogins, pull.User.Login) || !p.allowsBranch(pull.Head.Ref) {
228: 			continue
229: 		}
230: 		if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
231: 			return nil, errors.New("ci.github_source_observation_changed")
232: 		}
233: 		if len(candidates) >= limit {
234: 			return nil, errors.New("ci.server_candidate_limit")
235: 		}
236: 		candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
237: 	}
238: 	parent, err := c.serverParent(ctx, p.Repository, target)
239: 	if err != nil {
240: 		return nil, err
241: 	}
242: 	candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
243: 	return candidates, nil
244: }
245: 
246: func processServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, publisher DeliveryPolicy, client GitHubAppClient, candidate serverCandidate, runs []localci.ServerPipeline) ServerLifecycleResult {
247: 	result := ServerLifecycleResult{PullRequest: candidate.pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
248: 	var admittedPlan localci.Plan
249: 	var admittedRequest localci.Request
250: 	fail := func(err error) ServerLifecycleResult {
251: 		result.State = "BLOCKED"
252: 		result.Reason = err.Error()
253: 		if ctx.Err() == nil {
254: 			pendingPlan, pendingRequest := admittedPlan, admittedRequest
255: 			if pendingRequest.ID == "" {
256: 				// A refusal before source storage must also invalidate an old
257: 				// success. This is pending metadata, never an admitted receipt.
258: 				pendingPlan = template
259: 				server, source := *template.Server, *template.Server.Source
260: 				source.PullRequest = candidate.pull
261: 				server.Source, server.BaseSHA = &source, candidate.base
262: 				pendingPlan.Server = &server
263: 				pendingRequest = localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
264: 			}
265: 			if pendingErr := client.serverPending(ctx, localci.Store{Root: root}, pendingPlan, pendingRequest); pendingErr != nil {
266: 				result.Reason = errors.Join(err, pendingErr).Error()
267: 			}
268: 		}
269: 		return result
270: 	}
271: 	var selected localci.ServerPipeline
272: 	for _, run := range runs {
273: 		if serverPipelineMatches(run, candidate, policy.FirstPipeline) && run.Number > selected.Number {
274: 			selected = run
275: 		}
276: 	}
277: 	changedBase := false
278: 	if selected.Number > 0 {
279: 		requests, err := (localci.Store{Root: root}).Requests()
280: 		if err != nil {
281: 			return fail(err)
282: 		}
283: 		for _, request := range requests {
284: 			if request.Repository != template.Repository || request.HeadSHA != candidate.head || request.BaseSHA == candidate.base {
285: 				continue
286: 			}
287: 			prior, err := (localci.Store{Root: root}).Plan(request.PlanID)
288: 			if err != nil {
289: 				return fail(err)
290: 			}
291: 			if prior.Server != nil && prior.Server.Source != nil && prior.Server.Source.PullRequest == candidate.pull && prior.Server.Source.PipelineNumber == selected.Number {
292: 				changedBase = true
293: 			}
294: 		}
295: 	}
296: 	if selected.Number == 0 || changedBase {
297: 		// A normal main push is the admission event for main; absence cannot be
298: 		// replaced with an invented historical execution at service installation.
299: 		if candidate.pull == 0 {
300: 			result.Reason = "ci.server_main_execution_pending"
301: 			return result
302: 		}
303: 		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, "automatic")
304: 		if err != nil {
305: 			return fail(err)
306: 		}
307: 		result.Pipeline = number
308: 		result.Reason = "ci.server_execution_pending"
309: 		return result
310: 	}
311: 
312: 	result.Pipeline = selected.Number
313: 	plan := template
314: 	server := *template.Server
315: 	source := *template.Server.Source
316: 	server.Source = &source
317: 	plan.Server = &server
318: 	source.PullRequest = candidate.pull
319: 	source.PipelineNumber = selected.Number
320: 	server.BaseSHA = candidate.base
321: 	server.Event = selected.Event
322: 	server.Ref = selected.Ref
323: 	plan.ID = "server-" + localci.Digest(struct {
324: 		Policy, Head, Base string
325: 		Pipeline           int64
326: 	}{localci.Digest(policy), candidate.head, candidate.base, selected.Number})[:40]
327: 	store := localci.Store{Root: root}
328: 	if err := store.Install(plan); err != nil {
329: 		return fail(err)
330: 	}
331: 	// Freeze a source tuple before execution finishes, so a previous receipt
332: 	// cannot win the publication boundary while a new qualification is pending.
333: 	key := localci.Request{PlanID: plan.ID, PlanDigest: localci.Digest(plan), Repository: plan.Repository, HeadSHA: candidate.head, BaseSHA: candidate.base, Generation: "server"}
334: 	request, err := store.Request(key.Key())
335: 	if err != nil {
336: 		requests, err := store.Requests()
337: 		if err != nil {
338: 			return fail(err)
339: 		}
340: 		if len(requests) >= policy.MaxRequests {
341: 			return fail(errors.New("ci.server_request_capacity_refused"))
342: 		}
343: 		var used int64
344: 		for _, prior := range requests {
345: 			size, err := store.SourceSize(prior.ID)
346: 			if err != nil {
347: 				return fail(err)
348: 			}
349: 			used += size
350: 		}
351: 		if used > policy.MaxStoredSourceBytes-policy.MaxSourceBytes {
352: 			return fail(errors.New("ci.server_source_capacity_refused"))
353: 		}
354: 		bundle, cleanup, err := FreezeFleetSource(ctx, client, root, plan.Repository, candidate.head, candidate.base, policy.MaxSourceBytes, policy.FetchTimeoutSeconds)
355: 		if err != nil {
356: 			return fail(err)
357: 		}
358: 		defer cleanup()
359: 		file, err := os.Open(bundle)
360: 		if err != nil {
361: 			return fail(err)
362: 		}
363: 		request, err = store.PrepareFrozen(ctx, plan.ID, candidate.head, candidate.base, "server", file, policy.MaxSourceBytes)
364: 		file.Close()
365: 		if err != nil {
366: 			return fail(err)
367: 		}
368: 	}
369: 	result.RequestID = request.ID
370: 	admittedPlan, admittedRequest = plan, request
371: 	if err := client.validateServerSource(ctx, plan, request); err != nil {
372: 		return fail(err)
373: 	}
374: 	if selected.Status == "pending" || selected.Status == "running" {
375: 		if err := client.serverPending(ctx, store, plan, request); err != nil {
376: 			return fail(err)
377: 		}
378: 		result.Reason = "ci.server_execution_pending"
379: 		return result
380: 	}
381: 	if selected.Status != "success" && selected.Status != "failure" {
382: 		return fail(fmt.Errorf("ci.server_execution_%s", selected.Status))
383: 	}
384: 	receipt, err := store.ObserveServer(ctx, request.ID, server.CredentialFile, selected.Number)
385: 	if err != nil {
386: 		return fail(err)
387: 	}
388: 	// Re-observe even after a known publication: evidence alteration or target
389: 	// movement is never hidden by a local success marker.
390: 	publication, err := PublishCIReceipt(ctx, store, publisher, request.ID)
391: 	if err != nil {
392: 		return fail(err)
393: 	}
394: 	if err := RecordCIPublication(root, request.ID, publication); err != nil {
395: 		return fail(err)
396: 	}
397: 	result.State = receipt.State
398: 	return result
399: }
`````

## source-snapshot/internal/localci/worker_admission.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_admission.go`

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

## source-snapshot/internal/localci/worker_admission_host.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_admission_host.go`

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

## source-snapshot/internal/localci/worker_migration.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_migration.go`

`````text
1: package localci
2: 
3: import (
4: 	"context"
5: 	"errors"
6: 	"os"
7: 	"time"
8: )
9: 
10: type workerMigrationRecord struct {
11: 	Schema string `json:"schema"`
12: 	From   string `json:"from_policy_digest"`
13: 	To     string `json:"to_policy_digest"`
14: }
15: 
16: func (b *hostWorker) transitionSource() WorkerPolicy {
17: 	if b.previous != nil {
18: 		return *b.previous
19: 	}
20: 	return b.p
21: }
22: func (b *hostWorker) migrationPath() string {
23: 	return b.s.dir("workers", b.transitionSource().ID, "migrations", b.next.ID+".json")
24: }
25: func (b *hostWorker) migrationRecord() workerMigrationRecord {
26: 	return workerMigrationRecord{"zeo.worker-label-migration/v1", Digest(b.transitionSource()), Digest(*b.next)}
27: }
28: func (b *hostWorker) migrationRecorded() (bool, error) {
29: 	path := b.migrationPath()
30: 	if _, err := os.Lstat(path); os.IsNotExist(err) {
31: 		return false, nil
32: 	}
33: 	var record workerMigrationRecord
34: 	if err := read(path, &record); err != nil || record != b.migrationRecord() {
35: 		return false, errors.New("ci.worker_migration_record_mismatch")
36: 	}
37: 	return true, nil
38: }
39: 
40: // A label migration may only change the admission set and the exact labels
41: // line. Credential references, executable/unit/firewall pins, transport and
42: // resource limits must remain identical. Other input migration needs its own
43: // explicit implementation; it cannot inherit this permission.
44: func workerLabelMigrationBounded(from, to WorkerPolicy) bool {
45: 	normalized := to
46: 	normalized.ID = from.ID
47: 	normalized.Schema = from.Schema
48: 	normalized.Repository = from.Repository
49: 	normalized.RepositoryID = from.RepositoryID
50: 	normalized.Repositories = from.Repositories
51: 	normalized.Labels = from.Labels
52: 	normalized.EnvironmentSHA256 = from.EnvironmentSHA256
53: 	return Digest(normalized) == Digest(from)
54: }
55: 
56: func (b *hostWorker) preflightLabelMigration(ctx context.Context) error {
57: 	from, to := b.transitionSource(), *b.next
58: 	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
59: 		return errors.New("ci.worker_transition_migration_required")
60: 	}
61: 	recorded, err := b.migrationRecorded()
62: 	if err != nil {
63: 		return err
64: 	}
65: 	state, err := b.ssh(ctx, workerMigrationScript(from, to, false))
66: 	if err != nil {
67: 		return err
68: 	}
69: 	switch state {
70: 	case "outgoing":
71: 		if Digest(b.p) != Digest(from) {
72: 			return errors.New("ci.worker_migration_owner_input_mismatch")
73: 		}
74: 		b.transitionInputs = &from
75: 	case "incoming":
76: 		if !recorded {
77: 			return errors.New("ci.worker_migration_unrecorded_inputs")
78: 		}
79: 		b.transitionInputs = &to
80: 	default:
81: 		return errors.New("ci.worker_migration_observation_invalid")
82: 	}
83: 	return b.verifyWorkerInputs(ctx)
84: }
85: 
86: func (b *hostWorker) migrateEnvironment(ctx context.Context) error {
87: 	from, to := b.transitionSource(), *b.next
88: 	if from.Labels == to.Labels && from.EnvironmentSHA256 == to.EnvironmentSHA256 {
89: 		return nil
90: 	}
91: 	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
92: 		return errors.New("ci.worker_transition_migration_required")
93: 	}
94: 	// Immutable intent precedes the first guest write. It binds both policies,
95: 	// survives an uncertain SSH response, and is never removed on failure.
96: 	if err := write(b.migrationPath(), b.migrationRecord()); err != nil {
97: 		return err
98: 	}
99: 	state, err := b.ssh(ctx, workerMigrationScript(from, to, true))
100: 	if err != nil {
101: 		return err
102: 	}
103: 	if state != "incoming" {
104: 		return errors.New("ci.worker_migration_observation_invalid")
105: 	}
106: 	b.transitionInputs = &to
107: 	return b.verifyWorkerInputs(ctx)
108: }
109: 
110: // RegisterTransition observes an authenticated registration while scheduling
111: // stays paused. The temporary transport admits only checks that explicitly
112: // require the provider pause; stale labels are permitted only until the new
113: // heartbeat, and the final ordinary Check must see the incoming labels.
114: func (b *hostWorker) RegisterTransition(ctx context.Context) error {
115: 	return b.registerTransition(ctx, func(c context.Context) error { return b.check(c, true) }, b.OpenTransport)
116: }
117: func (b *hostWorker) registerTransition(ctx context.Context, registrationCheck func(context.Context) error, open func(context.Context, func(context.Context) error) error) error {
118: 	if err := b.pause(ctx, true); err != nil {
119: 		return err
120: 	}
121: 	if err := b.Prepare(ctx); err != nil {
122: 		return err
123: 	}
124: 	if err := registrationCheck(ctx); err != nil {
125: 		return err
126: 	}
127: 	if err := open(ctx, registrationCheck); err != nil {
128: 		return err
129: 	}
130: 	return b.awaitAuthentication(ctx)
131: }
132: 
133: // The one-shot transition never hands an open transport to an exited process.
134: // It finishes fenced and quiescent with the durable incoming claim retained.
135: // A separate reconcile/serve operation governs subsequent scheduling.
136: func (b *hostWorker) CloseTransition(ctx context.Context) error {
137: 	if err := b.Fence(ctx); err != nil {
138: 		return err
139: 	}
140: 	return b.Quiescent(ctx)
141: }
142: 
143: func (b *hostWorker) recordSuperseded(state WorkerAdmissionState) error {
144: 	if state.State != "TRANSITIONED" || b.previous == nil || b.previous.ID == b.p.ID {
145: 		return nil
146: 	}
147: 	old := *b.previous
148: 	record := WorkerAdmissionState{State: "SUPERSEDED", Reason: "SUPERSEDED-BY " + b.p.ID + " " + Digest(b.p), At: time.Now().UTC()}
149: 	oldBackend := &hostWorker{s: b.s, p: old}
150: 	return oldBackend.Record(context.Background(), record)
151: }
`````

## source-snapshot/internal/localci/worker_migration_guest.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_migration_guest.go`

`````text
1: package localci
2: 
3: import "strings"
4: 
5: // All environment bytes stay in the guest. The fixed GNU/Linux script changes
6: // one exact labels line and verifies both whole-file pins. Its output is a
7: // state word. No credential value enters command arguments or host output.
8: func workerMigrationScript(from, to WorkerPolicy, apply bool) string {
9: 	mode := "preview"
10: 	prefix := ""
11: 	if apply {
12: 		mode = "apply"
13: 		prefix = "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; test -z \"$(docker ps -q)\";\n"
14: 	}
15: 	args := []string{from.GuestRoot, from.EnvironmentSHA256, to.EnvironmentSHA256, from.Labels, to.Labels, mode}
16: 	for i := range args {
17: 		args[i] = workerQuote(args[i])
18: 	}
19: 	return prefix + "sudo /bin/sh -eu -c " + workerQuote(workerMigrationShell) + " zeo-migrate " + strings.Join(args, " ")
20: }
21: 
22: const workerMigrationShell = `
23: export LC_ALL=C
24: root=$1; before=$2; after=$3; old_labels=$4; new_labels=$5; mode=$6
25: path=$root/agent.env
26: # Canonical private venue; refuse links, aliases, special files and writable inputs.
27: test "$(realpath -e -- "$root")" = "$root"
28: test -d "$root"
29: check_file() {
30:     test ! -L "$path" && test -f "$path"
31:     test "$(stat -c %h -- "$path")" = 1
32:     perms=$(stat -c %a -- "$path")
33:     test "$((0$perms & 022))" = 0
34:     size=$(stat -c %s -- "$path")
35:     test "$size" -gt 0 && test "$size" -le 65536
36: }
37: identity() { stat -c '%d:%i:%s:%y:%z:%a:%u:%g:%h' -- "$path"; }
38: digest() { sha256sum -- "$1" | cut -d ' ' -f 1; }
39: check_file
40: original=$(identity)
41: actual=$(digest "$path")
42: # awk writes only into a hash pipe or a private same-directory temporary file.
43: # Complete target hashing refuses all unintended changes, including newline normalization.
44: transform() {
45:     awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
46:     /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41; $0=new }
47:     { print }
48:     END { if (count != 1) exit 42 }
49:     ' "$path"
50: }
51: if test "$actual" = "$after"; then
52:     awk -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
53:     /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != new) exit 41 }
54:     END { if (count != 1) exit 42 }
55:     ' "$path"
56:     check_file; test "$(identity)" = "$original"
57:     echo incoming
58:     exit 0
59: fi
60: test "$actual" = "$before"
61: # Check uniqueness separately so a failed producer cannot hide behind a pipeline.
62: awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" '
63: /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41 }
64: END { if (count != 1) exit 42 }
65: ' "$path"
66: test "$(transform | sha256sum | cut -d ' ' -f 1)" = "$after"
67: check_file; test "$(identity)" = "$original"
68: if test "$mode" = preview; then echo outgoing; exit 0; fi
69: test "$mode" = apply
70: umask 077
71: tmp=$(mktemp "$root/.zeo-agent-env-XXXXXX")
72: trap 'rm -f -- "$tmp"' EXIT HUP INT TERM
73: transform > "$tmp"
74: test "$(digest "$tmp")" = "$after"
75: # Preserve guest custody; sync before the atomic same-filesystem rename.
76: chown --reference="$path" -- "$tmp"
77: chmod --reference="$path" -- "$tmp"
78: sync -f "$tmp"
79: check_file; test "$(identity)" = "$original"
80: test "$(digest "$path")" = "$before"
81: mv -fT -- "$tmp" "$path"
82: sync -f "$root"
83: check_file; test "$(digest "$path")" = "$after"
84: echo incoming
85: `
`````

## source-snapshot/internal/localci/worker_transition.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_transition.go`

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

## source-snapshot/internal/localci/worker_transition_host.go

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_transition_host.go`

`````text
1: package localci
2: 
3: import (
4: 	"bytes"
5: 	"context"
6: 	"errors"
7: 	"os"
8: 	"path/filepath"
9: 	"time"
10: 
11: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
12: )
13: 
14: // replaceOwnerBlob atomically REWRITES an existing owner record in place
15: // (temp + rename + directory sync). It never deletes the record and refuses
16: // to create one: rewriting is only legal over a proven-ours claim, creation
17: // stays Claim's exclusive-create job.
18: func replaceOwnerBlob(path string, b []byte) error {
19: 	if len(b) > maxSourceBytes || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
20: 		return errors.New("ci.blob_unsafe")
21: 	}
22: 	if _, err := os.Lstat(path); err != nil {
23: 		return errors.New("ci.worker_owner_unreadable")
24: 	}
25: 	f, err := os.CreateTemp(filepath.Dir(path), ".ci-owner-*")
26: 	if err != nil {
27: 		return err
28: 	}
29: 	defer os.Remove(f.Name())
30: 	if _, err := f.Write(b); err != nil {
31: 		f.Close()
32: 		return err
33: 	}
34: 	if err := f.Sync(); err != nil {
35: 		f.Close()
36: 		return err
37: 	}
38: 	if err := f.Close(); err != nil {
39: 		return err
40: 	}
41: 	if err := os.Rename(f.Name(), path); err != nil {
42: 		return err
43: 	}
44: 	dir, err := os.Open(filepath.Dir(path))
45: 	if err != nil {
46: 		return err
47: 	}
48: 	defer dir.Close()
49: 	return dir.Sync()
50: }
51: 
52: // OwnershipCertain reports whether the durable owner record is EXACTLY this
53: // worker's own claim. An unreadable or mismatching record is UNCERTAIN or
54: // FOREIGN — never an error to be retried into, and never touched.
55: func (b *hostWorker) OwnershipCertain(context.Context) (bool, error) {
56: 	var old workerOwner
57: 	if err := read(b.ownerPath(), &old); err != nil {
58: 		return false, nil
59: 	}
60: 	return old == b.owner(), nil
61: }
62: 
63: // TransitionPreflight proves the installed guest inputs before any fence. A
64: // policy-only swap cannot migrate labels or executable inputs; refuse rather
65: // than stop the worker and discover that gap after rewriting its owner.
66: func (b *hostWorker) TransitionPreflight(ctx context.Context) error {
67: 	if b.next == nil {
68: 		return errors.New("ci.worker_transition_target_missing")
69: 	}
70: 	n := *b.next
71: 	if err := n.validate(); err != nil {
72: 		return err
73: 	}
74: 	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
75: 		return errors.New("ci.worker_transition_unbounded")
76: 	}
77: 	from := b.transitionSource()
78: 	if n.Labels != from.Labels || n.EnvironmentSHA256 != from.EnvironmentSHA256 || n.AgentSHA256 != from.AgentSHA256 || n.ServiceSHA256 != from.ServiceSHA256 || n.FirewallSHA256 != from.FirewallSHA256 {
79: 		return b.preflightLabelMigration(ctx)
80: 	}
81: 	if !workerLabelMigrationBounded(from, n) {
82: 		return errors.New("ci.worker_transition_unbounded")
83: 	}
84: 	return b.verifyWorkerInputs(ctx)
85: }
86: 
87: // ReplaceProfile performs the bounded v(N) -> v(N+1) swap while the caller
88: // (WorkerAdmission.Transition) has already fenced scheduling, proven our
89: // exact claim and proven set-wide quiescence. The venue identity is pinned:
90: // only the admission set and exact labels/environment pin may change. The owner record is
91: // atomically REWRITTEN to the incoming policy digest — the one global claim
92: // continues, it is never deleted or duplicated. Idempotent: re-running after
93: // a crash rewrites the same bytes and reinstalls the same immutable policy.
94: func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
95: 	if b.next == nil {
96: 		return errors.New("ci.worker_transition_target_missing")
97: 	}
98: 	n := *b.next
99: 	if err := n.validate(); err != nil {
100: 		return err
101: 	}
102: 	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
103: 		return errors.New("ci.worker_transition_unbounded")
104: 	}
105: 	certain, err := b.OwnershipCertain(ctx)
106: 	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
107: 	if err != nil || !certain {
108: 		return errors.New("ci.worker_foreign_ownership")
109: 	}
110: 	if b.migrateLabels {
111: 		if err := b.migrateEnvironment(ctx); err != nil {
112: 			return err
113: 		}
114: 	}
115: 	if err := b.s.InstallWorker(n); err != nil {
116: 		return err
117: 	}
118: 	raw := mustWorkerJSON(incoming)
119: 	var current workerOwner
120: 	if err := read(b.ownerPath(), &current); err != nil {
121: 		return errors.New("ci.worker_owner_unreadable")
122: 	}
123: 	if current != b.owner() && current != incoming {
124: 		return errors.New("ci.worker_foreign_ownership")
125: 	}
126: 	if current != incoming {
127: 		if err := replaceOwnerBlob(b.ownerPath(), raw); err != nil {
128: 			return err
129: 		}
130: 	} else if existing, err := readBlob(b.ownerPath(), maxSourceBytes); err != nil || !bytes.Equal(existing, raw) {
131: 		// Same logical owner but different bytes would be an ambiguous
132: 		// record; refuse rather than normalize someone else's write.
133: 		if err == nil {
134: 			err = errors.New("ci.worker_owner_unreadable")
135: 		}
136: 		return err
137: 	}
138: 	// From here the incoming policy IS the profile: the exact incoming
139: 	// revalidation (Check) that Transition runs next grades v(N+1).
140: 	b.p = n
141: 	return nil
142: }
143: 
144: // transitionAlreadySwapped is the interrupted-transition recovery predicate:
145: // the durable owner record already names the incoming policy, so a crash
146: // landed between the owner rewrite and completion and the re-run must
147: // continue UNDER the incoming policy rather than refuse it as foreign.
148: func transitionAlreadySwapped(ownerPath, root string, next WorkerPolicy) bool {
149: 	var old workerOwner
150: 	return read(ownerPath, &old) == nil && old == workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: root, PolicyDigest: Digest(next)}
151: }
152: 
153: // TransitionWorker replaces worker plan `id` with already-installed plan
154: // `nextID` under the full SOW43 invariant set enforced by
155: // WorkerAdmission.Transition. Recovery: if the durable owner record already
156: // names the incoming policy (a crash landed between the owner rewrite and
157: // completion), the transition re-runs UNDER the incoming policy — same one
158: // claim, idempotent completion, no new admission.
159: func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
160: 	return s.transitionWorker(ctx, id, nextID, false)
161: }
162: 
163: // TransitionWorkerLabels explicitly opts into the bounded guest label migration.
164: func (s Store) TransitionWorkerLabels(ctx context.Context, id, nextID string) error {
165: 	return s.transitionWorker(ctx, id, nextID, true)
166: }
167: func (s Store) transitionWorker(ctx context.Context, id, nextID string, migrate bool) error {
168: 	if id == nextID {
169: 		return errors.New("ci.worker_transition_target_invalid")
170: 	}
171: 	next, err := s.WorkerPolicy(nextID)
172: 	if err != nil {
173: 		return err
174: 	}
175: 	current, err := s.workerBackend(id)
176: 	if err != nil {
177: 		return err
178: 	}
179: 	defer func() { current.token = "" }()
180: 	current.next = &next
181: 	original := current.p
182: 	current.previous = &original
183: 	current.migrateLabels = migrate
184: 	if transitionAlreadySwapped(current.ownerPath(), s.Root, next) {
185: 		recovered, err := s.workerBackend(nextID)
186: 		if err != nil {
187: 			return err
188: 		}
189: 		defer func() { recovered.token = "" }()
190: 		recovered.next = &next
191: 		recovered.previous = &original
192: 		recovered.migrateLabels = migrate
193: 		return (WorkerAdmission{Backend: recovered, Interval: time.Second}).Transition(ctx)
194: 	}
195: 	return (WorkerAdmission{Backend: current, Interval: time.Second}).Transition(ctx)
196: }
`````

## review.sha256

Source: `/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/review.sha256`

`````text
1: 1865ec1f131a88c928e81d3a28d1d53c52b264afc29e2089af03c43fbecd9905  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/REVIEW.md
2: 7ea573a63d2d8c38ec7e1412e758cef7f3f2f47e1488169617f92f28ba04eb72  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/gate-plan.json
3: 9faa227c7387220ef8258f7a976fb9bff637402e02dda509fe3912d983c74199  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualify.sh
4: 3cb530273251cddb843f28468d819a067027fa7c6bce31a4fd2b15ba877329ec  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/receipt.json
5: 6a038f40202b5581bdfdd45491e1fb648180e7b9b6542155d3d93c9f68064c3d  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/verified-full-gate.log
6: 3b143837232763e27a47771ce66c4a3d2690e15c007c04f0abecc749c790ad50  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/clock-preflight.txt
7: 3b143837232763e27a47771ce66c4a3d2690e15c007c04f0abecc749c790ad50  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/attempt.xBsEQq/clock-after-gate.txt
8: 546f4369dad0e881488032cbdf9ef649a0763652d3a735ae08381569c9bb3f7f  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/build-info.txt
9: d83978d6278a4924048f4e2da7ba6aae7fdf2b831c3b151029b985338512da49  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/qualified/sha256.txt
10: cd462ddd3d75f9d659d9b257692fcc1ba3157342a74033a7554d378f8e5e9301  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/document-validation.log
11: a2dcb802329455d5a9121e70dda4cb4b72fe0470c8eda0661be0a2662d882f10  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-owner-before.json
12: daa63d30db24829d189184be53ccd09396f98b98181895dea724c20d99225e3a  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/installed-worker-digests.json
13: 722c58d8640a73767e8a4968f663316f1fda80c3718bc9fcc9f6673ebe138072  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-readonly.txt
14: 55362932b1c4ef7c84fee60f8b7ac6c3dcb73bf7bcdd1b77dd03d4ab958f80b6  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-clock-readonly.txt
15: f7b55afd40c6cc49335d77bd8e8962e5bd46ab639c048824e00c1f8254fb8235  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-clock-trace.py
16: e83230ff73a4d28d67dcd6e343b1e6fbee78c6b7378d4e692fe6be2594ce0502  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/worker-clock-trace.jsonl
17: 08fecc71bb5d3aaddb9c9954355e5bf938893c4cfdce6b69df4799511b849d6c  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/provider-readonly.txt
18: 4374fcd4b6f08be48700c27842412b6117e76ae95061deac26f20bf35aa37241  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/bootstrap-inventory.json
19: 426a97fdf722017f81ba35cb2f08c8b109bbf23773d3969d816f35e61eaa98b9  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/pr132-readback.json
20: 1c92527379ebee36703a978dce85dd269707a4e7b43fe5197507ad1563ade2b1  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/pr132-body.md
21: 26d74d4f1f045fad1437620e8f3c76a7fc93685e5c0e4c56e0760510608bde5a  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/launchd-validation.txt
22: 8b0fe3f24f4e9e1a5bb9631812a6d4842140b9b2d2580b37b732c4faf38b7b11  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/controller.plist
23: 1a544bdde9fa0f7e25c606ace3845f55f797750b7cbf877b45edff0293545859  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/lifecycle-policy.json
24: 96f90fb023dd791cfb300ee03cf85d3f6cb64d8202a538c49c45ce580e030296  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/publisher-policy.json
25: d288172eafb58233eb7cac8abccad25384736efcba0f01e6fc7a2a3d1510b9ad  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/server-plan.json
26: b752b82c06a03c639aa3bd6ea606f31902d1bf572866e0d569b134338a04e857  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker-v4.json
27: 87275657964547fd7ecf25fa055dc2b7b16d9212ee35f1373ed34bf2a7664c7e  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker-v5.json
28: 2fcb39ac0914af8924abf57ee7fb95c7fd6ff114e7cca347da56e8a0676052f6  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/documents/worker.plist
29: 8be980331d1f5c592952a6f056205262cfdb91a0528c8363cabd1f0b861a64ee  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/org.zeroemployee.zeo.ci.worker.canary.20260914.readback.txt
30: 12341ad107e79c0263abeeec8b0de822d17a4b381f9062c03ef2373316e977ff  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/org.zeroemployee.zeo.ci.worker.ducktyper.20260919.readback.txt
31: 0121b0b6e309a7d989ec91cb035bca9870fac8afafee6d59cd2197b9575f86cc  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/.woodpecker/runtime-go-v1.yml
32: a73c186cace873b557718acff6b800c7d1353c1f4d7ef4b59e9998a7aeb10725  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/cmd/zeo/ci_server.go
33: f6e81afd888affc865446b57c981218e8ab350c8b7f3d6e21acf93bcd9b3e057  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/cmd/zeo/ci_worker.go
34: f99a8f1f92cc28ad208920640f472447249e0e78eaeeb477a6b7fc486664df44  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/docs/acceptance/worker-v2-migration-20260920/review.md
35: 678ee3a4582dcc0acf5c350c85d49c20e015153804bc447e271becafba6b296e  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/delivery/authority_store.go
36: f5f0fab7cde531bef80c7e6e3bcfe4a4b9a2b4ee0f9c3996fc2b2eceefa1d300  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/delivery/server_lifecycle.go
37: ed617241826b42790ffb27ecbe3d884d693a43326d81c76419ff31f62f3fec40  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_admission.go
38: e6279ac2872aa4387d2c99b40bdd75ce429f826b71b050306b6935a8b3d76239  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_admission_host.go
39: dfce6e193280d8e0b027e7644171bf53c5fd699a3d5625d40b045c1078a4a845  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_migration.go
40: d48209e2f7f41731f43dcd0483f9fc5a8ec472fc81e073cee8dd658a3ac0cd55  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_migration_guest.go
41: ac1a1820faf701c18239d833c076311b2091294ac8211f4788e383cc84a3a7de  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_transition.go
42: b7010434741c2e74d1169cb6a26d06c54a8d767f58c05ab27ce06a03728a143f  /Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/source-snapshot/internal/localci/worker_transition_host.go
`````
