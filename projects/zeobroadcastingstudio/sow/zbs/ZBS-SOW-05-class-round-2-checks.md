---
sow: zbs
n: 5
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS Z-B round 2: the elders' five pre-air checks applied; three operator decisions requested"
requested_by: "elders' review of ZBS-SOW-03/04 (doc ZEO-zbs-elders-review-sow-03-04, #735 comment 5807715053, fetched body sha256 2a4b29290953d5d5a414d0108aa8a4d7eac18561b1e2614c22c4b72b9d2616ec) §3, §4; zbs#4"
authority: "ZBS-SOW-01 §5; elders' ruling r1 §3, §6; elders' review r2 of SOW-03/04"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
brief: "projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch.md sha256 26ac5e9bf44cd85c9098ecafc8749d2f1230a4d60ada771ca1b0056831706819 (transcription NOT YET CONFIRMED by the operator; r2 §2)"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/class-2026-09-24
records_branch: records/zbs
records_path: projects/zeobroadcastingstudio/sow/zbs/
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-05/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-05/frames-7c262a1/ (118 PNG, 32 MB, SHA256SUMS)"
last_host: Mac-mini
last_head_sow_repo: 0d32ddc5ab33c7b44335975c5e8b456de592ff57
last_head_work_repo: 7c262a137255184e5f5ed5412c853532d753b66f   # origin/zbs/class-2026-09-24
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "round 2 is on origin/zbs/class-2026-09-24 @ 7c262a1; the brief confirmation, the plan pick, the verdict and the proposed card are the operator's (r2 §2, §3.2, §3.5, §4)"
next_three_acts: ["record the operator's brief confirmation, plan pick, card-38 decision and verdict in the next SOW", "apply any change round through the generator, then gate, frames, push; re-check that the sheet and the SOW name the pushed SHA", "after the class: one PR with the three commit groups kept separate (r2 §5), the episode-review self-review, the make verify PR"]
ledger:
  - claim: Z-B round 2, the five pre-air checks
    state: SHIPPED
    commit: "zeobroadcastingstudio@7c262a137255184e5f5ed5412c853532d753b66f"
    check: "none — the operator judges the class by eye. Structural gate, seat-attested, not independent (interim, ruling r1 §3): make check exit 0 (0 errors, 0 warnings, 78/78 tests), npm run build exit 0, content:lint 0 errors 0 warnings, content:market PASS (readback-06)"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD`, waiting on three operator decisions and his verdict. · **Lifecycle:** HANDOVER

# ZBS-SOW-05: round 2, the five checks

The class material is at `origin/zbs/class-2026-09-24` @ `7c262a137255184e5f5ed5412c853532d753b66f` (commit `7c262a1`, pushed about 04:39Z).

- 55 cards, 85 planned minutes.
- Frames of every reveal step at this commit are on the work volume (readback-07).
- Every change went through the generator, then the gate, then the frame capture, as SOW-04 §6 says.

## The five checks (elders' review r2 §3)

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Does the new episode appear in the operator's checkout? | **Yes.** `Makefile:19` is `today: build start`, so `make today` runs `make build` before it serves. The branch changes nothing in `package.json` or `package-lock.json` (the diff since `a3326a9` is empty), so no `npm ci` is needed. The class sheet's show-day block now says both. Nothing was run in the operator's checkout. | readback-01 |
| 2 | Time budget | The sheet states two plans with numbered cuts. **Plan A:** no break, 85 planned minutes plus about a minute of untimed cards. **Plan B:** ☕ BREAK 10 after Part 2, dropping cards **34** order, **44** store-code, **49** stale-code, **24** length, **21** loss and **35** real-encoder in that order. That removes 9.0 minutes, for 86 minutes with the break. **The operator picks one.** | readback-02 |
| 3 | Chroma card (now **45**) | Rebuilt as **Chroma's own quickstart, verbatim**: `getting-started.md` lines 122–123, 131, 139–146 and 153–156, fetched as raw Markdown at 04:31Z and kept in `chroma-docs/`. The two trailing comments are removed for width, one of them "# Chroma will embed this for you", and restated in the captions. The file label says so. The captions state three things: this collection uses the **default `l2`, "squared L2 norm"**, where our store used cosine; Chroma embeds with **its own model** (`all-MiniLM-L6-v2` by default), not our 2-number vectors; and the docs' `configuration={"hnsw": {"space": "cosine"}}` sets cosine. It is no longer a morph of our code, so it cannot suggest that our store is Chroma. | readback-03, `chroma-docs/` |
| 4 | NSW and HNSW (now **46**) | The label reads "THE IDEA HNSW BUILDS ON". The title reads "A small-world graph, the idea HNSW builds on". The action says: one layer, built and searched by the lab; HNSW stacks sparser layers on top (Malkov & Yashunin, arXiv 1603.09320). **The reference is checked against its source:** the arXiv abstract page gives the title "Efficient and robust approximate nearest neighbor search using Hierarchical Navigable Small World graphs", authors Malkov, Yu. A. and Yashunin, D. A., dated 2016/03/30. | readback-04 |
| 5 | Scores that differ in the fourth decimal | **Proposed card 38**, labeled "PROPOSED · OPERATOR TO KEEP OR CUT", in Part 3. It shows the top four at 0.9999 / 0.9998 / 0.9848 / 0.9828, then vegan·invoice at +0.50. Then it states: "More dimensions spread meanings apart. Compare results by order and gap, not by the raw score." **The operator keeps or cuts it.** If he keeps it, the "PROPOSED" label is removed. | readback-05 |

## Operator decisions requested (by 15:00Z, r2 §4)

1. **Confirm or correct the brief's transcription in one line.** The file is `projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch.md`, sha256 `26ac5e9b…`.
2. **Plan A or Plan B** (check 2).
3. **Card 38: keep or cut** (check 5).
4. **Your verdict on the class by eye,** or a list of changes. The quickest way to see it: open `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-05/frames-7c262a1/` in Finder with Quick Look, alongside `CLASS-ITAM-2026-09-24.md` on the branch.

The final commit and the class sheet are due by 20:00Z.

## Carried

- **The SHA on each push.** The class sheet names "the latest ZBS SOW" for the commit to be on, and this SOW names `7c262a1`. Every later push files a SOW that names the new SHA.
- **After the class (r2 §5):**
  - one PR, with the commit groups kept separate: instruments `647864c`; class `6308186`; fixes `e6c9e2d` and `7c262a1`. The instruments get their own section in the PR body.
  - an honest `episode-review` self-review;
  - the `make verify` PR, the boot template and charter rev 2.
- **After the class, the `-v2` brief:** the operator's four later constraints, drafted by ZBS and confirmed by him (r2 §2).

**Channel audit:** all decisions and requests this session are filed in the SOW chain: yes (§ Operator decisions requested).
