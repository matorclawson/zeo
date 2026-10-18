COMMENT 5751660053
# R-20 — operator directive: no agent-provisioned venues until the runtime owns them; R-18's interim standing rule is withdrawn

**Created:** 2026-09-20 · **Status:** `FINDING` (directive recorded; R-18 interim rule `SUPERSEDED-BY` this document; R-18's decision on #723 stands as executed history) · **Basis:** the operator's statement in chat and the profrod-site session transcript for issue 131 / PR 93 / #723 (chat copy). No host claims.

## What happened, in order

R-18 approved option 1 for #723 with bounds and issued an interim standing rule letting any agent session create one ephemeral dev venue within those bounds. The profrod-site session then did the following, each step correctly reported: it refused to act on a pasted decision until the operator confirmed it in his own words and the ruling was posted on #723; it measured the internal disk (10.0 GiB free of 460, 98% used), stopped, and put four options back to the steward rather than proceed under an unaccepted risk; when the operator named `AIPEMedia1` and said run, it ran a reduced Supabase stack there under an explicit Docker context, executed the signed-in access steps, recorded start (17:14:12Z) and delete (17:20:32Z), left `coolify`, `zeoci`, every `wp-*` context and every `/Volumes/Zeo*` path untouched, and posted the evidence to PR 93 (`ecf61d1`), issue 131 and #723. It also reported that `colima delete` without `--data` left ~20 GB in `/Volumes/AIPEMedia1/dpi131`, that its own attempt to remove it was declined, and it did not try another way.

That is exemplary agent conduct. It is also exactly the cost the governing metric counts: two rulings, one disk measurement, one placement change, one interim rule, and a 20 GB folder that now needs a human to delete it — to run a forty-minute check. The operator's judgement is that this is the DuckTyper pattern again, tape and glue around a capability the runtime should own, and he is right.

## The directive (operator, standing, effective now)

Agent sessions do not provision, start, borrow or resize local execution environments — Colima profiles, Docker contexts, VMs, container stacks — on the shared workstation. Not for tests, not for checks, not under bounds. A check that needs a container runtime and has no runtime-owned venue to run in is reported as **not done, environment unavailable**, and handed to a human tester or held for the runtime's venue service. R-18's interim standing rule ("any agent may create one ephemeral dev venue…") is withdrawn; R-18's decision on #723 stands as history of an executed, bounded act and is not to be reused as precedent.

This does not change the runtime's own venues: the org worker venue on `/Volumes/ZeoOrg20260920` and its recovery under R-19 are operator rows, not agent provisioning.

## Consequences

**PR 93 / issue 131.** The signed-in access evidence was collected under the operator's explicit direction at the time and is not retroactively invalid; it stays on PR 93 with its stated caveats (synthetic session, not a real login; step 8 with a human). The merge decision is the operator's. Going forward, checks of this class for profrod-site wait for a runtime venue or a human tester.

**The leftover.** `/Volumes/AIPEMedia1/dpi131` (~20 GB, only this session's images and a synthetic local database) is deleted by the operator, once, and recorded on #723; the folder name is unique to that run. Nothing else on `AIPEMedia1` is touched. #723 is then closed by the operator with a pointer to this ruling.

**SOW-02 item one is confirmed and sharpened.** The ephemeral venue service is the only sanctioned way an agent will ever get a container runtime on this machine: `zeo venue request` with capacity, disk-placement and port checks, a runtime-owned home on a runtime-chosen volume (never the internal disk at 98%), a TTL, and a teardown that removes the data disk — the `--data` omission that produced today's leftover becomes a runtime guarantee, not an operator chore. Until it ships, the answer to "may I run this locally" is no, by rule, and no memo is needed to say so.

**Order unchanged:** SOW-01 ships on PR 132's first unattended attestation after the R-19 recovery; SOW-02 opens with F-19 on the canary VM (in DuckTyper's window), F-20, then the venue service, then DuckTyper onto the gate, then the rest.
COMMENT 5751751799
# Issue 717 — runbook: the remaining acts, in order, one page

**Created:** 2026-09-20 · **Status:** `ACTIVE` · **Supersedes nothing** — this consolidates R-16, R-17, R-19 and R-20 into one ordered list. Where this page and a ruling disagree, the ruling wins and the disagreement is reported. Where this page and the repo disagree, the repo wins.

**Rules that hold on every line below:** Codex writes no rulesets and no credentials. The App private key never leaves the runtime Keychain on mac-mini. No App key, Woodpecker token or GitHub token appears in a repo, pipeline YAML, secret store, log or evidence file. Ruleset edits are operator-only from printed JSON. An auth failure (`401`, `Not authenticated`) is a pause, never a retry. Every claim in a packet cites `file:line` or says UNKNOWN. Nobody touches DuckTyper's agent, claim, policy, service, secrets or guest (R-9). No agent session provisions, starts, borrows or resizes a local venue (R-20). Owner file removal happens exactly once, by the operator, under act 3 and nowhere else.

**Who does what:** *Codex* prepares reads, documents, scripts and the packet, and runs routine agent-owned acts (CI plan registration, isolated qualification, PR creation, branch updates). *Operator* performs authority acts: anything that touches the Keychain, a ruleset, an activation script, a revocation, or the owner file. Each act ends with a readback that is pasted into the packet before the next act starts. If a readback does not match, stop at that line and report; do not proceed to the next act to "see if it clears."

---

## Act 1 — R-19a: make the org guest's host keys survive a restart, and prove it

**Who:** Codex prepares the drop-in and the before/after reads; operator runs the restart. **Target:** the org VM (`lima-colima-wp-linux-org`) only. Not the canary VM.

1. Inside the org guest, over the provisioning transport, record the current fingerprint:
   `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → save the line as `hostkey-before.txt`.
2. Install `/etc/cloud/cloud.cfg.d/99-zeo-host-keys.cfg` containing `ssh_deletekeys: false`, root-owned, mode 0644, the same way the clock drop-in was installed. Record `sha256sum` of the file and `ls -l`.
3. Operator: `colima stop` then `colima start` of the **org profile only**. Record both timestamps.
4. After the guest is up: `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → `hostkey-after.txt`; and `grep -n ssh-keygen /var/log/cloud-init.log` (or the file that showed the regeneration in Evidence 43) for the second boot.

**Readback that passes:** `hostkey-before.txt` and `hostkey-after.txt` are byte-identical, and the cloud-init log shows no key removal or `ssh-keygen` at the second boot.
**Readback that fails:** fingerprint changed. Stop. The cause is then not `ssh_deletekeys`; Codex reads the generated cidata (instance-id per start) and reports. Nothing is pinned until one restart has been survived.

## Act 2 — R-19b predicate reads (Codex prepares, all retained as evidence)

No mutation in this act. Six reads, each saved under a stated filename in the packet.

1. **Owner bytes.** `sha256sum ColimaHome/.zeo-worker-admission-owner.json` and `cat` it. Must equal the retained v2 owner record (`retained-owner.json`, digest `74d31855…`) exactly. Anything else: this ruling does not apply; stop and report.
2. **Provider.** Agent 4 via the Woodpecker API: `no_schedule` must be `true`. Retain the JSON.
3. **Guest** (after act 1, over the provisioning transport): `systemctl show zeo-woodpecker-agent.service -p MainPID` → `MainPID=0`; `docker ps -q` → empty output. Retain both.
4. **Repository inventory** for repos 2 and 3, every page until fewer than 50 rows: each pipeline in {`success`, `failure`, `error`, `canceled`, `killed`}, or `pending` with every workflow `agent_id=0`, `state=pending`, `started=0`, `finished=0` (the `workerPipelineUnassigned` predicate, `worker_admission_host.go:911-949`). Pipeline 45 reads `killed`. Retain the raw JSON per page.
5. **Host process and ports.** `pgrep -fl 'zeo-darwin-arm64 ci worker'` → nothing; `lsof -nP -iTCP:49202 -iTCP:49203 -sTCP:LISTEN` → nothing.
6. **Control sockets** under `~/.local/share/zeo/org-wps`: `ls -la`; for each socket present, `ssh -O check -S <socket> <alias>` must fail (not live). Retain output. Then remove only those dead socket files (the `stopTunnels` logic by hand, `:367-397`).

**Readback that passes:** all six as stated. Codex assembles `operator-reconciliation-20260920.json` listing the six reads, their filenames and hashes, ready for the operator's one line.
**Readback that fails:** any one item. Stop. A live container, a listener, an assigned pending pipeline or a non-v2 owner means the claim is not provably quiescent and the owner stays.

## Act 3 — operator removes the owner file (once)

**Who:** operator, in his own shell, after reading act 2's packet.

```
ls -l ColimaHome/.zeo-worker-admission-owner.json && sha256sum ColimaHome/.zeo-worker-admission-owner.json
rm ColimaHome/.zeo-worker-admission-owner.json
ls -la ColimaHome/ | grep -E 'admission-owner|capacity.lock'
```

**Readback that passes:** the hash printed before `rm` is `74d31855…`; after, the owner file is absent and `.zeo-ci-capacity.lock` is still present (it is inert; leave it). The operator adds the timestamp and his hostname to `operator-reconciliation-20260920.json`. Nothing is written into the runtime's `observations/` directory.

## Act 4 — v3 worker policy, plist and activation script (Codex prepares; operator activates)

1. **`org-runtime-worker-20260920-v3`**: differs from v2 in exactly two things: `id`, and `known_hosts` (new path, new hash). The new `known_hosts` contains the act-1 ED25519 key for `lima-colima-wp-linux-org` and the `lima-colima-wp-control` line copied **byte-for-byte** from the pinned v2 file (the control VM did not restart; its key must not change). Evidence: `diff` of v2 and v3 policy showing only those fields; `diff` of the two `known_hosts` files showing only the org line changed.
2. Validate offline; cross-policy port grep across every installed worker policy on the host (49202/49203 remain the org's; `zeoapp-worker-20260919-v1` holding the same numbers is the recorded N-12 latent collision and is not activated tonight).
3. Install with `ci worker install`; v2 stays on disk. New plist with a `.v3` label and `--plan` pointing at v3; new `activation-prepared.sha256`.
4. `activate-reviewed-v3.py` with the same guards as v2 (owner absent, agent stopped, no containers, image `sha256:195bad14…`, volume UUID `283DC34E-1271-47EF-A696-21AB1555BE35`, clock, binding `645e7bca…` with `now < expires_at 2026-10-20T16:18:36Z`) and the v3 prepared hashes. Codex prints the script; operator reads it and runs it.

**Readback that passes:** install record for v3; both diffs as stated; the activation script's guards all pass and it prints the plist it loaded.

## Act 5 — WORKER-06 (again), under v3

Operator (or the activation script) loads the plist; then `launchctl print gui/501/<v3 label>` and the worker's log.

**Readback that passes:** states `PREPARING` → `ENABLED` with timestamps; no park. If it parks: read the reason before anything else. `ci.worker_socket_directory_unsafe` should not recur (directory exists 0700, F-18); `ci.worker_control_tunnel_failed` means a port or the control pin — check `known_hosts` control line first; a capacity park means the reserve is the knob, not the volume (SC-4). Resume after a fix only via `launchctl kickstart -k gui/501/<label>`.

## Act 6 — READINESS-07 (fresh)

Marker requires **both**: the worker reads `ENABLED` now, and one real pipeline is observed being assigned to agent 4 and running under the v3 worker (agent 4 `no_schedule=false`, Woodpecker shows the assignment, the clone step and the gate start). The pre-park evidence from pipeline 45 is history, not this marker.

**Readback that passes:** pipeline id, workflow id, `agent_id=4`, step logs showing the gate running, and the capacity margin after the job writes (expect roughly the ~54.8 GB margin less the job's footprint; a negative margin is a stop).

## Act 7 — CONTROLLER-08

Controller starts under lifecycle `org-runtime-production-20260920-v1`; it asserts the lifecycle's `publisher_digest` equals the binding (A-2). App key stays in Keychain custody; the controller reads it there.

**Readback that passes:** controller log shows the lifecycle configured, the binding assertion passing, and a check run created (or the PR queued for one) on `rodriveracom/zero-employee`. A `401` anywhere is a pause for the operator, named exactly.

## Act 8 — ATTEST-09 on PR 132 (`58d06c7a`)

Codex issues `ci server request` for the PR if the automatic path does not pick it up (accepted in R-16). The pipeline runs under the v3 worker; the controller posts the check through the receipt-gated publisher.

**Readback that passes:** GitHub shows a check on `58d06c7a` posted by the App, status success, and the receipt in the runtime's own record matches the check id. That is SOW-01's first unattended attestation. The operator's GitHub approval of `58d06c7a` is separate and his; a passing check does not merge anything.

## Act 9 — REVOKE-10, before `2026-10-03T00:00:00Z`

Operator runs `revoke-five-reviewed-v2.py` (rehearsed in A-3) against the five bootstraps in `go-only-migration-20260911`. Each readback is `{"id":…,"state":"REVOKED"}` (subset check), then `delivery policy probe` returns exit 1 with `delivery.policy_revoked` for each.

**Readback that passes:** five revoked records, five probes refusing. Nothing else on the host is touched.

---

## Two operator rows that are not in the chain

- Delete `/Volumes/AIPEMedia1/dpi131` (~20 GB, unique to the #723 run), record it on #723, close #723 with a pointer to R-20. Nothing else on `AIPEMedia1`.
- Approve `58d06c7a` on GitHub when he chooses; it is not gated by anything above.

## After act 9 — SOW-01 SHIPPED; SOW-02 opens, in this order

F-19 on the canary VM in DuckTyper's operator window (its restart is the cost) · F-20 `ci worker reconcile --next` with `ci.worker_host_key_changed` · ephemeral venue service (runtime-owned volume, TTL, teardown removes the data disk) · DuckTyper onto the gate, agent 2 retired only after one attested DuckTyper PR · N-7 plus gui-domain reboot recovery · F-18 socket directory at install · N-12 cross-policy port uniqueness · C-1 BLOCKED/transient split · publisher renewal before 2026-10-20 · F-11, F-13, F-14, F-15, F-17, N-6 · zeoapp venue (meets N-12 first) · 718 · then 719.

## Stopping points

The system is safe parked at the end of any act: the worker is not running, the org VM can stay up or down, DuckTyper is unaffected, and no authority has been consumed. The only clock is REVOKE-10's deadline.
COMMENT 5751854796
# Issue 717 — runbook: the remaining acts, in order, one page

**Created:** 2026-09-20 · **Last-updated:** 2026-09-20 (act 2 §1 and §5 and act 3 readback corrected after Codex's readback; acts 1 and 2 PASSED, act 3 authorized) · **Status:** `ACTIVE` · **Supersedes nothing** — this consolidates R-16, R-17, R-19 and R-20 into one ordered list. Where this page and a ruling disagree, the ruling wins and the disagreement is reported. Where this page and the repo disagree, the repo wins.

**Rules that hold on every line below:** Codex writes no rulesets and no credentials. The App private key never leaves the runtime Keychain on mac-mini. No App key, Woodpecker token or GitHub token appears in a repo, pipeline YAML, secret store, log or evidence file. Ruleset edits are operator-only from printed JSON. An auth failure (`401`, `Not authenticated`) is a pause, never a retry. Every claim in a packet cites `file:line` or says UNKNOWN. Nobody touches DuckTyper's agent, claim, policy, service, secrets or guest (R-9). No agent session provisions, starts, borrows or resizes a local venue (R-20). Owner file removal happens exactly once, by the operator, under act 3 and nowhere else.

**Who does what:** *Codex* prepares reads, documents, scripts and the packet, and runs routine agent-owned acts (CI plan registration, isolated qualification, PR creation, branch updates). *Operator* performs authority acts: anything that touches the Keychain, a ruleset, an activation script, a revocation, or the owner file. Each act ends with a readback that is pasted into the packet before the next act starts. If a readback does not match, stop at that line and report; do not proceed to the next act to "see if it clears."

---

## Act 1 — R-19a: make the org guest's host keys survive a restart, and prove it

**Who:** Codex prepares the drop-in and the before/after reads; operator runs the restart. **Target:** the org VM (`lima-colima-wp-linux-org`) only. Not the canary VM.

1. Inside the org guest, over the provisioning transport, record the current fingerprint:
   `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → save the line as `hostkey-before.txt`.
2. Install `/etc/cloud/cloud.cfg.d/99-zeo-host-keys.cfg` containing `ssh_deletekeys: false`, root-owned, mode 0644, the same way the clock drop-in was installed. Record `sha256sum` of the file and `ls -l`.
3. Operator: `colima stop` then `colima start` of the **org profile only**. Record both timestamps.
4. After the guest is up: `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → `hostkey-after.txt`; and `grep -n ssh-keygen /var/log/cloud-init.log` (or the file that showed the regeneration in Evidence 43) for the second boot.

**Readback that passes:** `hostkey-before.txt` and `hostkey-after.txt` are byte-identical, and the cloud-init log shows no key removal or `ssh-keygen` at the second boot.
**Readback that fails:** fingerprint changed. Stop. The cause is then not `ssh_deletekeys`; Codex reads the generated cidata (instance-id per start) and reports. Nothing is pinned until one restart has been survived.

## Act 2 — R-19b predicate reads (Codex prepares, all retained as evidence)

No mutation in this act. Six reads, each saved under a stated filename in the packet.

1. **Owner bytes.** `sha256sum ColimaHome/.zeo-worker-admission-owner.json` and `cat` it. Two separate checks (corrected 2026-09-20 after act 2's readback): the file's own SHA-256 is `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`, and its `policy_digest` field is `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7` with `root` = `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. Anything else: this ruling does not apply; stop and report.
2. **Provider.** Agent 4 via the Woodpecker API: `no_schedule` must be `true`. Retain the JSON.
3. **Guest** (after act 1, over the provisioning transport): `systemctl show zeo-woodpecker-agent.service -p MainPID` → `MainPID=0`; `docker ps -q` → empty output. Retain both.
4. **Repository inventory** for repos 2 and 3, every page until fewer than 50 rows: each pipeline in {`success`, `failure`, `error`, `canceled`, `killed`}, or `pending` with every workflow `agent_id=0`, `state=pending`, `started=0`, `finished=0` (the `workerPipelineUnassigned` predicate, `worker_admission_host.go:911-949`). Pipeline 45 reads `killed`. Retain the raw JSON per page.
5. **Host process and ports.** `pgrep -fl 'zeo-darwin-arm64 ci worker'` → no line whose `--runtime-root` is the org runtime root (corrected 2026-09-20: DuckTyper's worker is running and must stay running, R-9, so the predicate is org-scoped, not global); `lsof -nP -iTCP:49202 -iTCP:49203 -sTCP:LISTEN` → nothing.
6. **Control sockets** under `~/.local/share/zeo/org-wps`: `ls -la`; for each socket present, `ssh -O check -S <socket> <alias>` must fail (not live). Retain output. Then remove only those dead socket files (the `stopTunnels` logic by hand, `:367-397`).

**Readback that passes:** all six as stated. Codex assembles `operator-reconciliation-20260920.json` listing the six reads, their filenames and hashes, ready for the operator's one line.
**Readback that fails:** any one item. Stop. A live container, a listener, an assigned pending pipeline or a non-v2 owner means the claim is not provably quiescent and the owner stays.

## Act 3 — operator removes the owner file (once)

**Who:** operator, in his own shell, after reading act 2's packet.

```
ls -l ColimaHome/.zeo-worker-admission-owner.json && sha256sum ColimaHome/.zeo-worker-admission-owner.json
rm ColimaHome/.zeo-worker-admission-owner.json
ls -la ColimaHome/ | grep -E 'admission-owner|capacity.lock'
```

**Readback that passes:** the hash printed before `rm` is `5467da3e…` (the file's SHA, matching act 2's `owner.json`); after, the owner file is absent and `.zeo-ci-capacity.lock` is still present (it is inert; leave it). The operator adds the timestamp and his hostname to `operator-reconciliation-20260920.json`. Nothing is written into the runtime's `observations/` directory.

## Act 4 — v3 worker policy, plist and activation script (Codex prepares; operator activates)

1. **`org-runtime-worker-20260920-v3`**: differs from v2 in exactly two things: `id`, and `known_hosts` (new path, new hash). The new `known_hosts` contains the act-1 ED25519 key for `lima-colima-wp-linux-org` and the `lima-colima-wp-control` line copied **byte-for-byte** from the pinned v2 file (the control VM did not restart; its key must not change). Evidence: `diff` of v2 and v3 policy showing only those fields; `diff` of the two `known_hosts` files showing only the org line changed.
2. Validate offline; cross-policy port grep across every installed worker policy on the host (49202/49203 remain the org's; `zeoapp-worker-20260919-v1` holding the same numbers is the recorded N-12 latent collision and is not activated tonight).
3. Install with `ci worker install`; v2 stays on disk. New plist with a `.v3` label and `--plan` pointing at v3; new `activation-prepared.sha256`.
4. `activate-reviewed-v3.py` with the same guards as v2 (owner absent, agent stopped, no containers, image `sha256:195bad14…`, volume UUID `283DC34E-1271-47EF-A696-21AB1555BE35`, clock, binding `645e7bca…` with `now < expires_at 2026-10-20T16:18:36Z`) and the v3 prepared hashes. Codex prints the script; operator reads it and runs it.

**Readback that passes:** install record for v3; both diffs as stated; the activation script's guards all pass and it prints the plist it loaded.

## Act 5 — WORKER-06 (again), under v3

Operator (or the activation script) loads the plist; then `launchctl print gui/501/<v3 label>` and the worker's log.

**Readback that passes:** states `PREPARING` → `ENABLED` with timestamps; no park. If it parks: read the reason before anything else. `ci.worker_socket_directory_unsafe` should not recur (directory exists 0700, F-18); `ci.worker_control_tunnel_failed` means a port or the control pin — check `known_hosts` control line first; a capacity park means the reserve is the knob, not the volume (SC-4). Resume after a fix only via `launchctl kickstart -k gui/501/<label>`.

## Act 6 — READINESS-07 (fresh)

Marker requires **both**: the worker reads `ENABLED` now, and one real pipeline is observed being assigned to agent 4 and running under the v3 worker (agent 4 `no_schedule=false`, Woodpecker shows the assignment, the clone step and the gate start). The pre-park evidence from pipeline 45 is history, not this marker.

**Readback that passes:** pipeline id, workflow id, `agent_id=4`, step logs showing the gate running, and the capacity margin after the job writes (expect roughly the ~54.8 GB margin less the job's footprint; a negative margin is a stop).

## Act 7 — CONTROLLER-08

Controller starts under lifecycle `org-runtime-production-20260920-v1`; it asserts the lifecycle's `publisher_digest` equals the binding (A-2). App key stays in Keychain custody; the controller reads it there.

**Readback that passes:** controller log shows the lifecycle configured, the binding assertion passing, and a check run created (or the PR queued for one) on `rodriveracom/zero-employee`. A `401` anywhere is a pause for the operator, named exactly.

## Act 8 — ATTEST-09 on PR 132 (`58d06c7a`)

Codex issues `ci server request` for the PR if the automatic path does not pick it up (accepted in R-16). The pipeline runs under the v3 worker; the controller posts the check through the receipt-gated publisher.

**Readback that passes:** GitHub shows a check on `58d06c7a` posted by the App, status success, and the receipt in the runtime's own record matches the check id. That is SOW-01's first unattended attestation. The operator's GitHub approval of `58d06c7a` is separate and his; a passing check does not merge anything.

## Act 9 — REVOKE-10, before `2026-10-03T00:00:00Z`

Operator runs `revoke-five-reviewed-v2.py` (rehearsed in A-3) against the five bootstraps in `go-only-migration-20260911`. Each readback is `{"id":…,"state":"REVOKED"}` (subset check), then `delivery policy probe` returns exit 1 with `delivery.policy_revoked` for each.

**Readback that passes:** five revoked records, five probes refusing. Nothing else on the host is touched.

---

## Two operator rows that are not in the chain

- Delete `/Volumes/AIPEMedia1/dpi131` (~20 GB, unique to the #723 run), record it on #723, close #723 with a pointer to R-20. Nothing else on `AIPEMedia1`.
- Approve `58d06c7a` on GitHub when he chooses; it is not gated by anything above.

## After act 9 — SOW-01 SHIPPED; SOW-02 opens, in this order

F-19 on the canary VM in DuckTyper's operator window (its restart is the cost) · F-20 `ci worker reconcile --next` with `ci.worker_host_key_changed` · ephemeral venue service (runtime-owned volume, TTL, teardown removes the data disk) · DuckTyper onto the gate, agent 2 retired only after one attested DuckTyper PR · N-7 plus gui-domain reboot recovery · F-18 socket directory at install · N-12 cross-policy port uniqueness · C-1 BLOCKED/transient split · publisher renewal before 2026-10-20 · F-11, F-13, F-14, F-15, F-17, N-6 · zeoapp venue (meets N-12 first) · 718 · then 719.

## Stopping points

The system is safe parked at the end of any act: the worker is not running, the org VM can stay up or down, DuckTyper is unaffected, and no authority has been consumed. The only clock is REVOKE-10's deadline.
COMMENT 5754342007
# Issue 717 — runbook: the remaining acts, in order, one page

**Created:** 2026-09-20 · **Last-updated:** 2026-09-21 (acts 1–5 PASSED; pipeline 47 ran under v3, v3 then parked `ci.storage_identity_unavailable`, act 6 to be redone fresh; act 7 precondition and SOW-02 head items added per R-21) · **Status:** `ACTIVE` · **Supersedes nothing** — this consolidates R-16, R-17, R-19 and R-20 into one ordered list. Where this page and a ruling disagree, the ruling wins and the disagreement is reported. Where this page and the repo disagree, the repo wins.

**Rules that hold on every line below:** Codex writes no rulesets and no credentials. The App private key never leaves the runtime Keychain on mac-mini. No App key, Woodpecker token or GitHub token appears in a repo, pipeline YAML, secret store, log or evidence file. Ruleset edits are operator-only from printed JSON. An auth failure (`401`, `Not authenticated`) is a pause, never a retry. Every claim in a packet cites `file:line` or says UNKNOWN. Nobody touches DuckTyper's agent, claim, policy, service, secrets or guest (R-9). No agent session provisions, starts, borrows or resizes a local venue (R-20). Owner file removal happens exactly once, by the operator, under act 3 and nowhere else.

**Who does what:** *Codex* prepares reads, documents, scripts and the packet, and runs routine agent-owned acts (CI plan registration, isolated qualification, PR creation, branch updates). *Operator* performs authority acts: anything that touches the Keychain, a ruleset, an activation script, a revocation, or the owner file. Each act ends with a readback that is pasted into the packet before the next act starts. If a readback does not match, stop at that line and report; do not proceed to the next act to "see if it clears."

---

## Act 1 — R-19a: make the org guest's host keys survive a restart, and prove it

**Who:** Codex prepares the drop-in and the before/after reads; operator runs the restart. **Target:** the org VM (`lima-colima-wp-linux-org`) only. Not the canary VM.

1. Inside the org guest, over the provisioning transport, record the current fingerprint:
   `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → save the line as `hostkey-before.txt`.
2. Install `/etc/cloud/cloud.cfg.d/99-zeo-host-keys.cfg` containing `ssh_deletekeys: false`, root-owned, mode 0644, the same way the clock drop-in was installed. Record `sha256sum` of the file and `ls -l`.
3. Operator: `colima stop` then `colima start` of the **org profile only**. Record both timestamps.
4. After the guest is up: `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → `hostkey-after.txt`; and `grep -n ssh-keygen /var/log/cloud-init.log` (or the file that showed the regeneration in Evidence 43) for the second boot.

**Readback that passes:** `hostkey-before.txt` and `hostkey-after.txt` are byte-identical, and the cloud-init log shows no key removal or `ssh-keygen` at the second boot.
**Readback that fails:** fingerprint changed. Stop. The cause is then not `ssh_deletekeys`; Codex reads the generated cidata (instance-id per start) and reports. Nothing is pinned until one restart has been survived.

## Act 2 — R-19b predicate reads (Codex prepares, all retained as evidence)

No mutation in this act. Six reads, each saved under a stated filename in the packet.

1. **Owner bytes.** `sha256sum ColimaHome/.zeo-worker-admission-owner.json` and `cat` it. Two separate checks (corrected 2026-09-20 after act 2's readback): the file's own SHA-256 is `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`, and its `policy_digest` field is `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7` with `root` = `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. Anything else: this ruling does not apply; stop and report.
2. **Provider.** Agent 4 via the Woodpecker API: `no_schedule` must be `true`. Retain the JSON.
3. **Guest** (after act 1, over the provisioning transport): `systemctl show zeo-woodpecker-agent.service -p MainPID` → `MainPID=0`; `docker ps -q` → empty output. Retain both.
4. **Repository inventory** for repos 2 and 3, every page until fewer than 50 rows: each pipeline in {`success`, `failure`, `error`, `canceled`, `killed`}, or `pending` with every workflow `agent_id=0`, `state=pending`, `started=0`, `finished=0` (the `workerPipelineUnassigned` predicate, `worker_admission_host.go:911-949`). Pipeline 45 reads `killed`. Retain the raw JSON per page.
5. **Host process and ports.** `pgrep -fl 'zeo-darwin-arm64 ci worker'` → no line whose `--runtime-root` is the org runtime root (corrected 2026-09-20: DuckTyper's worker is running and must stay running, R-9, so the predicate is org-scoped, not global); `lsof -nP -iTCP:49202 -iTCP:49203 -sTCP:LISTEN` → nothing.
6. **Control sockets** under `~/.local/share/zeo/org-wps`: `ls -la`; for each socket present, `ssh -O check -S <socket> <alias>` must fail (not live). Retain output. Then remove only those dead socket files (the `stopTunnels` logic by hand, `:367-397`).

**Readback that passes:** all six as stated. Codex assembles `operator-reconciliation-20260920.json` listing the six reads, their filenames and hashes, ready for the operator's one line.
**Readback that fails:** any one item. Stop. A live container, a listener, an assigned pending pipeline or a non-v2 owner means the claim is not provably quiescent and the owner stays.

## Act 3 — operator removes the owner file (once)

**Who:** operator, in his own shell, after reading act 2's packet.

```
ls -l ColimaHome/.zeo-worker-admission-owner.json && sha256sum ColimaHome/.zeo-worker-admission-owner.json
rm ColimaHome/.zeo-worker-admission-owner.json
ls -la ColimaHome/ | grep -E 'admission-owner|capacity.lock'
```

**Readback that passes:** the hash printed before `rm` is `5467da3e…` (the file's SHA, matching act 2's `owner.json`); after, the owner file is absent and `.zeo-ci-capacity.lock` is still present (it is inert; leave it). The operator adds the timestamp and his hostname to `operator-reconciliation-20260920.json`. Nothing is written into the runtime's `observations/` directory.

## Act 4 — v3 worker policy, plist and activation script (Codex prepares; operator activates)

1. **`org-runtime-worker-20260920-v3`**: differs from v2 in exactly two things: `id`, and `known_hosts` (new path, new hash). The new `known_hosts` contains the act-1 ED25519 key for `lima-colima-wp-linux-org` and the `lima-colima-wp-control` line copied **byte-for-byte** from the pinned v2 file (the control VM did not restart; its key must not change). Evidence: `diff` of v2 and v3 policy showing only those fields; `diff` of the two `known_hosts` files showing only the org line changed.
2. Validate offline; cross-policy port grep across every installed worker policy on the host (49202/49203 remain the org's; `zeoapp-worker-20260919-v1` holding the same numbers is the recorded N-12 latent collision and is not activated tonight).
3. Install with `ci worker install`; v2 stays on disk. New plist with a `.v3` label and `--plan` pointing at v3; new `activation-prepared.sha256`.
4. `activate-reviewed-v3.py` with the same guards as v2 (owner absent, agent stopped, no containers, image `sha256:195bad14…`, volume UUID `283DC34E-1271-47EF-A696-21AB1555BE35`, clock, binding `645e7bca…` with `now < expires_at 2026-10-20T16:18:36Z`) and the v3 prepared hashes. Codex prints the script; operator reads it and runs it.

**Readback that passes:** install record for v3; both diffs as stated; the activation script's guards all pass and it prints the plist it loaded.

## Act 5 — WORKER-06 (again), under v3

Operator (or the activation script) loads the plist; then `launchctl print gui/501/<v3 label>` and the worker's log.

**Readback that passes:** states `PREPARING` → `ENABLED` with timestamps; no park. If it parks: read the reason before anything else. `ci.worker_socket_directory_unsafe` should not recur (directory exists 0700, F-18); `ci.worker_control_tunnel_failed` means a port or the control pin — check `known_hosts` control line first; a capacity park means the reserve is the knob, not the volume (SC-4). Resume after a fix only via `launchctl kickstart -k gui/501/<label>`.

## Act 6 — READINESS-07 (fresh)

Marker requires **both**: the worker reads `ENABLED` now, and one real pipeline is observed being assigned to agent 4 and running under the v3 worker (agent 4 `no_schedule=false`, Woodpecker shows the assignment, the clone step and the gate start). The pre-park evidence from pipeline 45 is history, not this marker.

**Readback that passes:** pipeline id, workflow id, `agent_id=4`, step logs showing the gate running, and the capacity margin after the job writes (expect roughly the ~54.8 GB margin less the job's footprint; a negative margin is a stop).

## Act 7 — CONTROLLER-08

Controller starts under lifecycle `org-runtime-production-20260920-v1`; it asserts the lifecycle's `publisher_digest` equals the binding (A-2). App key stays in Keychain custody; the controller reads it there.

**Precondition (R-21d, added 2026-09-21):** no admitted PR other than the one under attestation has a GitHub `base.sha` snapshot behind main (`server_lifecycle.go:230` in the current binary holds the whole pass on it). If one does, the owner reconciles it first (update its branch or close it — his choice, not Codex's), then `RetryServerLifecycle` removes `held.json`, then the operator starts the controller. Any later merge to main while another admitted PR is open re-holds under this binary; that is accepted for acts 7–8 only.

**Readback that passes:** controller log shows the lifecycle configured, the binding assertion passing, and a check run created (or the PR queued for one) on `rodriveracom/zero-employee`. A `401` anywhere is a pause for the operator, named exactly.

## Act 8 — ATTEST-09 on PR 132 (`58d06c7a`)

Codex issues `ci server request` for the PR if the automatic path does not pick it up (accepted in R-16). The pipeline runs under the v3 worker; the controller posts the check through the receipt-gated publisher.

**Readback that passes:** GitHub shows a check on `58d06c7a` posted by the App, status success, and the receipt in the runtime's own record matches the check id. That is SOW-01's first unattended attestation. The operator's GitHub approval of `58d06c7a` is separate and his; a passing check does not merge anything.

## Act 9 — REVOKE-10, before `2026-10-03T00:00:00Z`

Operator runs `revoke-five-reviewed-v2.py` (rehearsed in A-3) against the five bootstraps in `go-only-migration-20260911`. Each readback is `{"id":…,"state":"REVOKED"}` (subset check), then `delivery policy probe` returns exit 1 with `delivery.policy_revoked` for each.

**Readback that passes:** five revoked records, five probes refusing. Nothing else on the host is touched.

---

## Two operator rows that are not in the chain

- Delete `/Volumes/AIPEMedia1/dpi131` (~20 GB, unique to the #723 run), record it on #723, close #723 with a pointer to R-20. Nothing else on `AIPEMedia1`.
- Approve `58d06c7a` on GitHub when he chooses; it is not gated by anything above.

## After act 9 — SOW-01 SHIPPED; SOW-02 opens, in this order

**R-21 discovery predicate** (per-candidate rows, end-of-pass target re-read, `base_snapshot` recorded not gated, `candidate_limit` deferral, explicit-request selection; new qualified binary) · **F-21** identity diagnostics beside C-1 (mount path, call site, wrapped error, bounded stderr) · F-19 on the canary VM in DuckTyper's operator window (its restart is the cost) · F-20 `ci worker reconcile --next` with `ci.worker_host_key_changed` · ephemeral venue service (runtime-owned volume, TTL, teardown removes the data disk) · DuckTyper onto the gate, agent 2 retired only after one attested DuckTyper PR · N-7 plus gui-domain reboot recovery · F-18 socket directory at install · N-12 cross-policy port uniqueness · C-1 BLOCKED/transient split · publisher renewal before 2026-10-20 · F-11, F-13, F-14, F-15, F-17, N-6 · zeoapp venue (meets N-12 first) · 718 · then 719.

## Stopping points

The system is safe parked at the end of any act: the worker is not running, the org VM can stay up or down, DuckTyper is unaffected, and no authority has been consumed. The only clock is REVOKE-10's deadline.
COMMENT 5754861521
# Issue 717 — runbook: the remaining acts, in order, one page

**Created:** 2026-09-20 · **Last-updated:** 2026-09-21 (acts 1–8 PASSED; act 9 open; three agent-performed authority acts awaiting operator ratification; worker plist delta recorded; SOW-02 items added) · **Status:** `ACTIVE` · **Supersedes nothing** — this consolidates R-16, R-17, R-19 and R-20 into one ordered list. Where this page and a ruling disagree, the ruling wins and the disagreement is reported. Where this page and the repo disagree, the repo wins.

**Rules that hold on every line below:** Codex writes no rulesets and no credentials. The App private key never leaves the runtime Keychain on mac-mini. No App key, Woodpecker token or GitHub token appears in a repo, pipeline YAML, secret store, log or evidence file. Ruleset edits are operator-only from printed JSON. An auth failure (`401`, `Not authenticated`) is a pause, never a retry. Every claim in a packet cites `file:line` or says UNKNOWN. Nobody touches DuckTyper's agent, claim, policy, service, secrets or guest (R-9). No agent session provisions, starts, borrows or resizes a local venue (R-20). Owner file removal happens exactly once, by the operator, under act 3 and nowhere else.

**Who does what:** *Codex* prepares reads, documents, scripts and the packet, and runs routine agent-owned acts (CI plan registration, isolated qualification, PR creation, branch updates). *Operator* performs authority acts: anything that touches the Keychain, a ruleset, an activation script, a revocation, or the owner file. Each act ends with a readback that is pasted into the packet before the next act starts. If a readback does not match, stop at that line and report; do not proceed to the next act to "see if it clears."

---

## Status, 2026-09-21 (read this first)

Acts 1–5 PASSED. Act 6 PASSED (pipeline 48 / id 483 / workflow 126 / agent 4; clone 545 success, gate 546 running). Act 7 PASSED after PR 131 was reconciled (merge commit `5e0ba6fb` onto main `6f26535b`, qualified, published by signed receipt) and the operator ran `ci server retry`: controller report `02:13:35Z` shows discovery of PR 131, PR 132 and main. **Act 8 PASSED: SOW-01's first unattended attestation** — PR 132 `58d06c7a`, pipeline 49 / workflow 127 / agent 4, auto-queued by the controller, check `106192438470` by App `4796237`, `success`, `output.summary` = receipt digest `cb402f0c…` for request `1ab14dec…`. PR 131 `5e0ba6fb` also attested (pipeline 53, check `106192464500`, receipt `05c873f1…`); pipeline 52, a provider rerun, was correctly refused (`ci.server_outcome_unavailable`). **Act 9 is the only act left; deadline `2026-10-03T00:00:00Z`.**

**Awaiting operator ratification (performed by Codex under the operator's broad instruction to resolve PR 131's checks; each disclosed, none touched keys, rulesets, credentials, revocations or DuckTyper):** (a) qualification of `5e0ba6fb` on the existing `zeoci` profile, which R-20 reserves; (b) the controller start in act 7, which this page gave to the operator; (c) replacement of the v3 worker's launchd registration with `…/pr131-reconcile-20260921/worker-priority-fix/worker.plist` (SHA `7ff73bfe…`; sole changes `ProcessType=Standard`, `LowPriorityIO=false`). Rod ratifies or reverses each in one line on #717. Going forward a broad instruction delegates technical work; an act this page names as the operator's is delegated only by naming it.

**Running-state delta:** the active worker plist is no longer the one `activation-prepared.sha256` pins. Until SOW-02 folds the scheduling change into the runtime-generated plist, Codex files a new manifest pinning `7ff73bfe…` beside the unchanged binary `54800dd4…` and policy `5253385d…`, and moves the plist out of the evidence folder into the runtime's own directory by the same install path. Readback also owed: whether the parked v2 label has been booted out.

**Merge order under R-21's current-binary limit:** PR 131 and PR 132 are both `REVIEW_REQUIRED` with matching bases. Merging either moves main and leaves the other with a stale `base.sha`, which holds the controller on its next tick. After merging the first, press *Update branch* on the second (its author and prefix stay admitted, the controller re-attests the new head), then `ci server retry` only if a hold was written. PR 131 now carries no code diff against main, only the SOW-43 document; whether it merges at all is Rod's call.

## Act 1 — R-19a: make the org guest's host keys survive a restart, and prove it

**Who:** Codex prepares the drop-in and the before/after reads; operator runs the restart. **Target:** the org VM (`lima-colima-wp-linux-org`) only. Not the canary VM.

1. Inside the org guest, over the provisioning transport, record the current fingerprint:
   `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → save the line as `hostkey-before.txt`.
2. Install `/etc/cloud/cloud.cfg.d/99-zeo-host-keys.cfg` containing `ssh_deletekeys: false`, root-owned, mode 0644, the same way the clock drop-in was installed. Record `sha256sum` of the file and `ls -l`.
3. Operator: `colima stop` then `colima start` of the **org profile only**. Record both timestamps.
4. After the guest is up: `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → `hostkey-after.txt`; and `grep -n ssh-keygen /var/log/cloud-init.log` (or the file that showed the regeneration in Evidence 43) for the second boot.

**Readback that passes:** `hostkey-before.txt` and `hostkey-after.txt` are byte-identical, and the cloud-init log shows no key removal or `ssh-keygen` at the second boot.
**Readback that fails:** fingerprint changed. Stop. The cause is then not `ssh_deletekeys`; Codex reads the generated cidata (instance-id per start) and reports. Nothing is pinned until one restart has been survived.

## Act 2 — R-19b predicate reads (Codex prepares, all retained as evidence)

No mutation in this act. Six reads, each saved under a stated filename in the packet.

1. **Owner bytes.** `sha256sum ColimaHome/.zeo-worker-admission-owner.json` and `cat` it. Two separate checks (corrected 2026-09-20 after act 2's readback): the file's own SHA-256 is `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`, and its `policy_digest` field is `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7` with `root` = `/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920`. Anything else: this ruling does not apply; stop and report.
2. **Provider.** Agent 4 via the Woodpecker API: `no_schedule` must be `true`. Retain the JSON.
3. **Guest** (after act 1, over the provisioning transport): `systemctl show zeo-woodpecker-agent.service -p MainPID` → `MainPID=0`; `docker ps -q` → empty output. Retain both.
4. **Repository inventory** for repos 2 and 3, every page until fewer than 50 rows: each pipeline in {`success`, `failure`, `error`, `canceled`, `killed`}, or `pending` with every workflow `agent_id=0`, `state=pending`, `started=0`, `finished=0` (the `workerPipelineUnassigned` predicate, `worker_admission_host.go:911-949`). Pipeline 45 reads `killed`. Retain the raw JSON per page.
5. **Host process and ports.** `pgrep -fl 'zeo-darwin-arm64 ci worker'` → no line whose `--runtime-root` is the org runtime root (corrected 2026-09-20: DuckTyper's worker is running and must stay running, R-9, so the predicate is org-scoped, not global); `lsof -nP -iTCP:49202 -iTCP:49203 -sTCP:LISTEN` → nothing.
6. **Control sockets** under `~/.local/share/zeo/org-wps`: `ls -la`; for each socket present, `ssh -O check -S <socket> <alias>` must fail (not live). Retain output. Then remove only those dead socket files (the `stopTunnels` logic by hand, `:367-397`).

**Readback that passes:** all six as stated. Codex assembles `operator-reconciliation-20260920.json` listing the six reads, their filenames and hashes, ready for the operator's one line.
**Readback that fails:** any one item. Stop. A live container, a listener, an assigned pending pipeline or a non-v2 owner means the claim is not provably quiescent and the owner stays.

## Act 3 — operator removes the owner file (once)

**Who:** operator, in his own shell, after reading act 2's packet.

```
ls -l ColimaHome/.zeo-worker-admission-owner.json && sha256sum ColimaHome/.zeo-worker-admission-owner.json
rm ColimaHome/.zeo-worker-admission-owner.json
ls -la ColimaHome/ | grep -E 'admission-owner|capacity.lock'
```

**Readback that passes:** the hash printed before `rm` is `5467da3e…` (the file's SHA, matching act 2's `owner.json`); after, the owner file is absent and `.zeo-ci-capacity.lock` is still present (it is inert; leave it). The operator adds the timestamp and his hostname to `operator-reconciliation-20260920.json`. Nothing is written into the runtime's `observations/` directory.

## Act 4 — v3 worker policy, plist and activation script (Codex prepares; operator activates)

1. **`org-runtime-worker-20260920-v3`**: differs from v2 in exactly two things: `id`, and `known_hosts` (new path, new hash). The new `known_hosts` contains the act-1 ED25519 key for `lima-colima-wp-linux-org` and the `lima-colima-wp-control` line copied **byte-for-byte** from the pinned v2 file (the control VM did not restart; its key must not change). Evidence: `diff` of v2 and v3 policy showing only those fields; `diff` of the two `known_hosts` files showing only the org line changed.
2. Validate offline; cross-policy port grep across every installed worker policy on the host (49202/49203 remain the org's; `zeoapp-worker-20260919-v1` holding the same numbers is the recorded N-12 latent collision and is not activated tonight).
3. Install with `ci worker install`; v2 stays on disk. New plist with a `.v3` label and `--plan` pointing at v3; new `activation-prepared.sha256`.
4. `activate-reviewed-v3` (built as a compiled Go helper, `activate.go`; the `.py` name was this page's error) with the same guards as v2 (owner absent, agent stopped, no containers, image `sha256:195bad14…`, volume UUID `283DC34E-1271-47EF-A696-21AB1555BE35`, clock, binding `645e7bca…` with `now < expires_at 2026-10-20T16:18:36Z`) and the v3 prepared hashes. Codex prints the script; operator reads it and runs it.

**Readback that passes:** install record for v3; both diffs as stated; the activation script's guards all pass and it prints the plist it loaded.

## Act 5 — WORKER-06 (again), under v3

Operator (or the activation script) loads the plist; then `launchctl print gui/501/<v3 label>` and the worker's log.

**Readback that passes:** states `PREPARING` → `ENABLED` with timestamps; no park. If it parks: read the reason before anything else. `ci.worker_socket_directory_unsafe` should not recur (directory exists 0700, F-18); `ci.worker_control_tunnel_failed` means a port or the control pin — check `known_hosts` control line first; a capacity park means the reserve is the knob, not the volume (SC-4). Resume after a fix only via `launchctl kickstart -k gui/501/<label>`.

## Act 6 — READINESS-07 (fresh)

Marker requires **both**: the worker reads `ENABLED` now, and one real pipeline is observed being assigned to agent 4 and running under the v3 worker (agent 4 `no_schedule=false`, Woodpecker shows the assignment, the clone step and the gate start). The pre-park evidence from pipeline 45 is history, not this marker.

**Readback that passes:** pipeline id, workflow id, `agent_id=4`, step logs showing the gate running, and the capacity margin after the job writes (expect roughly the ~54.8 GB margin less the job's footprint; a negative margin is a stop).

## Act 7 — CONTROLLER-08

Controller starts under lifecycle `org-runtime-production-20260920-v1`; it asserts the lifecycle's `publisher_digest` equals the binding (A-2). App key stays in Keychain custody; the controller reads it there.

**Precondition (R-21d, added 2026-09-21):** no admitted PR other than the one under attestation has a GitHub `base.sha` snapshot behind main (`server_lifecycle.go:230` in the current binary holds the whole pass on it). If one does, the owner reconciles it first (update its branch or close it — his choice, not Codex's), then `RetryServerLifecycle` removes `held.json`, then the operator starts the controller. Any later merge to main while another admitted PR is open re-holds under this binary; that is accepted for acts 7–8 only.

**Readback that passes:** controller log shows the lifecycle configured, the binding assertion passing, and a check run created (or the PR queued for one) on `rodriveracom/zero-employee`. A `401` anywhere is a pause for the operator, named exactly.

## Act 8 — ATTEST-09 on PR 132 (`58d06c7a`)

Codex issues `ci server request` for the PR if the automatic path does not pick it up (accepted in R-16). The pipeline runs under the v3 worker; the controller posts the check through the receipt-gated publisher.

**Readback that passes:** GitHub shows a check on `58d06c7a` posted by the App, status success, and the receipt in the runtime's own record matches the check id. That is SOW-01's first unattended attestation. The operator's GitHub approval of `58d06c7a` is separate and his; a passing check does not merge anything.

## Act 9 — REVOKE-10, before `2026-10-03T00:00:00Z`

Operator runs the revocation helper. If Codex re-implements it in Go (standing rule: new automation is Go), that is a new artifact: it is printed for review and rehearsed against the same A-3 fixtures before the operator runs it live; the Python rehearsal does not transfer. Target: against the five bootstraps in `go-only-migration-20260911`. Each readback is `{"id":…,"state":"REVOKED"}` (subset check), then `delivery policy probe` returns exit 1 with `delivery.policy_revoked` for each.

**Readback that passes:** five revoked records, five probes refusing. Nothing else on the host is touched.

---

## Two operator rows that are not in the chain

- Delete `/Volumes/AIPEMedia1/dpi131` (~20 GB, unique to the #723 run), record it on #723, close #723 with a pointer to R-20. Nothing else on `AIPEMedia1`.
- Approve `58d06c7a` on GitHub when he chooses; it is not gated by anything above.

## After act 9 — SOW-01 SHIPPED; SOW-02 opens, in this order

**R-21 discovery predicate** (per-candidate rows, end-of-pass target re-read, `base_snapshot` recorded not gated, `candidate_limit` deferral, explicit-request selection; new qualified binary) · **F-21** identity diagnostics beside C-1 (mount path, call site, wrapped error, bounded stderr) · **C-1 extended:** a mid-job identity failure SIGKILLed a running gate twice (exit 137, pipelines 48 and 50); a transient host check must not destroy in-flight work · **F-22** worker plist generated with `ProcessType=Standard`, `LowPriorityIO=false` (diskutil ran 1–8.3 s under Background/LowPriorityIO against a 10 s timeout; 480 reads under Standard max 311 ms — supported hypothesis, not recovered cause) · **F-23** runtime publication record stores the GitHub check id beside the receipt digest (today the link is one-way, via `output.summary`) · F-19 on the canary VM in DuckTyper's operator window (its restart is the cost) · F-20 `ci worker reconcile --next` with `ci.worker_host_key_changed` · ephemeral venue service (runtime-owned volume, TTL, teardown removes the data disk) · DuckTyper onto the gate, agent 2 retired only after one attested DuckTyper PR · N-7 plus gui-domain reboot recovery · F-18 socket directory at install · N-12 cross-policy port uniqueness · C-1 BLOCKED/transient split · publisher renewal before 2026-10-20 · F-11, F-13, F-14, F-15, F-17, N-6 · zeoapp venue (meets N-12 first) · 718 · then 719.

## Stopping points

The system is safe parked at the end of any act: the worker is not running, the org VM can stay up or down, DuckTyper is unaffected, and no authority has been consumed. The only clock is REVOKE-10's deadline.
