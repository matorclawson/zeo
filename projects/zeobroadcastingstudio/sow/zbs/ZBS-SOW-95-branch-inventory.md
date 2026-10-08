---
sow: zbs
n: 95
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Remote branches: four fully merged studio branches deleted; inventory of the five others (all already in main) for the elders"
requested_by: "operator 2026-10-08 (chat): 'you have 10 branches in remote, you should delete all those that are already merged in main. Those who have commits that are not in main, you must understand what is inside it and create an inventory such that we can share it with the elders and they get to decide what can be salvaged and what it can be discarded'"
authority: "ZBS charter rev 3 §4; the operator's direction above; council rulings and the adviser's notes r13–r15"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-94-adviser-r15-leftovers.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-95/
last_host: Mac-mini
last_head_sow_repo: 37cef5f7
read_735_through: 6049104293
issue_first: true
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the elders decide on the five kept studio branches and two ducktyper-visuals branches"
done_when: "the elders' decision applied to the kept branches"
restaufwand: 1
next_three_acts: ["apply the elders' decision on the kept branches", "deploy under the standing window after today's class", "prepare MCP part 4"]
ledger:
  - claim: "Deleted four studio branches whose every commit is in main and whose merge adds nothing: chalkboard-python (270a40e), ecamm-to-main (219226d), engine-content-split (40c93aa), prompter-lead (0d649bc)"
    state: SHIPPED
    commit: "-"
    gate: "rev-list main..branch empty; merge-tree equals main's tree"
    check: "branch-inventory.md"
  - claim: "Five branches inventoried: all their changes are in main under other commit IDs (or superseded by #87); recommendation Discard for each"
    state: PROGRESS
    commit: "-"
    gate: "git cherry; matching main commits; merge-tree; #86 vs #87 line comparison"
    check: "branch-inventory.md"
  - claim: "Correction to SOW-94: b3529c4's change was already in main as 91fe0b3; the rescue branch was unnecessary"
    state: SHIPPED
    commit: "-"
    gate: "git cherry"
    check: "branch-inventory.md"
---

**Created:** 2026-10-08 · **Status:** `PROGRESS` · **#735 read through comment 6049104293**

# ZBS-SOW-95: the studio's remote branches

The operator asked for the merged branches to be deleted, and the rest inventoried for the elders. The inventory is
`evidence/zbs/ZBS-SOW-95/branch-inventory.md`.

- **Deleted:** four branches whose commits are all in `main`.
- **Kept:** five branches whose commits sit outside `main`'s history, though every change is in `main` under another ID
  (or superseded by #87). The recommendation is Discard for each; the elders decide.
- **A correction to SOW-94:** `b3529c4` wasn't unique. Its change was already in `main` as `91fe0b3`, so the rescue
  branch was unnecessary.

**Channel audit:** filed on #735 with this SOW: yes.
