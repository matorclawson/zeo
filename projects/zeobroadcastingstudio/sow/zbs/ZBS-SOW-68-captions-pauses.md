---
sow: zbs
n: 68
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Captions corrected by the script, tighter pauses with a punch-in, chapters from the cue log (studio PR #58, zeoapp's on-device recognizer); videos 2-6 cards deployed (b4f8659)"
requested_by: "operator 2026-09-30 (chat): 'we don't want recordly … we only want to understand what they do and how and we implement it in our own way and even better. The captions part is really good and in matormini we already have an asr local. Also the long pauses with the slight zoom is a good idea, let's start with those two' · 'zeoapp uses asr, that is where you have to look' · 'perfect yes'"
authority: "ZBS charter rev 3 §4; the operator's messages above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-67-deploy-videos-2-6.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#58)"
branch: zbs/captions-pauses-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-68/
last_host: Mac-mini
last_head_sow_repo: 4f0f059f
last_head_work_repo: 8312732
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#58 needs the operator's merge, then a studio redeploy; an unused venv at ~/.zbs/asr (from the recognizer comparison) awaits the operator's say-so to remove (the session's permission check refused the delete)"
next_three_acts: ["after #58: R-41 on main, redeploy, and the operator's first 🎬 Post run with captions and pauses", "caption review loop: the spots worth a look, edited in the panel before download", "more from the study: a spring camera for rapid steps, a blur mark for screenshots, scripted cursor paths"]
ledger:
  - claim: R-41 after #57, and the studio deployed at b4f8659
    state: FINDING
    commit: "zeobroadcastingstudio@b4f8659"
    gate: "make verify; the operator's go-ahead with nothing recording; smoke tests"
    check: "exit 0, 175/175; pages 200 local and tailnet; video 4's new card served (deploy-b4f8659.txt)"
  - claim: Captions, tighter pauses, chapters
    state: SHIPPED
    commit: 8312732
    gate: "unit tests (pauses, sync, punch-ins, spelling, alignment, cue log from SQLite) + take 2 end to end at 4K + frames at a cut and a punch-in + make verify at the PR head (R-41)"
    check: "Mantle 0 → 11, Rasa 0 → 13, 36 corrections, 26 spots; 49 pauses, 34.2 s, A/V 12 ms; -14.2 LUFS; exit 0, 183/183; #58 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-68: captions and tighter pauses, our way

**Direction.** The operator: no Recordly. We study what it does and build it better in ZBS. The first two ideas are captions, and tightening long pauses with a slight zoom. The recognizer is zeoapp's: Apple's on-device `SpeechAnalyzer`.

**Captions.** Apple's recognizer is fast (15 minutes in 8 s) but got no "Mantle" and no "Rasa" on take 2 (`recognizers-compared.txt`). ZBS knows what was meant to be said, so each card's words are aligned to that card's script:
- **Corrected:** a short run that differs between exact matches, and sounds alike, takes the script's words.
- **Kept:** an ad-lib doesn't line up, so it stays.
- **Listed:** unsafe spots go to a list to check.
- **Names:** episode names are matched by sound, plus a scoped glossary.
- **Result:** "Mantle" 11 times and "Rasa" 13, the same as Whisper with prompts at 30 times the speed.

**Pauses.**
- **Found in the voice itself:** the recognizer's word times hide the silences.
- **Protected by the cue log:** animations after a step, and thinking time after a question.
- **Cut frame-exactly, with a sync-safe crossfade:** 49 pauses, 34.2 s saved, A/V within 12 ms.
- **Punch-ins** only on camera shots, anchored so the lower third keeps its edges (`punch-in-and-cut-frames.jpg`).

**Chapters** come from the cue log, moved through the cuts, which ends the hand-timing of SOW-64.

**Found on the real file.** A one-mic stereo recording was being measured as mono (3 dB off): -15 LUFS, now -14.2.

**Also.** The operator approved ("perfect yes") the redeploy after #57, so videos 2–6's cards are live (b4f8659).

**Left behind.** The comparison's Python environment (`~/.zbs/asr`) is still on the machine, unused. The session's permission check refused its deletion, so it's left for the operator.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
