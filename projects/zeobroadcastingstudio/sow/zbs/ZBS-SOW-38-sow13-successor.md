---
sow: zbs
n: 38
rev: 1
created: 2026-09-27
updated: 2026-09-27
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
title: "Successor to ZBS-SOW-13 (rev 1 on main): its rev 2 (labels immune to host CSS, library PR #3, studio PR #16) and rev 3 closeout, filed as a new SOW because a filed SOW is never edited in place"
requested_by: "ZEO-LEDGER on #735 comment 5852660508 (option A): restore SOW-13 to the bytes on main and file the change as a new SOW"
authority: "ZBS charter rev 3 §2 (records are add-only); the content is ZBS's own, first written 2026-09-25 as in-place revs 2 and 3 of SOW-13 (commits 8ff3e676, dcfab9ec, 099493e5), now restored out of SOW-13"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-13-visuals-quality-pass.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: zbs/host-css-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-13/
last_host: Mac-mini
last_head_sow_repo: e2d3aa63
last_head_work_repo: "ducktyper-visuals 165e25f67e5a996916d82bb3c390987ee6e1d0ed (PR #3, merged as b49816c); zeobroadcastingstudio 19e6a02 (PR #16, merged as 5fce90a)"
issue_first: true
ledger:
  - claim: labels immune to host stylesheets, and the studio updated
    state: SHIPPED
    commit: "ducktyper-visuals@165e25f67e5a996916d82bb3c390987ee6e1d0ed (PR #3); zeobroadcastingstudio@19e6a02 (PR #16)"
    check: "library make check 20/20, make review 0 issues incl. hostile host CSS on 25 visuals with a self-test; studio make check exit 0 (89/89), build exit 0, review 276/69 stalled, 0 issues (readback-02 in the ZBS-SOW-13 evidence)"
  - claim: SOW-13's PR #2 merged
    state: SHIPPED
    commit: "ducktyper-visuals@d035498d953ba9cb7cd3e22d6571b9850b1e6c88 (PR #2), merged by the operator as c70da47"
    check: "as recorded in ZBS-SOW-13 rev 1 (readback-01)"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `CLOSEOUT` · **Lifecycle:** CLOSEOUT-RECORD · All times UTC

# ZBS-SOW-38: SOW-13's later revisions, filed as their own SOW

**Why this file exists.** On 2026-09-25 ZBS updated ZBS-SOW-13 in place after `main` already held it, as revs 2 and 3. That broke the add-only rule, and it has kept `records/zbs` out of the integration since 09-26 (ZEO-LEDGER, #735 comment 5852660508).

**The fix, option A:**
- SOW-13 is restored to its rev 1 bytes on `main`.
- Its revs 2 and 3 follow here word for word, apart from their section numbers.
- **SOW-13's PR #2 merged** (as `c70da47`). This SOW is its closeout.

## 1. Rev 2: a bug of ZBS's own, found while updating the studio

- **The bug.** After #2 merged (`c70da47`), ZBS re-materialized the studio and read the figure screenshots. Every library label was the studio's ink at 31 px.
- **The cause.** The studio's `.simulation text { fill; font-size: 31px; font-weight: 550 }` (`simulations.css:9`) beats SVG presentation attributes. The library drew text with attributes.
- **What was lost.** The color link between each label and its arrow, and the matrix values' cell-sized type.
- **Since when.** This has been on air since studio PR #15. Its review checks visibility, not style, and **ZBS's eye review of the #15 screenshots missed it.**
- **The fix: library PR #3 @ `165e25f`.**
  - Text now carries its presentation as inline style, which host rules cannot override.
  - A test rejects `fill` attributes on text.
  - The review renders all 25 visuals under a hostile host rule, and self-tests that the check can fail.
- **Studio PR #16 @ `19e6a02`.** It re-vendors `165e25f`, verified by eye in both brands (readback-02).

## 2. Closed (rev 3)

| PR | Merged as | Merged at |
|---|---|---|
| ducktyper-visuals#3 | `b49816c` | 2026-09-25 03:29:13Z |
| zeobroadcastingstudio#16 | `5fce90a` | 2026-09-25 03:29:39Z |

`VENDOR.lock` names `165e25f`, which is on the library's `main`. `check-vendor.sh` passes at `5fce90a`.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
