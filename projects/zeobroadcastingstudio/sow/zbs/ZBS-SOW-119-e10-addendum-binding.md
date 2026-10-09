---
sow: zbs
n: 119
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "E10 addendum 2: a close must name the exact hold the person saw (ZEO-RT SOW-99); asked zeocore for typed hold fields and an expected-hold check; legacy holds get no Close; all three asks now carried by the Architect"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-118-architect-carries-to-elders.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-119/
last_host: Mac-mini
last_head_sow_repo: 959db6ce
last_head_work_repo: "studio main 6d62ac7; open: studio #119 (e00c2b9); class build at e05c64b; serving checkout 73c6c8e (the operator's checkout attempt failed: the commit wasn't fetched)"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy, POMAR's handoff and the zeo.ac token are with the elders (the Architect carries all three; deploy escalation Mon 10-12); E10 is an open council item; #119 awaits merge"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["after the operator's fetch and checkout: verify the serving checkout read-only (clean, at e05c64b); steps 2 and 3 only on an explicit authorization", "on COUNCIL-SUMMON: zmsg council pack with SOW-115's question and SOW-115 to SOW-119 named explicitly", "on the E10 ruling: the close bound to the exact hold, on zeocore's close command"]
ledger:
  - claim: "ZEO-RT (SOW-99): #92 c40cfff2 lets a close name a step that merely exists in the job, and lets a stale close close a newer hold. ZBS asked zeocore for typed step and attempt on the held event, and for close --expect-held-seq checked under the lock; the studio would show and submit the exact hold; legacy holds get no Close; four tests"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "e10-addendum-binding.md; msg-zbs-20261009-r10-close-binding"
  - claim: "The Architect carries the zeo.ac token question to the elders and the operator together, recommending (a) ZEOconnect mints and renews and ZBS reads only certificate files; it flags the caddy and lego installs as a checkpoint, and seconds 'nothing before the 10-15 class'"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "ans_fcfbec5a596ead5e; threads/2026-10-09-009-zbs-broadcastingstudio-name-and-tls-token.md"
  - claim: "The operator ran the checkout of e05c64b in the serving checkout. It failed (fatal: unable to read tree) because that worktree hadn't fetched the commit (git cat-file: no such object). ZBS gave fetch-then-checkout and will act on steps 2 and 3 only on an explicit authorization"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "the operator's chat message; read-only git cat-file in the serving checkout"
  - claim: "studio #119: a ZEOconnect stop arrives as provider_refused too (zeocore, ZEOconnect #59), so its advice names both causes"
    state: PROGRESS
    commit: "studio #119 (e00c2b9)"
    gate: "make verify: 302 + 2 pass, 0 type errors"
    check: "-"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-119: the close names its hold

**A close a person approves must be the close of the hold they saw.** zeocore's lock prevents overlap, but not
staleness. The expected hold seq closes that gap.

**All three asks now have a route:** the Architect carries the deploy, the handoff and the token to the elders.

**Open tasks:** as SOW-113 lists them.
