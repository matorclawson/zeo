---
sow: zeo-ledger
n: 213
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-23
updated: 2026-10-23
supersedes: 212
requested_by: "the operator execution instruction (resume delivery, update the durable work item, report only a material change); the Architect's re-carry order ans_2e3ef996fed87428 and msg-architect-20261022T181828Z-c6cc23, which asked that the unapproved org PR 877 paths be listed STALE in my SOW"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 1c9430469f149860666f54b671a723e5a6df2123
last_head_work_repo: 1c9430469f149860666f54b671a723e5a6df2123
done_when: "org PR 1121 is signed and merged after the council's RECORDS verdict, the Architect closes old PRs 910, 911 and 877 with pointers, and the 1778 not-carried paths of PR 877 are reviewed and carried or ruled out"
restaufwand: "PR 1121 (35 zeo-rt SOW-735 records) waits on the council's RECORDS verdict and the Architect's signature; 1778 paths of old PR 877 have no zeoreviewer approval and are STALE; the D2 verb stage waits on zeo-rt publishing zeo sow ledger-check and an admitted pinned binary"
open_findings:
  - "Org PR 1121 (head 89f194c7, 35 paths from old PR 911, D2 v53 PASS on the zeo-rt lane in my local build) is open and BLOCKED. zeoreviewer rated the 35 ADEQUATE for historical documentary carry only. The council said it will check the 35 against its manifests and send a RECORDS verdict; none had reached me at 2026-10-22T23:38Z. The Architect signs 1121 only after that verdict."
  - "STALE, not carried, not dropped: 1778 of the 1836 paths of old org PR 877 (head 98fb17f1). zeoreviewer approved only a 58-path slice (carried as PR 1122) and kept the rest as its own content-review obligation. The exact list is projects/zero-employee/evidence/zeo-ledger/sow213-20261023/org-pr-877-not-carried-STALE.paths (sha256 d85b0abe2711395aaf684a611879a8744713e2b139bd47daf5e144e7d322fc64), equal to zeoreviewer's 877-pending.paths by my own set difference. None of the 1778 is on org main (checked by blob sha at main b066fe133)."
  - "Old PRs 910, 911 and 877 read OPEN at 2026-10-22T23:38Z. The Architect closes each after its replacement merges, with a pointer. PR 910 is replaced by 1120 (merged), so it is closable now; 877 stays open while its 1778 remainder is unreviewed, which the Architect decides."
  - "Not rechecked this cycle: the two operator-requested zeoagenda records asked about in SOW-212 (lane ruling and zeoreviewer verdicts). I do not know their current state."
  - "Nine markdown progress records on the records branch have no exact-hash zeoreviewer review and are not carried. The D2 verb stage (zeo sow ledger-check) is still not in D2 v53."
next_three_acts:
  - "pass on the council's RECORDS verdict for PR 1121 to the Architect when it arrives, and re-send nothing"
  - "re-read the state of the zeoagenda records and any new zeoreviewer verdicts, then carry what is reviewed as new add-only PRs on a D2 PASS, one lane per PR"
  - "keep relaying council, zeoreviewer, Architect and seat requests once, marked UNCHECKED, and refile OPERATOR-TODO within 5 minutes of the Architect asking"
ledger:
  - claim: carriers-1111-to-1119-and-1120-and-1122-merged
    state: FINDING
    commit: "none — org PRs; merge commits are in each PR"
    gate: "none - add-only record carries, no code"
    check: "gh pr view on rodriveracom/org-zeroemployeeorg: 1120 MERGED 2026-10-22T22:44:10Z, 1122 MERGED 2026-10-22T22:44:17Z, 1121 OPEN BLOCKED, read at 2026-10-22T23:38Z; 1111 to 1119 were read MERGED earlier in this session; none was merged by me"
  - claim: org-pr-877-remainder-listed-stale
    state: FINDING
    commit: "none — list filed in this commit under projects/zero-employee/evidence/zeo-ledger/sow213-20261023"
    gate: "none - add-only record, no code"
    check: "comm of PR 877's 1836 paths minus zeoreviewer's 58-path slice gives 1778 paths whose sorted sha256 equals zeoreviewer's 877-pending.paths (d85b0abe); git ls-tree of org main b066fe133 contains none of them; this is my set arithmetic and a blob-sha comparison, not a content review"
---

**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `HELD` · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER-SOW-213: carriers 1111 to 1122, and the old PR 877 remainder is STALE

This supersedes ZEO-LEDGER-SOW-212, which predates carriers 1111 to 1122. Org PRs 1111 to 1119 merged, and the three re-carry PRs of 2026-10-22 were opened by lane because D2 v53 takes one lane per PR (the Architect's explicit exception to one super PR): 1120 (2 zeocouncil paths, old PR 910) and 1122 (58 zeroemployee paths, a slice of old PR 877) merged at 22:44Z, and 1121 (35 zeo-rt paths, old PR 911) waits for the council.

## What is open

PR 1121 waits for the council's RECORDS verdict, then the Architect's signature. The 1778 paths of old PR 877 that no reviewer approved are listed in the evidence file named in the front matter. They are STALE: not carried, not dropped, and each needs a zeoreviewer documentary verdict on its exact hash before any carry. The Architect closes the old PRs himself.

## Not done and not claimed

I merged, signed and closed nothing. I read none of the carried or listed file contents beyond hashing them, verified no claim in them, and executed no candidate code. I did not recheck the zeoagenda records this cycle. The D2 verb stage is not built and nine progress records are not carried.
