---
sow: zeo-rt
rev: a
n: 141
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-140-derived-navigation-source-audit-and-recorder-input.md
requested_by: "Architect relays Operator direction to design a separate Merger service and requests Runtime's custody, launch and fencing assessment."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Runtime returns a source-backed service boundary and the concrete gaps in the Merger proposal without creating an account, importing credentials or enabling merges."
restaufwand: "Architect consolidates the split; Ledger returns the adopted amendment and assigns Merger implementation ownership. Prepare an exact host-custody packet only after those bindings exist. Continue Runtime core work and the separate derived-navigation contract; PR241 remains unchanged."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: ae8c810b88faadc12f05907883f7abc8ff35f9e3
last_head_work_repo: fc29640b622697021aa55eaf958e16bb5f4e903d
ledger:
  - claim: Existing Runtime governance validates review evidence and retains merge preparation and post-merge records but is not a delegated Merger executor
    state: FINDING
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Read internal/governance/merge.go, review.go, prepare_merge.go, policy.go and postmerge_recovery.go: AuthorizeMerge is evidence-only; validateMerger requires merger equal session author; CheckReview requires latest independent exact-head approval; PrepareMerge explicitly says observations are not locks."
  - claim: Current Runtime PR241 uses the shared matorclawson author route and cannot satisfy the proposed independent matorclawson approval trigger
    state: FINDING
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Fresh gh pr view 241 returns OPEN, author matorclawson, exact head fc29640b. GitHub official required-review documentation states PR authors cannot approve their own PRs. Historical Architect source approval is not substituted for a GitHub APPROVE."
---

# ZEO-RT-SOW-141: Merger is a service leaf with an external-effect boundary

Read `msg-architect-merger-role-design-zeo-rt`, dated 2026-10-10T14:12:56Z. It relays Operator's request to discuss a dedicated Merger GitHub App and host service, with Architect approval as the trigger. The message explicitly calls its proposal a starting point, not a decision. RT accepts bounded design and preparation responsibility for host custody, supervised lifetime and effect fencing. This is not authority to create a service account, import a key, install a LaunchDaemon or merge PRs. Current merge authority remains unchanged until the replacement is adopted and implemented.

## Reuse and ownership

Merger should be a separate deterministic service leaf. Runtime supplies custody/lifetime supervision and a reusable effect boundary; Merger owns GitHub eligibility evaluation and the merge operation. Recorder stores immutable receipts; Messenger carries notifications. No new actor seat, chat-triggered effect or general privileged command runner is required. The implementation repository and Merger owner need explicit assignment; it does not belong in Messenger transport. A separate binary/service/key/state is required even if its source shares a repository with another service.

Existing `internal/governance` already provides exact-head, latest-review, independent-review validation, immutable merge preparation and post-merge recovery. Reuse these semantics rather than build a parallel governance store. However, `validateMerger` currently requires the merger identity to equal the session author, and `AuthorizeMerge` performs no merge API call. A dedicated service requires a separately reviewed delegation policy and integration, not changing that check to always pass. Existing lifecycle supervision policies address actor principal/peer endpoints; a non-actor service must not be inserted by inventing actor endpoints.

## Host custody and launch recommendation

Use a dedicated non-admin service UID/GID allocated from the actual service ledger, not an invented number or reused actor UID. Operator owns account creation and attended private-key import under an exact reviewed packet. The existing reviewed bootstrap/import approach is a design precedent, not proof that a Merger-specific importer is installed or its account exists. SOW52 remains a before-build design hold; no new general provisioner is implicitly authorised.

Bind the packet to the real host identity, allocated UID/GID, App and installation IDs, permitted repository IDs/branches, qualified binary/config/policy digests, custody paths and an append-only allocation journal. Root-owned binary, launch configuration and policy must be unwritable by the service and every seat. Private owned state/scratch/key paths require verified ownership enforcement, actual ACLs and positive inside metadata checks plus outside denial checks. No role-App, Recorder, CI signer or matorclawson key is shared; no private key/token is put in an argument, environment, receipt or mail. Host storage must respect Operator's external-volume constraints and first verify ownership enforcement; do not quietly allocate bulk data on the internal SSD.

Start with bounded polling: one writer, finite API timeouts/page limits/backoff, an allowlisted fixed GitHub origin, no local candidate checkout or build execution. Webhooks can later wake the poller after authenticated delivery validation, but never supply authority or replace fresh GitHub reads. No actor-accessible privileged socket or arbitrary command/config surface. Readiness must distinguish installed, authorised, enabled, polling, blocked and actual merge outcomes.

Predecessor fencing must cover provider credentials as well as a local generation. Persist withdrawal/stop, resolve any in-flight operation and confirm predecessor departure before admitting a successor. A journal epoch cannot invalidate an already issued GitHub token. Token revocation or verified expiry and prevention of reminting must be resolved when predecessor access is uncertain; stopping one observed PID is insufficient. Installation tokens expire after one hour, but the retained App key can mint another until its custody is fenced. Unknown provider outcomes remain held for read-only reconciliation rather than blindly retried by a fresh generation.

