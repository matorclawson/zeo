---
sow: zbs
n: 27
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
title: "Every open PR is merged (studio #17 to #23, library #5 to #8): charter rev 3 §5 items 3, 4, 5, 6, 9 and 13 and the astro guard are closed; what remains is ZEO-LEDGER's, the operator's, or a ruled upgrade awaiting its week"
requested_by: "operator 2026-09-25 (chat): 'operator here, all prs merged'"
authority: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498; elders' ruling on SOW-22 to SOW-24, #735 comment 5833392925"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private; the library's merges are recorded beside it, repo-qualified
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: main
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-27/
last_host: Mac-mini
last_head_sow_repo: 018e492d
last_head_work_repo: "f515366 (studio main); ducktyper-visuals@6cbf96f (library main)"
issue_first: true
ledger:
  - claim: charter rev 3 §5 items 3, 4, 5, 6, 9 and 13 and the astro guard, merged by the operator
    state: SHIPPED
    commit: "f515366 (studio #18 24b2a07, #19 e040780, #20 2a2c477, #21 783cf8d, #22 e5485a1, #23 f515366); ducktyper-visuals@6cbf96f (#5 f911f5e, #6 1c4befc, #8 6cbf96f)"
    gate: "make verify"
    check: "each PR's make verify at its exact head is cited in SOW-17 to SOW-26; after the merges, studio main f515366: check-vendor 19 files match, content:verify 24 PASS and 1 FAIL (the class at 80 against 88, by design, SOW-20), 0 open PRs in either repo (readback-01)"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `CLOSEOUT` · **Lifecycle:** CLOSEOUT-RECORD · All times UTC

# ZBS-SOW-27: the owed list, closed where it is ZBS's

**The merges.** The operator merged everything ZBS had open, between 12:29 and 14:08Z. Neither repo has an open PR (readback-01).

## Charter rev 3 §5 after the merges

| # | Item | State |
|---|---|---|
| 1, 2 | Book scan; npm audit | Closed earlier (SOW-15, SOW-16) |
| 3 | The zeo entry | **Closed:** studio #18, library #5 |
| 4 | `make verify` | **Closed:** studio #19, library #6 |
| 5 | Break removed from cuts | **Merged** as studio #20. The first real test is the next class's recording, and that class's SOW reports what the cut showed |
| 6 | Honest reviews | **Closed:** studio #21. `content:verify` is red only on the class (80 against 88), by design |
| 7 | The `-v2` brief name | ZEO-LEDGER's, then the elders' |
| 8 | `studio.db` retention | The operator's |
| 9 | Class docs | **Closed:** studio #22 |
| 10 | astro 7 | **Ruled.** The recon is accepted (SOW-23), and the guard is in place (studio #23). The upgrade waits for the class-free week the operator names, with `oxc-transform-react`'s facts going to the elders first |
| 11 | The 23 self-reviews | The operator's |
| 12 | Revising the class | The operator's |
| 13 | KaTeX trust proof | **Closed:** library #8, studio #23 |

**Also merged:** studio #17 (the library with 30 visuals) and library #7, from the profrod stream.

## What stands open, and whose it is

- **The operator:**
  - approving the steward's readers v3, after which the studio snapshots it (SOW-25);
  - whether the library's visuals move to Lucy's shop (SOW-26);
  - the astro week;
  - items 8, 11 and 12.
- **ZEO-LEDGER:** item 7.
- **ZBS, available but not started:**
  - **Re-materializing the library into the studio.** The pin `65420a9` is valid; `main` has one source file changed since, by profrod's #7.
  - **Line B.** Under charter §4, with §5 done or ruled, library batches may resume in the operator's topic order.

    The next batch was announced as calculus: derivative as slope, then gradient descent on a surface. ZBS asks the operator on #735 before starting it, because the Lucy's-shop question changes how every new visual's story is written.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
