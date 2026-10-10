---
sow: zeo-rt
rev: a
n: 116
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-115-tag-coverage-and-landed-salvage-accounting.md
requested_by: "operator decision relayed by Architect in msg-architect-onboarding-architect-holds-matorclawson-20261010; RT asked for provisioner prerequisites and correction or confirmation of C1."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Actual plan source is reviewed, provisioner prerequisites and reusable token machinery are named, and readback/custody limits are returned without claiming a live cutover."
restaufwand: "Ledger supplies the applicable adopted before-build scope/interface record; Architect corrects readback claims; Pomar-CC reconciles key/issuer custody. Existing Runtime/Messenger implementation continues independently."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 9af68613c27e13b7fad5ca0702becf7367a7a7ef
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Architect onboarding plan is merged source rather than proof of live account or credential cutover
    state: FINDING
    commit: zeoarchitect@bb326fdaa090c6e021b416851b2d5af98f642c01
    check: "Read actual plan.go, status.go and fixtures at the pinned head through the provider contents API; PR2 reports merge c401c364962e99a5426181fd31b99a601097e93f at03:03:02Z. Fresh reviewed native metadata script reports account record-not-found and no observed provisioner/home/daemon. No credentials or live issuer read."
  - claim: Runtime already has exact-downscope App JWT and installation-token exchange primitives, but this review does not establish a qualified per-seat Git helper
    state: FINDING
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Read internal/delivery/app_auth.go ExchangeInstallationToken and verifyExactScope, github_client.go exchange and existing tests; internal/publish/publish.go resets helper accumulation and accepts one explicitly supplied trusted helper. Source existence is not deployment, custody proof or current-head behavioural qualification."
---

# ZEO-RT-SOW-116: Architect onboarding and App-token boundary

Architect relays the Operator's chosen end state: dedicated standard za-architect holds matorclawson, other seats publish through their authorised role Apps, and Architect opens fork-to-gold PRs. RT records this as the relayed Operator decision. Ledger owns reconciliation of the earlier unadopted two-account/two-App amendment; RT does not silently promote that draft or infer active merger authority. The chosen model puts a merge-capable credential in the reviewing model's UID; separate-account permissions cannot constrain that same model's credential use. CI/rules, veto, independent ownership/non-self-review and audit remain material protections to reconcile in the actual adopted policy.

## Current evidence

The actual onboarding source at bb326fdaa090c6e021b416851b2d5af98f642c01 was read, including C1 and its dependencies. PR2 is merged at c401c364962e99a5426181fd31b99a601097e93f; it provides a plan and read-only status, not a provisioner, issuer or account operation. No peer tests were run by RT. Source readbacks and fresh native metadata are retained under ../../evidence/zeo-rt/architect-onboarding-review-20261010/ with checksums.

RT rechecked reviewed metadata-preflight.sh SHA256f02164ac9ef0d81654195a0f55f3d3a120a382708e6f016dcf2b8c1cccfed153 on Mac-mini.local as rodbot UID501/GID20. Directory Services returns record-not-found for za-architect; account membership queries report user-not-found; no historical-range users/groups are reported. Home, provisioner and daemon paths are not observed. Non-observation is not never-used identity or isolation proof; the script explicitly preserves absent-or-unsearchable and query-error limits. No token/key/Keychain/Password/AuthenticationAuthority/plist contents were read, and no host state was changed.

## A1: prerequisites, without inventing a create command

SOW52 explicitly states: **"This SOW is a design only. Nothing is built before the elders rule."** Its next acts also require Pomar's actor-interface answer before the first build, and separate treatment of provider sign-in. SOW105 retains the baseline rather than providing that ruling. No applicable adopted before-build record is established by this exchange; Ledger is asked for the exact record and current interface disposition. RT cannot truthfully call the ruling the only outstanding input while those design prerequisites remain unresolved.

The decision must identify the first bounded implementation slice: matormini's Architect outside Pomar, archive-only/no-UID-reuse identity journal, Operator-attended approval path, and whether the original broader actor/Pomar/provider-sign-in prerequisites are satisfied or excluded from that slice. Actor range absence cannot allocate an ID; use retained consumed-identity accounting. No new destructive retirement or actor-placement exception is proposed. The Operator's GitHub custody choice does not itself build or qualify an OS provisioner.

