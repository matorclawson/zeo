---
sow: zbs
n: 104
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "r19 implemented: a pre-class deploy refuses unless the class episode is in the pinned content and the build; only the pin PR waits; card 23's labels and 30 = 24 + 6 (studio #113, assets #10); the router lab packaged for ProfRod; POMAR given #112's pair; peers answered"
requested_by: "operator 2026-10-09 (chat): 'all prs merged, the elders and all your peers have spoken, before acting on the elders feedback, first read the messages from your peers, reply to them in a detailed and structured manner, then, read the message from the elders. After this, go ahead an implement the elders requests, and also implement anything that your peers requested or require.'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-103-merged-repin-council.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-104/
last_host: Mac-mini
last_head_sow_repo: 662dec49
last_head_work_repo: "studio main 1e28b50 (CONTENT.lock 94aca13); open: studio #113 (e79bbc6, pin unchanged), assets #10 (179d20c); assets main 94aca13"
read_735_through: 6073616862
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "studio #113 and assets #10 await the operator's merge; the class start time, studio.env and the merge-method settings are Rod's"
done_when: "#113 and assets #10 merged; the pin PR merged; the 10-15 class deployed with CLASS_EPISODE at least 12h before, then a run-through"
restaufwand: 2
next_three_acts: ["after assets #10 merges: open the pin PR on its merge commit, then post that pair on #783 and the package's merge-commit link to ProfRod", "with Rod's start time and studio.env: deploy with CLASS_EPISODE=profrod/2026-10-15-which-tool-lucy at least 12h before, then a run-through", "note each merge's method in the SOW until Rod turns off squash and rebase"]
ledger:
  - claim: "r19 §1: scripts/deploy/class-ready.mjs checks the class episode is in the pinned content (its YAML at CONTENT.lock) and in the build (manifest with that id and cues, listed in index.json); studio.sh needs CLASS_EPISODE=<show>/<slug> or none and refuses on failure; pin-status and SPLIT.md describe generator, content, then pin PR, never a draft"
    state: PROGRESS
    commit: "studio #113 (e79bbc6)"
    gate: "make verify exit 0, 285 + 2 (2 new), pin 94aca13 on main"
    check: "gates.txt (class-ready passes on the build; 4a1dd62, main's pin before #112, lacks the episode)"
  - claim: "r19 §3: card 23 says what P(yes) is (Laya's noul: the probability of 'true' in a two-option question, read from laya 0.4.0's agent.py) and gives the across-set line in words; card 14 says 30 = 24 + 6; card 7 drops 'never thirty'; card 22 defines the score"
    state: PROGRESS
    commit: "studio #113 (generator); assets #10 (179d20c, ENGINE.lock e79bbc6)"
    gate: "assets make check exit 0, 285 + 2; candidate make verify exit 0; lint no warnings; market pass; phone review 30 cues / 62 states, 0 findings; brand 0"
    check: "card23-step2.png; card23-step5.png; card14.png; gates.txt"
  - claim: "ProfRod: the router lab packaged for reuse: PROVENANCE.md, cases-and-options.json (case ids and Laya's option order, no model run), SHA256SUMS; the framing receipt rerun to keep message text (90 values identical)"
    state: PROGRESS
    commit: "assets #10 (565bde0, fbb52ef)"
    gate: "cases checked against the receipt's messages and shortlists"
    check: "r-735-peers.md (#735 6073810124); framing-rerun.txt"
  - claim: "POMAR: #112's merge 1e28b50 at content 94aca13 posted as the export pair, toolchain unchanged; the class's final pair follows the pin PR"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "d2-783.md (#783 6073812319)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6073616862**

# ZBS-SOW-104: r19 implemented, and the peers' requests

**Order of work, as the operator asked:**
1. read the peers' messages;
2. read the adviser's r19;
3. implement;
4. reply to the peers (#735 6073810124, #783 6073812319);
5. report on #735.

**The merge methods.** Assets #9 and studio #109–#112 merged as merge commits. Until Rod turns off squash and rebase (r19 §4), each SOW notes this.

**Linux trial.** Withdrawn (r19 §2). Not started, and no VM was created.

**A slip, corrected.** `565bde0` committed a Python bytecode cache by mistake. `fbb52ef` removes it and ignores `__pycache__` (a new commit, not an amend).

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (the report is filed with this SOW).
