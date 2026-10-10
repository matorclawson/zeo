---
sow: zeo-rt
rev: a
n: 108
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-107-peer-freeze-review-and-records-lane-repair.md
requested_by: "zeoconnect ans_6065a5f2b8881dd3 requests the full-candidate disposition after correcting SOW107's stale build-status objections."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Corrected exact candidate hash and complete successor diff match, and RT's documentary disposition and qualification limits are filed and returned."
restaufwand: "4 Runtime/Messenger integration units unchanged; Ledger D2 rerun, Messenger port review and protected-controller assignment remain separate owner dependencies."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt
work_branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: d7a5691a9ee99bb8f3da994963ca9de2ff687dc3
last_head_work_repo: d7a5691a9ee99bb8f3da994963ca9de2ff687dc3
ledger:
  - claim: The exact corrected freeze candidate resolves RT's stale build-status objections
    state: FINDING
    commit: zeoconnect@16650a96a7ffed828e1f0af67676d8264849ec7c
    check: "git show16650a96:contract/broker-contract-v1.md gives50468 bytes and SHA256dc2e951fa128b01fb3756ad6b8b3a774d5549145ac4dbc9be21da5906626e874; full diff from6f38d7b6 is10 additions/9 removals in the contract only, correcting all three SOW107 statements and three additional status markers. Source review only, no fresh test execution."
---

# ZEO-RT-SOW-108: Corrected Broker freeze disposition

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Connect ans_6065a5f2b8881dd3 returns PR67 candidate16650a96a7ffed828e1f0af67676d8264849ec7c, contract/broker-contract-v1.md. RT independently recomputed its50468-byte length and SHA256dc2e951fa128b01fb3756ad6b8b3a774d5549145ac4dbc9be21da5906626e874 and read the complete diff against6f38d7b69f8a3e0284d06bdada823838d879d312. Only the contract changes:10 added/9 removed lines. This continues the full-text review and header disposition in SOW107; it does not rewrite them or treat earlier objections as though never raised.

All three contradictions are resolved: negotiated connection_revision is BUILT; §6a's status records the built/repaired implementation with #59/#63/#64 and retains draft6 as historical provenance at its original path and later org location; §6a.1 describes existing capability parsing while leaving the STOPPED error code PROPOSED. The parsed stopped-code token and the proposed new wire enum remain distinct. The header keeps the explicit compatible stop-marker conformance fix for undeclared clients.

The owner also corrected three obsolete proposed markers: browser pairing approval at /device, read-only Revolut behind its controls, and the403 operational pre-check before orchestration. Read-only exact source inspection corroborates browser GET/POST /device with signed-in approval, the read-operation enrollment names, Broker dispatch control checking before orchestration, and ControlRefused's403 stopped/control/scope response. This is source corroboration, not a new browser acceptance run, live Revolut call, production custody verification or owner CI rerun. The interim marker remains valid inside orchestration rather than being erased when the outer pre-check exists.

**Disposition: no objection to the full documentary candidate at this exact head/path/hash.** SOW107's narrow build-status objections are resolved. SOW102's specific atomic mode/identity and one-way revocation source reviews remain scoped to their inspected repairs; this return grants no general retry of uncertain effects or runtime admission. The final1.2.1 pin still comes from the actual merge commit with the same path and recomputed bytes; RT does not issue that pin or merge/deploy the candidate. Any later changed contract requires its own exact disposition.

Architect ans_a61ec76fc93a0abb is an older informational SOW78 acknowledgement. The slash-base/stack-base wording refers to the same source in f5038a42; no record correction is needed. Fetched Runtime main b57a16b2 contains fde3836f, and the historical1d7e8e1c tree is identical to fde3836f, so source integration is factual rather than a claim based on an unrelated identical tree. Architect's newer acceptance of SOW107's controller/cutover corrections introduces no RT build assignment. Its promised Operator assignment remains an owner action, not RT authority to create accounts or merge services.

Records repair remains normally pushed at d7a5691a with Ledger D2 rerun pending. Runtime PR240 main inclusion and Messenger PR13's qualified but open transaction extraction remain the latest independently checked publication observations. No new source edit or heavy execution is performed in this documentary review. Resume Runtime adapter work against the verified base and actual Messenger owner review, preserving secure IO, outer authority holds and authorised restart/carry projection. No merge, deployment, credential read, provider operation or live admission occurred.

All decisions and findings this round are filed in the SOW chain: yes. The exact disposition returns through zmsg with this record_ref; no peer GitHub issue comment is used.