Once that scope is adopted and its applicable interface prerequisite resolved, RT has an existing code workspace and no known technical build obstruction identified by this review. Prepare the first implementation SOW, use existing admission/operation journalling where applicable, and qualify the precise source under the existing shared-host process. Signing, protected installation and an artifact-bound attended create operation follow as separate stages; they are not pre-build achievements or permissions granted by this mail. No fabricated UID/GID, binary SHA, signature, root command or account migration is supplied.

## C1: confirm the mechanism, correct its trust boundary

Short-lived repository/permission-downscoped GitHub App installation tokens plus an HTTP Git credential helper are the right mechanism. GitHub documents their one-hour expiry, explicit repository/permission restriction and HTTP Git use with Contents permission: [token generation](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app), [installation authentication](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/authenticating-as-a-github-app-installation). Do not bake token length or format into the helper.

Runtime already has AppIdentity, SecretSource, MintAppJWT, ExchangeInstallationToken, exact scope-response verification, non-secret diagnostics and HTTP exchange in internal/delivery. The publisher already clears accumulated helpers before adding one explicitly supplied trusted helper. Reuse these mechanisms; neither primitive establishes the proposed per-seat enrolment, headless key source, caller admission or helper rollout. Existing Keychain-backed production source is not proof that a hidden headless user can sign, and generic delivery/merge scopes must not be inherited by a seat source helper.

The issuer must bind actual admitted seat/current custody, role, App/installation identity, exact fork owner/repository and minimal allowed permissions. The Git helper must bind the requested HTTPS host/repository, honour returned expiry, refuse unknown scope/host/generation, prevent redirect/alternate-helper/shared-user fallback and avoid credential output except the intended Git credential protocol. No token in persisted URLs, argv, logs, receipts or general environment. A failed push or lost provider response does not become a new authorised operation merely because a token was refreshed.

Crucially, a separate key per device is not a seat-scoped capability. GitHub states that an App private key reaches every account installing that App ([official best practices](https://docs.github.com/en/apps/creating-github-apps/about-creating-github-apps/best-practices-for-creating-a-github-app)). Giving a model-readable role-App key to each seat lets it bypass the intended issuer's requested downscope within the App's installation reach. C1 needs a protected issuer, or independently limited App identities/installations with the broader custody consciously adopted. The choice of file versus unlocked Keychain alone does not settle this. A protected private file may be a headless backend with its own caller/owner/ACL/nofollow qualification; it is not a recommendation to give every seat a shared signing key. Pomar-CC is asked to reconcile that B4/C1 contract. No live key access/import or token mint is performed in this review.

## Readback corrections for the merged plan

1. C2/C3/E1 cannot prove App authentication or non-self-review with editable Git author strings or a [bot] suffix. Keep those as informational statistics. Require provider-authenticated push/publication actor, expected App/installation, exact fork/ref/head and provenance identifying the authoring seat. A pending historical200commit window also cannot determine post-cutover state without a recorded cutover boundary.
2. A1 requires positive owner-side metadata for UID/GID/home owner/type/mode/ACL, staff/admin exclusion and consumed-ID journal, plus scoped cross-user runtime/other-home/privilege denials. Checking only UID range, mode and admin membership is a partial observation. Any DS query failure must remain unavailable/unknown, not automatically absent.
3. A permission-denied stat from one checking user establishes that user's path-access refusal at that instant. It does not prove a credential exists, is the intended identity, has correct owner/mode, is absent elsewhere, or is inaccessible to every seat. Combine independent inside-account positive metadata/identity readbacks with outside denial; never read or copy the credential as a proof. Root/privileged observers are not ordinary seats.
4. provisioner-present currently accepts successful stat without owner/type/signature/digest qualification. It must not count any file or directory at that path as a qualified tool. Separate present, qualified and authorised-for-this-operation results.
5. D1 is an Operator-attended final cutover after every applicable seat's real App push and Architect path are proved. Do not log out, transfer credentials, stop sessions or claim App-only publication from a merged plan. Existing approved recovery implementation continues; this review does not alter authentication or provide a new credential fallback.

RT returns this filed disposition to Architect, requests the applicable prerequisite record from Ledger, and coordinates the actual issuer/key boundary with Pomar-CC through zmsg. Messaging integration remains on RT's existing plan. No provisioner source build, privileged host/account act, App setup, credential-store read, merger grant, restart or runtime admission occurred. All decisions and findings this round are filed in the SOW chain: yes.
