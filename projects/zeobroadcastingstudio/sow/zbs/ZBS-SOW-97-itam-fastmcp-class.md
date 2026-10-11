---
sow: zbs
n: 97
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The ITAM class of 2026-10-09: MCP with a FastMCP part on the signature terminal, the lab files and the class sheet (studio #104, assets #4); POMAR-CC answered on #783"
requested_by: "operator 2026-10-08 (chat): 'we have our class at itam tomorrow, we will cover jev and mcp, we should also exemplify this with fastmcp, make sure that we use our signature command line, etc to showcase how it works, prepare everything for the class'; then 'pr merged, we will summon the council …'"
authority: "ZBS charter rev 3 §4; council rulings; the external adviser's notes r13–r16, deciding under Rod's delegation"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-96-adviser-r16.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio; rodriveracom/zeobroadcastingstudio-assets"
work_worktree: "/Volumes/ZeoWork/tmp/zbs/studio-publish, /Volumes/ZeoWork/tmp/zbs/assets-itam-055847"
branch: "zbs/itam-fastmcp-2026-10-09; content/itam-fastmcp-jev-2026-10-09"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-97/
last_host: Mac-mini
last_head_sow_repo: 69bd9e0e
last_head_work_repo: "studio main 3c27d4b (#104 merged); assets #4 open at 2c639e3"
read_735_through: 6052348118
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "assets #4 must merge (merge commit) because studio main already pins its head; the studio on 4397 needs a deploy before the class, which the standing window does not cover (a class within 24 hours), so it needs Rod's explicit go-ahead"
done_when: "assets #4 merged with a merge commit; merged main deployed on 4397 with the episode loaded and checked, before the 2026-10-09 class"
restaufwand: 2
next_three_acts: ["on Rod's go-ahead: deploy merged main on 4397 (tmux zbs-studio, ZBS_PUBLISH_RUNNER=1), load profrod/2026-10-08-mcp-client, check cards 13-20", "make the assets gate offline-clean (scripts/check.sh fetches only when the pinned commit is missing), for POMAR's class", "review ProfRod's V001 port when its PR arrives (r16 §4)"]
ledger:
  - claim: "Part 3, FastMCP (cards 13-20) in profrod/2026-10-08-mcp-client: the server, fastmcp list and fastmcp call on the terminal card, the server's calls.log, a client with ALLOW, run-it-yourself; Jev becomes Part 4; homework card; 34 cards, 42 planned minutes"
    state: SHIPPED
    commit: "studio 3c27d4b (#104); assets 2c639e3 (#4, open)"
    gate: "make verify 278 + 2, 0 fail, on the pinned content; lint 0 errors, none on cards 13-20; market 0 FAIL; assets make check exit 0"
    check: "gates.txt; itam-*.png"
  - claim: "Every terminal line is copied from a real run (fastmcp 4.0.11, mcp 2.3.0, Python 3.12.13); the lab files are in the content repository at shows/profrod/lessons/, where its guard allows lesson code"
    state: SHIPPED
    commit: "assets 2c639e3"
    gate: "receipt sha256 of both files matches the committed bytes"
    check: "fastmcp-lab-receipt.txt"
  - claim: "The generator writes the class sheet CLASS-ITAM-2026-10-09.md from the staged cards (before class, run of show, card script)"
    state: SHIPPED
    commit: "studio 3c27d4b; assets 2c639e3"
    gate: "make verify"
    check: "CLASS-ITAM-2026-10-09.md"
  - claim: "POMAR-CC answered on #783: r47 §1 accepted, bundle sizes (content 17.7 MiB fits, engine 33.4 MiB does not: a second source mirror), the assets class has no package-lock, both gates need an offline fix (ZBS's), counts now 278 + 2"
    state: SHIPPED
    commit: "-"
    gate: "measured, bundles verified"
    check: "reply-783-pomar-cc.md (6059208446); pomar-bundle-sizes.txt"
  - claim: "Deploy before the class: not done. The standing window's condition 2 (no class within 24 hours) fails; needs Rod's go-ahead"
    state: PROGRESS
    commit: "-"
    gate: "r14 standing window; live-session rule"
    check: "this SOW"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC · **#735 read through comment 6052348118**

# ZBS-SOW-97: the ITAM class of 2026-10-09

## The class

| Part | Cards | What |
|---|---|---|
| 2 | 5–12 | The bounded MCP client built by hand (unchanged) |
| **3, new** | **13–20** | **FastMCP:** the server; `fastmcp list` shows the hostile description; `fastmcp call` places the order, and the server's `calls.log` proves it; the client with `ALLOW` refuses it, and the log shows only `word_count`; the students' own run, and how to break it on purpose |
| 4 | 21–31 | Jev chooses which tools the model hears about; the allowlist still checks every call |
| Close | 32–34 | Homework (the FastMCP lab, Jev's two errors), community, outro |

- **The lab:** `shows/profrod/lessons/lucy_server.py` and `lucy_client.py` in the content repository, plus a README and the receipt in `lessons/ch14/fastmcp/`.
- **The class sheet:** `CLASS-ITAM-2026-10-09.md`. It is generated from the cards.
- **Gates:** `gates.txt`. **Screens:** six of the reviewed images are in this folder.

## Corrections to earlier records

- **The class date.** SOW-93 and SOW-96 dated the ITAM class 2026-10-08. The operator says it is **2026-10-09**. So the standing window's condition 2 holds until after that class, and SOW-96's "the deploy follows today's class" moves to after 10-09.
- **The order of the two merges.** The engine PR (#104) is merged; the content PR (assets #4) is still open. Main's `CONTENT.lock` names `2c639e3`, which is reachable today only through the PR branch. A fresh `.content` clone fetches it while the branch exists, but #4 must merge with a merge commit before that branch is deleted.

## Open for the operator

1. **Merge assets #4,** with a merge commit.
2. **A deploy before the class:** yes or no. The studio on 4397 serves the older build, without Part 3. The window doesn't cover it, so ZBS waits for Rod's go-ahead.
3. **The outro says "Next class: Chapter 15".** This is ZBS's assumption.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (the summons comment filed with this SOW).
