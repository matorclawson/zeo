# Zeoapp Linux enrollment checkpoint — 2026-09-19

## Result

Repository-specific provisioning is installed; execution is queued behind the existing exclusive venue reservation. No successful CI execution is claimed.

Authenticated identity: `profrod-principal` (id 1, administrator), used under Rod's explicit Operator delegation for repository-20 enrollment. This does not assign a Principal seat. The existing administrator credential was read in place. A fresh agent credential is retained only in private custody and the dedicated guest environment; it is not included in this report or the repository.

- Woodpecker agent **3**, name `zeoapp-linux-20260919`, created with `no_schedule=true`.
- Dedicated unit: `zeo-woodpecker-agent-zeoapp.service`, installed but stopped and not enabled at boot.
- Dedicated guest root: `/home/rodbot.guest/zeoapp-agent`.
- Installed policy: `zeoapp-worker-20260919-v1`, digest `7423ba362db3848b12ca43840ec22d2819176c1b5b3f57bd9699322b87254d3d`.
- Policy binds repository 20, `rodriveracom/zeoapp`, agent 3, `platform=linux/arm64,pool=zeo-canary-20260914,repo=rodriveracom/zeoapp`, capacity one. Server registration metadata is still empty until the paused agent's first authenticated handshake; configured labels are not yet server-observed labels.
- New transport ports: guest49201, host proxy49202/control49203; existing control remote49000. Other agents' ports and settings unchanged.
- Candidate limit2GiB, swap limit2GiB, CPU quota200000; agent service512MiB/50%/128 tasks. Existing firewall fingerprint and AIPEMedia1-backed storage reservation are retained. No shared firewall or controller changes performed.
- Exact required image `sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562` is installed and reports arm64. No image acquisition/build was needed.

## Controller provenance

Used existing `/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64`, SHA256 `d54127ea5652c9483e64a91870ac93e289f378855e611276304858243decf9f6`. The matching qualification is **v1**, not the newer v2 source receipt:

- qualified source `7bde83d2a4e46cd4f88dc144654ec764aa352e2f`;
- request `4567c3d5ae480ee9c7e4469122c2f80cab4a007607f40211c571442ab010f7c9`, PASSED/exit0;
- retained output log matches signed receipt digest `e2d7ca1601a305122885ff6384f77d67d5f2c8fc240ea92a8d5569f26d24a76a` and contains the actual executable digest;
- `ci local receipt` readback retained in `controller-qualified-receipt.json`;
- exact source supports bounded validated `service_name`; actual `ci worker install` accepted our dedicated unit policy.

No controller installation or replacement occurred. Only a new policy was installed in its existing store.

## Executed operations and capacity evidence

`enroll.py` performed identity/repository checks, image verification, paused agent registration, private credential custody, dedicated guest provisioning and pinned unit installation over the existing host-key-verified SSH route. Existing agent executable bytes were reused after SHA256 verification; no other agent credential/environment was copied. Guest sudo was available; no privileged Operator terminal step is needed for provisioning.

Existing controller commands executed:

```sh
/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64 ci worker install --runtime-root /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1 --file /Users/rodbot/.local/share/zeo/zeoapp-linux-enrollment-20260919/zeoapp-worker-policy-v1.json
/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64 ci worker serve --runtime-root /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1 --plan zeoapp-worker-20260919-v1 --resting-exit
```

Install returned CONFIGURED. Serve returned BLOCKED, `ci.worker_foreign_ownership`. `--resting-exit` exits normally on a blocked prerequisite; process exit zero here is **not CI success**.

The exclusive OS lock `/Volumes/ZeoCI20260914/runtime-ci/colima/.zeo-ci-capacity.lock` is held. The durable ownership file names existing runtime root and DuckTyper policy digest `928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449`. Its existing service is `org.zeroemployee.zeo.ci.worker.ducktyper.20260919`, using `ducktyper-worker-20260919-v2`.

