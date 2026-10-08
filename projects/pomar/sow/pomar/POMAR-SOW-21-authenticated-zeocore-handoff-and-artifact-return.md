---
sow: pomar
n: 21
rev: 1
created: 2026-10-05
updated: 2026-10-05
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Authenticated zeocore handoff and verified bounded artifact return"
requested_by: "operator directive 2026-10-05 adopting council ticket769 comment5999169670"
supersedes: POMAR-SOW-20-zeocore-project-environment-and-runtime-handoff.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zeocore-preparation-20261005/execution-followup/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zeocore-preparation-20261005/execution-followup/pomar
branch: dev/bounded-agent-artifacts-20261005
last_host: ENG-UK-0006
last_head_sow_repo: ba3e1d36ea624e54f8adcc0807d6a2a4f8e10dd1
last_head_work_repo: 1f250d0290590cc862c15d34d0bbccb6887c2562
issue_first: true
execution_model: OPERATOR
owner: "Pomar rodbot owns environment/socket/receiver; RT owns and persists task intent and consumes results; zeocore responsible seat owns release decisions; Ledger owns recipient integration"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Fresh sign-in is complete and broker authentication/readiness are observed. No inference task is submitted: RT's exact durable task text, operation ID and input digest have not been supplied. RT has the current binding and tested bounded artifact contract in ticket763 comment5999443293."
next_three_acts:
  - "Consume RT's persisted bounded request and verify its exact text/digest plus current authenticated environment/session/incarnation/source/effective policy"
  - "Invoke the owner socket once with RT's identity; retain operation/events/permissions and inspect uncertain delivery without replay"
  - "Return guest analysis/gates/diff plus actual wheel/sdist through verified bounded copy-out; file measured execution or export failure with its owner if necessary"
abweichung: ON-TRACK
restaufwand: 3
ledger:
  - claim: "Guest sign-in and public readiness are observed in the retained zeocore incarnation"
    state: PASSED
    commit: 1f250d0290590cc862c15d34d0bbccb6887c2562
    check: "Rod completed renewed private device flow; retained GET agent/session reports authenticated true, actor/environment alive, recovery ready, original source/session/incarnation and zero task operations. Challenge/authentication bytes excluded from org evidence"
  - claim: "Owner-controlled network policy is documented and bound to incarnation evidence"
    state: PASSED
    commit: 1f250d0290590cc862c15d34d0bbccb6887c2562
    check: "Host GET exposes environment.spec.allowedHosts. Retained effective-policy-v1.json binds its observed six exact DNS hosts to source/session/incarnation/scope and policy SHA a50874aaee2c3624cb23d43bc270568370124d43edcfba3c7fe4c5e9d6c01d10. Restart adopts current profile policy, not immutable policy"
  - claim: "Binary candidate receiver validates actual received bytes and retained task identity"
    state: PASSED
    commit: 1f250d0290590cc862c15d34d0bbccb6887c2562
    check: "Binary invalid-UTF-8/NUL round-trip, private receipt/permissions and identity/completion/corruption/base64/path/duplicate/budget/existing-destination/symlink refusals pass; full race suite passes. These are synthetic receiver checks, not an actual zeocore candidate"
  - claim: "Required exact-head Pomar publication gate passes"
    state: PASSED
    commit: 1f250d0290590cc862c15d34d0bbccb6887c2562
    check: "make-verify-receiver-v2.log names exact head and GREEN with required private hygiene, all Go tests, static Linux ARM64 shim, clean pinned Swift build/28 tests and Virtualization signing. V1 capacity refusal remains retained; unused reproducible preparation base reclaimed after hash/reference/open-handle checks"
  - claim: "Actual RT-owned zeocore inference, release-gap verdict, project gates and candidate"
    state: HELD
    commit: none
    check: "RT durable request not yet supplied. No inference, version recommendation, zeocore test/build verdict or received wheel/sdist is claimed. This is a concrete RT handoff block, not a council clearance request"
---

**Created:** 2026-10-05 · **Last-updated:** 2026-10-05 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-21: authenticated zeocore handoff and artifact return

The operator adopted [council5999169670](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5999169670). It instructs the existing first zeocore assignment to proceed after sign-in and RT's durable task, without a further clearance round. It separately calls for explicit owner-controlled network-policy restart semantics and actual wheel/sdist bytes returned through bounded copy-out. This adds to SOW20; its earlier pending-authentication observations and original timestamps remain intact.

## Authentication resolved; RT owns the remaining input

The old private challenge expired. One new login operation login-zeocore-device-v2 used the same incarnation and device-code flow; no host or shim credential was copied. Rod replied Signed in. The subsequent public broker GET reports authenticated true, actor/environment alive and recovery ready, with Operations still empty. Login state sent alone is not authentication evidence; the later account readback is. Challenge and auth-store bytes are excluded from committed evidence and ticket comments.

The running owner remains rodbot transient30749, birth Oct5 16:37:38 London, tool session80717. VM helper30916 and environment zeocore-release remain unchanged. Session session-347e8fdcf658ef8f745a71e3c391cdea, incarnation dcaadffb7d06895b88a3b9fc5b27e0cb, workspace workspace-zeocore-release, scope scope-dcaadffb7d06895b88a3b9fc5b27e0cb, source7124cae6ed4ce1427295e7091e6f407a8b290283. The running supervisor/helper artifacts remain bound to reviewed source3825bf4; the new export receiver does not replace them. One coding VM remains2vCPU/4GiB. The owner socket stays0600; no account/ACL or remote endpoint changed. Original development85286 and permanent _pomar96104 are unchanged.

