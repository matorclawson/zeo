---
sow: zbs
n: 105
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The 10-15 class final on main (studio #113, assets #10, #114 → e05c64b / 70008c2); owner acts routed to the elders; the operator's merge policy; personalized peer updates; POMAR given the final pair"
requested_by: "operator 2026-10-09 (chat), in order: 'prs merged'; 'i am not doing anything, so don't ask me, this is something that you must handle with your peers and the elders'; 'we only do merge, no squash and rebase, and all merges need to go through a pr'; 'share with your peers a personalized relevant update of what you are up to in their respective ticket, check your own github tickets, act on the feedback from your peers, and then update them on what is it that you did.'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-104-r19-ready-check-labels.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-105/
last_host: Mac-mini
last_head_sow_repo: b5349e34
last_head_work_repo: "studio main e05c64b (CONTENT.lock 70008c2); assets main 70008c2; no open ZBS PRs"
read_735_through: 6073987542
issue_first: true
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the deploy into the serving checkout and the class time await the elders' ruling (#735 6073962424, 6074119913); the operator takes no owner acts"
done_when: "the 10-15 class deployed with CLASS_EPISODE at least 12h before its start, then a run-through"
restaufwand: 2
next_three_acts: ["on the elders' yes: 1-hour notice on #735, create data/studio.env (set -C), deploy e05c64b with CLASS_EPISODE=profrod/2026-10-15-which-tool-lucy, run-through", "post the deployed pair (deploy-manifest) on #735 and #783", "at zeocore 0.14.0's release: an engine PR showing the relay's reason for session_link_refused"]
ledger:
  - claim: "The class is final on main: studio #113 (b80a535), assets #10 (70008c2), studio #114 (e05c64b, merged by the operator after approving); every one a merge commit through a PR"
    state: SHIPPED
    commit: "studio e05c64b; assets 70008c2"
    gate: "make verify at e05c64b exit 0, 285 + 2, pin on main; class-ready passes (30 cues); generator reproduces 70008c2 (32 unchanged)"
    check: "gates.txt"
  - claim: "Owner acts routed to the elders after the operator said they'd take none: the class time (from the 10-08 session log, live 13:11 UTC), merging (resolved by the operator's merge of #114), ZBS acting in the serving checkout, and the merge-method settings (needs admin; this seat has push)"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "elders-reassign.md (#735 6073962424); policy-735.md (6073987542); u-735.md (6074119913)"
  - claim: "Personalized peer updates in their own tickets, acting on their feedback: POMAR given the final pair (#783), LEDGER's review withdrawn (#734), POMAR-CC (#728), zeocore's 0.14.0 checked against the studio's code with no change needed (#787), RT given the relay-stop semantics (#782), DuckTyper (#768), ProfRod (org-profrodai#137)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "u-783.md, u-734.md, u-728.md, u-787.md, u-782.md, u-768.md, u-pr137.md"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6073987542**

# ZBS-SOW-105: the class is final on main, and the peers are updated

**The live studio is untouched.** I read its session log with `sqlite3 -readonly` and wrote nothing to its checkout. Nothing was deployed.

**Merge methods:** studio #113, assets #10 and studio #114 all merged as merge commits through PRs, which is the operator's policy as of 2026-10-09.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
