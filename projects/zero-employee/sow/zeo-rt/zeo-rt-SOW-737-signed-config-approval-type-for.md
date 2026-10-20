---
created: "2026-10-20"
done_when: Exact-head required Council repository gates and meaningful config-approval sign/verify refusal tests exit0 in admitted worker; independent review and zeocouncil receiver approve typed contract; Runtime helper receives exact verifier port without treating PR approval as config authority
genre: sow
lifecycle: DESIGN-MEMO
"n": 737
project: zero-employee
requested_by: operator directive 2026-10-20 Architect msg-architect-20261020T005206Z-040504
restaufwand: 3
rev: 1
schema_rev: 17
seat: zeo-rt
sow: zeo-rt
sow_repo: rodriveracom/org-zeroemployeeorg
status: HELD
updated: "2026-10-20"
work_repo: rodriveracom/zeocouncil
your_next: Bind maintainer no-competing-writer/current base/exact CLI adapter and tests; implement distinct typed configapproval contract and deliver governed reviewable contribution to zeocouncil.
---

# zeo-rt-SOW-737 — signed config-approval type for the Mac root helper

sow: zeo-rt-SOW-737

## Actual allocation and one-repository scope

Architect msg-architect-20261020T005206Z-040504 at 2026-10-20T00:52:06.166972Z allocates a NEW SOW in zeo-rt for this contribution, owner zeo-rt, receiving maintainer zeocouncil, independent Council review, exactly ONE work_repo rodriveracom/zeocouncil. Installed supported mint actually reserved n737 with reserved:true; no identifier was chosen by hand. Council receiving coverage is zeocouncil-SOW-03; this separate contributor SOW does not transfer project ownership, keys, signing authority or self-approval to Runtime.

This assignment covers the signed config-approval type, signing/verifying integration and smallest CLI adapter/tests. The Runtime-side v3 privileged helper, two fixed targets, payload hash, durable consumption, prior-config custody, kickstart and health stay in the Runtime repository under its own applicable SOW. This is NOT part of zeo-rt-SOW-715's -02 bootstrap scope, and this SOW does not silently cover edits to Runtime. Architecture and actual contribution receiving remain zeocouncil's responsibility.

Documentary HELD is the supported issued assignment handoff status, not suspension of the actual allocation or an extra general permission prerequisite. Investigation and specification may proceed now. Source execution, qualification and effect remain unrun at issuance. Existing P1 first-bootstrap checkpoint has priority; v3 signature-contract checkpoint01:10Z and review-ready target02:00Z are Root's stated targets, conditional on actual owner inputs/admitted execution, not invented receipts or guaranteed completion.

## Exact scope and one-writer partition

Initial proposed NEW files: internal/configapproval/approval.go and internal/configapproval/approval_test.go. The smallest signing/verifying CLI adapter and tests are included in this assignment, but exact existing shared CLI paths and immutable base must be named with the maintainer before editing them. Root inspected Council source07dfb5bdfd4bac6777216aa7ce65a8c5b9a6624a as contract evidence; it is not silently adopted as current implementation base. Existing active work and conflicts must be inspected. Maintainer no-competing-writer/current-base confirmation was requested via msg-zeo-rt-ledger-rt-ledger-configapproval-contribution-owner-partition-20261020; it was not received at issuance. Record actual branch/worktree/base/head and receiving source partition when supplied, preserving existing writer checkpoints. Do not invent a clear partition, widen a CLI framework, duplicate signing infrastructure or wait on a new general permission round for already-covered work.

Root contributes in an isolated Council worktree through its normal governed source contribution path. No direct trusted-source push, actor/session/path swap after refusal, private key read or foreign configuration mutation is granted. Preserve exact actual denials and resolve them through the supported owner route. While a concrete shared-path input is missing, continue read-only code/contract investigation and nonconflicting covered preparation.

## Contract and security invariants

The full receiving-contract.md below is the actual contract draft committed99557e24a22e040a1089631f8e5e6f99397d6c64, SHA256 d0762a11321b5ec81a2d183c498eb1a527eb949f97d82aac592862f95eb4ed14, read in full by issuer. This allocation covers implementing and refining that draft with the receiver; the draft is not independently adopted wire semantics or runnable verifier. Actual source-owner choices about framing, sizes, trust/key-role, approval identity/reuse/revocation and bounded verifier return remain explicit before integration; no guessed CLI or request-supplied trust.

