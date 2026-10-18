---
sow: zeonewsroom
n: 35
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-34 (branch zeonewsroom/records-sow34-20261014 at d155ab3ef9f688fafa65c19f0677fb4781d7fd84, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeoconnect's AGREE with AMENDMENTS (ans_c6293e85bfe9b190) and the Architect's rulings on q67 and q68 (ans_af1c1dbcc2917620)"
authority: "zeoconnect's charter (#132) and the ruling requester-implements v1; the Architect's rulings"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect and the council approve design note v1; the reads are built as a separate PR first; no provider write was made"
restaufwand: 4   # (1) zeoconnect answers v1, (2) the council approves it with the standing-approval grant, (3) the reads PR, (4) the writes PR after the operator's rulings on scope, allowlist and the cap
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow35-20261014
last_host: matormini
last_head_sow_repo: d155ab3ef9f688fafa65c19f0677fb4781d7fd84
last_head_work_repo: 96aeb9f75d075e1d11e879327f74ccd2e2f85c37
open_questions:
  - id: zeonewsroom#35#q69-hubspot-contact-id
    q: "How does the Broker turn a HubSpot event's recipient address into a contact id without returning the address, and does the current scope allow it? Needs zeoconnect; a wider HubSpot scope is an operator ruling through the Architect."
    status: OPEN
  - id: zeonewsroom#35#q70-batch-cap
    q: "Is the first cap of 200 unsubscribes per approval accepted as a ruling? Removal sets are split into consecutive sorted slices of at most 200, each with its own digest. For the Architect and the operator."
    status: OPEN
ledger:
  - claim: operations-design-v1
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-35/zeoconnect-list-health-operations-design-v1.md"
    gate: "none: a design note; read from Kit's and HubSpot's own pages, no credential used"
    check: "Answers zeoconnect A to H, the closed receipt words, the broker-computed preview, the standing-approval grant, the 200 cap, and the HubSpot events surface with its scope."
  - claim: list-health-policy-v3-4
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-35/list-health-policy-v3.4-amendments.md"
    gate: "none: a policy"
    check: "Kit unsubscribes, it does not delete; the operator's cost intent is met; the key and the do-not-re-add file are retired because Kit skips cancelled addresses on import."
---

# ZEONEWSROOM-SOW-35: operations design v1 and policy v3.4

zeoconnect agreed the design note with amendments (A to H). The Architect ruled on the approval rule (q67) and on Kit delete versus unsubscribe (q68). This SOW files the answers (note v1) and the policy amendment (v3.4). No provider call, no credential read, and nothing changed, sent or removed.
