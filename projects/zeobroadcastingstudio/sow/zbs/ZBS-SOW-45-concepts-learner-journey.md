---
sow: zbs
n: 45
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Agent Concepts, learner-first (studio PR #32): a cold open on a real Inspector frame, Rasa Mantle introduced on rasa.com and its docs, shorter chat and longer Inspector, a Try-it-yourself card; and a fix for STK Bureau ligatures that drew '--' and '->' as arrows on every Rasa surface"
requested_by: "operator 2026-09-29 (chat): take the feedback given to an outside creator (rasa.com on screen when introducing Rasa, call it Rasa Mantle, more Inspector, a shorter chat) and reflect it in our videos (a hook, a clear CTA, UI and not only the terminal, Rasa for AI teams), 'but remember that these are not marketing promotional videos … The viewer is not coming for Rasa … they are coming to learn, and we must deliver this while helping increase brand awareness'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-44-capture-toolkit.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/concepts-learner-journey-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-45/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-45/ (renders/: 75 frames, every step of every new or changed cue plus the two Office Hours terminals after the ligature fix; sheets/: contact sheets, the site capture and the ligature test; SHA256SUMS sha256 8ee809f3da4cfd10b3c3db2dc3c769850fe98a08a6c0e795ce4e92cdde1405f1)"
last_host: Mac-mini
last_head_sow_repo: dd0c308e
last_head_work_repo: 2493575c4f69d45014de86b9d8b4754e512459ff
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #32 needs the operator's merge; library #13 is still open although studio main vendors its head 3701c61"
next_three_acts: ["after #32 merges: make verify on the new main, reported under R-41", "semantic episode-review for the six revised episodes if the operator wants rated reviews (their old reviews are stale by content hash)", "after library #13 merges: move the studio's VENDOR.lock; then thumbnails phase 2 in the Rasa brand"]
ledger:
  - claim: R-41 after #31 merged
    state: FINDING
    commit: "zeobroadcastingstudio@1cf74e32f677f1594f1b4ea9a7cfd77b5c2f1a91"
    gate: "make verify"
    check: "exit 0 in 16 s in a fresh worktree, 107/107; posted on PR #31 (issuecomment-5890592049) and #735"
  - claim: six Agent Concepts episodes revised for the learner journey, and the STK calt fix
    state: SHIPPED
    commit: 2493575c4f69d45014de86b9d8b4754e512459ff
    gate: "make verify"
    check: "exit 0 in 17 s in a fresh worktree at the exact head, 107/107, 955 pages, market 31/31 PASS; content:lint for the six against a main baseline introduced no findings; 75 rendered frames looked at; no semantic review re-run"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-45: the learner journey, with Rasa Mantle as the worked example

## 1. The direction

The operator passed on the feedback they had given an outside creator about a short Rasa Mantle video, to be reflected in ZBS's six Agent Concepts videos. The boundary: these are **not promotional**. The viewer comes to learn a concept, and Rasa Mantle is the worked example that also builds awareness. The creator conversation itself (names, fees, emails) is not recorded here; only the feedback is.

## 2. What changed

The same changes were made in all six episodes:

| Feedback | Change |
|---|---|
| A hook | **Cold open (0:25)**: a real Inspector frame asks the video's question, then pushes in with a caption. The Inspector card pays it off later. The product isn't named in the opening. |
| rasa.com on screen when introducing Rasa | Where the worked example starts: **rasa.com** (0:15), then **the Rasa Mantle docs page** the code cards come from (0:15), both in the browser window. Captured with the SOW-44 toolkit from the spec `captures/rasa-site/browser-site.json`: 9 frames, with a manifest in evidence. |
| Call it Rasa Mantle | "Rasa Mantle" wherever the product is named; the docs' own logo reads "Rasa Mantle". Descriptions lead with Getting Started and rasa.com, and gain a "rasa mantle" tag. Video titles stay concept-first. |
| More Inspector, shorter chat | Replay cards go from 0:50–0:55 to 0:30; the recordings run 22–28 s once pauses are capped. Each Inspector segment gains 20 s and a step: "No code needed: talk to the agent, then read what it did". Its narration says who on the team can check what. |
| A clear CTA | **Try it yourself (0:35)** after the recap and before the end card: the Getting Started page, pushing in on `rasa init --engine mantle`, then on "Opens the Inspector so you can chat with it immediately". It says a Rasa license key and an LLM key are needed. |

**Decisions made in the work:**
- **CTA format.** The studio's `cta` lower third was tried first. In this recorded format it floated on an empty stage, so the CTA became a full-screen card of the real docs page instead.
- **Audience.** The primary audience (AI product engineer) is unchanged. No secondary audience was added: the team angle speaks to the engineer's handover and verification, not a retargeting.
- **Thumbnails.** `thumbnailCue` was shifted by one, so the covers stay the same.
- **Honesty about versions.** The site evidence records that the docs now pin rasa-pro 3.21.0.dev5, while the runs used dev1.

## 3. The ligature bug (it affects main)

STK Bureau Serif, Sans and **Sans Mono** have contextual alternates that draw `--e`, `--s` and `->` as arrows.

- **Where it showed.** In the new CTA, `rasa init --engine` rendered as "rasa init →ngine". On main since the rebrand (#28, SOW-41), two Office Hours terminals show `--self-test` as "↘lf-test".
- **The fix.** `font-variant-ligatures: no-contextual` is set on every element in `.canvas.rasa`. It has to be set on every element because the `font` shorthand in the panels resets the property. The first attempt, inherited from the canvas only, did not reach the terminals; the renders showed that.
- **Verified.** Re-rendered and checked: both terminals now read `--self-test`.

Episode 6's framework chapter also still said Mantle wasn't run for the video; that line is corrected.

## 4. Checks and limits

- **Lint.** `content:lint` for each episode, against a main baseline, introduced no findings. Three pacing warnings on the new cues were fixed along the way. Reports are in evidence/lint.
- **Rendering.** Every step of every new or changed cue was rendered and looked at. That caught the CTA format, the ligature, and episode 2's cold-open caption.
- **Not done.** The semantic `episode-review` was **not** re-run, so the six episodes are unreviewed for quality, and their earlier reviews are stale by content hash. Nothing was read aloud against a clock.
- **Cleanup.** The review server on 4397 was stopped after use, and the temporary lint-baseline worktree was removed.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