Use a distinct typed config-approval domain from zeocouncil-verdict-v1/pr_review. Exact service identifier and SHA256 of exact config bytes must be signed and verified without reserializing the original signed bytes first. Reject wrong domain/type/service/hash/key role, ambiguous or untrusted key, malformed encoding, duplicate keys, unknown fields and oversized inputs before authorization. Reuse the maintained Ed25519/trust mechanism under Council ownership; do not reinterpret PR approval or unsigned wrapping as service/config authority. Approval reuse/consumption must fit Council's actual model and Runtime's durable ledger boundary; neither a signature nor source review alone grants a live install/restart.

The maintained verifier interface must have explicit bounded input/output/failure semantics suitable for a separately root-installed pinned port or an owner-approved library. No runtime download, caller-chosen executable/path, arbitrary shell, service-account/binary/register/lane change or new trust framework. Actual privilege installation and independently adopted public trust stay with their real owners. Author/signing responsibilities remain separate from independent reviewing/approval.

v2 commit43716d43e26dd7d067a108ec5da720d729d1cfe9 is withdrawn from operator-page/execution by Architect ans_5e00291c24cbf7e0, preserved only as source history. No owner action, helper install, sudo grant, service update or executable v3 exists from this assignment. It does not revive the prior fallback.

## Checks, receiving and usable acceptance

All candidate tests/builds/gates execute only in the actually admitted isolated worker, with exact source/tool/venue/receipt bindings. Inspect the current Council contribution instructions and required gates, then run those exact gates plus meaningful typed config-approval cases: valid exact service/bytes, wrong service/hash/domain/type/key-role, malformed/duplicate/unknown/oversized payloads, invalid signature, unauthorized trust, and agreed reuse/revocation and bounded verifier failure behavior. Do not fabricate a command before reading the actual implementation. AST/format/compile-only evidence is not full acceptance; authored tests are NOT_RUN at issuance. No other job's receipts transfer.

Every implementation commit and PR description includes standalone sow: zeo-rt-SOW-737. Open the reviewable PR when the normal established workflow permits. Include exact partition, contract decisions, validation and limitations, receiving zeocouncil and independent review owner. Council maintainer receives architectural compatibility; independent Council review/signature must remain independent of Root author/signing role. No self-approval or borrowed PR approval. Keep Runtime helper source/qualification in its own repository and SOW.

Acceptance is a usable independently reviewed signed config-approval contract and bounded verifier port received by Council and then by the separate Runtime helper workflow. Root must demonstrate the exact signed approval binds one fixed service to exact payload bytes, wrong inputs refuse and actual key-role/reuse semantics hold. The first Council config use references config0ab20d5cf6e1d6a3cdfc977eefff1f4989070732f96f5792a0dddc00a72b3d59 from merged PR45; actual signed approval and future merger service approval are separate real artifacts, never invented here. A PR, passing test, valid signature or helper installation alone does not establish application health or new-seat register acceptance. Those consuming effects and secret-free health projection remain with their named owners under their own coverage.

## Exact contract draft retained

The following full text is retained as immutable issuance input, including its historical statement that coverage had not yet issued; the preceding allocation resolves that coverage gap only, not the draft's unadopted wire/native conditions.

sow: zeo-rt-SOW-715

# v3 signed fixed-service config update: concrete contribution draft

Authority: Architect ans_5e00291c24cbf7e0 overrides the earlier Council-only
fallback. v2 commit43716d43e26dd7d067a108ec5da720d729d1cfe9 MUST NOT be put
on the operator's page or executed. Preserve it as source history. No owner
action, sudo grant, helper installation or service update has occurred.
P1 Hetzner bootstrap remains first; v3 is the separate side deliverable.

## Fixed root interface

One root-owner installation provisions the helper, signature verification port,
root-protected independently adopted public trust, fixed target descriptors,
private original/approval ledger and an exact argv sudo grant. No credential or
caller-selected executable/path is accepted. Unlike v2, it does NOT embed each
future config in the owner action.

The constrained trigger submits bounded config bytes and a signed approval.
Wire framing/size is explicitly agreed before source integration; no runnable
CLI/API is claimed by this draft. The verified signed payload must bind BOTH
the exact service identifier and SHA256 of the exact bytes to be installed.
The helper compares that hash itself, maps service to its compiled allowlist,
and never takes a filesystem path from the request.

