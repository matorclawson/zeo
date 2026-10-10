---
sow: zbs
n: 115
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "A question for the elders (E10): closing a publish job held on a recorded refusal, and whether a new upload may follow. zeocore's and ZEO-RT's answers combined into one recommendation; nothing built until the ruling"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill (decisions that aren't the seat's go to the council)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-114-recorded-hold-wording.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-115/
last_host: Mac-mini
last_head_sow_repo: 2b45bf48
last_head_work_repo: "studio main 6d62ac7; open: studio #119 (693add6); class build at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "E10's held-job question goes to the next council round (ZEO-LEDGER summons); the class deploy, POMAR's handoff and the zeo.ac token holder are with the operator; #119 awaits merge"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, data/studio.env (SOW-111), studio.sh --check, the deploy (1-hour notice), the run-through", "when ZEO-LEDGER summons a round: zmsg council pack with evidence/ZBS-SOW-115/e10-question.md", "on the E10 ruling: the close as an engine PR with ZEO-RT's race and crash tests, before the runner is turned on"]
ledger:
  - claim: "zeocore's answer: close with its existing 'cancelled' event (actor studio, extra fields closed_on and step), never a new event type; tested offline at #89 ecd2f997, with zero Broker calls after the cancel and on a rerun; the receipt doesn't carry the close reason (zeocore offers a change)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "round-evidence.txt; ans_1d5b53a77e5c4480"
  - claim: "ZEO-RT's answer and ask: a terminal disposition is sensible only with the original preserved and race and crash tests; don't repurpose Cancel to bypass its guard; a new upload needs authoritative no-effect proof and fresh authority; take it to E10. ZBS takes it to E10 and enables nothing meanwhile"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "ans_c8e37170f6fedc7a (ZEO-RT SOW-90)"
  - claim: "The question for the elders, with both owners' positions and ZBS's recommendation: close through zeocore's cancelled event, for held recorded refusals only, after ZEO-RT's tests; no new upload until an adopted policy"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "e10-question.md (sha256 6cc8a070…8ab1)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-115: a held job for the elders

**The owners mostly agree on the close, and fully agree on the risk.**
- zeocore says its `cancelled` event is safe for a held job, and tested it.
- ZEO-RT wants a proper terminal disposition with race tests, and no new upload by default.

**ZBS's recommendation** (`e10-question.md`) takes zeocore's mechanism, with ZEO-RT's tests and conditions.

**Nothing is built or enabled before the ruling.** The publishing runner stays off.

**Open tasks:** as SOW-113 lists them. The held-job close now waits for E10.
