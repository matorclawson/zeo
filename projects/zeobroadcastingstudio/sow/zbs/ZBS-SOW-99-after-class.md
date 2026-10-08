---
sow: zbs
n: 99
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "After the class: card 11 reconciled (#106 merged, assets #6 open), the pin report and checked deploy (#107 merged), offline-clean gates with the Mac mini reference (studio #108, assets #7), Visuals PR15 reviewed, and the 2026-10-15 Jev class's lab with first measurements (assets #8, draft)"
requested_by: "operator 2026-10-08 (chat): 'class finished, prepare everything now that you did not finished'; the next class's direction (a problem-led deep dive on Jev and other classifiers, concrete on Lucy's agent; Laya measured locally; next class Thu 2026-10-15, same time)"
authority: "ZBS charter rev 3 §4; council rulings; the external adviser's notes r13–r17, deciding under Rod's delegation"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-98-r17-class-deploy.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio; rodriveracom/zeobroadcastingstudio-assets; rodriveracom/ducktyper-visuals (review)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-99/
last_host: Mac-mini
last_head_sow_repo: 240a4e4c
last_head_work_repo: "studio main 065762b (#106, #107 merged); open: studio #108; assets #6, #7, #8 (draft); visuals #15"
read_735_through: 6064835582
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "assets #6 (studio main already pins it), studio #108 then assets #7, and visuals #15 await the operator's merge"
done_when: "#6, #108, #7 and visuals #15 merged; the 2026-10-15 class's cards written from the brief and measured; deployed under r17's pre-class rule"
restaufwand: 3
next_three_acts: ["write the 2026-10-15 cards from the brief and receipts (terminal cards: the lab and the laya CLI), then review them in the studio", "after visuals #15 merges: vendor its head in the studio, in its own PR", "post the merged pins and reference counts on #783"]
ledger:
  - claim: "Card 11 as taught and the class date reconciled: studio #106 merged; assets #6 still open, so studio main pins 28ba3d7 that only a PR branch holds (the new make check reports it)"
    state: PROGRESS
    commit: "studio 0fb4822 (#106); assets #6"
    gate: "make verify 280 + 2; cues equal to the served build"
    check: "rodriveracom/zeobroadcastingstudio-assets#6"
  - claim: "r17 answer 2: make check reports the pin; scripts/deploy/studio.sh refuses a pin not on assets main, refuses while Ecamm runs, reloads the controller's episode"
    state: SHIPPED
    commit: "studio 065762b (#107)"
    gate: "make verify 281 + 2"
    check: "rodriveracom/zeobroadcastingstudio#107"
  - claim: "Offline-clean gates for Pomar's CI: CONTENT_INPUT/CONTENT_OFFLINE (engine), ENGINE_INPUT (assets), tests without .git; reference at d79d59b: online 283 + 2; offline in a no-network sandbox from trees without .git 282 + 2 + 1 skipped"
    state: PROGRESS
    commit: "studio #108 (d79d59b); assets #7"
    gate: "sandbox-exec, outbound network denied, checked first (curl exit 7, ssh ls-remote fails)"
    check: "offline-*-gate-excerpt.txt; reply-783-offline-reference.md (#783 6064835176)"
  - claim: "Visuals PR15 (ProfRod's V001 port) reviewed at a7bb1d2e: library gate 43 tests, 636 screenshots 0 issues; vendored into a scratch studio: 280 + 2, 0 errors, hints 17 -> 13 (the library's four gone)"
    state: SHIPPED
    commit: "-"
    gate: "both gates"
    check: "visuals-pr15-review.md (review 5459929719; #735 6064835582)"
  - claim: "The 2026-10-15 class: brief and lab; four routers measured on Lucy's 30 cases (similarity 17/24, trained 22/24 + 5/6 none, Laya-64 5/24, Laya on top 8: 21/24 without none, 10/24 with none last, 18/24 with none first; the yes/no gate overlaps)"
    state: PROGRESS
    commit: "assets #8 (draft)"
    gate: "assets make check 0"
    check: "lucy-router-receipt.json; lucy-router-ablation-receipt.json; brief-2026-10-15-draft.md"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6064835582**

# ZBS-SOW-99: after the class

## Corrections

- **A push to a merged branch.** ZBS pushed one commit to #107's branch after #107 had merged. The state check printed MERGED, but the command didn't stop on it. The commit is carried in #108, and the stray remote branch was deleted. From now on, the state check gates the push and doesn't just print.
- **The merge order slipped again.** #106 merged before assets #6, which is r17 answer 2's case. The new `make check` reports it.

## The 2026-10-15 class (Rod's direction)

- **The case:** Lucy's agent, her 24 requests from the book, and the confusable-64 catalog. The six "no tool" messages and the training examples are constructed and labeled as such.
- **The routers:** similarity, a trained classifier, and Laya, which runs locally (laya 0.4.0, revision `7b928d82`). Jev appears from TypeSafe's documents only.
- **Status:** the first measurements are in the brief and receipts. The cards are next.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (summary filed with this SOW).