[Pomar ticket request](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5999287567) supplies bindings, scope and export bounds. [RT ticket handoff](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-5999443293) confirms authentication and supplies the complete manifest contract and input-digest encoding. RT must persist and supply its intent/seat association, exact text, operation ID and digest. Pomar then invokes its own socket once, retains public operation/events/results and returns them for RT consumption. This first integration is owner-mediated, not an automated message recipient or organisational acknowledgement. A timeout or CurrentJournalAbsence gives no replay authority. Ledger's integration and RT's matormini signing/post-merge qualification remain separate owner work.

No RT task bytes were supplied to this seat by filing. No inference was attempted, so this is an input handoff block rather than an invented provider execution failure. The next action belongs to RT. Guest release-gap classification, version recommendation, project tests/build and clean install/import results remain unproduced; the earlier0.11.0/19-commit observation remains preparation evidence.

## Effective policy can change under owner control

PR49 retained source/base/image checks are deliberately distinct from network policy: a restarted incarnation adopts current profile allowedHosts. Public docs now state this explicitly. GET host environment already exposes the effective environment.spec.allowedHosts with its environment/session/incarnation/source identity. The current retained policy record has six exact hosts: auth.openai.com, chatgpt.com, api.openai.com, pypi.org, files.pythonhosted.org and test.pypi.org. Its SHA is a50874aaee2c3624cb23d43bc270568370124d43edcfba3c7fe4c5e9d6c01d10, over the observed-order JSON array without whitespace/newline. Inspect again before dispatch or after any restart; this recording does not claim future immutability.

## Actual artifact transfer contract and tested receiver

The existing broker's untracked JSON strings cannot safely carry arbitrary binary files, and ignored dist files are omitted. New [PR50](https://github.com/zeroemployeeorg/pomar/pull/50) documents a text carrier and implements pomar-agent-export. The guest keeps actual wheel and sdist, exports canonical padded base64 without newline in untracked pomar-export/wheel.b64 and sdist.b64, and supplies manifest.json with original filenames, binary sizes and SHA256 values. The receiver checks the separately retained controller binding and acknowledged completed operation, validates all identities, bounds, canonical encodings and received-byte hashes before writing actual private wheel/sdist files and a bound synced receipt. Existing output and symlink destinations are refused; partial write failures remain preserved for diagnosis. This does not certify package compatibility, project gates or publication approval.

The existing32-file/4MiB untracked export and separate4MiB diff limits remain. Base64 artifacts may total3,932,160bytes, decoded artifacts2,949,120bytes, reserving256KiB for manifest/concise evidence/new source. Manifest limit16KiB; saved receiver JSON limit32MiB. RT has these limits before submission. The guest must measure the complete untracked inventory and carrier inclusion, retain originals and report actual overflow. No claim is made that an unbuilt new candidate fits. Larger candidates/event-rich results require separately arranged bounded copy-out; hashes alone do not deliver the candidate.

Receiver tests include bytes that raw JSON string conversion corrupts, exact private output/readback and receipts, wrong identities/input, failed/unacknowledged turns, missing/tampered artifacts, invalid base64, wrong sizes, escaping names/carrier paths, duplicate/extra kinds, file/byte budgets, existing outputs and symlink destinations. Focused tests and race pass. Full required exact-head make verify at1f250d0290590cc862c15d34d0bbccb6887c2562 passes with28 Swift tests. DCO commit and PR native Git head/body were independently read back.

## Capacity finding, preservation and merged predecessors

The first full gate was stopped by two existing manager-test fill-floor refusals:761.9GiB used plus26GiB claimed exceeded85percent of926.4GiB. This was not an artifact-receiver failure. The unused reproducible Python-only preparation base used about1GiB physical space. Its original full-file SHA042eba9f8232b2077ec9eb63df63961d80abc30a647fb3e64fc2b25a9fe5746d was rechecked, no host/VM config referenced it, and lsof found no open handle. Only that file was removed. Its recipe and hash receipt remain; live Python+uv base, live guest disk, originals, source and backups were untouched. The unchanged-head second gate passed. Both logs and removal evidence remain retained.

PR49 merged at16:22:50Z, merge0a3ce1f3df7481df036649da01ddbce58460090f, reviewedhead3825bf4. PR776 merged into records/pomar at16:21:21Z, merge1a034a64e0cb3eb98d8e980fd6a0b44c355c0526, reviewedheadba3e1d3. This new source checkout is an independent clone based on merged PR49; records are an independent no-local clone of the retained prior records head. Earlier trees and SOWs remain unchanged. Ledger owns integration into the main corpus.

Full Git object/refs/reflogs/index and tracked-source preservation for the new receiver is artifact-handoff-pomar-checkpoint-20261005T172017Z beneath the recovery root. Independent no-local restore, fsck, exact head and clean-status checks passed. The new records commit receives its own corresponding complete checkpoint before publication. Earlier source/records/zeocore checkpoint20261005T154848Z and original Phase1 backup remain. The authenticated live guest disk remains private and retained, not falsely represented as a consistent stopped snapshot; fence/preserve before future actor replacement.

## Continuation and channel audit

Resume in continuation/tmp/zeocore-preparation-20261005/execution-followup; preserve supervisor tool session80717. Use current running environment through its existing owner socket. No guest publishing credentials, upload, tag push, workflow dispatch, live unrelated provider call, permanent service change, CI admission, account change, rendering migration or wake mechanism follows from this work. Future forecasts require actual guest/project results; October11 remains Rod's decision.

All decisions/ruling-requests this session are filed in the SOW chain: yes. The adopted council, renewed sign-in, explicit policy semantics, binary-transfer bounds, concrete RT input block and separate Ledger/RT owner work are recorded. No new preparation-only council approval is requested. Actual guest results or measured execution/export failures belong in the next addition.
