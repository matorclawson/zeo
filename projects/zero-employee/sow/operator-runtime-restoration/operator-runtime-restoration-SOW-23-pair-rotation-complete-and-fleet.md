---
sow: operator-runtime-restoration
n: 23
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator-runtime-restoration#22
branch: master/zeoruntime-repo2
last_head_work_repo: a5226be14dd2bcb88f0536284f2e9626ec7510e9
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
---

# Pair rotation complete and fleet coverage review underway

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW22. The merge and rotation portion of the Operator commission is complete. Master advanced its Runtime branch through ordinary permitted merge a5226be14dd2bcb88f0536284f2e9626ec7510e9 and pushed its handover a3ce7d6a5f24ca8c26be08f6c65b020ba98b8eec. Both actual g4 launches were stopped through the lifecycle controller and reached RETIRED with retirement GONE. Plain project rotate advanced to generation 5 without new grants. Existing four workspaces, branches and heads were preserved. The initial start response was PARTIAL while Sparring activated; the later explicit project-g5-verified-v1.json proves CONSOLES_RUNNING, both zeoruntime-master-g5 and zeoruntime-sparring-g5 VERIFIED_RUNNING, and serving/console runtime pin 35b7d99f29d065c33f9df055dfa4d5051e94f57b with runtime_upgrade_available false. Do not mistake the initial partial observation for the final state.

Both new seats performed actual model turns under exact registered identities. Master is executing the fleet CI implementation through its own stream machinery in its assigned Runtime workspace; Principal has not changed those source files. Sparring independently filed design verdict 8a5349fdcd641341834d3f18e0bac09d7bd6a6d6, ruling/SPARRING-VERDICT-SOW22-FLEET-WOODPECKER-CI-CHARTER-2026-09-09.md, including g5 operation and merge attestation. Principal read the whole verdict. This is design-stage co-sign, not code acceptance. Sparring was instructed to push its verdict for durability and then review Master's eventual candidate.

Sparring identified six concrete acceptance gaps, now routed to Master: mechanical congruence between required checks and discoverable enrollment; explicit diagnostics for source exclusions, behind-base and changing heads; head-only versus merge-context semantics and base-advance refresh; separate source-read and publication token scopes; foreign publisher detection and refusal to overwrite; concrete global/per-repo concurrency, pending, byte, TTL and fair-share limits. The actual incident invariant is that the required-check surface exceeded publisher visibility. Fixing only one branch prefix would not close it. These conditions must be tested against the actual implementation before cutover. Native macOS requires a new compatible plan/receipt contract, preserving v1's hard-pinned Linux semantics.

Remote discovery added a ninth live ZEO repository, zeroemployeeorg/homework-pub-booking. Its active zeo.yml installs zero-employee and runs corpus/changed governance checks; main ruleset is 21196831. Its ci.yml requires Python 3.12 lint/format/public tests plus advisory scaffold runs and compile probes. Its separate manual grade.yml consumes private grader tests and model credentials and publishes an archive/comment; that is not interchangeable with uncredentialed PR CI. The initial eight canonical repositories remain as listed in SOW22. All nine observed permission sets allow push and deny admin. GitHub code search omitted some already verified installed repos, so the union of local bytes and remote search proves nine enrolled repositories, not an exhaustive absence claim. Continued owner/default-branch inventory remains necessary.

Existing workflows include main push, nightly/scheduled and manual verification in addition to PR checks. This event coverage was explicitly routed to Master; a PR-only first unit does not complete fleet migration. Per-repo plans must preserve exact verification behavior, including current org changed-governance v2 and native Runtime macOS checks. An optional Operator clarification about release/deploy migration remains pending; those workflows are not silently removed or declared out of scope.

Tart 2.36.0 bounded internal CI dependency proposal has been delivered to Master with official release provenance, exact archive digest, download/age evidence and resource plan. No Tart installation or VM image pull has occurred at this filing; Principal waits for the technical disposition while doing independent inventory. Current Runtime Linux-local plus macOS Actions and org hosted CI remain operational. No further administrative cutover occurred. Operator admin credentials remain intentionally on the separate host.

Evidence: projects/zero-employee/recon/runtime-fleet-ci-20260909-v1 contains 22 explicitly selected nonsecret evidence files plus a SHA256/length manifest: initial local/remote inventories, all nine live workflow bodies, permissions, dependency proposal, stop/rotate/start/final status, exact relay bindings and delivered commissions. Private source root is /Users/rodbot/.local/share/zeo/runtime-fleet-ci-20260909-v1. No credential file or signing key is included. The initial start response and later verified response are both preserved so temporal transitions remain auditable.

Four units remain: independent fleet implementation and review; isolated native worker and receipt integration; complete repository/event plan enrollment; proof-gated bulk cutover with rollback preimages. Master owns Runtime code, Sparring independent verdicts, Principal inventory/provisioning/rollout/reporting. All decisions/ruling-requests this session are filed in the SOW chain: yes. This is a durability checkpoint during active execution, not a stand-down.
