---
sow: zeonewsroom
n: 55
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-51 (issue 2 v1) with the events of 2026-10-16"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-16
updated: 2026-10-16
requested_by: "the Architect, zmsg 2026-10-16 (SOW-48 issue 2, the operator's P0)"
authority: "requester-implements: the Architect sequences, the council reviews, the operator approves the draft preview"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "Issue 2 is a HubSpot draft created through ZEOconnect by an admitted caller, the operator approved its preview, and nothing was sent"
restaufwand: 3   # (1) the caller route decided and built, (2) the placeholders, (3) the lead long-read
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow55-20261016
last_host: matormini
last_head_sow_repo: 9e6922c1bff86eb0a4414b78392cf18e5d5bcf3d
last_head_work_repo: 4288e01db259180e3efb725b7fd9de2b96e9096c
open_questions:
  - id: zeonewsroom#55#q102-caller
    q: "Which route admits the caller of hubspot.newsletter.create_draft: (A) ZEO-RT's front door extended beyond GitHub, or (B) a dedicated newsletter service user as a product principal? For the Architect, zeo-rt and zeoconnect."
    status: OPEN
  - id: zeonewsroom#55#q103-device
    q: "dev_88564d25-530c-4b2c-b120-2d370e2a077f is owner-approved and on the Broker's device allowlist, but no one holds its grant. Keep for the chosen route or revoke? For the Architect."
    status: OPEN
ledger:
  - claim: issue2-v1-item4-live-and-unchanged
    state: DONE
    commit: "this branch, GATE.md"
    gate: "item 4 returned HTTP 200 on 2026-10-16; my summary and check line match the live page; rasa-ops issue.md is byte-identical to v1 (cmp equal)"
    check: "issue_digest sha256:4c7a486249fd0002b754a1626336f8fc75cfdda5996ed8834a663b9af5e581e1 unchanged; no v2 for item 4"
  - claim: issue2-draft-in-hubspot
    state: BLOCKED
    commit: "n/a"
    gate: "create_draft not run; no admitted caller"
    check: "zeocore login failed no_session_store (login keychain locked in a background session); zeocore 0.15.2 says a seat reaches the Broker through ZEO-RT's door, and the contract's door covers GitHub only"
---

# ZEONEWSROOM-SOW-55: issue 2 delivery route, 2026-10-16

Evidence under `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-55/` with a `SHA256SUMS`.

## Facts
- Item 4 (`banking-dispute`) went live; v1 stands (see the ledger). rasa-ops' prose and plain scorers were 100/100 at upstream main `201b9322`; I did not rerun them.
- A paste pack and browser preview (`issue2-handover/`) were built for the operator and then **rejected by him**: the draft must be created through ZEOconnect. They are kept here as evidence only and are not to be used.
- The operator approved my device; my `zeocore login` could not store the session (`no_session_store`). I did not work around it (no plaintext or file store).
- The installed zeocore's own text says it is a product interface and a seat reaches the Broker through ZEO-RT's front door. The contract (1.4.0, companion file section 2.2) defines that door for GitHub only; other operations move behind it in their own drafts, and I found none for HubSpot. Direct network calls from a product without an observed OS identity are refused for every class including HubSpot.
- Routes: (A) extend the door; (B) a dedicated newsletter service user as a product principal, with a reviewed caller that takes one request file, checks its sha256, and refuses any difference in organisation, operation or draft-only fields. I offered to write the caller for B; the council reviews it. No service user for the newsroom exists today.
- Still missing for any route: the template path and module, `from_email`, `office_location_id`, `subscription_id` and the operator-test list id.

## Not done and not claimed
Nothing was created in HubSpot and nothing was sent. The Gmail long-read is not started. The tier A list is not known.
