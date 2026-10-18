---
sow: zeonewsroom
n: 31
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-30 (branch zeonewsroom/records-sow30-20261014 at c41b446a4d2111c9cb63d94fb2ee2239c593de65, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "the Architect, 2026-10-14: make (d) non-overridable, pin the digest bytes, name the Keychain item, then file v3.1 and draft the announcement (msg-architect-20261014T031911Z-326ee7, msg-architect-20261014T032021Z-a664d8)"
authority: "zeocouncil's APPROVE on v3 with one LOW and one INFO (ans_9c7f8198953e740a); the operator's answers on consent and the ceiling"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The council re-reviews v3.1, the operator accepts the exact announcement text in his preview, and nothing was sent or removed before both"
restaufwand: 3   # (1) the council re-reviews v3.1, (2) the operator previews and accepts the announcement text, (3) the announcement and the three newsletters run once the operations exist
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow31-20261014
last_host: matormini
last_head_sow_repo: c41b446a4d2111c9cb63d94fb2ee2239c593de65
last_head_work_repo: 96aeb9f75d075e1d11e879327f74ccd2e2f85c37
open_questions:
  - id: zeonewsroom#31#q65-announcement-text
    q: "Does the operator accept the announcement text for the Prof Rod list, including that it says people who open nothing in the first three emails will be removed, and the sign-off 'Rod'? Nothing is sent before his accept. For the operator, through the Architect."
    status: OPEN
ledger:
  - claim: list-health-policy-v3-1
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-31/list-health-policy-v3.1-amendments.md"
    gate: "none: a policy; the digest vectors run with list_health_digest.py and two were cross-checked with shasum"
    check: "Refusal (d) is non-overridable, the digest's bytes are pinned by test vectors, the Keychain item is named, and the operator's answers on consent and the ceiling are recorded."
  - claim: announcement-draft-profrod-v1
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-31/announcement-draft-profrod-v1.md"
    gate: "gate check, profile house, class article: pass, house-article-10, no findings (announcement-gate-check.json)"
    check: "The text carries no merge syntax; the Kit footer supplies the unsubscribe link and address; the HTML is gated by gate email after the operator's accept."
---

# ZEONEWSROOM-SOW-31: list-health v3.1 and the announcement draft

## 1. What this is

v3 was approved by the council with a LOW and an INFO. The Architect ruled on both and recorded the operator's answers. This SOW files v3.1 (amendments), the operator version, a runnable digest definition with test vectors, and the draft of the first email for the operator's preview. v1, v2 and v3 stay unchanged.

## 2. State

| Outcome | Count |
|---|---|
| list changes made | **0** |
| subscribers removed or deleted | **0** |
| announcements or newsletters sent | **0** |
| money spent | **0** |

No provider write, no credential read, no subscriber data.
