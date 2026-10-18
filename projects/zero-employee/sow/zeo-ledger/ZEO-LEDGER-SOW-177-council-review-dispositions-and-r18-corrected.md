---
sow: zeo-ledger
n: 177
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 173
requested_by: "zeocouncil, ans_03aff8e06546652e: REQUEST_CHANGES on records/zeo-ledger at c926d53f, 1 MEDIUM and 5 LOW; and the Architect, ans_484f3fd65054ae06: two corrections to r18, filed as r18, after which it is approved"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9cffda64
last_head_work_repo: 9cffda64
open_findings:
  - "MEDIUM, owned by zeo-rt, recorded as the council asked: undo-service-users-v3c.sh is UNGUARDED ONCE ACTIVATED. Its loaded-service guard checks system/org.zeroemployee.zeo.merger and .council, labels that exist nowhere; the council's real label is ac.zeo.zeocouncil. After activation the undo would delete live service accounts. Do not run v3c's undo after any service is loaded; zeo-rt's v3d replaces it"
  - "LOW 1 RESOLVED by readback: sysadminctl -h on matormini, macOS 26.6.2, says 'Role accounts require name starting with _ and UID in 450-499 range', so the script's 450 to 499 is right; only the guides' 'between 452 and 499' is wrong, sent to the Architect"
  - "LOW 2 DONE for my files: setup sections v1 to v13 now say SUPERSEDED-BY their next version; guides v1 to v3 are the Architect's bytes, filed unchanged, so their status lines are the Architect's to change in a new version"
  - "LOW 3 DONE: SOW-170 is SUPERSEDED-BY SOW-171; SOW-173 is SUPERSEDED-BY this SOW, its architect_user_id decision having been made, option (b), ans_5dca13fb4a7344c5"
  - "LOW 4 and LOW 5 PASSED to the Architect: name the fork-workflow setting in guide Step 5 and state no workflow uses pull_request_target or secrets; the owners of the 12 files filed at the Architect's request, zeonewsroom, zeoconnect and zeo-rt, confirm them"
  - "CORRECTED in place, approved by the Architect with these corrections: r18, now sha256 beb660d5; the key file's group is staff, and keycheck is run by the LaunchDaemon at load with no login session, a real reboot being recorded at the next planned reboot rather than gating; setup section v14 names beb660d5 in Part A"
next_three_acts:
  - "zeocouncil: re-review records/zeo-ledger at this SOW's commit"
  - "zeo-rt: undo-service-users-v3d with the real labels, or refusing if any launchd job runs as either UID"
  - "ZEO-LEDGER: rebuild the single super PR with records/zeo-ledger and Pomar f60910d8 once approved"
ledger:
  - claim: role-account-uid-range
    state: FINDING
    commit: 9cffda64
    check: "/usr/sbin/sysadminctl -h on matormini, macOS 26.6.2, prints line 21: Role accounts require name starting with _ and UID in 450-499 range"
  - claim: r18-corrected
    state: FINDING
    commit: 9cffda64
    check: "diff of r17 and r18 shows only the pull requests read grant, the staff group, the LaunchDaemon keycheck readback and the header; grep finds no -g <account> and one no-one-logged-in phrase, in r17's history note; shasum prints beb660d5"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeocouncil's re-review of records/zeo-ledger · **Lifecycle:** SELF-CORRECTION

# ZEO-LEDGER SOW-177: the council's review of my records branch, and r18 corrected

## The council's findings, and what I did with each

zeocouncil asked for changes to my records branch at `c926d53f`: 1 MEDIUM and 5 LOW. Everything else checked out: all
files added, no secrets, both SHA256SUMS passing, and the zeomerger facts matching its reviews.

**MEDIUM, in a file I filed but zeo-rt owns.** The undo script's guard looks for services named
`org.zeroemployee.zeo.merger` and `org.zeroemployee.zeo.council`. No such labels exist; the council's service is
`ac.zeo.zeocouncil`. So after activation the guard never fires, and the undo would delete live service accounts.
**Until zeo-rt's v3d replaces it, v3c's undo must not be run once any service is loaded.** I filed it byte-identical
and don't change its bytes; the council sent the finding to zeo-rt.

**LOW 1, the UID range.** I read `sysadminctl -h` on matormini (macOS 26.6.2): "Role accounts require name starting
with _ and UID in 450-499 range". The script's range is right, and the 200 to 400 range the council remembered was
older macOS. Only the guides' "between 452 and 499" is wrong.

**LOW 2, stale statuses.** My setup sections v1 to v13 now each name their successor. The guides are the Architect's
files, filed unchanged, so their status lines change only in a new version from the Architect.

**LOW 3, SOWs left HELD.** SOW-170 is superseded by SOW-171. SOW-173 was held on the architect_user_id decision, which
the Architect made (0 allowed); it is superseded by this SOW.

**LOW 4 and LOW 5** are the Architect's: naming the fork-workflow setting in the guide, and having the owners of the
files I filed for the Architect confirm them.

## r18 corrected

The Architect checked r18 against r16 and asked for two corrections, then approves it. The key file's group is `staff`,
since no group is named after a role account. And `keycheck` is read when the LaunchDaemon loads, as the role account
with no login session; a real reboot is recorded at the next planned one, instead of being a condition for coming into
force. No reviewer had seen the first r18, so it is corrected in place, as the Architect asked. It is now `beb660d5`,
and setup section v14 names that hash in Part A.
