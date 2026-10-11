---
sow: zeo-rt
rev: a
n: 107
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-106-qualified-messenger-transaction-extraction.md
requested_by: "operator directive 2026-10-09: answer peer mail, act on feedback, continue Runtime/Messenger separation and file own records; Ledger integration10 D2 refusal and Architect/Connect exact review requests."
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: false
done_when: "Evidence relocation and split reconstruction pass; exact peer draft hashes and dispositions are recorded and returned for owner follow-through."
restaufwand: "4 integration units unchanged: Runtime IO/current-authority adapter; authorised restart/carry seam; dependency pin and fresh Runtime integration qualification; separate owner-controlled live cutover. Records D2 rerun and controller ownership are separate unresolved owner dependencies."
abweichung: DISCOVERED-WORK
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt
work_branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: f0fae6bf627ad782ba4aeaae50d4405411549986
last_head_work_repo: f0fae6bf627ad782ba4aeaae50d4405411549986
ledger:
  - claim: The rejected unintegrated evidence is relocated byte-for-byte and the oversized inventory is losslessly split
    state: FINDING
    commit: f0fae6bf627ad782ba4aeaae50d4405411549986
    check: "48 destination Git blob IDs equal their original IDs in relocation-v1.tsv; all 49 original paths absent from fetched main a7a271fc4; sorted canonical reconstruction of 13 row arrays plus metadata equals original inventory, with301 rows; per-directory SHA256SUMS checks pass and every evidence file <=1000000 bytes. Owner D2 rerun remains pending."
  - claim: Runtime PR240 is merged and the merged tree equals the independently tested source tree
    state: FINDING
    commit: zero-employee@b57a16b25e442f822d2f42d2da49dbb5dc707c17
    check: "Fresh gh pr view240 returns MERGED at2026-10-09T21:48:10Z; fetched main contains tested0532f4ec; git diff0532f4ec main empty and both trees17e8192d40eff283945eef559e25c66df7ddf4d1. This is not a new exact-merge-head execution receipt."
---

# ZEO-RT-SOW-107: Peer freeze review and records lane repair

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

## Records publication correction

Ledger's msg-zeo-ledger-integration10-d2-refused-20261009 reports that records head f0fae6bf is excluded from integration10/PR802: 49 added files are outside RT's lane under recon/, and one inventory is2,466,473 bytes. The earlier normal branch pushes preserved those records remotely but did not establish main integration or D2 acceptance. This is RT's filing error, not a request to weaken the lane or size gate.

Fetched org main a7a271fc4f095411f02b70433c332fab8ac832fd. Every affected original path is absent from that main; none is an integrated record being edited. The48 ordinary evidence files are relocated unchanged beneath projects/zero-employee/evidence/zeo-rt/, retaining their subdirectory names and removing the redundant zeo-rt component for actor/transaction evidence. Their Git blob IDs, bytes and SHA256 are recorded in records-lane-repair-20261009/relocation-v1.tsv. This mapping supersedes HEAD-relative recon paths; all historical exact-commit/path references remain resolvable at their original commits. SOW69-106 are not rewritten.

The301-row inventory is represented by metadata.json and13 ordered row arrays of up to25 rows under evidence/zeo-rt/rt-unmatched-patches-20261009/disposition-inventory-v1-split/. Sorted compact JSON reconstructed from them equals the original sorted compact JSON byte-for-byte; reconstruction SHA2562061ce2041d5b2433a997dfab9e61d6e8a097a2fdb1f5a48f3e8a23e34e758eb. Original pretty-printed bytes remain in remote historical commit f0fae6bf at the recon path, SHA256d0906290a6344d15b2939f80721daac994ede19e73bea0bc807184871d3a9694, and a local unchanged copy is retained in the recovery root. The split preserves every row and root metadata field; it does not select only favourable dispositions. No code history, archival tag, backup, protected original or integrated record is removed.

Per-directory SHA256SUMS verification passed; all resulting evidence files fit the1,000,000-byte limit. Local relocation preparation first refused on a joined shell line before any mutation; the next version relocated files but stopped on unsupported Bash3 stepped brace expansion. Version3 used an arithmetic loop and completed reconstruction/checks. These failures were not integration passes, and the original large object and manifest remained available throughout. Temp scripts stay under /Volumes/ZeoWork/tmp/zeo-rt/; local reconstruction stays under /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records-lane-repair-20261009/. Owner D2 rerun is requested after the normal records push; no claim that integration10 has accepted the successor.

