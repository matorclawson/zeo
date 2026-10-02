---
sow: zbs
n: 46
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Thumbnails phase 2 (studio PR #33): a camera booth in the studio app whose photo seeds Nano Banana and Recraft, the show's world for Rasa and Prof Rod, the template for the words, CHECKS.md as code on every variant, and a pick that feeds make schedule; live vendor calls await the operator's keys"
requested_by: "operator 2026-09-29 (chat): 'we wanted to have the generation of the thumbnails in a way that feels native to youtube and using nano banana and recraft … our app somehow takes a photo with the camera and uses that as a seed to generate the thumbnail, but the thumbnails must also be in-world and onbrand for both profrod and for rasa, and both looking youtube native, and now [read: not] powerpoint slides'"
authority: "ZBS charter rev 3 §4; brief 5849527827 Part B §B.3 (phase 2); the operator's direction above clears Nano Banana and Recraft as the generators; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-45-concepts-learner-journey.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/thumbnail-studio-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-46/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-46/ (mock/: variants from mocked vendors with synthetic images, both worlds; dry/: dry runs of the six briefs; booth/: the booth driven by a fake camera; no likeness anywhere; SHA256SUMS sha256 caefe88ce8f1a3a92e58bda063c3bbe5db4f3b0a844989346ced7ea610834302)"
last_host: Mac-mini
last_head_sow_repo: fbf7cdd5
last_head_work_repo: b27b712812ee203e0a13d1e262943fc606980353
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #33 needs the operator's merge; the first live run needs GEMINI_API_KEY and RECRAFT_API_TOKEN in the studio .env (checkpoint 2 of the brief), and booth photos taken by the operator"
next_three_acts: ["after #33 merges: make verify on the new main (R-41)", "when the keys are in and the operator has taken booth photos: the first live run for the six Agent Concepts videos under the $10 cap, reviewed against CHECKS.md, the numbers the operator may change (12% cap, 25% share) proposed from the real set", "Prof Rod briefs (the show is in Spanish; the words come from each episode, approved by the operator), then library #13's VENDOR.lock move when it merges"]
ledger:
  - claim: R-41 after #32 merged
    state: FINDING
    commit: "zeobroadcastingstudio@afb591002f25b7760220748672bdf67bec42eb13"
    gate: "make verify"
    check: "exit 0 in 17 s in a fresh worktree, 107/107; posted on PR #32 (issuecomment-5891562115)"
  - claim: thumbnail booth, pipeline, checks and pick
    state: SHIPPED
    commit: b27b712812ee203e0a13d1e262943fc606980353
    gate: "make verify"
    check: "exit 0 in 17 s in a fresh worktree at the exact head, 117/117 (11 new), 956 pages, market 31/31; dry runs of six briefs; full path against mocked vendors in both worlds; booth driven in Chromium with a fake camera; pick API guards exercised; no live vendor call (no keys)"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-46: thumbnails, phase 2 (the booth)

## 1. What the operator asked, and how it maps to the brief

**The camera photo as the seed** replaces the pose session. POSES.md was written for the recording day, and that session never happened: there is no `poses/` folder. The booth in the studio app (`/thumbnails`) takes the photos instead. It shows guides for the words area, the face and YouTube's overlay zones, and has a 3 s shutter.

"And now powerpoint slides" is read as "**not** PowerPoint slides." The template is built against that look:
- full-bleed and photographic;
- a big subject with a white cut-out edge;
- one prop;
- at most three words on solid brand blocks;
- a small mark away from the timestamp.

## 2. The vendors, read and cited first (brief §B.3)

Copies of the pages, with sha256, are in `evidence/vendor-docs/`.

**Gemini** ("Nano Banana"):
- Models: `gemini-3.1-flash-image` ("Nano Banana 2") and `gemini-3-pro-image` ("Nano Banana Pro").
- The request goes to the Interactions API with `x-goog-api-key` and a `response_format` of `{type: image, aspect_ratio: "16:9", image_size: "4K"}`.
- The image comes back in `steps[].content[]`.
- Every image carries a SynthID watermark.
- Price: $0.151 per 4K image (Flash) and $0.24 (Pro). The image models have no free tier.

**Recraft:**
- Endpoints: `/images/generations` (default `recraftv4_1`, 16:9 = 1344×768, palette via `controls.colors`), `/images/removeBackground` and `/images/crispUpscale`.
- Images go in as data URLs and come back as `b64_json`, with a Bearer token.
- Input limits: 4096 px and 16 MP.
- Price: $0.035, $0.01 and $0.004.

**Result:** about **$0.21 per photo**. The default cap is $10.

## 3. What was built (studio PR #33)

- **`src/lib/thumbnail-checks.ts`:** CHECKS.md as code. One new machine rule: the words and the mark must not cover the face (the head region is estimated from the cutout).
- **`scripts/thumbnails/`:**
  - `vendors.mjs`: plain HTTPS, the cap checked before every call, keys only from the environment and never in errors or manifests;
  - `worlds.mjs`: the two worlds and prompts that forbid text, logos and UI;
  - `compose.mjs`: the template, rendered and measured in Chromium;
  - `run.mjs`: the orchestrator and manifest.
- **`server/thumbnails.ts`:** the booth API behind the controller's existing guards. It serves files only from inside `THUMB_HOME`. A pick needs the four person checks and a kept variant.
- **`make thumbnails`**, plus `make schedule` and `make thumbnail` uploading `picked.jpg` when it exists.
- **Briefs for the six Agent Concepts videos.** Two were reworded after the cap-height check dropped them:
  - "WHO WROTE / THIS?" (11.2%) became "WHO / WROTE IT?";
  - "NO / QUESTIONS?" (11.6%) became "IT STILL / ASKED".

  Both now reach 13.5%, and both are true to their videos. The operator can edit any brief.

## 4. What was and was not tested

- **Tested:**
  - 11 new unit tests;
  - dry runs of the six briefs;
  - the full path against **mocked vendors returning synthetic images** (a drawn silhouette), in both worlds;
  - the booth in Chromium with a fake camera;
  - the pick API's refusals.
- **Found and fixed on the way:**
  - the subject was not measured in the pop and photo variants;
  - the words were too wide at 48% of the frame;
  - the head touched the top edge at 104% height;
  - the feed preview showed an invented "1.2K views".
- **Not tested: a live vendor call.** No `GEMINI_API_KEY` or `RECRAFT_API_TOKEN` exists in any `.env` ZBS may use. This was checked by key name only; no values were read.
- **No likeness is in any evidence.**

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
