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
