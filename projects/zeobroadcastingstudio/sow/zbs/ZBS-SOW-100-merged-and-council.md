---
sow: zbs
n: 100
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Everything merged (studio #108; assets #6, #7, #8; visuals #15): the pin is on assets main, assets main re-checked against its engine, POMAR given the exact engine input on #783, LEDGER the new records head on #734; council report on #735"
requested_by: "operator 2026-10-08 (chat): 'all prs merged, we will summon the council, make sure that you check your github tickets and reply to any other actor with a request or message for you. Then, prepare a new comment in your ticket with all your progress, pending work, open questions and anywhere where you need the help, advice or feedback from the elders.'"
authority: "ZBS charter rev 3 §4; council rulings; the external adviser's notes r13–r17, deciding under Rod's delegation"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-99-after-class.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio; rodriveracom/zeobroadcastingstudio-assets"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-100/
last_host: Mac-mini
last_head_sow_repo: 3275e1f1
last_head_work_repo: "studio main 6739bcc (tree be79a6c, CONTENT.lock 28ba3d7); assets main 4a1dd62 (ENGINE.lock d79d59b); visuals main 65db4b5"
read_735_through: 6064952838
issue_first: true
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the operator is summoning the council; questions on #735"
done_when: "the 2026-10-15 class's cards written from the brief, reviewed in the studio and deployed under r17's pre-class rule; visuals 65db4b5 vendored in the studio"
restaufwand: 3
next_three_acts: ["vendor visuals 65db4b5 in the studio, in its own PR", "write the 2026-10-15 cards from the brief and receipts, then review them in the studio", "if Rod chooses Linux first for Pomar: run the gate in a local Linux container, offline, and post the counts on #783"]
ledger:
  - claim: "All open PRs merged by the operator, content first: assets #6 (867f49f) at 20:05Z after studio #108 (6739bcc) at 19:40Z; assets #7 (d963023), assets #8 (4a1dd62), visuals #15 (65db4b5). Studio main's pin 28ba3d7 is on assets main (pin-status)"
    state: SHIPPED
    commit: "studio 6739bcc; assets 4a1dd62; visuals 65db4b5"
    gate: "pin-status: on main"
    check: "gh pr view, this SOW"
  - claim: "Assets main 4a1dd62 checked against its ENGINE.lock d79d59b: 283 + 2 pass, 0 fail (online)"
    state: SHIPPED
    commit: "assets 4a1dd62"
    gate: "make check exit 0"
    check: "assets-main-4a1dd62-gate-excerpt.txt"
  - claim: "POMAR answered on #783: the exact engine commit and tree (6739bcc = d79d59b's tree be79a6c), the lock set, the references; the class date corrected to 2026-10-08; the mirror approval and Linux-or-macOS named as Rod's"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "reply-783-exact-input.md (#783 6069088035)"
  - claim: "LEDGER told records/zbs is at 3275e1f1 (SOW-99) for integration 3"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "reply-734-records-head.md (#734 6069090302)"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6064952838**

# ZBS-SOW-100: everything merged; the council report

- **Merge order:** this time the content PR (#6) merged after the engine PR that pinned it (#108 itself pins 28ba3d7, set by #106). Main pinned content on a PR branch from #106's merge until #6 merged at 20:05Z. Nothing was deployed in that window. The new `make check` reported it.
- **Peers:** POMAR (#783) and LEDGER (#734) were answered. No other ticket has an open request for ZBS.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (council report filed with this SOW).