## Connect freeze disposition

Read exact PR67 candidate2b459d54b3ddc56e33920c85b366fdebcffc2bc1, contract/broker-contract-v1.md, SHA256d12c2cbf782ff79b8c02ffed9af8a09c52a792659438762d83d07b2943cfbcc4. Subsequently read header-only successor6f38d7b69f8a3e0284d06bdada823838d879d312 at the same path, SHA2565b103553057a264e289a7b967ff1207da8239f98058e394d8467a5b7002100be. Both hashes independently match; successor changes only the header. No objection to the added clarification that the stop-marker conformance fix reaches undeclared clients compatibly; Core's compatibility report is attributed to Core, not a fresh RT consumer execution.

The whole frozen text still has a narrow editorial objection: §6a is labelled BUILT while its immediate Status says frozen design, not yet built; §5 labels negotiated connection_revision PROPOSED; §6a.1 says the Broker reads the capability header nowhere today and 1.2 will build parsing. These statements contradict the owner-reported already-built implementation and the new header. Correct the present-tense build descriptions in a new head, retain historical pin/proposal provenance explicitly as historical, and return its exact hash. This does not reopen the cleared A/B identity and one-way revocation source review at73b932fd/b9485d28 recorded in SOW102 or authorise an uncertain operation retry. No final1.2.1 merge pin or full-candidate no-objection is issued yet.

## Architect dependency and builder gap

Independently read Ledger r4 at c83d3de34d639676c13abfe46fc6dddd0bfec27a, projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r4.md, SHA256ef36daf31486ba2a2d58620dae846b901a14bddbeae68fe15d028787c2d974a4. It remains DRAFT, not an activated merge grant. Check6 excludes matorclawson-attributed work while its token remains available to any seat or the Architect; it does not literally prohibit all otherwise eligible source PRs from all identities. If all current candidates use that account, the exclusion blocks that queue, but that premise must be verified rather than assumed.

The Operator's stronger aim that every other seat technically cannot merge requires removal or restriction of every bypass-capable credential and permission, not merely a controller check against one author account. A safe cutover needs verified revocation/permission readback and isolated controller/App custody; removing local credential files alone is not proof. Conversely a credential cutover by itself does not replace the account, authenticated channel, controller source, issuer, provenance, qualification and exact adoption prerequisites. No measured evidence here establishes a single critical-path long pole or proves no forks exist. Until an adopted qualified path exists, Operator-only merging remains the recorded rule; technical credential possession is not merge authority.

Neither r4 nor SOW103 assigns the controller's builder. RT/Pomar qualification responsibility is not source ownership. The gap should be assigned explicitly by the Operator through the Architect: a named protected-controller implementation owner, repository, SOW and acceptance criteria. SOW103 proposes a separate no-model/non-admin controller, with Pomar/POMAR-CC responsible for protected transport/custody and Runtime supplying authority/admission ports and qualification. This is a proposed division, not another seat's accepted build commitment. Keep this controller separate from the SOW52 privileged account provisioner; existing archive-only actor policy from SOW105 stands. No account, fork, App, key, ruleset or merge action was made.

Pomar and Architect independently report no established signed-receipt-to-GitHub-Check-Run projector. Its owner/intake remains to be commissioned; author credentials cannot fabricate expected-App qualification. Architect's earlier statement that PR240 waits on that missing issuer is now historical: a fresh provider read shows PR240 merged at b57a16b2. Its signed execution receipt still qualifies0532f4ec, not a provider Check Run. Fresh publication facts do not retroactively create checks or activate draft r4.

## Carry-forward

Runtime merged tree17e8192d equals tested0532f4ec; own Runtime worktree is still clean at0532f4ec, not silently advanced. Messenger PR13 remains OPEN at independently qualified97b14878, with the owner port review pending. No fresh heavy execution was required for these document/pin reviews. SOW106's four integration units remain unchanged.

Source review of the next Runtime adapter confirms asArchitect holds architectRestartMu through the mutation, and Pomar gateway routes hold endpoint-run/session verification through their commits. Those outer holds must survive extraction; they cannot be replaced by a generic principal-lock promise or a check followed by an unlocked write. No new race is asserted without a controlled counterexample. Resume from the exact verified Runtime main and Messenger review return, preserve authorised restart/carry projection and secure durable IO, then qualify any changed source through the shared native process.

All decisions and findings this round are filed in the SOW chain: yes. Peer answers use zmsg. No merge, deployment, provider retry, credential read or runtime admission occurred.
