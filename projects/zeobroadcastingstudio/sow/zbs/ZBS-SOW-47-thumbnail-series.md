---
sow: zbs
n: 47
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Thumbnails, first live run and the series system (studio PR #33, heads 1a26bc9 → 1841e78): the booth over tailnet-only HTTPS, a camera picker and a fill-the-frame guide, four defects from the first live run fixed, and a series that is familiar and each thumbnail its own, shot in one go, not generated-looking"
requested_by: "operator 2026-09-29 (chat): the app runs from a remote host (Tailscale); 'the oval for the face is tiny … multiple cameras … we need to be able to switch them'; after the first live run, 'we will shoot all thumbnails in one go, in batches, so the system must provide unique thumbnails that look on one side familiar but on the other side unique and also that they don't look like ai slop … I quite liked the white border around the person'"
authority: "ZBS charter rev 3 §4; brief 5849527827 Part B §B.3; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-46-thumbnail-booth.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/thumbnail-studio-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-47/
large_evidence: "none new: the operator's photos and the generated images are his likeness and stay under THUMB_HOME (/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/thumbnails/), never in any git repository; the manifests here carry hashes, prompts, models, costs and checks, not images"
last_host: Mac-mini
last_head_sow_repo: 0a57b98e
last_head_work_repo: 1841e78
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #33 needs the operator's merge; the series needs the operator's batch shoot (4K cameras available)"
next_three_acts: ["the operator's batch shoot and generation for the six Agent Concepts videos; review of every variant and of the series grid against CHECKS.md and the series system", "after #33 merges: make verify on the new main (R-41), and turn off the tailnet serve on 4397 when the operator is done", "Prof Rod briefs (Spanish, from each episode, for the operator's approval)"]
ledger:
  - claim: first live run (operator's photo, rasa/concepts-01)
    state: FINDING
    commit: "run 2026-09-29T15-47-14-327Z"
    gate: "CHECKS.md machine checks + ZBS review of the images"
    check: "$0.212 spent (Nano Banana 2 4K $0.153, two cut-outs $0.02, Recraft background $0.035, upscale $0.004); three variants, all passed the machine checks; ZBS's review found four defects the checks missed or could not see (words over the face in the photo variant, traced cut edges, the table cut out with him, an orange background)"
  - claim: booth over Tailscale, camera picker, fill-the-frame guide, the four fixes, re-compose, the series system and batch
    state: SHIPPED
    commit: 1841e78
    gate: "make verify"
    check: "exit 0 in 17 s at each head (1a26bc9, 5775bc8, 72e6808, 1841e78), 117/117; the booth reached over https://mac-mini.tail29b7b0.ts.net:4397 (valid certificate, secure context, foreign origins refused); the fixes confirmed by re-composing the operator's run at $0; the series grid shown with mocked vendors and synthetic figures"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-47: the first live run, and thumbnails as a series

## 1. Reaching the booth from another machine

The operator runs the studio from a remote host. The booth's camera needs a secure page, so a plain `http://<tailnet IP>` would have loaded the booth with its camera blocked.

- **HTTPS on the tailnet.** `tailscale serve --https=4397` runs through the Tailscale app's CLI, tailnet only and not Funnel. It gives `mac-mini.tail29b7b0.ts.net` a real certificate and proxies to the controller, which stays on loopback.
- **The name is trusted.** The new `BROADCAST_HOSTNAMES` setting adds that name to the Host and Origin checks, so foreign origins are still refused.
- **The existing Funnel is untouched.** The operator's other entry, port 8443 to 127.0.0.1:48000, was not changed.

## 2. The camera

**The face oval.** The operator found it tiny: fitting in it meant stepping back, and the pipeline scales the cut-out up, so a smaller face is a softer one. The guide is now a centred head-and-shoulders outline that fills the frame.

**The camera picker:**
- lists every connected camera;
- switches live and remembers the choice;
- follows cameras being plugged in or out;
- shows the actual resolution. The first camera gave 1080p; the operator has 4K cameras.

## 3. The first live run, and what the checks missed

**The run.** One photo cost $0.212 and produced three variants, all of which passed every machine check. *scene* came out YouTube-native: an expressive face, the prop held toward the lens, and the words set by the template.

**What the checks missed.** ZBS's own review of the images found four defects:

1. **The words covered the face in the photo variant, and face-clear passed.** The head estimate was the top 30% of the cut-out, which for the operator's curls is hair. The face is now estimated from the central part of the head band. In pop and photo the template slides the subject clear, and the check still drops anything that stays covered. Chromium's FaceDetector is not in this build; a new detector would go to the elders first.
2. **Traced cut edges.** Where the subject runs off the source image, those edges now sit flush to the frame or fade out.
3. **The table cut out with him.** The prompt now says he holds the prop, with no furniture in front of him.
4. **An orange Recraft background.** The palette is now weighted, and the prompt excludes orange.

`recompose=<run>`, and a booth button, re-run the template and checks with no vendor call. They confirmed fixes 1 and 2 on the operator's run at $0. Fixes 3 and 4 apply from the next generation.

## 4. A series: familiar, each one its own, not generated-looking

**Constant across every thumbnail:**
- the white edge on every variant, which the operator likes as the authored mark. It is 16 px, so it survives a 320 px tile;
- the word blocks and the brand face;
- the mark and the rule;
- a light grain.

**Varying by the episode's place in its series (`seriesStyle`):**
- the side, alternating;
- the setting: six per world, all free of text;
- the word-block colors: three pairs per world, each at least 4.5:1.

The brief can override each of these.

**Against slop:**
- the prompts ask for a real photograph, and keep Rod's own expression from the photo;
- a fifth person check at the pick: "looks like a real photo, no AI tells".

**Batch:**
- chosen photos are kept per episode;
- Next in series;
- Generate all under one total cap;
- the series grid at feed size, with a look-alike flag.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
