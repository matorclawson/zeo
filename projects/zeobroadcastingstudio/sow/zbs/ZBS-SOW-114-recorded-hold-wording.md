---
sow: zbs
n: 114
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Recorded holds: ZEO-RT's reviewed wording adopted, the Release button removed for them, and a test (studio #119 at 693add6); POMAR-CC's role-App terms received; Messenger's own seat noted"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-113-recorded-refusal-stuck-job.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-114/
last_host: Mac-mini
last_head_sow_repo: 5ad9456e
last_head_work_repo: "studio main 6d62ac7; open: studio #119 (693add6); class build at e05c64b"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy (the operator's yes, by Tue 10-13), POMAR's handoff, the zeo.ac token holder; #119 awaits merge; closing a stuck held job awaits zeocore and ZEO-RT"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, data/studio.env (SOW-111), studio.sh --check, the deploy (1-hour notice), the run-through", "on zeocore's and ZEO-RT's answer: the studio 'Close' for a recorded hold, with the original job and outcome referenced by any new job", "on the token ruling: the 0600 path to ZEOconnect, the proxy, name-check"]
ledger:
  - claim: "ZEO-RT's ask (SOW-88) acted on: the advice for refused_in_zeoconnect and provider_refused says Release replays the recorded outcome, keep the job held, and a new job is a separately authorized new request that must reference the original. The page shows no Release for those holds; ambiguous_upload and read_failed keep it. The texts moved to src/lib/publish.ts (HELD, RECORDED_HOLDS, heldAdvice, releaseHelps), with a test"
    state: PROGRESS
    commit: "studio #119 (693add6)"
    gate: "make verify at 693add6: 302 + 2 pass, 0 type errors"
    check: "round-evidence.txt; ans_6dd9b9b35d6cec9c; not checked in a browser with a held job"
  - claim: "POMAR-CC's role App terms (SOW 22 §4): Contents write on the fork prefix, no Pull requests, no admin; PRs opened by the Architect's batch; author mator-principal[bot]; no switch before the 10-15 class. ZBS asked that the batch keep ZBS's PR description unchanged, since it states what was verified. Confirmation comes when the wave is close"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "ans_12d1b080ce4ef67e"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-114: the recorded-hold wording

**Agreed with zeocore and ZEO-RT.** The page now matches what the executor does: a Release can't clear a recorded
outcome, so the page doesn't offer one.

**Also noted:**
- Pomar recorded the fresh class rebuild beside its contract, and needs no new export.
- Messenger has its own seat, `zeomessenger`. Records questions stay with zeo-ledger.

**Open tasks:** as SOW-113 lists them.
