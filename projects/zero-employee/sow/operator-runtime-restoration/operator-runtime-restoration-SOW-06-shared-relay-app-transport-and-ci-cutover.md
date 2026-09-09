---
sow: operator-runtime-restoration
n: 6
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
requested_by: Operator whole operating outcome in Judge Dredd mode
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: e786b8fca7b2aae83842e6763d86e13f4e427b52
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Shared relay, App transport and CI cutover ground

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW-05. Operator's whole-outcome Judge Dredd commission remains active. No elder review or new PR has been requested by this Principal.

## Committed and live

Runtime e786b8fca7b2aae83842e6763d86e13f4e427b52 contains managed relay, workspace projection, guarded Git directory selection, assigned-org committed review bodies, mixed check publishers, and truthful bypass evidence. Full make verify passed in gate08. The original HTTPS push failed because the OAuth credential lacks workflow scope. A retry used the pinned Principal SSH key, verified authentication as profrod-principal, and successfully pushed the same branch without changing shared Git config. Do not claim the failed first push succeeded.

Org 05f00b6a6fc29a53e01c2e54ee9bcf4a5f849312 is pushed. It adds one batched required governance invocation, reads debt exemptions from the integration base, tests NUL-delimited paths and append-only deletes/renames, and prepares opt-in local workflow mode. Full org make verify passed before commit. Native/hosted protections remain unchanged.

The dedicated org.zeroemployee.zeo.operating daemon now runs the clean e786b8f binary. Installed a private Python CLI from its wheel and hash-locked dependencies at runtime-operating-20260909/python, leaving other actors' global tools alone. Both generation1 consoles were verified idle and clean, retired via product terminal stop, and rotated to generation2. The same four allocated worktrees were fast-forwarded to org05f00b6a and runtimee786b8f before the new specs captured them. No additional worktrees were allocated.

Generation2 IDs are zeoruntime-master-g2 and zeoruntime-sparring-g2. Both completed model turns verifying their real GitHub identities, ZEO_INSTANCE_ID, both shared relay addresses, clean trees, and guarded git -C with log -3. Master is matorclawson numeric261499607; Sparring is profrod-sparring numeric210677307. Live project status showed assigned repository branches, immutable observed heads, commit timestamps and cleanliness. These are verified operator consoles, not an ActorEndpoint admission claim.

Master sent private relay message msg_7636114f872d45af to the existing Sparring instance. Sparring received and ACKED it and completed the commissioned read-only review of e786b8f versus93ee9e0. Its console verdict found no blocking defects within the four named areas: bypass evidence, mixed publishers, relay registration and cross-assigned committed bodies. It independently demonstrated git -C /tmp refusal. Both trees stayed clean. This is a real model-produced console review, not an external GitHub approval or filed cosign. The next review commission must freeze the final head before a merge decision.

Sparring noted silent fallback when ConsoleProject lookup fails. Principal treats that as worth correcting: pending code makes an unreadable project store or unavailable private relay refuse console environment construction; legacy non-project consoles remain supported only when no assignment exists. A regression test proves corrupt project bytes cannot select the corpus relay silently.

## Local CI and App ground

The running daemon executed and App-published successful local checks for both repositories:

- Runtime request b2764bf896f1811d0b10e609bf0f302d78f3daf81686e9cdc20ce8831ca401bf, heade786b8f, ci/zeo/runtime, receipt digest sha256:457cea8559ec32c2bd254e8da2d791c230bb7e6ee7c27efa7326d24520f0d154.
- Org request 4a4becaaa21f696c3be833230ce117dc3709674ca53afca184f4d5850e5d6b6f, head05f00b6a, ci/zeo/org, receipt digest sha256:f9882fe65500024a139cd5eebe2558fbc814fabd665ae831259c5aaa09949400. The org image is sha256:0d18ca32e590454fd13058de887def99e672c5233cc12ae2ebe21fb31e64006e, built from the frozen runtime wheel, locked dependencies in a venv and frozen org governance entry point. Both make verify and exact changed-governance checks passed without a private forge token in the worker.

