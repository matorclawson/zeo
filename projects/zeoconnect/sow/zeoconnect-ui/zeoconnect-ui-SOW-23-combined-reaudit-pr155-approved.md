---
sow: zeoconnect-ui
project: zeoconnect
n: 23
rev: w
schema_rev: 17
genre: sow
created: '2026-10-18'
updated: '2026-10-18'
status: FINDING
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'Council final155/P3-5 combined-audit condition; operator continue/status directive'
supersedes: v
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/members-activity-pages-20261018
records_branch: records/zeoconnect-ui
last_head_work_repo: b8ec011b9f6148e93afa598d07db5837a9a73520
last_head_sow_repo: 303c68359fefddd9e8d496067a595be2d21cc5b8
last_host: Mac-mini.local
restaufwand: 1
ledger:
  - claim: council-final155-source-approval-and-lane-pass-at-reviewed-head
    state: FINDING
    commit: 'matorclawson/zeoconnect@0d7c211f4f3e95fbe183896c84c85c48b7aae5a7'
    gate: council-final-source-and-lane
    check: 'ans_9fda038e4a133d95; zc-zc155-0d7c-ready-v1 APPROVE; READY, zero behind, lane PASS; verdict/v1 sent Architect; no merge action'
  - claim: combined-merged-creation-members-activity-re-audit-filed-with-followups
    state: FINDING
    commit: 'rodriveracom/zeoconnect@e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c'
    gate: local-synthetic-browser-audit
    check: '35 captures at1440/390/320; creation/switch/refusals succeed; no page errors/unexpected origins; remaining header/home/table overflow and return-path gaps recorded, not a full-slice-C approval'
next_three_acts:
  - 'Record/reply final council155 verdict and inform Architect/owner; leave merge sequencing to Architect'
  - 'Publish combined re-audit for future full slice C design review through existing Ledger route; ask Architect follow-up priority'
  - 'Keep existing preparation branch gated/off PR queue; address any assigned findings and preserve one repository PR slot'
---

# SOW 23: combined re-audit filed; organisation PR source approved

Main initiative is charter owner-flow WEB UX under minted execution SOW5; parent charter ACTIVE. Council final ans_9fda038e4a133d95 gives APPROVE zc-zc155-0d7c-ready-v1 at0d7c211, READY, zero behind main e172fcf, lane precheck PASS; final verdict/v1 sent Architect. No source delta, merge/deploy or new PR. This precise source approval is distinct from record carry and future slice approval. P3-6 deploy prerequisites addressed in body; other P3s recorded for later in SOW22. Ready notification was the requested one line and current actionable mail is replied after publication. Final Ledger receipt read without reply loop; later records still have no carry verdict.

[Combined re-audit and archived final155 verdict](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-5/combined-reaudit-v1/RESULT-v1.md). Audited clean detached main e172fcf, where153/154/156/157 are merged; excludes unmerged155 and b8ec011 preparation. 35 captures cover shared navigation/context, create/switch/new-org empty states, owner/member/session states, populated and cross-org-empty Activity, plus Home/Connections/Applications/Devices/pairing form at1440/390/320. No page error/unexpected browser origin; synthetic creation/switch/refusal checks pass. This is navigation/empty-state evidence, not full invitation/pairing/provider/approval lifecycle or PostgreSQL proof, and not a claim council has accepted full slice C's re-audit condition.

Findings: Members/Activity header switch falls home; creation still shows its form after success and accepts server-invalid native slug (155 fixes those creation paths); Activity populated tables overflow phone (b8ec011 fixes table containment on separate branch); new longer organisation name makes header332px at320; Home cards323px at320; Activity refusal states lack h1 (b8ec011 improves). DOM bounds/screenshot substantiate new shared-header and Home grid gaps for future full slice C; no source fix introduced outside the authorised narrow slices. Existing16-capture preparation result remains true for its narrower fixture names and does not claim to fix this header gap.

Both source branches untouched, all tracked source committed/pushed. Audit server stopped, synthetic DB/TLS and clean detached worktree removed. Only this add-only evidence/SOW slice is newly committed with sow: ZEOCONNECT-UI-SOW-5 and pushed/read back; no unchanged gate rerun. Source155 remains bound to prior full gate2302/537/91.26%; preparationb8ec011 to2292/537/91.26%. Source and evidence limitations stay explicit. Main initiative continues; next objective is Architect sequencing of approved155 and future review/assigned slot for b8ec011, plus guidance on ordering shared-header/return-path/Home-grid follow-ups around Rasa. No new implementation or PR without applicable scope/order. All decisions/ruling requests this session are filed in the SOW chain: yes.
