---
sow: zeonewsroom
n: 18
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-17 (branch zeonewsroom/records-sow17-20261013 at 5cfd6d9f5bf12a6740a376c57782e6f5d9bf112d, approved by zeocouncil, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "zeocouncil's four LOWs on SOW-17 (ans_52e41990c28affd3), and the Architect's order to resume the active SOW (2026-10-13)"
authority: "zeocouncil approved SOW-17 at 5cfd6d9f (ans_52e41990c28affd3); the Architect ruled rendered-HTML judging, option (a) (ans_c3bc3622d6041d38)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The operator rules on the two removal decisions through the Architect, and GATE-2 (the rendered-HTML verb) is reviewed by zeocouncil"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow18-20261013
last_host: matormini
last_head_sow_repo: 5cfd6d9f5bf12a6740a376c57782e6f5d9bf112d
last_head_work_repo: ca4721e3e891da420be18115f50a4a14dd61ac41
open_questions:
  - id: zeonewsroom#18#q38-automatic-sunset
    q: "The list-health plan's ongoing sunset rule removes anyone with no click in 6 months after one re-permission email (Kit), or sets them non-marketing (HubSpot, possibly by an automatic workflow). Options: (a) it runs automatically; (b) a person approves each quarterly batch; (c) no automatic removal. Recommended: (b) for the first two quarters, then (a). Sent to the Architect for the operator."
    status: OPEN
  - id: zeonewsroom#18#q39-do-not-readd-list
    q: "The plan keeps a salted hash of each removed Kit subscriber's address, so an old import can't re-add them. That is still personal data. Options: (a) in Newsroom's own access-limited database for as long as the list exists; (b) three years, then deleted; (c) none. Recommended: (a), salted, with no other fields. Sent to the Architect for the operator."
    status: OPEN
ledger:
  - claim: sow17-lows-closed
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-18/"
    gate: "each LOW answered by a file or a line in this SOW"
    check: "LOW 1: make-verify-main-ca4721e3.log is the full post-outage run on main ca4721e3 (381 passed, 8 skipped, exit 0), with its time and the first failed attempt (environment_unsynced, fixed by make sync) named in its header. LOW 2: the spec's heading says r1 while its file is r2; the file name governs, and the current spec is hubspot-engagement-tier-lists-r2.md in SOW-17's evidence. LOW 3: the tier-list spec (no contact data leaves HubSpot, the Architect's ans_054bf0b52520b3f7) overrides the plan's Week 0 'export each full list' and its note that Newsroom can compute tiers from exports; tiers are HubSpot active lists, and Newsroom targets only their ids. LOW 4: the two removal decisions are open_questions q38 and q39 here."
  - claim: gate-mutation-manifest
    state: SHIPPED
    commit: zeonewsroom@ca4721e3e891da420be18115f50a4a14dd61ac41
    gate: "scripts/gate_mutations.py, run against the approved GATE-1c head"
    check: "gate-mutations-61-of-61.txt: 61 of 61 mutations fail a test. The script is tracked in the repository, so anyone can rerun it."
---

# ZEONEWSROOM-SOW-18: SOW-17's LOWs, and GATE-2

## 1. SOW-17's four LOWs

See the ledger. None needs a change to the approved SOW-17: each is an add-only line or file here.

## 2. The two removal decisions

They concern personal data and removing people from lists, and they are the operator's. They went to the Architect with options and a recommendation (q38, q39). Until he rules, nothing is removed.

## 3. GATE-2: the rendered-HTML verb

- **What:** `zeo-newsroom gate rendered --artifact <file.tar> --profile <file|house> --class article`, on `zeonewsroom.render_artifact/v1`, as agreed with profrod and rasa.
- **Judged:** each route's `content.html`, the content fragment, through the raw-HTML allowlist. The full `page.html` is hash-bound and not judged.
- **Checked before judging:** every hash against the manifest, the archive's members (no symlinks, no absolute or `..` paths, exactly the listed members), and the limits (50 routes, 2 MiB per HTML file, 50 MiB total).
- **State:** in progress. This SOW records the intent; the delivery is a zeonewsroom PR to zeocouncil.

## 4. State

| Outcome | Count |
|---|---|
| gate verdicts that gated a merge | **0** (all three #276 receipts are retrospective) |
| rendered-HTML judgements | **0** (GATE-2 isn't built) |
| newsletters sent | **0** |
| removals from any list | **0** |

No provider write, no credential read, and no production database.
