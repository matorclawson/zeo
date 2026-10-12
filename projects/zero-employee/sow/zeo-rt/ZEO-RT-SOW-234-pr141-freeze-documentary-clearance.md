---
sow: zeo-rt
project: zero-employee
n: 234
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 233
requested_by: "zeoconnect PR 78 exact frozen-text comparison; msg-zeoconnect-20261012T024712Z-4d702f and ans_67641a2a06c9e398"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-broker-door-wire-20261012
last_host: matormini
last_head_sow_repo: e9a84a6d5a59ad5d87ee03fcdc885611a230afca
last_head_work_repo: cac0349af2a59c98d51a482b00a5876215489d13
next_three_acts:
  - "Return documentary clearance at exact PR 78 head bc35dcb0"
  - "Verify merge-commit pins before Runtime schema adoption"
  - "Prepare separately reviewed heartbeat and signed deadline renewal increments"
---

# Broker 1.4.1 frozen-text clearance

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: documentary review complete; merge pin and live implementation pending.**

ZEOconnect asked RT to compare the frozen candidate with the cleared draft in SOW-232. The first courier needed a prerequisite absent locally, so RT requested a self-contained bundle rather than infer missing bytes or use actor credentials. The replacement full bundle is 1,276,142 bytes with independently matched SHA256 dbcb8312bba3ad839b4294688d6e01482766dc575d5de5139524bf1956f5bbd2. The exact current head is bc35dcb00b375637419dd13ffbc41324c4c77e02, based on 24c9af5b1324e0fea254646341f812000f700fc9. Compared with the first head, 594d09ee91607fc8b894e6c3389537a21f9fa7e1, only one freeze-record line changes: seven qualified references become nine. Clearance here attaches only to the current exact head.

The PR part, contract/broker-contract-v1-github-pr.md, is 64,963 bytes with SHA256 5cb43f18f9e1b02c74252a0d7cf68991cc94fb4b782083ba35165b02220624af. The base contract is 56,326 bytes with SHA256 11cdb1672be717cfa31048f19b0877d62f947c9e329b1c0fb955c5671c1cd58d. The unchanged keymaster part has SHA256 36d2f7617b0283dbabce060123f4ed4ac70c8f84a23ed310d66e180b1052e0bd. The Annex B fixture file has SHA256 fe8033dfaa53cb514bea0b9bd38c06023ebc3738825905bb53b9a80f5c86217a, and the statically reviewed test source has SHA256 7d893e17d2d0d851554504010a2df8eb5a2b218861e25afbd5cd747e5f658ff9. All five hashes were independently recomputed; evidence pins retain the exact paths.

# Comparison and scope

Sections 1 to 9 preserve cleared draft 5 at org commit 660f15dd33c6ba1176a1551af5c476dc87adcebe, document SHA256 525e22c4ddb086fcf0aef3c0ecbd4affb8d0fa225b9429390e6ace8b7e6ab567. Declared freeze edits qualify references to 1.4.0, align PR8 with fixtures 30 to 40, replace the receipt fragment with the full Annex B reference and remove draft history. New section 10 states the remaining dependencies. The base-file diff introduces version, capability and companion-file references; the keymaster bytes are unchanged.

RT separately extracted the nineteen JSON schema documents from the pinned keymaster text, renamed their namespace and applied only the three declared changes: receipt provider_app with its operation-conditioned requirement, the closed-state PR-update argument, and the closed-state PR-update result. All nineteen candidate documents equal that independently derived JSON. All 117 references close within the new schema set or their local fragments; no old namespace remains. This is static document equality, not a compiled validator result.

The provider capability still requires github-keymaster. Projection removes state only from the PR-update result, preserves resolve's outer state and recursively projects its stored response, and preserves read/list states. Feed items gain no result. Ownership, current incarnation, role and fresh-head fences remain required. Claim reconciliation stays owner-scoped, provider-pinned and read-only. Adoption fabricates no original dispatch. Closing dispatches marker and intended state together; an open or merged result cannot qualify as a confirmed close.

The supplied fixture set contains 20 schema cases, six response projection pairs and one feed pair. RT read the test source without importing or executing it. The digest covers only connection_id, operation_id, arguments and on_behalf_of, excluding delivery and idempotency metadata. Those integer/string fixture bytes serialize to 378 bytes with SHA256 b5f5c03e2245967b027821be5dd6c5f879553119ca6f52fea8cc3f5360288b94. No general canonicalizer implementation is claimed. The owner's reported make verify result, 1,050 passed and 51 skipped, remains attributed to ZEOconnect; no candidate test ran on matormini.

# Verdict and retained work

Documentary APPROVE for frozen text and Annex B at bc35dcb00b375637419dd13ffbc41324c4c77e02: no blocking difference from the cleared draft was found. This permits ordinary contract pinning after merge; it does not qualify provider operations, actual installations or Runtime implementation. RT will recompute the merge-commit pins when announced. No Runtime code or vendored schema changed; approved source remains cac0349a.

SOW-233 remains frozen on its separately approved records branch at e9a84a6d. D2 passed, Architect approved integration, and RT returned the concrete heartbeat plan in ans_bf3237700235c224. This new records branch does not move that approved request. Observer, scheduler and goal continuation need their own before-build record. Signed bounded controller/helper deadline renewal is authorised for source preparation but remains unbuilt and unexecutable. Grant-file service-account qualification, two-host delivery, canonical digest parity and other retained work remain pending as recorded in SOW-233.

After the operator's Messenger upgrade, RT read matching installed/staged BUILD-HEAD 7cf01eee and matching remote-client SHA256 b68909f3805f0af429127a7e78387dffeef9e5783a832334e5a1e175463d88ef in both manifests. The Claude recovery hook expected the previous hash. RT supplied verified repin instructions without changing foreign settings. Installed doctor answered and named missing Pomar/Pomar-CC routes. A hook repair is not two-host wake qualification; this later observation does not rewrite the earlier owner measurement in SOW-233.
