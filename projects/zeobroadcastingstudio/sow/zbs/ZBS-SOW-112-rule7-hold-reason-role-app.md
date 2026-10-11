---
sow: zbs
n: 112
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Three peer points acted on: Creator's wire rule 7 proven in the port and locked by a test (studio #118); the studio's use of zeocore's provider_refused told before the elders rule E10; conditions set for POMAR-CC's role App"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-111-studio-env-spec.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-112/
last_host: Mac-mini
last_head_sow_repo: 24a5522b
last_head_work_repo: "studio main af8f4b0; open: studio #118 (c545ee9); class build at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy (the operator's yes, by Tue 10-13), POMAR's handoff and the zeo.ac token holder; #118 awaits merge"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, data/studio.env (SOW-111), studio.sh --check, the deploy (1-hour notice), the run-through", "on the elders' E10 ruling (via zeocore): map the new hold key, keeping provider_refused, in the 0.14.0 bump PR", "on the token ruling: the 0600 path to ZEOconnect, the proxy, name-check"]
ledger:
  - claim: "Creator's wire rule 7 (absent and null are different bytes): the port already materializes the contract (defaults, null for unset optionals, UTC-microsecond timestamps) before digesting. Proven on all 16 examples stripped of nulls and defaults (2944 bytes): 16 of 16 still match; a naive digest matches none. Locked by a regression test; EDGE.md records the rule"
    state: PROGRESS
    commit: "studio #118 (c545ee9)"
    gate: "make verify at c545ee9: 301 + 2 pass"
    check: "round-evidence.txt; ans_6b77729fe9705d70"
  - claim: "zeocore's E10 question answered: the studio reads executor hold reasons for display only (Publish.tsx:216, keyed on the reason's first word; an unknown key shows the raw text). No logic depends on provider_refused: the runner branches on exit codes and special-cases only 'unreachable' on exit 11. Asked for the new key if option (a) wins, and flagged that 'Release to try again' assumes a person decides each retry"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "round-evidence.txt; ans_a8df170d7262f8e5"
  - claim: "POMAR-CC's role App (mator-principal for ZBS): not confirmed. Needed first: exact permissions (push and PRs on studio and assets, push to records/zbs; never merge, admin or settings), any change to commit author or signing, and no switch before the 10-15 class. The final yes is the elders' and the operator's"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "ans_7784ad4978fa2635"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-112: rule 7, a hold reason, and an identity question

**Nothing here touches the class.** #118 is a test and a doc. The hold-reason mapping waits for the elders. The role
App waits for its terms.

**Open tasks:** as SOW-110 lists them. Two additions:
- **studio #118**, waiting for the merge;
- **the E10 hold-key mapping**, on the elders' ruling, in the zeocore 0.14.0 bump.
