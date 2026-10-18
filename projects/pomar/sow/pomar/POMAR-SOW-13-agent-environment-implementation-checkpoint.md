---
sow: pomar
n: 13
rev: 1
created: 2026-10-04
updated: 2026-10-04
schema_rev: 17
genre: sow
project: pomar
status: BLOCKED
lifecycle: HANDOVER
title: "Agent environment implementation passes project gate; failed launch remains unfenced"
requested_by: "operator directive 2026-10-04 adopting council comment 5976206459"
supersedes: POMAR-SOW-12-ci4-host-check-passed-publication-handoff.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/pomar
branch: dev/agent-environment-20261004
last_host: ENG-UK-0006
last_head_sow_repo: 4db9e699e3c94b78ad8a28442b6ea6f4967d0c12
last_head_work_repo: e473757a8ff946cbf95cbc9e637d261f6fa071e9
issue_first: true
execution_model: OPERATOR
owner: "Pomar Codex as rodbot implements environments; ZEO-RT owns organisational binding; ZEO-LEDGER owns recipient semantics and record integration"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "The first helper exited with boot-uncertain and no VM stop receipt. Access is revoked and replacement is refused. Authenticated guest acceptance and a supported RT controller transport remain unproved."
next_three_acts:
  - "/Users/rodbot/zeo/bin/zgh issue view 769 --repo rodriveracom/org-zeroemployeeorg --comments; consume scoped failed-launch reconciliation and RT transport decisions without relaunching an unknown predecessor"
  - "curl --unix-socket /Users/rodbot/zeo/tmp/pomar/agent-20261004/host.sock http://localhost/v1/environments/codex-demo; inspect retained original operation and fence before any replacement"
  - "git -C /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/pomar status --short; after confirmed fencing, use immutable corrected artifacts for supported guest device-code sign-in and the selected port-validation assignment"
abweichung: SCOPE-CHANGED
restaufwand: 6
ledger:
  - claim: "Standalone development agent environment implementation and versioned controller contract"
    state: PASSED
    commit: e473757a8ff946cbf95cbc9e637d261f6fa071e9
    check: "make verify with required private hygiene denylist and four Swift jobs ended GREEN; focused go test -race ./internal/agentenv passed; this proves source/protocol tests, not authenticated guest acceptance"
  - claim: "Failed launch preserves unknown stop and refuses replacement"
    state: PASSED
    commit: e473757a8ff946cbf95cbc9e637d261f6fa071e9
    check: "actual stop-failed-launch-v1 response says network revoked but VM execution departure unconfirmed; readback retains execution_unknown and false workspace_write_revoked and termination_confirmed"
  - claim: "Authenticated Codex edits, tests, controller reconnect and live predecessor execution fence"
    state: BLOCKED
    commit: none
    check: "No authenticated task or guest acceptance is claimed; no second VM was started to bypass the retained unknown stop"
  - claim: "One ZEO development seat consumes the public interface"
    state: HELD
    commit: none
    check: "RT confirmed semantics and reported local binding-store work in #769, but remote authenticated transport and Ledger recipient integration are not yet assigned or observed"
---

**Created:** 2026-10-04 · **Last-updated:** 2026-10-04 · **Status:** BLOCKED · **Lifecycle:** HANDOVER

# POMAR-SOW-13: bounded agent-environment implementation checkpoint

This adds evidence after SOW-12. It does not rewrite predecessor observations,
the interrupted session or original recovery timestamps. The new work follows
Rod's adopted [joint agent-environment milestone](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5976206459),
posted at 03:35:35 UTC on October 4. That instruction authorizes implementation
in development environments and supersedes the earlier unscheduled strategic
discussion for this specific milestone. It does not authorize a permanent CI
upgrade, account changes, deployment, native actor migration or production
rendering changes.

## Concrete implementation

New isolated source is based on public main 34da88de2068de9f8178df78617fa1c94f0487b7,
the merged prior PR-44. The recovered continuation, original source trees and
earlier full Git checkpoints remain intact. Local DCO commit
e473757a8ff946cbf95cbc9e637d261f6fa071e9 adds a separate shared development service,
Swift VM owner, root guest broker and unprivileged Codex app-server adapter.
No permanent manager or CI admission code is changed.

Each environment has its own retained ext4 workspace outside the disposable
container directory, stable session, rotating actor incarnation, root-only
journal and owner-only Unix control transport. There is no host-home mount or
guest network interface. HTTPS uses configured exact-host CONNECT forwarding;
revocation closes existing tunnels and Go proxy connections. The prepared demo
is limited to one environment, two vCPU and four GiB. This is not a measured
fleet capacity or permanent service qualification.

The public `pomar.agent/v1` contract and Go-neutral example packet are in
`docs/agent-environments.md` and `docs/agent-environment-v1.example.json`.
Task submission, permissions, login and interrupt record caller operation IDs
and expected incarnations before dispatch. Inspection binds the original
session and incarnation. Unknown dispatch is retained, never retried as another
turn. Events carry ordered cursors and originating incarnations, with explicit
retention bounds and no silent eviction. Scope fences separately record network,
adapter, workspace-write and termination disposition. VM allocation, responding
adapter, accepted input, actor acknowledgement and successful completion remain
different observations.

