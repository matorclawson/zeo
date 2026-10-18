---
sow: zeo-rt
rev: a
n: 168
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-167-qualified-descriptor-read-and-bounded-storage-release.md
requested_by: "operator directive 2026-10-10: every runnable signed through the shared release component, relayed by Architect msg-architect-sign-all-runnables-20261010; add RT binaries and product identifiers to the release plan."
status: HELD
lifecycle: DESIGN-MEMO
issue_first: false
restaufwand: "Release inventory filed. Shared component audience/platform signing contract, reviewed migration from legacy identifiers, target-specific promotion and actual artifact qualification remain; no signing or installation executed."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-navigation-descriptor-20261010
last_host: matormini
last_head_sow_repo: 2c699d4429cc3af7b398a58ec7c9c7d7cb785465
last_head_work_repo: 62e01efd5037ad76b0952965d03b1d1f843d0f5e
ledger:
  - claim: Runtime release source contains thirteen executable main packages and one sow-lint alias to zeo
    state: FINDING
    commit: zero-employee@62e01efd5037ad76b0952965d03b1d1f843d0f5e
    check: "Enumerated cmd/*/main.go: thirteen unique non-test main packages; read releasesupport darwinNames and protected-native/CI-policy manifests plus Makefile install-tool alias. Exact inventory and ac.zeo.zeort identifiers are filed as a plan. Source tree9318b536 matches independently queried mergedmain0d402d72; no new artifact build or signature is claimed."
  - claim: Descriptor source PR243 is merged independently of installation and runtime admission
    state: FINDING
    commit: zero-employee@0d402d723854ff19e87a30fe6d58c6a5d41511b4
    check: "Independent gh pr view243 and current main API: MERGED20:37:33UTC from62e01efd, merge0d402d72. Exact merge tree matches inspected source62e. Earlier native/signed62e receipts remain historical qualification of their exact head; exact merge-head gate NOT_RUN and no deployment/admission."
---

# ZEO-RT-SOW-168: Runtime binary identifiers and the shared signing plan

**Created:** 2026-10-10. **Last-updated:** 2026-10-10. **Status:** HELD / release-plan addition.

This adds the Operator's all-runnables signing direction to SOW164's single Runtime release plan. It replaces no integrated record, signing implementation, installed identifier or grant. The component remains ZEOCORE-SOW-14: one shared sign-and-verify stage, with RT's existing release/provenance and host/lifecycle primitives behind its thin adapter. The formal ruling is being drafted by Ledger; no adopted ruling number or current build custody is invented.

## Complete source-owned executable inventory

Product namespace is zeort; each binary has its own stable identifier. These are proposed release bindings, not observations of existing signed artifacts.

| Executable | Identifier |
| --- | --- |
| zeo | ac.zeo.zeort.zeo |
| zeo-app-support | ac.zeo.zeort.zeo-app-support |
| zeo-archive-audit | ac.zeo.zeort.zeo-archive-audit |
| zeo-bootstrap | ac.zeo.zeort.zeo-bootstrap |
| zeo-ci-guest | ac.zeo.zeort.zeo-ci-guest |
| zeo-ci-policy-mirror | ac.zeo.zeort.zeo-ci-policy-mirror |
| zeo-ci-policy-release | ac.zeo.zeort.zeo-ci-policy-release |
| zeo-cutover | ac.zeo.zeort.zeo-cutover |
| zeo-native-controller | ac.zeo.zeort.zeo-native-controller |
| zeo-native-runner | ac.zeo.zeort.zeo-native-runner |
| zeo-org-governance | ac.zeo.zeort.zeo-org-governance |
| zeo-release-support | ac.zeo.zeort.zeo-release-support |
| zeo-repo-check | ac.zeo.zeort.zeo-repo-check |

The sow-lint name is the existing alias to zeo, so it resolves to the same signed bytes and identifier ac.zeo.zeort.zeo; it is not a fourteenth executable or separate signing input. Testdata probe programs are not shipped release assets and are not silently promoted into this inventory. The shared release manifest must enumerate every actual executable asset, including temporary tooling if retained or distributed; a newly shipped executable missing its binding must refuse the release. Third-party Go/node/git executables are not org-built products and their existing trusted pins remain separate.

Current source manifest groups nine Darwin runtime binaries, the Linux zeo-ci-guest companion, the separate protected-native-controller distribution, and the Linux CI-policy tooling pair. zeo-native-runner appears in both Darwin runtime and protected-controller manifests with the same product identifier; listing it in two groups never creates a second executable identity or grants a new protected install target. App-support is Runtime-owned source today; it does not reuse Zeo App's product identifier. An eventual ownership transfer needs a reviewed manifest change.

