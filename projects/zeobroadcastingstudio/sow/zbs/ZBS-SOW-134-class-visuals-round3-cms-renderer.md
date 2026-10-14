---
sow: zbs
n: 134
rev: 1
created: 2026-10-14
updated: 2026-10-14
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "10-15 class visuals, round 3 (the agent built and run on screen); the reviews in flight; the render-one command and determinism fixture for the editorial CMS"
requested_by: "the operator via the Architect (visual verdict on round 2, the round 3 order of 2026-10-14) and msg-architect-20261014T054818Z-db8347 (the CMS first slice, ZEONEWSROOM-SOW-44)"
authority: "the requests above; the fork rule RULING-471; one PR per project; the producer/consumer rule; the live-session rule; the operator's ruling that a feature a core project needs is proposed, agreed, then PR'd by the seat"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-133-durable-class-voice-chat-cards-camera-key.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio (engine), rodriveracom/zeobroadcastingstudio-assets (content)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-134/
last_host: Mac-mini
issue_first: false
standdown_cause: AWAITING-ARCHITECT
standdown_ground: "the operator's verdict on the round 3 routing section; the Architect's second voice on studio #128, #129, #130"
done_when: "#128, #129, #130 merged; the operator has judged the routing section and the rest of the 10-15 class is rebuilt the same way (or not) on his word; the render-one command and its determinism fixture are an engine PR through the council; the 10-13 and 10-15 slide Markdown catch-up PRs are open"
restaufwand: 5
next_three_acts: ["on the operator's word, build the other 10-15 cards the way the routing section is built", "finish the render-one renderer and its fixture on the fork (target 2026-10-15)", "open the 10-13 Markdown catch-up PR and, when #128 to #130 have merged, the engine PR (target 2026-10-16)"]
roles:
  producer: "the studio engine: the camera override (#128), the compare views (#129), source labels (#130), the voice gate, the release build, the render-one command; the class content is produced by ZBS in the assets repo"
  consumer: "the studio deploy on matormini (a window agreed with one hour's notice; nothing loads without the operator's yes on an exact sha256); the editorial CMS (zeonewsroom, zeoapp) consumes the render-one command"
ledger:
  - claim: "Studio #128 (camera override, Shift+W) head d419cb281e7b8955b94d74174581f835b430dd58: council APPROVE, 0 findings. Not merged; the Architect's second voice is asked"
    state: PROGRESS
    commit: "fork zbs/camera-override d419cb28"
    gate: "council record 2026-10-14-zeobroadcastingstudio-128-d419cb28-APPROVE.md; make verify exit 0 (339 + 2)"
    check: "-"
  - claim: "Studio #129 (compare views) head 2884ff701e271ac555b785dfb21a450d4a6d2920: council APPROVE. Not merged"
    state: PROGRESS
    commit: "fork zbs/visual-components 2884ff70"
    gate: "council review records, studio-129"
    check: "-"
  - claim: "Studio #130 (source labels, terminal highlight) head 505e1056b816fe3b242cce1aec51199177f66042: council APPROVE after one AMEND round (a 230px CSS rule that undid a size tier, missing tests and docs, label width). One LOW stands: the schema accepts a source on diagram and code cards in panel mode, where it is not drawn; it is a separate small PR after #130 merges. Gate here: npm test 337 of 337 with the content checkout (the council's run: 326 of 337, the known environmental failures), astro check 0 errors"
    state: PROGRESS
    commit: "fork zbs/source-labels 505e1056"
    gate: "council record 2026-10-14-zeobroadcastingstudio-130-505e1056-APPROVE.md"
    check: "-"
  - claim: "Round 3, the routing section as a review copy: seven new cards (15-why to 21-none-first-run) replace cards 15 to 18 of the voice-pass class. The agent is real (agent1.py to agent3.py, the book's 64-tool catalog, made-up shop data), every terminal line is copied from a run on the Mac mini on 2026-10-14, code cards are the real files diffed by buildCode. Per version the agent sends 19, 14 and 6 of the 24 requests to the wrong place; these counts are in the README, not on slides. Voice gate and text budget: no finding on the seven cards. Sent to the Architect for the operator; nothing is loaded into the studio. sha256 2d24c13c3a91704119e580fa5201c43f4dd7db26c1d8fe7691afa2d4cf02e314"
    state: PROGRESS
    commit: "assets fork zbs/itam-lucy-1015-rewrite 2acd6dd, lessons/lucy-1015/round3/"
    gate: "assets guard passes; review copy renders 33 cards, 0 page errors"
    check: "lessons/lucy-1015/round3/SHA256SUMS"
  - claim: "Tried and dropped: a fourth agent version that asks Lucy instead of saying none. It also answered none to a plain 'send Lucy a message', so it is not shown"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "recorded here; the run is in /Volumes/ZeoWork/zbs/lucy-run/agent-runs/r8b-send-ask.txt"
  - claim: "scripts/review-copy.mjs now stops when the controller refuses an episode (before, it rendered the controller's previous episode and said nothing: my first render of the section showed old cards)"
    state: PROGRESS
    commit: "fork zbs/review-copy 6faedb1"
    gate: "-"
    check: "-"
  - claim: "Voice gate (lint: staccato, unjoined, AI tells, text budget, number source) and the release build (make release, SOW-127) are on fork branches without a PR, behind #128 to #130 under the one-ready-PR rule"
    state: PLANNED
    commit: "fork zbs/voice-gate, zbs/make-release 54ec7500"
    gate: "-"
    check: "-"
  - claim: "Item 8, the CMS first slice (ZEONEWSROOM-SOW-44, joint note v9): a render-one command outside Astro that draws one card from its compiled cue with the overlay's own components, no controller, no clock; and a determinism fixture (two runs byte-identical, no head sha, time or random id). Dates given to the Architect: renderer and fixture ready on the fork 2026-10-15; engine PR 2026-10-16 after #128 to #130 merge; 10-13 slide Markdown catch-up PR 2026-10-16; 10-15 catch-up PR 2026-10-17, after the class and the operator's verdict. Determinism is NOT verified today (two Astro builds of one commit differ in 1149 HTML pages, random island ids). My answer to the newsroom: AMEND (no render-one command exists; the inert Markdown set does not describe our YAML-frontmatter slides; the relayout is not replacement-only)"
    state: PLANNED
    commit: "-"
    gate: "-"
    check: "zmsg ans_d88e801cfff96fab, ans_04b7426673482a27"
---

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-134: the 10-15 class visuals (round 3), the reviews in flight, the CMS renderer

## Order of work

1. Wait for the operator's verdict on the routing section. If it is a yes, build the other cards the same way; nothing is loaded without his yes on an exact sha256 and the agreed deploy window (proposed 2026-10-14 18:00 to 19:00Z, notice by 17:00Z, only after #128 to #130 have merged).
2. The render-one command and determinism fixture, on the fork, whatever the verdict.
3. The merge order for the engine is #128, #129, #130, then the LOW follow-up, the voice gate, the release build, review-copy and the chat cards, one ready PR at a time.

## Things to know

- Records are add-only: SOW-133 is not edited; this SOW carries its open items (the 12:00:57Z live stays unexplained; the post cue log still ignores the new camera event kind; a real Ecamm trial of the camera key is owed).
- The first review copy of the section showed old cards because the review tool did not notice that the controller refused the episode (the title was too long). It was caught from the screenshots before anything was sent.