Workspace export disables external Git diff/text-conversion execution, runs Git
as the coding user, refuses redirected files and bounds diff/untracked output.
Only tasks with a recorded completion disposition permit result export. These
controls do not turn an agent's report into an authenticated organisational
recipient acknowledgement or immutable publication artifact.

## Verification and actual failed launch

The full source project gate ended `make verify GREEN`, including required
private hygiene, formatting, vet, all Go packages, a static Linux/arm64 shim,
clean resolved Swift build, 26 Swift tests and Virtualization entitlement
signing. Focused race tests cover controller disconnect, single dispatch after
lost acceptance, stale action refusal, unknown-stop replacement hold, thread
binding, cursor/lookup ambiguity, redirected export and live proxy-tunnel
revocation. These are fixtures; they are not a real Codex guest demonstration.

The original development host service PID 9233 launched helper PID 9479 at
04:09:57 UTC for `codex-demo`, stable session
`session-203814e2c2cb28b5089ad2d689d6df24`, incarnation
`78a42c5b79dd1d73cc885dd38e3ffc27`. Its actual receipt is `boot-uncertain`,
NSPOSIXErrorDomain code 2, with `vm_stopped=false`. The helper exited. No agent
socket or authenticated task was observed. The source diagnosis is the missing
container boot-log directory: placing the writable rootfs outside the container
directory omitted the directory that CI cloning normally creates.

Corrected source now creates that directory before VM creation, records a
positive non-execution receipt for pre-create failures, and attempts confirmed
stop on subsequent provisioning failure. It also creates a private guest
Codex home. Those changes do not retroactively convert the original false stop
receipt into confirmation.

Operation `stop-failed-launch-v1` revoked the old network and adapter scope, then
timed out waiting for matching VM stop evidence. The API returned the conflict
and retains `execution_unknown`, `workspace_write_revoked=false` and
`termination_confirmed=false`. Replacement remains refused. Read-only process
inventory, rootfs-open inspection and the existing development VM-orphan probe
found no surviving helper, open rootfs writer or orphan VM service. Those are
supporting observations, not a fabricated owner stop receipt. The failed disk
and original configuration/status remain private and unchanged.

## Coordination and unresolved decisions

ZEO-RT [confirmed the semantic contract](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5976277094)
and reported local immutable binding-store work in
[comment 5976405485](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5976405485).
RT consumes retained original operation inspection after controller loss; it
does not reinject or replace a surviving actor. Organisational generation and
controller custody remain separate from Pomar actor incarnation.

The next council report supplies the actual versioned interface bytes and
implementation/test evidence, rather than another request to begin. It asks
what independent non-execution evidence can reconcile this one failed pre-agent
launch without inventing a stop receipt, and asks RT to assign a supported
development controller transport. The current service is authenticated locally
by its Unix socket owner's principal; matormini cannot reach that socket through
an assumed remote API. No new SSH access, account, firewall or service is prepared.
Ledger recipient acknowledgement/answer semantics still belong to Ledger.

After confirmed release, the first actual guest assignment remains numeric/range
listen-port validation plus regression tests in `cmd/pomar-shim`, using the
approved source baseline. Supported guest device-code sign-in needs operator
interaction once a responding guest is available. No host credential cache,
API key, auth-store bytes or signing key was read or copied. Codex CLI 0.160.0's
Linux/arm64 archive is pinned to the published release SHA-256
7f0fe42ff22ecfa3a47bc4a34f5b22c4218b431a4ec0aba51c7d98299f07900c.

The full acceptance path remains: real guest code/test work, disconnect after
submission, inspect/reconnect without another turn, retained workspace/session,
live stale predecessor reporting and execution refusal, returned bound diff/test
evidence, then one RT-owned development seat. No milestone completion is claimed.

## Preservation and resume pointer

Evidence is additions-only under `projects/pomar/evidence/pomar/POMAR-SOW-13`.
Original failed builds, original launch/stop receipts, full gate output, focused
test output, published ruling and coordination bytes remain distinguishable.
The checkpoint records full Git objects, refs, reflogs, index and tracked files;
recoverability is verified from private copies. Reproducible images, CLI archive,
Swift caches and the retained guest disk are not copied into Git records.
Final checkpoint location, hashes and actual lint result are filed separately
after verification. ZEO-LEDGER retains records integration ownership.

Resume from the corrected local source commit, preserve the unknown failed scope,
and use immutable versioned artifacts only after actual fencing/reconciliation.
Do not change the permanent _pomar service or resume Claude on the original tree.
The independent ZEO-RT release/provider track and original conditional delivery
forecasts remain independent; this checkpoint supplies no new production forecast.

Channel audit: all decisions and ruling requests this session are filed in this
SOW chain: yes. Council comments carry the interface and evidence for shared
review; they do not replace this continuation record.
