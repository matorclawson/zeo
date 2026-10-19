---
sow: zeonewsroom
n: 22
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-21 (branch zeonewsroom/records-sow21-20261013 at 7dd37c6f211f7d66af6a48615671c36da6f1f70f)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "the operator, in session 2026-10-13: the Kit and HubSpot tokens now exist, prepare everything for the newsletters; none is live"
authority: "the operator's request in session; no send, draft or provider write is authorized by it"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The first newsletter (rasa.community through HubSpot) has its draft created from an operator-accepted issue through a provisioned Broker connection"
restaufwand: 5   # (1) zeoconnect provisions the HubSpot and Kit connections, (2) zeo-rt injects the human-verdict verifier, (3) this seat pairs its device (q35), (4) the next rasa issue is composed from rasa-ops's manifest and the operator accepts it, (5) the draft is created
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow22-20261013
last_host: matormini
last_head_sow_repo: 7dd37c6f211f7d66af6a48615671c36da6f1f70f
last_head_work_repo: be3cc846b80b4ff35103b45ee985ab389b01dd61
open_questions:
  - id: zeonewsroom#22#q48-kit-rich-html
    q: "Kit's draft path delivers escaped paragraphs from text only. Does profrod's newsletter need a rich-HTML body (links, images, structure)? If so Newsroom builds that path, then it goes to the council. Recommended: yes, since a real profrod newsletter has links."
    status: OPEN
ledger:
  - claim: newsletter-readiness-note
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-22/newsletter-readiness-2026-10-13.md"
    gate: "facts from the repository and the records; no credential read, no provider called"
    check: "Nothing is live. Both providers have a draft path in code, neither has a provisioned Broker connection for this seat, the Desk refuses a human verdict without zeo-rt, and the Kit path delivers text only."
---

# ZEONEWSROOM-SOW-22: newsletter readiness

The operator said on 2026-10-13 that the Kit and HubSpot tokens now exist and that everything for the newsletters can be prepared. `newsletter-readiness-2026-10-13.md` in this SOW's evidence sets out, for each of the two publications, what exists, what is missing, who owns each missing part, and what this seat can do without a credential.

## State

| Outcome | Count |
|---|---|
| newsletters sent | **0** |
| HubSpot drafts created | **0** |
| Kit broadcasts created | **0** |
| removals from any list | **0** |

No provider write, no credential read, and no production database.
