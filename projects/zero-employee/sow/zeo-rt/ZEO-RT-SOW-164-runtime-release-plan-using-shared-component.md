---
sow: zeo-rt
rev: a
n: 164
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-163-wake-revision-b-residual-contract-findings.md
requested_by: "operator directive 2026-10-10: release-not-checkout principle and Makefile/CLI requirement, relayed by Architect in msg-architect-release-principle-zeo-rt and msg-architect-makefile-cli-principle-zeo-rt."
status: FINDING
lifecycle: DESIGN-MEMO
issue_first: false
restaufwand: "Plan filed; shared schema/CLI and purpose-specific custodian pins, thin Runtime adapter implementation and exact-head qualification remain. No install, signing, restart or release publication grant inferred."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-derived-navigation-20261010
last_host: matormini
last_head_sow_repo: 1c3d456674ac113f47b403877d00e01753254dbd
last_head_work_repo: 51a0c83be30680b1a3684844fa0590b7a3159d49
ledger:
  - claim: Existing Runtime release primitives need a thin shared workflow adapter rather than a second release engine
    state: FINDING
    commit: zero-employee@51a0c83be30680b1a3684844fa0590b7a3159d49
    check: "Read Makefile install/install-tool and build-release-support; cmd/zeo-release-support/main.go, cmd/zeo/ci_deploy.go and docs/runtime-stable-publication-20260912-v2.md. Current make install builds from a checkout via go install; existing publication/support/cutover/selfdeploy primitives do not yet provide the proposed pinned one-command release install/upgrade/rollback interface. This is a source finding and plan, not a completed installer."
---

# ZEO-RT-SOW-164: Runtime release plan using the shared component

**Created:** 2026-10-10. **Last-updated:** 2026-10-10. **Status:** FINDING / design plan.

The runtime ships an immutable versioned platform bundle: zeo and sow-lint alias, platform-specific support/controller assets when the target needs them, release.yaml and digest inventory binding the full source commit, toolchain, OS/architecture, exact-head gate receipts and artifact hashes. Darwin packaging retains unsigned/signed digest linkage and signature requirements; deterministic unsigned output is distinct from signing reproducibility. The existing runtimepublication exact asset inventory is reused and schema changes require review; this plan does not silently reduce its receiving/signing checks or choose a new release version.

The shared workflow is ZEOCORE-SOW-14: zeocore owns release plan/admit/apply/reconcile/status and the typed adapter/JSON-lines exit family. RT's already-returned section4 owns durable stage intent, current authority, predecessor/descendant fencing, admission/resources and existing host actuators. Connect releasesupport, runtimepublication, runtimecutover and selfdeploy through that interface. No independent RT release engine, key loader or shell deployment framework is proposed.

The proposed project CLI surface is `zeo release install --request <pinned-install-request.json> --json`, with `upgrade` and `rollback` using the same typed request protocol. These are proposed verbs, NOT available commands today; exact request schema and shared Core command binding must be agreed before implementation. One invocation verifies a pinned published manifest and artifact fingerprints before and after receiving, refuses dev-tree destinations and unexpected final/parent symlinks, installs into a versioned release directory, retains the prior verified artifact and records the result. It stages a distinct activation intent only when the target's current promotion permits it; an install-only grant leaves the service cold. Upgrade binds the expected installed predecessor. Rollback names the retained exact version/digest and its own promotion/precondition; it is never automatic authority to restart or retry an ambiguous operation. Actor clients receive results, never keys. JSON output and fixed documented exits distinguish refusal, pending, completed and uncertain original effects.

The Makefile keeps make verify as the gate and gains make release plus a corrected make install (and upgrade/rollback conveniences) as thin wrappers around the installed, pinned CLI and shared Core workflow. Current install-tool uses go install on checkout source; retain it only as an explicitly named development/bootstrap transition, not the production installation contract. Build targets remain for development. Running services and peer tools must use immutable installed artifact paths; the development worktree is not a service working directory or executable source. Existing shell controllers are inventoried by exact digest/purpose/expiry and retired only after qualified replacement and original child/effect reconciliation, never while a predecessor can write.

The first adapter proof runs without production changes: tampered manifest/artifact, wrong platform/toolchain, symlink/dev-tree destination, expected-predecessor mismatch, revoked same-incarnation grant, before/after submission crashes, reopened uncertain original operation, still-live predecessor and health failure with separately refused/admitted rollback. Use existing lifecycle admission and resource arbitration. Focused and full gates bind the exact changed head; approved source/old main receipts do not cover newer code. No runtime admission is implied by a successful installer test.

Present release publication principal, protected signing custodian, fleet target identity and promotion executor remain NOT_ESTABLISHED from RT's authorised source inspection; Core must pin its adopted shared manifest/CLI schema and component release. Existing R41 source qualification/publication transition is not a signing/install/deploy grant. The Operator's principle directs the design and implementation route, while protected installation/activation still requires its target-specific current authority. No credential read, account/service change, release publication, installation, restart or deployment occurred in this plan.

Next: agree Core's typed adapter/CLI pins, implement the smallest thin Runtime interface on verified current main, qualify it through the ordinary host mechanism and submit exact-head review. Source file-open hardening and Runtime recovery/relay work remain active tasks. Messenger owns communication. All decisions/findings in this batch are filed in the SOW chain: yes.