## Audience and verification

Internal Darwin releases use ZEO Runtime Code Signing, public certificate SHA1 093E02C58091461DDDC1320EC7F163B9854590B9. External Darwin distributions use the Operator's Developer ID Application identity and notarisation. The same logical product identifier remains bound to its declared audience and platform in the immutable release manifest; signing identity is not inferred from whichever key happens to be available. Linux companions need the shared component's adopted platform-appropriate executable signature/digest verification; Apple codesign/notarisation does not establish ELF verification. That exact Linux contract remains an explicit Core input, never an unsigned exception called signed.

The shared stage verifies immutable source/gate/unsigned digests and every asset before signer use, preserves the unsigned original, signs a separate candidate, records the signed digest and checks the exact artifact against the pinned identifier plus certificate requirement. A requirement containing only cdhash, a wrong product identifier or certificate, missing companion, ambiguous audience, tampered input or unverifiable signing result cannot produce a signed release. The signed/unmodified-code linkage and source/toolchain provenance remain required; a valid Apple signature alone does not prove the intended program. Public releases retain hardened-runtime, secure timestamp, Developer ID and notarisation checks from releasesupport; the internal audience cannot weaken that path.

Existing installed Runtime slots use org.zeroemployee.zeo; current public releasesupport expects com.zeroemployeeorg.zero-employee.<binary>, Team4CY8NU24K8 and the public Application certificate. Those are separate historical policies. This plan records new ac.zeo.zeort identifiers for future versioned releases; no installed binary is re-signed, old acceptance rule broadened or consent migrated in place. SOW13 proved stable consent across two builds only at a fixed path with the same identity and identifier; changing the identifier may require a new Operator consent and a reviewed target transition. Legacy artifacts and their verification remain available for rollback under their own exact policy. The shared schema/adapter must distinguish both audiences and legacy/new bindings before execution.

## Key access and failure feedback

The Operator created the existing internal identity; RT has no exclusive ownership. Historical canonical SOW13 and SOW14 establish the fixed-path proof, public pin and recorded login keychain. Their exact record_refs are preserved here. Architect's current thread reports the Operator's attended Messenger probe succeeded after unlocking login: the designated requirement bound ac.zeo.messenger.probe to the same certificate. RT neither reproduced that probe nor read a credential store; it does not establish that every build context has access.

Only the Operator performs unlock/access grants, ACL/partition/trust changes, exports or unattended keychain-policy changes. A shared custodian must report a locked keychain plainly when that state is actually established under its permitted metadata path; errSecInternalComponent by itself must not be falsely diagnosed as locked. Missing identity, denied access and uncertain causes remain distinct refusals, with no unsigned fallback, silent privilege change or key/password output. Preflight can defer before any signing attempt; once an attempt may have run, reconcile that original signed candidate and receipt before any new attempt. A source qualification receipt signed by the CI signer remains distinct from Apple code signing and notarisation.

## Integrated source and coordination continuity

Architect merged source PR243 at20:37:33UTC, merge0d402d723854ff19e87a30fe6d58c6a5d41511b4 from qualified62e01efd. RT independently verified PR state, main and matching tree9318b536. This is source integration, not installation, deployment or a fresh gate on the merge commit. SOW167's exact native/signed receipts and cleanup manifest remain unchanged. Records2c699 had fresh D2PASS458 and Architect approval, then Architect confirmed PR809 READY in ans_2594bea4a7790b1f; those old-head checks do not qualify this new filing.

Pomar corrected its earlier count request: only Architect owns attended tracev3, no RT count artifact or privileged action exists. Original75665 withdrew before a guest; original49043 preparation failed before image/base/kernel/manager/guest because its own D6 root was absent, then normally released; approval did not transfer to the mkdir successor. Later own unsigned UID503 np6601 under wrapper85342 reports two fresh-cache tarballGET200 with SHA512PASS and expected ping404, then original normal release20:46:37UTC. These are owner-verified diagnostic reports, not RT replay, protected410/native660 release qualification, full npmci recovery, signed installation or activation. The cooperative next-window deferral is fulfilled; no RT holder/queue or inherited lease remains.

Resume by agreeing the shared audience/platform/migration contract with Core, then implement only the Runtime adapter using verified current main and fresh exact-head gates. Core remains the single signing implementation owner; no per-seat signing script or credential loader is added. Runtime supervision, durable liveness observations and recovery fencing remain its unique implementation scope, while Messenger owns communication. No build, new signing attempt, key access, installation, production restart, deployment or actor/runtime admission occurred in this release-plan update. All decisions and findings in this batch are filed in the SOW chain: yes.
