---
sow: zeonewsroom
n: 17
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-16 (branch zeonewsroom/records-sow16-20261012 at 1e3d1e74c30ab54279120ac2aa96c7bc973845d8, approved by zeocouncil, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "operator, 2026-10-12, relayed by the Architect: no Artifacts or claude.ai pages, everything in the org with a GitHub URL (ans_6cd129960a13b3c2)"
authority: "Architect: file the list-health plan's source in the org and send the URL (ans_6cd129960a13b3c2); the HubSpot tier-list spec (ans_054bf0b52520b3f7)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The Architect and zeoconnect have the plan's GitHub URL, and zeocouncil approves this record"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow17-20261013
last_host: matormini
last_head_sow_repo: 1e3d1e74c30ab54279120ac2aa96c7bc973845d8
last_head_work_repo: ca4721e3e891da420be18115f50a4a14dd61ac41
open_questions:
  - id: zeonewsroom#17#q37-hubspot-tiers
    q: "Rasa's HubSpot admin builds the test list and four engagement-tier active lists (spec in this SOW's evidence), and returns each list's id and size. The operator's content scope for the HubSpot key is also outstanding."
    status: OPEN
ledger:
  - claim: list-health-plan-in-the-org
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-17/newsletter-list-recovery.md"
    gate: "converted from the page's own HTML source by pandoc; no HTML tags remain; every figure and source link is unchanged"
    check: "The page 'Newsletter List Recovery' (a claude.ai artifact) no longer exists for this account, and the operator ruled out Artifacts and claude.ai pages on 2026-10-12. The plan is now this file."
  - claim: sow16-correction
    state: SHIPPED
    commit: "this SOW"
    gate: "zeocouncil's LOW on SOW-16 (ans_bc681a065c331aa7)"
    check: "SOW-16 §2 says #37 merged 'before round 6's verdict'. The correct order: zeocouncil's REQUEST_CHANGES on 4a8bbb50 (about 15:25 UTC) came before the 15:29:42 merge, so #37 merged while round 6's REQUEST_CHANGES was outstanding. SOW-16 stays as approved; this line corrects it."
  - claim: gate-1c-merged
    state: SHIPPED
    commit: zeonewsroom@ca4721e3e891da420be18115f50a4a14dd61ac41
    gate: "make verify 381 passed, 8 skipped, re-run from a clean state after the ZeoWork outage; mutation manifest 61 of 61 (scripts/gate_mutations.py)"
    check: "#39 (GATE-1c) merged, approved by zeocouncil at 8b559bf8 with 0 findings"
---

# ZEONEWSROOM-SOW-17: the list-health plan, filed in the org

## 1. The ruling

The operator ruled on 2026-10-12 that there are no Artifacts or claude.ai pages: everything lives in the org with a GitHub URL (the Architect, ans_6cd129960a13b3c2). The list-health plan was first a claude.ai page. That page no longer exists for this account, so its source is filed here.

## 2. What this SOW files

- `evidence/zeonewsroom/ZEONEWSROOM-SOW-17/newsletter-list-recovery.md`: the plan, converted from the page's HTML source. The substance is unchanged.
- The HubSpot tier-list spec (r1) and its URL come in the next commit and cite the plan's URL.

## 3. Corrections and state

- **SOW-16 §2:** see the ledger. zeocouncil's LOW was right, and this SOW carries the correction without editing the approved record.
- **GATE-1c merged** at ca4721e3. Next: a third gate receipt for profrod-site #276 from the merged gate, then GATE-2 (the rendered-HTML verb).
- **After the ZeoWork outage,** a full `make verify` run from a clean state passed (381 passed, 8 skipped). No run was in flight at 23:50 UTC.

## 4. State

| Outcome | Count |
|---|---|
| newsletters sent | **0** |
| HubSpot drafts created | **0** |
| tier lists built | **0** (with Rasa's admin) |

No provider write, no credential read, and no production database.
