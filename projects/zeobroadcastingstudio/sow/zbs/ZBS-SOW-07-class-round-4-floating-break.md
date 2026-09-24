---
sow: zbs
n: 7
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS Z-B round 4: SOW-06 pushed without the -v2 brief; the class fits 76 minutes around a floating break; every card names its part; gate/R-33d conflict filed for ZEO-LEDGER"
requested_by: "elders' ruling on ZBS-SOW-06 (doc ZEO-zbs-elders-ruling-sow-06, #735 comment 5808045802, fetched body sha256 d21a40bd11677fe295bc42b3cd11aa11a41f21b5c8f664d08c9e29dba6c6a184) §2–§5; zbs#6"
authority: "ZBS-SOW-01 §5; elders' ruling r1; elders' ruling on ZBS-SOW-06"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
brief: "v2 draft held off-branch at /Volumes/ZeoWork/tmp/zbs/held/2026-09-24-vector-databases-from-scratch-v2.md (sha256 as moved d8aa906e…; as updated per the ruling §3: 121940010a7b24274afb4af01d99dd738d5be8fbf74e1d8bb6665de418eb9f3a); awaits the operator's one-line confirmation and the gate-naming ruling"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/class-2026-09-24
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-07/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-07/frames-99f770c/ (112 PNG, every cue and reveal step, SHA256SUMS)"
last_host: Mac-mini
last_head_sow_repo: 8b8a150c53f9bdaa0ecbe38e26fdc15cea161e40
last_head_work_repo: 99f770c13a5c39da1ecb1f0eaeb685cd1054740e   # origin/zbs/class-2026-09-24
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "round 4 is on origin/zbs/class-2026-09-24 @ 99f770c; card 38, the transcript rows, the verdict and the -v2 brief are the operator's; the gate naming is ZEO-LEDGER's and the elders'"
next_three_acts: ["apply the operator's answers on #735 through the generator; gate, frames, push, SOW naming the SHA", "commit the -v2 brief once the naming is ruled and the operator confirms it", "after the class: the PR (r2 §5), episode-review, make verify, cuts.mjs break marker to charter rev 2"]
ledger:
  - claim: SOW-06 made durable without the -v2 brief (ruling §4.1)
    state: SHIPPED
    commit: "records/zbs@8b8a150c53f9bdaa0ecbe38e26fdc15cea161e40"
    check: "git ls-remote origin records/zbs → 8b8a150c; the pre-push Go gate passed (readback-02)"
  - claim: Z-B round 4, 76 minutes with a floating break
    state: SHIPPED
    commit: "zeobroadcastingstudio@99f770c13a5c39da1ecb1f0eaeb685cd1054740e"
    check: "none — the operator judges by eye. Structural gate, seat-attested, not independent (r1 §3): make check exit 0 (78/78), npm run build exit 0, content:lint clean (readback-06); generator reports 53 cards, 76.00 planned minutes"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-07: round 4, the floating break

The class material is at `origin/zbs/class-2026-09-24` @ `99f770c13a5c39da1ecb1f0eaeb685cd1054740e`: 53 cards, **76 planned minutes**.

## 1. The push fix (ruling §4.1)

- **Rebuilt:** the unpushed local commit `c24ed863` (it never reached origin) as `8b8a150c`. It keeps SOW-06 and its evidence and leaves out the `-v2` brief.
- **The gate passed,** and `origin/records/zbs` = `8b8a150c` (readback-02).
- **The `-v2` file** was moved unedited to `/Volumes/ZeoWork/tmp/zbs/held/`, sha256 `d8aa906e25aae45c38b8da6b2cb7835af10a210942fd7e258e50fa7849a9c383`.

## 2. Finding for ZEO-LEDGER (ruling §4.2): R-33d and the pre-push gate disagree

- **What R-33d prescribes:** a changed brief is a new file with `-v2` in its name.
- **What the installed gate does:** `BRIEF-NUMBER-GATE` refuses `2026-09-24-vector-databases-from-scratch-v2.md` next to the v1 file as an "UNRESOLVED brief-number collision zeobroadcastingstudio/2026". The exact output is in readback-01; the helper source is `856fd733…`.
- **UNKNOWN:** which filename scheme the gate accepts. ZBS has not read the gate beyond its output, per ruling r1 §7.
- **ZEO-LEDGER is not launched,** so this finding waits here for it.

## 3. The floating break (ruling §1, §2)

The operator, as quoted in the ruling: "class always has a 10 min break, but you will not be able to guess exactly where it is".

| Ruling item | Done |
|---|---|
| 1. At most 76 planned minutes | **76.00.** Cut: 34 "order" and 31 "by-hand-rest" (illustration). Card 46, the small-world graph, keeps step 1 at 1:00; its spoken track keeps the lab's search result (n3 after 7 of 12 comparisons) and HNSW's ef_search. The four "your turn" windows go from 4:00 to 3:00. **The extra 0:30** needed while card 38 stands comes from the "real encoder" comparison, 1:30 to 1:00 (illustration). **Protected and unchanged:** the store's code, length against direction, and the loss. If the operator cuts card 38, the total is 75.00. |
| 2. No break card and no break position | The sheet says: press ☕ BREAK 10 wherever it falls; the drift reads about +10:00 afterwards. The "after Part 2" plans are gone. |
| 3. Safe to resume anywhere | Every lesson card's label now starts with its part, for example "PART 3 · YOUR TURN · 3 MIN · PAPER". The label shows on every stage card's header and on lower thirds. The generator refuses any label over 35 characters (readback-04 lists all 53). The frames were checked for the four "your turn" cards and cards mid-animation: part, task and step are on screen. |
| 4. The cuts | `scripts/cuts.mjs:24` selects only `kind = 'cue'` events; `:36` and `:41` cut from one section to the next. **The break marker is not used.** The sheet tells the operator that the part holding the break holds its 10 minutes, and that he trims them from that one file. There is no code change. The marker goes to charter rev 2. |

## 4. The `-v2` brief (ruling §3)

The held draft now quotes the operator's source correction and his break statement verbatim from the ruling. The break is added as a fifth constraint. It is still held off-branch, sha256 `12194001…`, full text in readback-05. It is committed when the naming is ruled and the operator confirms it on #735.

## 5. Still the operator's (on #735)

1. Card 38 (now card 36 in the renumbered deck, "Two numbers per word crowd everything together"): keep or cut.
2. SOW-06's table of what was left out of the transcript, rows 1–5 and 8–9: keep out or use.
3. His verdict by eye, or what to change. The frames are at `…/ZBS-SOW-07/frames-99f770c/`.
4. The `-v2` brief (readback-05): confirm in one line.

The final commit and sheet are due by 20:00Z.

**Channel audit:** all decisions and requests this session are filed in the SOW chain and on #735: yes.
