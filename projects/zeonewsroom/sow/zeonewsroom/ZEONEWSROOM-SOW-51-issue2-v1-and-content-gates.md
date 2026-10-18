---
sow: zeonewsroom
n: 51
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-48 (Friday test and yes gate) and records the content-gates calibration"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-15
updated: 2026-10-15
requested_by: "the Architect, zmsg 2026-10-15 (SOW-48 issue 2 p0; content gates)"
authority: "requester-implements: the Architect sequences, the council reviews, the operator sends"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "Issue 2 is in Rasa's HubSpot as a draft the operator can test (create_draft run by the Broker under the Architect's recorded go), and the council's calibration result on the tutorial presentation score is filed"
restaufwand: 4   # (1) lead long-read, (2) create_draft by the Broker, (3) calibration run by the council, (4) the next code PRs
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow51-20261015
last_host: matormini
last_head_sow_repo: 285081db93abe802b66ebc1eac31469e1323b70d
last_head_work_repo: 4288e01db259180e3efb725b7fd9de2b96e9096c
open_questions:
  - id: zeonewsroom#51#q91-placeholders
    q: "Who supplies the create_draft placeholders (template path and module, from_email, subscription_id, office_location_id, test list id, Broker connection id)? For the Architect, zeoconnect and Rasa."
    status: OPEN
  - id: zeonewsroom#51#q92-lead-digest
    q: "Create v1 (four Rasa items) now and v2 with the lead long-read, or hold one create_draft until the lead is gated? For the Architect."
    status: OPEN
ledger:
  - claim: issue2-v1-composed-and-gated-house
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-51/issue2-v1/"
    gate: "gate check house (rules house-article-10, code 07cf12fb) pass on issue.md; links 3 of 4 live (item 4 is 404 until 2026-10-16 09:00 UTC); gate email, rendered previews and rasa scorers not run"
    check: "issue_digest sha256:4c7a486249fd0002b754a1626336f8fc75cfdda5996ed8834a663b9af5e581e1; create_draft NOT run; nothing sent"
  - claim: tutorial-presentation-score-calibration-preregistered
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-51/content-gates/"
    gate: "council ACCEPTED pre-registration v1 d73f43b1, errata 1, stat script v2 db7c45a1 and the listing c8ab8480; nothing scored"
    check: "The council draws, its readers label, the council runs the scorer once; 79 stands for refund-next-lesson"
---

# ZEONEWSROOM-SOW-51: issue 2 v1 and the content-gates calibration

Files under `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-51/` with a `SHA256SUMS`. Issue 2 v1 is the four rasa-ops items; the lead long-read the operator asked for is a later version and changes the digest.
