Zeoapp's repository-specific Linux worker is provisioned, but its first Woodpecker execution is blocked by DuckTyper's existing exclusive venue reservation. **No successful static or native CI execution is claimed.** This records the 2026-09-19 checkpoint and the concrete continuation, so a future session can resume without repeating infrastructure recovery or bypassing admission.

Related: #713 (repository split), #703 (Woodpecker migration). Filed in the organization records repository because `rodriveracom/zeoapp` has issues disabled.

### Commission and implementation state

- Extraction is prepared in the existing `rodriveracom/zeoapp` repository, preserving its README/history and extraction provenance. The original app remains in the Runtime source repository pending coordinated cutover.
- [Draft PR1: extraction](https://github.com/rodriveracom/zeoapp/pull/1) and [draft PR2: Newsroom/native work](https://github.com/rodriveracom/zeoapp/pull/2) remain stacked. Neither is ready on static evidence alone.
- Woodpecker static workflow and reusable CI/build/test/release preparation are committed in the stack. The existing process is being retained; paid GitHub-hosted macOS runners are not being restored.
- Newsroom content/editing contract is pinned to `rodriveracom/zeonewsroom@1d7b3e99f10f833c77c20ffcb9ad0689062f2bca`. Runtime action/decision/receipt integration remains provisional behind an adapter boundary. Real enrollment, agreed Runtime mappings and a verified provider-draft outcome remain connected acceptance requirements.

### Completed Linux enrollment work

Under explicit Operator delegation, authenticated Woodpecker identity was **`profrod-principal` (administrator, id1)**. This was delegated administration, not assignment to a Principal seat. GitHub publication uses configured identity `matorclawson`.

- Created **agent3**, `zeoapp-linux-20260919`, with a fresh dedicated credential and `no_schedule=true`.
- Installed dedicated guest root `/home/rodbot.guest/zeoapp-agent` and `zeo-woodpecker-agent-zeoapp.service`; unit remains stopped and is not enabled at boot.
- Existing controller accepted policy `zeoapp-worker-20260919-v1`, binding repository20 (`rodriveracom/zeoapp`), agent3, Linux ARM64 pool `zeo-canary-20260914`, and repository-specific labels. Capacity is one workflow. Candidate limits are2GiB and CPU quota200000; existing firewall, custody and AIPEMedia1 storage controls are retained.
- Verified installed ARM64 image **`sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562`**. No image rebuild/acquisition was needed.
- Verified existing controller executable SHA256 `d54127ea5652c9483e64a91870ac93e289f378855e611276304858243decf9f6`, matching PASSED qualification request `4567c3d5ae480ee9c7e4469122c2f80cab4a007607f40211c571442ab010f7c9` at source `7bde83d2a4e46cd4f88dc144654ec764aa352e2f`. Retained log matches the receipt and records that artifact digest. Its exact source supports validated dedicated service names. This executable matches the v1 receipt, not the newer v2 source receipt.
- No new controller, shared worker recovery, credential repair, other-agent relabeling, manual unpause, or cleanup of other sessions' jobs occurred.

### Confirmed blocker

Actual existing-controller `ci worker serve` result:

```json
{"plan_id":"zeoapp-worker-20260919-v1","reason":"ci.worker_foreign_ownership","state":"BLOCKED"}
```

The shared `.zeo-ci-capacity.lock` is held and its durable owner is DuckTyper policy digest `928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449`, policy `ducktyper-worker-20260919-v2`, service `org.zeroemployee.zeo.ci.worker.ducktyper.20260919`.

At readback there were no running Docker containers and Woodpecker reported running_count0. **That does not make capacity available:** DuckTyper remains admitted and can accept work. Per-agent capacity1 is not a shared-VM concurrency limit. The controller correctly refuses a second owner. Agents1/2 retained their scopes and scheduling states.

Agent3's first paused registration handshake is still pending. Its scope/capacity are installed configuration, not yet server-observed registration metadata. No workflow is assigned to it.

The earlier HTTP401 inspection problem is resolved through delegated administrator access. Pipelines6/8 are not waiting for approval or workflow dependencies. Pipelines4/5 were canceled before execution and superseded by6/8.

### Exact execution evidence

Checkpoint: 2026-09-19, approximately01:53UTC.

| PR | exact head | exact base | Woodpecker |
|---|---|---|---|
| 1 | `32025bec089f536e94ed7128844f60076238f9a0` | `22f994b3c47b7fcfc41bec86796b6370a32271b7` | [pipeline6](https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/6/1), pending/unassigned |
| 2 | `1ecdafc8baab68254fa0f779c95f26d774cd5ba8` | `32025bec089f536e94ed7128844f60076238f9a0` | [pipeline8](https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/8/1), pending/unassigned |

GitHub `ci/woodpecker/pr/app-static` remains pending on both exact heads. Eight step-log downloads for pipelines4/5/6/8 returned HTTP200 and zero bytes. Pending exit_code0 fields and the controller's normal `--resting-exit` are **not test success**.

The candidate workflow will verify HEAD==CI_COMMIT_SHA, absence of host sockets/credentials, drop to UID65534 and execute `bash scripts/ci/static-v1.sh`. These commands have not executed in Woodpecker at this checkpoint. No source commits or reruns were created merely to generate more pending checks.

### Continuation and responsibility

- [ ] **DuckTyper reservation holder:** at an idle checkpoint, gracefully release its existing admission through its normal lifecycle. Verify STOPPED and release of durable ownership/lock. Do not delete the ownership file or manually change `no_schedule`. The Zeoapp executor has not interrupted this session.
- [ ] **Zeoapp executor:** complete the paused agent3 registration handshake using its own credential/ports, verify reported version3.18.1, platform, backend, labels and capacity, and preserve `no_schedule=true` until the existing controller admits it.
- [ ] **Zeoapp executor:** recheck capacity, image and exact heads/bases; use pipelines6/8 if fresh, otherwise supported reruns for current heads. Run through the existing admission controller, retain assignments/commands/logs/exit results and read back GitHub checks. Fix app-owned failures and revalidate any changed head. Gracefully release Zeoapp's admission after the bounded execution window.
- [ ] **Runtime qualification owner:** complete the existing native venue qualification. Then the Zeoapp executor must obtain an actual unsigned macOS build and applicable native/Newsroom mock-client test result. Do not establish a competing native controller.
- [ ] Keep PRs draft and stacked. Static success must not satisfy `ci/zeo/zeoapp-native`. Native UI acceptance and real connected editorial acceptance remain separate. Signing, notarization, release publication and branch-protection changes are outside this enrollment authorization.

No privileged Operator terminal step is currently needed for Zeoapp provisioning. The dependency is the occupied shared reservation, followed by registration/admission and actual execution—not missing sudo access.

### Retained evidence and resumption locations

Sanitized evidence directory on matormini:

`/Users/rodbot/code/zeroemployeeorg/zeoapp-extraction-artifacts-20260918/linux-enrollment-20260919/`

Contains `README.md` (exact continuation commands), `policy-install.json`, `admission-first.json`, `provision-result.json`, `controller-qualified-receipt.json`, `diagnostics-after.json`, `queued-execution.json`, `step-log-metadata.json`, and `SHA256SUMS`.

Existing controller: `/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64`.

Existing runtime store: `/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1`.

Zeoapp enrollment preparation: `/Users/rodbot/.local/share/zeo/zeoapp-linux-enrollment-20260919/`; installed policy ID `zeoapp-worker-20260919-v1`. Registration credentials are confidential and excluded from this issue and the sanitized evidence export. Do not dump private registration responses or guest environment files.

These paths are local evidence references, not publicly accessible artifacts. The key results and identities are reproduced above so this issue remains useful independently of those files. The queued checkpoint is not an automatic scheduling promise.
