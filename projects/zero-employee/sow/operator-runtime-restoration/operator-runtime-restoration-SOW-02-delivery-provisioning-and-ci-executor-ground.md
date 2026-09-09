---
sow: operator-runtime-restoration
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete operating outcome without intermediate elder review
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: 8e82f01
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Delivery and provisioning implementation checkpoint

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW-01. This is internal durable recovery state, not an elder review request or a completion claim. Runtime commit 8e82f01 connects installed delivery policy, standing discovery, exact-transaction durable consumption, current review and ruleset revalidation, and named project provisioning through local and scoped Operator gateway APIs. Full make verify passed in /tmp/zeo-operating-gate-02.log, including Python and race-enabled Go gates. New tests cover concurrent identical claims and conflicting consumption, expiry/revocation, corrupt records, dismissed reviews, lease sibling/traversal refusal, rename source scope, corrupt successor lineage, and provisioning replay/partial recovery preserving dirty actor work.

The live App probe at 2026-09-09T02:24:23Z succeeded against rodriveracom/zero-employee ruleset 21196807 using the product Keychain/token client. The prior permission check falsely rejected GitHub's mandatory metadata read scope; only this implicit read scope is now tolerated. No token or private key was printed. Probe policy runtime-app-readiness-01 is a narrow temporary readiness policy under /Users/rodbot/.local/share/zeo/operating-proof-20260909. This proves reachability, not a merged delivery. No new PR or elder packet has been opened.

Provisioning uses immutable ProjectPlan with explicit profiles and allocations, one workspace per seat/repository, existing WorkspaceAllocation intent/receipt recovery, and deterministic console IDs. Remote devices select an installed project ID within their enrolled organization scope; an explicit operate capability is required. It does not convert an operator console into an admitted organizational ActorEndpoint. Actual launch, provider turn and organizational bindings remain required live proof. Workspace retirement and broader cleanup remain implementation work.

CI decision: exercise Woodpecker 3.18.1 local exec as the no-forge executor under a provider-neutral ZEO request/receipt controller. Official documentation explicitly supports local pipeline execution without a server and warns the downloaded server metadata format is not portable; do not make that metadata our contract. Forge addons remain experimental and no independent forge credential is needed for this local path. Sources: https://woodpecker-ci.org/docs/usage/local-execution and https://woodpecker-ci.org/docs/administration/configuration/addons . Release https://github.com/woodpecker-ci/woodpecker/releases/tag/v3.18.1 ; Linux arm64 CLI archive SHA256 25edfe1f763aed2d8f2c4d8629932b77aec82136625bfbf194e857f34fb39404 verified against GitHub release asset digest before extraction. CLI 3.18.1 runs in the dedicated VM.

Created Colima profile zeoci with two CPUs, four GiB memory, forty GiB disk, no mounts, no SSH-agent forwarding, and activate=false. Guest checks prove /Users/rodbot absent and SSH_AUTH_SOCK empty. Docker context remains colima-coolify; only explicit colima-zeoci may execute CI. No business context was started, stopped or changed. No local native zeoci account exists and sudo -n reports a password is required. Prepare all independent native-lane installation artifacts before requesting the actual host authentication step; this finding is not a reason to stop the Linux and runtime work.

Next: finish CI request/executor/receipt and current-head App attestation wiring, exact-frozen-generation cadence and protected cutover; implement safe remote-preserved workspace retirement and reconcile eligible old branches; add full scoped remote provisioning tests and client contract; build clean pinned runtime, provision and exercise real Master/Sparring without touching the existing Principal; prove actual App delivery and CI red/green/recovery. Keep working until SOW-01's complete operating outcome. Do not present this checkpoint as restoration complete or return to elders early.