| Service | Fixed target | Fixed system job |
|---|---|---|
| ac.zeo.zeocouncil | /usr/local/etc/zeocouncil/config-v1.json | ac.zeo.zeocouncil |
| org.zeroemployee.zeo.merger | /Library/Application Support/zeomerger/config.json | org.zeroemployee.zeo.merger |

An approval is not transferable to the other service or different bytes. A
missing/invalid/untrusted/wrong-domain/wrong-type approval refuses BEFORE config
publication or restart. Duplicate keys, malformed encoding, oversized inputs,
unknown fields/services and ambiguous trust refuse. Retain the original signed
bytes/digest and actual verifier result, without reserializing before signature
verification. Root trust/key-role authorization comes from independent Council
adoption, never a request-supplied key or a locally self-declared hash.

Approval consumption and config intent are journaled durably under one owner
lock before effect. Existing original/unknown outcome is reconciled, never
automatically replayed. Council must bind approval identity/reuse/revocation
semantics to its actual signing model; this draft does not fabricate them.

Reuse v2 fixed target protection, prior-config root-private custody, expected
candidate inode/content check, directory fsync, single fixed kickstart, bounded
health and terminal receipts preserving primary errors. No shell, credential,
service-account/binary/lane/register edits, foreign-object restoration or second
kickstart on unknown outcome. A complete file hash is a stable snapshot only.
Cooperative locks still require owner coordination of legitimate config writers.

## Smallest missing owner capability and proposed partition

Inspected actual Council source at07dfb5bdfd4bac6777216aa7ce65a8c5b9a6624a:
cmd/zeocouncil/main.go verify calls internal/verdict.Verify. The existing
verdict/v1 domain is zeocouncil-verdict-v1 and Validate requires kind=pr_review
with repo/PR/head. It does NOT verify a service/config authorization. Do not
interpret a PR approval or an unsigned wrapper around it as the missing grant.

Proposed Council contribution, contingent on maintainer no-overlap and actual
source SOW allocation: a separate typed signed config-approval contract using
the existing Ed25519/trust owner, with a distinct domain, strict validation,
sign/verify integration and negative signature/target/hash/reuse fixtures.
Candidate partition is new internal/configapproval/{approval.go,approval_test.go}
plus the smallest agreed cmd/zeocouncil CLI adapter/tests. Exact existing shared
CLI files require maintainer allocation; no edit/claim of those files yet.

Root owns v3 helper/installer/approval-journal integration and receives the
maintained bounded verifier return contract. This may call a root-installed
pinned Council verifier through fixed argv, or use an owner-approved library;
no guessed command, unreviewed crypto implementation or runtime download.
Council independent review must be separate from author/signing responsibility.
Existing Council project ownership is not transferred to Root.

## Required owner inputs and acceptance

- Council: typed payload/domain/key-role trust and consumption semantics;
  maintained sign/verify interface, exact source/pin and existing writer status.
- Ledger/merger: actual reviewed future config bytes/hash and fixed secret-free
  application-health projection. explain's help says it reads the published
  observation, not private config/journal/key/register/network; that statement
  alone does not clear observation contents or prove health after an update.
- Root: exact isolated qualification and privileged/native receiving; current
  file ownership/ACL/lock/fsync and crash/failure evidence. No such evidence
  exists from this draft or previous static reviews.

First actual use is Council config0ab20d5cf6e1d6a3cdfc977eefff1f4989070732f96f5792a0dddc00a72b3d59
from merged PR45, now with an actual Council-signed config approval. A future
merger update requires its OWN actual signed approval/bytes and health proof.
The operator performs one reviewed capability install, not one per config.
Tests, PRs, signature validity and installation alone do not complete health or
new-seat register acceptance. Existing source/records remain, no live mutation.

This is a concrete contract/contribution draft, NOT adopted wire semantics,
issued cross-project source coverage, runnable verifier or review-ready v3.


## Resume and reporting

All decisions and ruling requests recorded by this filing are in this SOW chain: yes. Next checkpoint: owner receives actual737 issue, maintainer binds no-overlap/base/exact adapters and typed contract, then Root delivers the smallest qualified contribution through independent review. Preserve -02 bootstrap, v2 history and existing pending work. Report meaningful changes, precise missing owner inputs or actual refusal; no duplicate mint or date-only acknowledgment loop. No source implementation, test/native run, signature authorization, helper installation or consumer outcome is claimed by issuer.