The image experiment first misused an image ID as Dockerfile FROM, then hit Debian's externally-managed Python guard. Version3 uses a verified local base tag and an isolated venv. Prior experiment directories remain recorded under operating-proof-20260909. No other Docker context or VM was changed.

Pending CI retirement code verifies terminal host receipts and guest source/outcome, refuses any container referencing the job, records a separate guest retirement marker before deletion, and handles root-owned container files through guest-only sudo scoped to that one verified job directory. Actual org-job proof: an explicitly created readonly test container caused refusal; after removing that owned test container, product retirement succeeded and replay returned the identical receipt. Host logs, bundle and signed outcome remain intact. The first retirement experiment partially deleted controller files before hitting root-owned work files. Its remaining checkout was archived to operating-proof-20260909/ci-first-retirement-partial-repair-v1.tgz with checksum and explicit repair record before controlled removal. Do not misreport that initial experiment as automatic success.

Pending project CI observations trace real validated receipts, cap rows per repository, distinguish queued/in-flight-or-unknown/unverified, and label elapsed time as time to observed outcome rather than billed minutes. The daemon retires completed guest checkouts after24hours; host evidence archival remains separate.

## App integration findings and pending correction

The live standing monitor held on PR104, which belongs to the app workstream, because it inspected a local checkout before filtering the branch and used ambient SSH for private Git remote reachability. The App REST credential itself worked. Pending correction filters branch prefixes first, validates policy prefixes using the existing governance policy contract, observes advertised refs with the down-scoped App client, and fetches post-merge objects into a fresh private bare repository using the installation token. The token is not in command arguments or files; candidate Git config is not exposed to it. Existing Git object ancestry and parent-order certification remain the verifier.

A real product git-probe using the pending build succeeded as APP_GIT_VERIFIED against the advertised e786b8f branch and fetched its Git commit with the App token. It reported workspace_dirty true because further implementation is underway; this was a transport probe, not merge admission. Evidence: /tmp/zeo-app-git-transport-proof.json. Strict remote mismatch refused before the successful SSH push, proving the probe did not accept an unadvertised local head.

Installed policies runtime-principal-recovery-02 and org-principal-recovery-02 use the valid principal/zeo-runtime/ prefix, distinct Sparring reviewer, full repository implementation path scope, explicit delivery_actor bypass evidence and two-day expiry. The first policies used an invalid full-branch prefix and are revoked. New policy validation catches that at installation. The running e786b8f daemon still needs the pending branch-filter and App Git correction deployed, followed by explicit policy retry after repair.

## Cutover preparation and remaining finish line

Pending scripts/ci-cutover-v1.py prepares exact complete ruleset preimages, checks trusted current proof runs, records intent before changes, preserves all unrelated protections, switches required-check publishers before enabling local workflow mode, and reverses that order on rollback. Behavioral tests prove recovery after a lost successful PUT reply and refusal when a newer pending check supersedes old success. The script refuses the hidden bypass preimage under non-admin credentials. All known configured accounts lack repository administration. That remains the concrete final deployment credential dependency; no bypass list has been fabricated and no protections or repository variables have been changed.

The hybrid transition keeps macos-unit1 on ready PRs, moves Linux runtime and org checks to the App, and avoids a duplicate native main run once local mode is enabled. Fully local native launchd verification still needs a separate native worker/account or macOS VM with administrator installation; the Linux worker cannot supply that evidence.

Next: finish full runtime gate09, commit/push the verified pending batch, deploy it while preserving live seat state, freeze and independently review the final runtime/org heads, prove an actual App-controlled protected merge, reconcile active worktrees and archive inactive ones with remote evidence, and complete the self-contained operator cutover packet. Active app Master and other Principals are working and their PRs/trees must be preserved. No return to elders before the whole available implementation and integration proof are complete; do not stop merely because the administrator credential will be needed for the last settings change.
