---
sow: zbs
n: 113
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "A defect in the publish page's advice, found by zeocore and confirmed in its code: Release never clears a hold on a recorded ZEOconnect outcome. Advice fixed (studio #119); the job it leaves stuck put to zeocore and ZEO-RT with a proposal"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-112-rule7-hold-reason-role-app.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-113/
last_host: Mac-mini
last_head_sow_repo: b230ae67
last_head_work_repo: "studio main 6d62ac7 (#118 merged); open: studio #119 (88bd1b9); class build at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy (the operator's yes, by Tue 10-13), POMAR's handoff, the zeo.ac token holder; #119 awaits merge; closing a stuck held job awaits zeocore and ZEO-RT"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, data/studio.env (SOW-111), studio.sh --check, the deploy (1-hour notice), the run-through", "on zeocore's and ZEO-RT's answer: a studio 'Close' for a job held on a recorded refusal, as an engine PR with tests, before the runner is ever turned on", "on the token ruling: the 0600 path to ZEOconnect, the proxy, name-check"]
ledger:
  - claim: "Defect confirmed in zeocore's code (main ddbd9e0d 0.12.0, and #89 ecd2f997): refused_in_zeoconnect and provider_refused are raised from a recorded Broker outcome in _effect, keyed <job>:<step>:<attempt>; a released event clears the hold without a new attempt (job.py:355), so a Release replays the same answer. The studio advised 'Release to ask again' and 'Release to try again'"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "refusal-evidence.txt"
  - claim: "Advice fixed: both texts now say not to Release, warn that a later step's refusal means the video is already on the channel, and say the studio can't close such a job yet; PUBLISH.md records the rule"
    state: PROGRESS
    commit: "studio #119 (88bd1b9)"
    gate: "make verify at 88bd1b9: 301 + 2 pass"
    check: "refusal-evidence.txt"
  - claim: "Gap found: such a job is stuck. Cancel is refused (session_requested precedes every effect, and the studio counts it as a session: publish.ts:89, 119), and re-queueing the same video is refused while it's held (routes.ts:81). Proposal sent to zeocore and ZEO-RT: a terminal studio 'Close' event (no new key or attempt, nothing sent), and a re-queue offered only when the refused step was the video itself, as an explicit new job by a person"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009-r6-stuck-held-job"
  - claim: "No live job is affected: ZBS_PUBLISH_RUNNER isn't set in the serving studio (pid 36218)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "refusal-evidence.txt"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-113: Release can't clear a recorded refusal

**The studio told the operator to do something that couldn't work.** It said to Release a job held on an answer
ZEOconnect recorded, and every Release would hold it again with the same reason. zeocore spotted it in our exchange
about E10's hold keys.

**The fix closes the advice, not the gap.** The runner must not be turned on until a held job like this can be closed.
That is now a precondition of the YouTube test-channel trial (task 5).

**Open tasks:** as SOW-110 lists them. Additions:
- **studio #119**, waiting for the merge;
- **closing a stuck held job**, on zeocore's and ZEO-RT's answer, before the runner is turned on.