Read-only inventory found no running Docker containers and Woodpecker running_count0, but DuckTyper remains admitted and can accept work. Guest memory total4094390272 bytes. A second capacity-one agent would not establish an aggregate limit. We did not remove ownership, override the lock, pause agent2, or stop its controller. No Runtime or DuckTyper jobs were cleaned up or interrupted. Agents1/2 scopes and scheduling states remain unchanged.

## Exact PR/pipeline evidence

Both PRs remain OPEN and draft, with their stack unchanged:

| PR | exact head | exact base | pipeline | observed result |
|---|---|---|---|---|
| 1 | `32025bec089f536e94ed7128844f60076238f9a0` | `22f994b3c47b7fcfc41bec86796b6370a32271b7` | https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/6/1 | pending, unassigned, not started |
| 2 | `1ecdafc8baab68254fa0f779c95f26d774cd5ba8` | `32025bec089f536e94ed7128844f60076238f9a0` | https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/8/1 | pending, unassigned, not started |

Pipelines4/5 remain canceled, superseded by6/8. The prior HTTP401 inspection issue is resolved through the delegated administrator route. Neither approval nor workflow-dependency waits explains6/8. Before provisioning there was no matching agent; now matching configuration is installed but its registration handshake and admission are queued. Eight step-log downloads for4/5/6/8 returned HTTP200 with zero bytes. Pending exit_code0 fields are not execution results. GitHub context `ci/woodpecker/pr/app-static` remains pending on both exact heads. No source commit, rerun or PR revision was created solely to trigger checks.

When admitted, the unchanged workflow clones the exact commit, verifies HEAD==CI_COMMIT_SHA and absence of host sockets/credentials, changes checkout ownership, drops to UID65534, and executes `bash scripts/ci/static-v1.sh`. Those candidate commands have **not executed in Woodpecker** in this checkpoint.

## Concrete continuation

1. **DuckTyper reservation holder:** at an idle checkpoint, gracefully release its existing admission through its normal lifecycle; do not manually clear ownership or `no_schedule`. Its already-installed launchd target is `gui/501/org.zeroemployee.zeo.ci.worker.ducktyper.20260919`. Its owner can signal the existing controller with `/bin/launchctl kill SIGTERM gui/501/org.zeroemployee.zeo.ci.worker.ducktyper.20260919` after checking no work is active, then verify STOPPED/ownership release. This command is documented, **not executed or authorized here against that other session**.
2. **This Zeoapp executor:** after the reservation is available, complete the same paused-agent registration bootstrap used for agent2 with agent3's dedicated credential and ports, verifying reported version3.18.1/platform/backend/labels/capacity while `no_schedule=true`. Bootstrap must not admit jobs. The installed controller checks registration metadata before opening its normal transport, so this prerequisite cannot be omitted. Then recheck heads/bases, image, aggregate capacity and start the existing `ci worker serve` command above. Only that controller may enable scheduling.
3. **This Zeoapp executor:** retain actual assignments, downloaded logs, exit codes and GitHub statuses for6/8 if still fresh; otherwise use a supported rerun for current exact heads. Bound the execution window and gracefully stop our controller after the requested work, allowing its fence/quiescence/ownership-release lifecycle to complete. Do not install a second scheduler or auto-retry loop around a foreign reservation.
4. **Runtime native qualification owner:** existing native venue qualification remains separate. No unsigned macOS build, Swift/native client tests, UI acceptance, or connected editorial acceptance was executed here. Static success cannot satisfy `ci/zeo/zeoapp-native`. Signing, notarization and publication remain later authorized work.

`queued-execution.json` records the durable continuation and exact identities. This is a queued checkpoint, not an automatically scheduled promise. Source fixes and new PR revisions remain unnecessary until execution exposes an app-owned failure.

## Evidence files

`policy-install.json`, `admission-first.json`, `provision-result.json`, `controller-qualified-receipt.json`, `diagnostics-after.json`, `queued-execution.json`, `step-log-metadata.json`, and the policy contain no credential values. The `*.private.json` registration response is confidential and excluded from the evidence export. Never dump `agent.env` or registration responses. Enrollment script is one-shot provisioning, not a worker controller or repeatable recovery command.
