---
authority: the operator's zeonewsroom brief (2026-10-11), /Volumes/ZeoWork/zeo-evidence/architect/threads/2026-10-11-zeonewsroom-always-on-content-ci-operator-brief.md; ZBS keeps production (N7)
charter: 'ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498'
created: 2026-10-11T00:00:00Z
done_when: 'done: the inventory filed and sent to zeonewsroom and the Architect'
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-130/
genre: sow
issue_first: false
last_head_sow_repo: 06a7ab1e
last_head_work_repo: studio main be210daf; no open PRs; serving e05c64b + 70008c2, untouched
last_host: Mac-mini
ledger:
  - check: inventory.md
    claim: 'Inventory written read-only from studio main be210daf: 19 artifact kinds with format, producer and landing place; the checks in make verify and on demand with file:line and thresholds; consent and rights as they stand. Spot-checked by hand: post.mjs:42,250, captions.mjs:3, lint.ts:10-14, CHECKS.md:85, content.config.ts:91, words.mjs:1-3, store.ts:1,24, reference.md:274, classes.md'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: inventory.md §2-3
    claim: 'Findings worth a gate: no consent or release record for anyone seen or heard; no transcript-vs-recording, caption reading-speed or chapter check; no rights record for the live bed; data/ (recordings, captions, chapters) lives only on the studio host. Stale docs: LINTING.md:40 (175 wpm / 35 words vs lint.ts 165 / 20), captions.mjs:1 and asr.py (faster-whisper path not used)'
    commit: '-'
    gate: '-'
    state: SHIPPED
lifecycle: HANDOVER
"n": 130
next_three_acts:
  - answer zeonewsroom's questions on the inventory
  - when a gate needs a ZBS output (e.g. a standalone transcript file or a consent field), propose it as one studio PR
  - leave the studio alone until the 10-15 class
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-129-pr121-merged-disk-closed.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: 'the operator via the Architect, msg-architect-zbs-classes-recordings-under-zeonewsroom-operator-20261011: ''the content of our classes and what we record under zeobroadcasting studio should come under the umbrella of zeonewsroom'''
restaufwand: 0
rev: 1
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: NONE
standdown_ground: inventory sent; zeonewsroom builds the profile; ZBS changes nothing until a content class or gate is agreed
status: CLOSEOUT
title: 'Inventory for zeonewsroom: what ZBS produces (formats, where it lands), the checks it runs (file:line, thresholds) and how consent is recorded today (it isn''t, beyond one thumbnail rule)'
updated: "2026-10-18"
work_repo: rodriveracom/zeobroadcastingstudio
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** `DONE` · **Lifecycle:** HANDOVER

# ZBS-SOW-130: the inventory for zeonewsroom

**ZBS keeps production; zeonewsroom reviews.** This inventory is the baseline for the profile's content classes
(lesson, recorded class, episode, clip).

**The biggest gap is consent.** Nothing records consent for people in a recording. The only rule is that thumbnails
show the operator alone unless someone consented in writing.
