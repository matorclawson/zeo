---
sow: seat-handover
n: 1
schema_rev: 17
project: zeotutorial
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: make verify and handover manifest verification pass; pushed packet is bound
  by durable OCCUPANCY issuance on issue 639
restaufwand: Incoming principal seating and ResumeReceipt; product migration remains
  dependent on classroom and release cost evidence
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: operator request to prepare successor and execute seathandover
branch: principal/zeotutorial-seat-handover-20260909
last_head_sow_repo: 1a1d676c11bcf472852ad930b12d512390616f08
last_head_work_repo: 1a1d676c11bcf472852ad930b12d512390616f08
next_three_acts:
- zeo orient --json and read roles/PRINCIPAL-SEATING-KIT.md
- Verify manifest.sha256 and refetch GitHub anchors plus registry issue182
- File enveloped ResumeReceipt on issue639 before product decisions
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeotutorial-seat-handover-20260909
standdown_cause: RELIEVED
standdown_ground: Operator explicitly requested outgoing seat handover; successor
  seating remains pending
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeotutorial-seat-handover-20260909
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

The operator requests successor preparation and execution of a seat handover. This charter is limited to governance artifacts, verification, remote preservation and outgoing standdown. Product changes are not part of this handover.

The durable successor bundle is projects/zeotutorial/handover/principal-20260909/. Read orientation.md first, verify manifest.sha256, then reconcile handover.json and observations.json against current upstream records. The JSON is an explicitly identified bootstrap object because installed Zeo 0.12.0 exposes no native Principal SeatHandover serializer. It is not represented as a native receipt or automatic runtime transfer.

Fresh observations correct the old resume state: core PR61 is merged, PR60/62 superseded, org PR649 merged and preserves cf670383, and ZeoCore 0.10.0 is published on GitHub and PyPI. The v4 book direction selects current sixteen-chapter Chapter3 Build the model and tool loop. Classroom observations and release-cost evidence still gate ZeoTutorial adoption. The operator's clean-slate question received a retained-history clean-implementation recommendation; no consumer code or README update was made. The recommendation and next decisions are now durable in the packet.

Outgoing session has no registered relay instance or matching ZeoTutorial registry claim in the observed journal. Do not manufacture a registry release. Remotely preserve this bundle and file an enveloped OCCUPANCY handover/standdown on issue639. The successor remains unseated and must file a fresh eight-point ResumeReceipt there. No successor identity, authority or clock is fabricated.

The prior source worktrees are clean and preserved. Full component core gates were run during implementation; this handover reruns governance and payload integrity checks, not an unrelated code suite. Exact validation results and issuance commit belong in the final durable message.

All decisions/ruling-requests this session are filed in the SOW chain: yes; the reconstructed migration recommendation is explicitly distinguished from an adoption verdict in the linked handover. Original consumer DoD and external evidence gate remain outstanding.
