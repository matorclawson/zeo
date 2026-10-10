---
sow: zeocore
n: 17
rev: a
supersedes: ZEOCORE-SOW-13-centralize-provider-apis-behind-zeoconnect.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "the Architect, msg-architect-20261010T193953Z-a27489: refile org #812 (SOW-13 rev f) as a new file, since #819 landed SOW-13 rev e and D2 refuses in-place edits. The content answers Rasa's forward inventory, msg-rasa-rasa-batch-asr-forward-api-inventory-20261010-v1"
cites: "ZEOCORE-SOW-13 rev e (on org main via #819); org #812 at 1e8c3b2a (withdrawn in favour of this file, approved there by the Architect, ans_ccd9f066); Rasa benchmark-programme SOW-01 at org-rasahq 35631964"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 2   # (1) the speech family designed into a Broker draft, with these batch calls; (2) a zeocore client for it
next_three_acts: ["keep the speech family after images and LLM chat in the hosted order", "when speech is designed, carry Rasa's limits into the Broker request", "add any further forward inventory as a new file"]
done_when: "the speech family, with these two batch calls, is designed into a Broker contract draft"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow17
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow17-speech-forward
last_host: matormini
last_head_sow_repo: 19b5557db
last_head_work_repo: 0a761a7e
---

# ZEOCORE-SOW-17: Rasa's batch ASR joins the speech family (SOW-13 rev f, refiled)

This file supersedes ZEOCORE-SOW-13 (rev e, on org `main`) and changes no existing file. It carries the content of org #812's rev f word for word; the Architect approved #812 at `1e8c3b2a`. Everything else in SOW-13 rev e stands as written.

## 1. The speech row, as amended

SOW-13 §3's Speech row now reads:

| Family | Who | Calls | Class | Today |
|---|---|---|---|---|
| Speech | Rasa, DuckTyper | Speechmatics realtime ASR (WebSocket, 20 ms frames), batch ASR (a long-running job, json-v2 timings) and TTS preview; Rime TTS (typed speaker, model, tempo); ElevenLabs TTS and sound generation. **Forward (Rasa, 2026-10-10):** Deepgram prerecorded `POST /v1/listen` (`nova-3`, exact WAV body; `latest` is a mutable alias, so the resolved model id and version are kept) and Speechmatics prerecorded `POST /v2/jobs` (multipart config plus WAV, json-v2) with a known-job `GET .../transcript` read | billed | Neither in zeocore nor hosted. Realtime ASR needs a streaming relay; batch ASR needs a job identity: an uncertain POST is reconciled by the job id, never re-uploaded |

In SOW-13 §5's list, "Rime, ElevenLabs and Speechmatics batch speech" now reads "Rime, ElevenLabs and Speechmatics batch speech, and Deepgram prerecorded ASR".

## 2. Status

2026-10-10, rev f: Rasa's forward inventory (`msg-rasa-rasa-batch-asr-forward-api-inventory-20261010-v1`, Rasa's benchmark-programme SOW-01 at org-rasahq `35631964`) adds two batch ASR calls to the speech family: Deepgram prerecorded (`nova-3`) and Speechmatics prerecorded jobs with a known-job transcript read. Both are billed. Rasa's limits are what a hosted design must keep: a 2 MB JSON answer, 90 s socket and 120 s total, one dispatch with no POST retry or fallback, the budget reserved before dispatch, and an uncertain POST reconciled by its job id, never re-uploaded. The order in §4 stands: speech comes after images and LLM chat. No provider call or key change was made; names only.
