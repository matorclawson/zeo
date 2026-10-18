---
sow: zeonewsroom
n: 36
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-35 (branch zeonewsroom/records-sow35-20261014 at e5453cf574e96be4a1d61765c99043ae959653a4, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "zeoconnect, ans_631420e8e3debdb4: cite the HubSpot pages and scopes for the events and the lookup in note v2"
authority: "zeoconnect's charter (#132) and the ruling requester-implements v1"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "zeoconnect and the council approve the design note; the Architect rules on the HubSpot scopes"
restaufwand: 2   # (1) zeoconnect and the council approve the note, (2) the operator rules on the HubSpot scopes through the Architect
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow36-20261014
last_host: matormini
last_head_sow_repo: e5453cf574e96be4a1d61765c99043ae959653a4
last_head_work_repo: 96aeb9f75d075e1d11e879327f74ccd2e2f85c37
open_questions:
  - id: zeonewsroom#36#q71-hubspot-scopes
    q: "May the HubSpot connection be granted content (email events) and crm.objects.contacts.read (address to contact id lookup), or should the HubSpot half of the three-newsletter rule wait? The key holds draft create only today. For the Architect and the operator."
    status: OPEN
ledger:
  - claim: operations-design-v2
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-36/zeoconnect-list-health-operations-design-v2.md"
    gate: "none: a design note; read from HubSpot's own pages, no credential used"
    check: "HubSpot events carry the recipient address and no contact id; the lookup is the CRM batch read, scope crm.objects.contacts.read, with batch size and email as idProperty not verified."
---

# ZEONEWSROOM-SOW-36: the HubSpot reads, cited

zeoconnect asked for the HubSpot pages and scopes. The answer is in `zeoconnect-list-health-operations-design-v2.md`. No provider call, no credential read, and nothing changed, sent or removed.
