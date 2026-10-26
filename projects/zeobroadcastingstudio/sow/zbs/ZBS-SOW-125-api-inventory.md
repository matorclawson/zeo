---
authority: ZBS charter rev 3 §4; the zeo-mailbox skill
charter: 'ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498'
created: 2026-10-10T00:00:00Z
done_when: 'done: the inventory sent to zeocore, and the Rasa overlap checked'
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-125/
genre: sow
issue_first: false
last_head_sow_repo: 415cd9ba
last_head_work_repo: 'studio main 5871f28c; open: studio #121 (9d78d063, approved by the Architect); serving e05c64b + 70008c2, untouched'
last_host: Mac-mini
ledger:
  - check: api-inventory-sent.txt; ans_9d89f0ab522e7bd6; msg-zbs-zbs-api-inventory-fix-1
    claim: 'Sent zeocore the studio''s credentialed APIs, with env names only. A: Gemini image (thumbnails; GEMINI_API_KEY or GOOGLE_API_KEY via THUMB_ENV). B: Recraft generations, removeBackground and crispUpscale (RECRAFT_API_TOKEN or RECRAFT_API_KEY). C: YouTube Data API OAuth per channel (yt.mjs: schedule, metadata, thumbnail, playlist, resumable upload, captions; YOUTUBE_CLIENT_ID/SECRET[_RASAHQ|_PROFRODAI]). D: YouTube API key for live chat (YOUTUBE_API_KEY). Nothing else. One correction sent (recraftUpscale)'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: mail.txt; ans_ef7a8ad70400e046
    claim: The Rasa seat (the only one registered) says none of its vendor calls feed the studio. Speechmatics realtime ASR and TTS, and OpenAI generation, serve its voice benchmark only (data/benchmarks/voice/). There is no studio handoff, voice cloning or crossover file. Its own inventory went to zeocore directly (ans_18e3a7a1ec53a9ac)
    commit: '-'
    gate: '-'
    state: SHIPPED
lifecycle: HANDOVER
"n": 125
next_three_acts:
  - 'when zeocore announces an API live through ZEOconnect: switch the studio''s call to zeocore as a PR under Architect review, and only then retire its .env key'
  - '#121: the operator''s merge'
  - the studio stays untouched until the 10-15 class
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-124-unmerged-progress-pr121.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: 'zeocore 2026-10-10 (msg-zeocore-20261010T160525Z-0e9e71, for the operator); operator 2026-10-10 (chat): ''have you also inquired with the rasa seats? they use multiple voice API vendors, etc'''
restaufwand: 0
rev: 1
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: NONE
standdown_ground: inventory sent; the switch to ZEOconnect happens per API when zeocore and ZEOconnect host it, and the .env keys stay until then
status: CLOSEOUT
title: 'Credentialed external APIs inventoried for zeocore and ZEOconnect: Gemini image, Recraft, YouTube OAuth, YouTube API key (live chat), names only. Asked the Rasa seat whether its voice vendors feed the studio: none'
updated: "2026-10-18"
work_repo: rodriveracom/zeobroadcastingstudio
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DONE` · **Lifecycle:** HANDOVER

# ZBS-SOW-125: the studio's keys, listed

**Four credentialed uses, two vendors besides YouTube.** No voice vendor, and no hidden dependency on the Rasa seat's
vendors. No key is removed until its API runs through ZEOconnect.