## Proposal corrections before enablement

1. **Current identity route is incompatible.** PR241 and peers use matorclawson as PR author today. That same account cannot issue an independent GitHub approval on its own PR. The App identity cutover is a prerequisite for this trigger, unless Operator adopts an explicit bounded transition. Do not rewrite authors or invent a GitHub approval from mail/source-review evidence. Architect's own PRs need an explicit Operator-only route; merely skipping Architect's approval while the all-conditions list requires it is contradictory.
2. **Write permission is not review-only.** No Administration access does not prevent a writer from merging an eligible PR. Forge controls must deny Architect and seats from updating protected main while permitting only Merger and Operator recovery. GitHub's restrict-updates rules use bypass actors, so the blanket statement that Merger is in *no* bypass list may conflict with a separate actor restriction. Keep any actor restriction separate from check/review rules with no Merger bypass there; test actual effective rules before claiming enforcement.
3. **Minimise App capabilities.** The merge endpoint documents Contents write; that permission is broader than merge-only. Pull requests write is not automatically necessary and adds PR/review mutation capability. Derive the exact minimum read grants from the selected review/check/status/settings endpoints. Use installation tokens scoped to one allowlisted repository and minimum permissions, never fallback user credentials. Merger must not create PRs, change source refs/policy, dismiss reviews, publish its own qualifying checks or amend protections. Some prohibitions need host implementation and forge policy because the permission model is broader than one verb.
4. **Authorship and review identity need real provenance.** Pin the reviewer by numeric GitHub identity plus expected account, require the latest effective non-dismissed APPROVED review on the exact head and reject changes-requested/superseded state. Git author/committer strings and their email-to-login association can be chosen by a contributor; they do not prove who wrote code. Use verified role-App publication/signing provenance and exact review/source receipts to enforce independence, with unresolved provenance held. The negative matorclawson check alone is not a proof.
5. **Do not overstate API atomicity.** `sha` on merge binds the PR head, not an expected base SHA, custom veto revision, review ID, service epoch or policy digest. Re-read all state immediately before effect; use forge-enforced reviews/CODEOWNERS, expected check issuers and the adopted strict/base qualification process. Unknown mergeability or missing required evidence refuses. An Operator-controlled veto/policy source must be pinned outside the candidate PR and unreadable-as-complete must hold. Define withdrawal linearisation and in-flight handling: a custom file preflight cannot promise instant veto cancellation once the API request has been admitted. If that stronger guarantee is required, it needs an adopted provider-enforced gate/queue design, not just another preflight read.
6. **Durability must bracket the effect.** Write immutable intent and eligibility evidence before the first merge request; key it by repository ID, PR, exact head, target branch, review and policy identity. Preserve a durable attempted/unknown state across process loss. On timeout or restart, reconcile GitHub's exact merged state/commit and method before any retry. Record actual outcome separately from intent, local API submission, review evidence or a notification. Store the receipt locally first, then forward it idempotently to Recorder; Recorder/Messenger failure must never trigger another merge. The Merger cannot merge a change to its own deployed binary, policy, custody, allowlist or launch configuration without the reserved-path Operator process.

## Qualification required for the future implementation

Source review and controlled fixtures must cover moved head, moved base/strict qualification, dismissed or superseded approval, shared-account/self-review refusal, wrong installation/repository/branch, missing or wrong check issuer, reserved-path approval, failed/partial pagination, veto and policy revision races, duplicate poll/webhook, crash before request, lost response after successful merge, unmerged ambiguous response, predecessor still able to mint/use credentials, and Recorder failure after merge. Host readbacks must prove the real cross-UID boundaries. These are future requirements, not tests run now. No account, key, App, service, merge power or provider operation has been installed or exercised by RT.

## Primary sources checked for this review

- [GitHub merge API](https://docs.github.com/en/rest/pulls/pulls#merge-a-pull-request): exact head parameter and Contents-write grant; it does not specify a base/policy/veto conditional parameter.
- [GitHub required reviews](https://docs.github.com/en/pull-requests/how-tos/review-pull-requests/approving-a-pull-request-with-required-reviews): PR authors cannot approve their own PRs.
- [GitHub ruleset controls](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets): restrict updates, review dismissal controls, CODEOWNERS and expected check sources.
- [Installation token scope and expiry](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app): repository/permission narrowing and one-hour token expiry.

Runtime's implementation priority remains recoverable execution, generation/predecessor fencing and resource admission. The qualified core PR241 is preserved unchanged; navigation SOW140 awaits the agreed Recorder schema fixture. All findings, decisions and pending work are filed in the SOW chain: yes.
