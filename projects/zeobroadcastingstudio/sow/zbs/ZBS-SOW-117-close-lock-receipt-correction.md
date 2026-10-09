---
sow: zbs
n: 117
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The held-job close, continued: zeocore's run lock, and a request that zeocore own the close in its CLI; ZBS withdrew its endorsement of the receipt-reason format after ZEO-RT's review; the close page will judge 'a video may exist' from the journal, never from provider_record"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-116-e10-addendum-race.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-117/
last_host: Mac-mini
last_head_sow_repo: 4e463142
last_head_work_repo: "studio main 6d62ac7; open: studio #119 (693add6); class build at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "E10 is an open council item; the class deploy, POMAR's handoff and the zeo.ac token holder are with the operator; #119 awaits merge"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, data/studio.env (SOW-111), studio.sh --check, the deploy (1-hour notice), the run-through", "on COUNCIL-SUMMON: zmsg council pack with SOW-115's question (SOW-116 and this SOW travel with it)", "on zeocore's answer: build the close on its CLI close command, or a reviewed Python helper, after E10"]
ledger:
  - claim: "zeocore: its executor holds an exclusive non-blocking flock on <job dir>/.lock for the whole run. Taking that lock while rechecking and appending makes a close and a run exclusive across processes. Node has no flock in its standard library and matormini has no flock command, so ZBS asked zeocore to add a 'publish close' CLI command that owns the lock, the check, the event and the receipt"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "round-evidence.txt; ans_6c98ab78903d094c"
  - claim: "Correction: ZBS endorsed zeocore's 'cancelled:<held reason>:<step>' receipt reason, then withdrew it. ZEO-RT showed (SOW-93) that it changes zeocore's own terminal classification (_finished matches exactly) and that caption step ids fail its token grammar. ZBS backs: the reason stays 'cancelled', and the close detail stays in the journal event"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009-r8-receipt-correction"
  - claim: "Correction: 'a video exists' must never be read from provider_record, since youtube.json can be dropped under the 30-day rule. The close page will read the journal: an uploaded event means yes; final_chunk_sent or a video-step session without uploaded means uncertain; otherwise nothing was sent. The fold already takes uploaded from the journal (publish.ts:104)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "round-evidence.txt; msg-zbs-20261009-r8-receipt-correction"
  - claim: "ZEO-RT reviewed zeocore's close tests (SOW-92): they show the mechanics, sequentially, not permission; a cancel during a live run doesn't stop the upload. The studio's limits stand: Close only while held with no run inside, the duplicate guard kept, no new upload"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-zeo-rt-rt-held-close-source-review-20261009-v1-zbs"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-117: the close, two corrections

**ZBS endorsed the receipt-reason format too quickly.** It checked only the studio's display, not zeocore's own
reader. ZEO-RT caught it, and the endorsement is withdrawn.

**The second correction prevents a worse mistake.** Judging from a missing YouTube record that no video exists could
lead to a duplicate upload after the record expires.

**Nothing is built.** The close waits for E10.

**Open tasks:** as SOW-113 lists them.
