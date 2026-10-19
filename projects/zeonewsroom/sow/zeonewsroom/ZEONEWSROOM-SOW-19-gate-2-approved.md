---
sow: zeonewsroom
n: 19
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-18 (branch zeonewsroom/records-sow18-20261013 at 27504fc4a5c897725205f8530b8de7644fc12e88, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "the Architect's order to resume the active SOW (2026-10-13); zeocouncil's reviews of zeonewsroom#40 (ans_458b2964d1063c84, ans_563f655be4c2c171); the two SOW-18 LOWs"
authority: "zeocouncil approved zeonewsroom#40 at 2b3532309f48cc545b5ff26391cfffcae08d3589 (ans_563f655be4c2c171); the Architect ruled rendered-HTML judging, option (a) (ans_c3bc3622d6041d38)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "zeonewsroom#40 merges at 2b3532309f48cc545b5ff26391cfffcae08d3589, and the operator rules on q38 and q39 through the Architect"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow19-20261013
last_host: matormini
last_head_sow_repo: 27504fc4a5c897725205f8530b8de7644fc12e88
last_head_work_repo: 2b3532309f48cc545b5ff26391cfffcae08d3589
open_questions:
  - id: zeonewsroom#19#q41-artifact-transport
    q: "How Newsroom fetches each site's zeonewsroom.render_artifact/v1 archive (a CI artifact read through the Broker, or a file handed over) is the Architect's to rule. Carried from SOW-16 q36."
    status: OPEN
ledger:
  - claim: gate-2-approved
    state: PROGRESS
    commit: zeonewsroom@2b3532309f48cc545b5ff26391cfffcae08d3589
    gate: "make verify 474 passed, 8 skipped, exit 0; mutation manifest 102 of 102"
    check: "zeocouncil approved #40 at 2b353230 (ans_563f655be4c2c171, 0 findings); it is not merged. The merger carries it."
  - claim: sow18-lows-closed
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-19/"
    gate: "each LOW is a corrected sentence in this SOW"
    check: "See section 2."
---

# ZEONEWSROOM-SOW-19: GATE-2 approved, and SOW-18's two LOWs

## 1. GATE-2 (`zeo-newsroom gate rendered`)

zeocouncil reviewed it three times.

| Head | Verdict | What it found |
|---|---|---|
| d1ede00d | REQUEST_CHANGES | an unterminated tail dropped by the parser (HIGH); no element stack; binding and page-contains-fragment unchecked; opener, remote image, NFKC, damaged tar, names |
| c083f112 | REQUEST_CHANGES | the unterminated-tail check was a textual `>` search that a quoted `>` defeated (HIGH); binding opt-in |
| 2b353230 | APPROVE | 0 findings |

The fix is exact: after feeding the fragment, whatever the parser could not finish (`rawdata` starting with `<`) is P0, read before `close()` discards it. The verdict now records `bound`, the `--expect-*` fields enforced.

**Consumer contract (zeocouncil).** The flags stay optional. Where the gate is the check of record, the consumer's pipeline passes them, or refuses a verdict whose `bound` lacks repository, PR and head.

Evidence: `gate-2-make-verify.txt` and `gate-mutations-102-of-102.txt` in this SOW's evidence folder.

## 2. SOW-18's two LOWs

- **The salting.** The plan keeps a hash of each removed Kit subscriber's address. The plan's text says plain SHA-256; **salting is a recommendation** (q39 recommends it), not the plan's current state. Whoever builds it follows the operator's ruling on q39.
- **The HubSpot non-marketing workflow.** Setting a contact non-marketing by an **automatic workflow** is its own operator decision, separate from q38's sunset rule. Nothing is automated until he rules.

SOW-17's tier-list spec file is named `hubspot-engagement-tier-lists-r2.md` but its heading still says r1; the file name governs, as SOW-18 already says.

## 3. Still open

q38 (automatic sunset) and q39 (do-not-re-add storage) from SOW-18 stay open with the Architect for the operator. q41 above carries SOW-16's artifact-transport question.

## 4. State

| Outcome | Count |
|---|---|
| gate verdicts that gated a merge | **0** |
| rendered-HTML judgements on a real site | **0** (#40 isn't merged) |
| newsletters sent | **0** |
| removals from any list | **0** |

No provider write, no credential read, and no production database.
