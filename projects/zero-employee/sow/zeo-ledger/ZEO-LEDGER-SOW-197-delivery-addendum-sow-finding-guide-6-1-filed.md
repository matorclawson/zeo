---
sow: zeo-ledger
n: 197
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-13
updated: 2026-10-13
supersedes: 196
requested_by: "the Architect: msg-architect-20261013T030931Z-959a2d, the delivery addendum; msg-architect-20261013T031523Z-6752ac, guide 6.1; msg-architect-20261013T031625Z-f0ff60, the SOW schema finding; msg-architect-20261013T031535Z-849b73, carry zeocouncil SOW-001 and SOW-002"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b67c322f
last_head_work_repo: b67c322f
done_when: "the council has reviewed records/zeo-ledger past 031e344a, and a super PR carrying it and the zeocouncil SOWs is merged on main"
restaufwand: "one council delta request, then the next super PR with zeocouncil b17a6e30, then the merger"
open_findings:
  - "OPEN: step 6.1 is filed READY at b67c322f; the operator runs it through the Architect; I wait for the output of its step 1 and step 3"
  - "OPEN: records/zeo-ledger is past the council-approved 031e344a by the design note 0c73453a, the Kostentraeger addendum 5415fa20, the delivery addendum b8b81edf, the schema finding cd8ef954 and the guide b67c322f; one delta review is due"
  - "OPEN: carry matorclawson:zeocouncil/records-sow-001-002 at b17a6e30, approved by the Architect, in the next super PR"
  - "CARRIED FROM 196: PR 872 and the nine old PRs wait on the operator's wrapper decision; RULING-474 condition 2 waits on zeo-rt and the Architect"
  - "FOUND: the delivery addendum text from the Architect carries a shell-escaping artifact in its item 3; filed as sent, and told to him"
  - "CORRECTED: the manifest's reason column says body unchanged for six rows; true for the two rulings, not for the four evidence files; the note beside the manifest says which"
next_three_acts:
  - "the operator, through the Architect: run step 6.1"
  - "zeocouncil: the delta review of records/zeo-ledger"
  - "ZEO-LEDGER: the next super PR, with the council SOWs"
ledger:
  - claim: delivery-addendum-and-finding-filed-byte-identical
    state: FINDING
    commit: cd8ef954
    check: "each file's text after the Subject or title line was cut from the message and shasum printed 2ba9e773 for the addendum and a846185a for the finding; api-push-records-v17 printed PUSH VERIFIED with the branch readback equal to each pushed head"
  - claim: guide-6-1-inputs-checked-against-live-bytes
    state: FINDING
    commit: b67c322f
    check: "gh api printed head f8679ba2, clean, open and council/approve success by mator-approver; shasum of the staged config printed e7f0910a and of v1 07d866a1; jq diff of the two showed only live, repos and interim.seats"
  - claim: manifest-reason-column-corrected-by-note
    state: FINDING
    commit: self
    check: "ruling bodies after the frontmatter hashed equal at 1e259055^ and now, 1156d730 and 9ddf5046; diff counted 6, 2, 4 and 2 changed lines in the four evidence files"
---

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** `HELD` on the council and the operator's step 6.1 · **Lifecycle:** HANDOVER

# ZEO-LEDGER SOW-197: the delivery addendum, the schema finding and guide 6.1 filed

The Architect asked for three filings and one carry. The delivery addendum and the SOW schema finding went in byte-identical,
and guide 6.1 is READY after I read the pull request's head, its approval status and the staged configuration myself.
The council's note on the manifest is answered by a note beside it rather than an edit.

What is left is one delta review by the council and then the next super PR, which carries the council's own first two SOWs.
