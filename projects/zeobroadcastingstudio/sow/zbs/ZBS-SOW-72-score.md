---
sow: zbs
n: 72
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "The score: each recorded episode gets its own chiptune in post, written from the take (studio PR #63)"
requested_by: "operator 2026-09-30 (chat): 'i wanted to use the chiptune, but i felt that it is really boring … the algorithm creates a chiptune tune that matches the tone and mood somehow?'; then 'i like the idea and let's try it, we should make sure that each tune is unique, thus prepare this such that we can do it for our next rasa video for agent concepts'"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-71-video2.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#63)"
branch: zbs/score-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-72/
last_host: Mac-mini
last_head_sow_repo: dc94b28f
last_head_work_repo: 5c3c9b6
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#63 needs the operator's ears and merge; the studio needs a redeploy (#58–#63) on the operator's go before the Post panel offers the score"
next_three_acts: ["after the merge: R-41 on main, then redeploy on the operator's go", "video 2 recorded → Post with the score (its tune is already fixed by its ID)", "tune the level and style from the operator's listening"]
ledger:
  - claim: "Score in post: tempo from speaking rate, key from voice pitch, layers from energy, melody in pauses, chapter variations"
    state: SHIPPED
    commit: 5c3c9b6
    gate: "7 unit tests + the whole pipeline on video 1 take 2 + make verify at the PR head (R-41)"
    check: "exit 0, 196/196; take2 report in evidence; #63 open"
  - claim: "Each episode's tune unique (both shows)"
    state: SHIPPED
    commit: 5c3c9b6
    gate: "test over every episode: no shared identity, themes ≥ 5 of 16 notes apart"
    check: "31 episodes, closest pair 6 apart (episode-tune-identities.txt)"
  - claim: "Live bed starts off for recordings (music would otherwise play twice)"
    state: SHIPPED
    commit: 5c3c9b6
    gate: "live-model test"
    check: "196/196"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-72: the score

**Why the old music was boring.** The live chiptune loops one sparse `deadpan` piece per chapter. In video 1 take 2's mix it sat 49 dB under the voice, so it was effectively inaudible, and it ignored the host.

**What was built.** The score is written in post, from the take itself:
- **tempo:** from the speaking rate;
- **key:** from the host's pitch;
- **layers:** from the host's energy;
- **melody:** plays in the host's pauses;
- **chapters:** each one is a variation on the episode's own theme.

The episode ID fixes the tune's identity: theme, instruments, key relation and mode plan. A test holds every pair of episodes apart. Video 2's tune is therefore already fixed; its recording will set the tempo, the key's exact pitch and where the melody answers.

**Result on take 2.** The whole pipeline ran with the score in F, 104–120 bpm, made in 8.9 s. The music sits 27 dB under the voice while it talks and 9 dB higher in the pauses. The final is unchanged at -14.2 LUFS and -1.4 dBTP.

**Records correction.** In chat, the prototype offer said "send … to your iMac by Taildrop". The operator read that as done ("i don't see it on the imac as you claim"). Nothing had been made yet, and this account can't Taildrop. The clips were then published on the studio at `/post-files/out/`.

**Not verified:** nobody has listened yet. The levels and the style still need the operator's ears.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
