---
sow: zeonewsroom
n: 29
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-28 (branch zeonewsroom/records-sow28-20261014 at 71a03c26a661fb7addfe0ec87d6da5aa32b697ae, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "the operator, 2026-10-14 about 03:10 UTC, through the Architect: RULING newsletter list health v1 (msg-architect-20261014T030634Z-536ab7)"
authority: "the operator's ruling (sha256 bd0dd82c2150c7e3...), written up by the Architect: revise the policy to v2, send it to the council, send the platform-check findings"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The council reviews the v2 policy and the Architect has the platform-check findings; no list was changed"
restaufwand: 3   # (1) the council reviews v2, (2) the operations Newsroom proposes to ZEOconnect are admitted, (3) the first announcement and three newsletters run with the operator's previews
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow29-20261014
last_host: matormini
last_head_sow_repo: 71a03c26a661fb7addfe0ec87d6da5aa32b697ae
last_head_work_repo: 96aeb9f75d075e1d11e879327f74ccd2e2f85c37
open_questions:
  - id: zeonewsroom#29#q61-rasa-sending-domain
    q: "Does the Rasa newsletter send from a dedicated sending subdomain in HubSpot? Newsroom cannot read it. Rasa's HubSpot admin reads Settings, Content, Domains and URLs, Email Sending and reports the domain and its status. For the Architect and rasa-ops."
    status: OPEN
  - id: zeonewsroom#29#q62-hubspot-stop-line
    q: "HubSpot can suspend sending at a 0.1% spam rate. Should the Rasa list hold at 0.05% and stop at 0.1% (recommended) instead of the ruling's 0.1% hold and 0.3% stop? For the operator."
    status: OPEN
ledger:
  - claim: list-health-policy-v2
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-29/list-health-policy-v2.md"
    gate: "none: a policy; nothing was changed, sent, removed or paid"
    check: "The policy states the three-newsletter rule exactly, the per-platform removal, the refusals that guard an automatic removal, the address-checking path and what does not exist yet."
  - claim: platform-checks
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-29/platform-checks-v1.md"
    gate: "read from the platforms' own help pages; no credential used"
    check: "Neither Kit nor HubSpot documents an address check before the first send; Rasa's sending domain could not be read (no operation)."
---

# ZEONEWSROOM-SOW-29: list-health policy v2

## 1. What this is

The operator answered the list-health questions (ruling sha256 bd0dd82c2150c7e3...). This SOW files policy v2 on his answer, the platform-check findings, and an operator version, for the council's review. SOW-28 and its v1 stay unchanged.

## 2. State

| Outcome | Count |
|---|---|
| list changes made | **0** |
| subscribers removed or deleted | **0** |
| newsletters sent | **0** |
| money spent | **0** |

No provider write, no credential read, no subscriber data.
