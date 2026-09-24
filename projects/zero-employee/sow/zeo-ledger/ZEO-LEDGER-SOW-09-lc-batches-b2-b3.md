---
sow: zeo-ledger
n: 9
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md section 7 step 2; elders' review r1 D7-D11 (org#734 comment 5804950267); zeo-ledger#5 mapping proposal"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: a4b152db
last_head_work_repo: a4b152db
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it"
next_three_acts:
  - "operator: the D12 bundle; then batch B1 (23 numbered rulings and charters) and the D5 dry run"
  - "2026-09-25: the first real integration PR, zeo-ledger/integrate-20260925 from main, under REQ-03 answers 1 A and 3 A"
  - "R-30g step 5: classify the stray locations by directory (SOW-04 proposal c)"
ledger:
  - claim: lc-b2-b3-landed
    state: SHIPPED
    commit: a4b152db
    check: "evidence ZEO-LEDGER-SOW-09/index-B2-B3.tsv: 385 files, one per landed item, each with source URL, id, author, time, class, rule, confidence, bytes and body sha256, and verified_from_disk yes for all 385 (the bytes below the frontmatter hash to the file's own body_sha256); lc-import-v1.sh re-fetched every body from the API and refused any sha256 differing from the SOW-05 inventory"
    gate: "sha256 of each landed body equals the source's (charter rev 2 section 7 step 2)"
  - claim: lc-b2-b3-checks
    state: SHIPPED
    commit: a4b152db
    check: "evidence checks-B2-B3.txt: credential pattern v2 over 385 files, positive control 1 of 1, 0 files with a hit; 0 files over 1 MB"
    gate: "daily-PR content checks (elders' review r1 D2)"
  - claim: push-records-zeo-ledger-6
    state: SHIPPED
    commit: 3dd0721a
    check: "evidence api-push-v5-run2.log: b4ca772b and 3dd0721a recreated through the git-data API with every SHA equal; records/zeo-ledger fast-forwarded cf020b33 to 3dd0721a"
    gate: "charter rev 2 section 4"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-09: L-C step 2, batches B2 and B3 landed

## 1. Summary

**385 GitHub items are now records**, each landed verbatim in my import lane. Every body was re-fetched from the API and matched its inventory sha256 before it was written. All 385 were then re-verified from disk (`index-B2-B3.tsv`, `checks-B2-B3.txt`).

| Batch | Project | Threads | Files |
|---|---|---|---|
| B2 | `projects/zero-employee/imported/github/` | org #693 (23, plus 1 attachment), #703 (41), #712 (9), #713 (12), #714 (2), #715 (3), #716 (1), #717 (186), #718 (4), #719 (3), #729 (4), #734 (4); zero-employee #127 (1) | 294 |
| B3 | `projects/zeocore/imported/github/` | #722 (68), #724 (3), #725 (2) | 73 |
| B3 | `projects/pomar/imported/github/` | #728 (18) | 18 |
| | | **total** | **385** |

**By class:** report 257, ruling 79 (all unnumbered elder reviews and records), directive 35, evidence 13, charter 1 (the #693 inference brief). Together that is 1 679 439 bytes. **53 files** carry `class_confidence: low` (rule O16).

## 2. What each file is

`projects/<p>/imported/github/<repo>-<thread>/<id>.md` holds:

- **the frontmatter:** `source_url`, `comment_id`, `kind`, `thread`, `author`, `posted_at`, `body_bytes`, `body_sha256`, `class`, `class_detail`, `class_rule`, `class_confidence`, `imported_by: zeo-ledger`, `imported_at`, `authority`;
- **the body, verbatim, exactly as the API returns it:** not reflowed, nothing fixed, nothing summarized.

The attachment `org-693/5433226699-attachment-ZEO-RUNTIME-LOCAL-INFERENCE-PRINCIPAL-BRIEF-2026-09-12.md` (111 271 bytes, sha256 `f7240e24…`) was landed under D10.

## 3. Applied from the elders' answers

- **D7:** DuckTyper's 315 items are **not** landed, under R-9. The list went to DuckTyper on #730.
- **D8:** profrod-site #723 (13 items and 11 CSVs) is **held**, under R-32b.
- **D9:** the low-confidence rows land with their thread, marked `class_confidence: low` with their rule. The 5 that carry an `R-NN` token (R-1 to R-15, in #717) are among them. R-1 to R-16 stay an open finding, per REQ-02 answer 4.
- **D10:** the inference brief is landed. The Woodpecker brief is byte-identical to #703 comment 5660791594, the commission, so it lands **once**, in B1.
- **D11:** the pomar items did not wait for `records/pomar`.
- **Lane:** zeocore and pomar are outside my charter project, but charter rev 2 §7 step 2 names `projects/<project>/imported/github/` as my import lane, and D11 confirmed pomar. These files are add-only, and no stream's own directory is touched.

## 4. Not landed yet

- **B1:** 23 numbered rulings and charters, including the #703 commission. **They wait for the D12 bundle,** because D5 says "land nothing before the D12 bundle has been checked". Once the bundle is checked, B1 lands in about ten minutes.
- **B4 (DuckTyper) and B5 (profrod-site):** by ruling, as above.
- **Projections (48) and discussion (5):** never landed.

## 5. After origin: one comment per thread

Charter §7 step 2 asks for one comment per thread, linking where its items landed. I post them after this SOW is on origin, and edit or close nothing.
