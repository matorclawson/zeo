# Operator-delegated Woodpecker diagnosis — 2026-09-19

Authorization: explicit Operator delegation for read-only administrative CI
inspection. Authenticated API identity is **profrod-principal**, user1/admin;
this session remains an independent developer, not a Principal seat. Existing
credential was read in place. No secret was displayed, copied to an artifact or
passed as a command-line value. GET /api/user and repository20 permissions
verified identity and access (pull/push/admin true); only GET operations were used.

## Confirmed current causes

Snapshot 2026-09-19T01:23:53Z; cancellation/log confirmation01:25:18Z.

| Pipeline | Exact source | Observed result |
| --- | --- | --- |
| 4 | 44870d924ba24ec510de4a5728149c216dc06075 | Canceled before start; cancel_info.superseded_by=6 |
| 5 | 48a7350bf6d9d905a5fe0ce61f7884ac803e53cd | Canceled before start; cancel_info.superseded_by=8 |
| 6 | 32025bec089f536e94ed7128844f60076238f9a0 | Queued, workflow64, agent_id0, no start |
| 8 | 1ecdafc8baab68254fa0f779c95f26d774cd5ba8 | Queued, workflow65, agent_id0, no start |

Pipeline URLs: https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/6/1
and https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/8/1.

The scheduler reports **zero workers**, 14 pending, zero running, zero
waiting_on_deps, and queue.paused=false. Both Zeo tasks have dependencies=null
and empty dep_status. Required labels include linux/arm64,
pool=zeo-canary-20260914 and repo=rodriveracom/zeoapp (server adds repo-id20/org-id2).

The registered-agent response contains two agents:
- Agent1: linux/arm64 Docker, capacity1, no_schedule=true,
  repo=rodriveracom/org-zeroemployeeorg, same canary pool.
- Agent2: linux/arm64 Docker, capacity1, no_schedule=true,
  repo=rodriveracom/ducktyper, same canary pool.

Neither is eligible for zeoapp, even if its no_schedule flag changed. The actual
blocker is **no schedulable repository-matching agent**, not a global paused
queue, dependency wait or an observed command failure. No static command or
clone has started. Existing policy may intentionally pause agents outside an
admitted window; this is not a finding that shared worker recovery should repeat.

Repository20 is active, allow_pr/pr_enabled=true, require_approval=forks. Both
GitHub PRs' head and base repository are rodriveracom/zeoapp. The tasks are already
in the pending execution queue, not held in a blocked approval state. Approval
is not the current blocker. Authenticated reads succeeded; earlier401 was only
this session's missing inspection route, not a scheduling reason.

All eight requested step-log downloads returned HTTP200 with zero bytes.
There are no execution logs/artifacts to claim from these runs. Default exit_code0
on a pending/canceled step is not a successful command result.

## DuckTyper evidence consumed, without repeating its operations

Read the current evidence under
`/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/`.
Pinned references are in ducktyper-evidence-pins.json.

- Runtime worker-unit full-gate receipt is PASSED for source
  997047cf901da898ceccc1a478e9542a553f2f69, request
  0c39326baf840d974ec30c347a1a980b5ea676b1a90431950cac9925736fd253.
  Handoff describes bounded source custody and optional validated service_name.
- DuckTyper policy binds repository21/agent2, unique guest root
  /home/rodbot.guest/ducktyper-agent and service
  zeo-woodpecker-agent-ducktyper.service, with its own environment/service/firewall
  pins. It grants no app repository authority.
- DuckTyper's separate isolated full-gate receipt is PASSED for source4aa0c806;
  its current server lifecycle report at01:25:36Z records a BLOCKED
  ci.server_execution_killed candidate and a WAITING main candidate. These are
  DuckTyper states, not Zeo failure evidence. Do not rerun its recovery or cleanup.
- Existing paused-agent bootstrap records agree with live agent2 no_schedule=true.
  Retained cleanup/archive files and publisher service definitions were inspected
  as evidence; no archive restored, process restarted or controller installed.

## Smallest repository-specific enrollment

Have the infrastructure owner admit a **zeoapp-scoped agent/unit on the existing
Linux venue**, using existing worker-admission service-name support. Bind
repository20, the exact zeoapp label and a newly assigned agent ID; retain the
existing pool/platform, one-workflow capacity and existing capacity/firewall/custody
controls. A proposed unique unit/root is in zeoapp-linux-enrollment-proposal.json.
That document is a review request, not an installed policy. Do not widen/relabel
or resume DuckTyper/org agents to borrow their authority.

Before admission, owner must verify the app's pull:false pinned image195bad14 is
present. Its current availability is not established by DuckTyper's different
qualified images. This is a preflight dependency, not an observed image failure.
No new server/controller, shared recovery, job cleanup or credential repair is
needed to fix the demonstrated repository label absence. The existing queued
pipelines6/8 can supply first results without manufacturing another source push;
owner decides their freshness under its normal admission controls.

No enrollment mutation is authorized by this read-only delegation and none was
performed. Native guest custody, Xcode/app toolchain, stack-ref owner patch and
native publisher admission remain separate. Static success must not satisfy the
native requirement. Both PRs retain their existing exact heads and draft stack.
