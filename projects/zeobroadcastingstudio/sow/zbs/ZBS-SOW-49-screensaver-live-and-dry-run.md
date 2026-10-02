---
sow: zbs
n: 49
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "The MacBook screensaver working on the set (PR #35: native, Developer ID signed and notarized by the operator, a one-line installer, build stamps, wallpapers) and the dry run of Agent Concepts video 1 prepared (PR #36); three PRs ready, merging cleanly in any order"
requested_by: "operator 2026-09-29 (chat): a real screensaver, not a web app; sign it ('we have an apple developer id certificate in matormini'); 'instructions for dummies'; 'you must use unique names in files to avoid sending stale versions'; 'we now need the wallpapers'; 'we will do a dry run for the first video of rasa, prepare everything'; 'make sure to do the necessary pr and everything'; the lens is about 26 mm at full frame, at arm's length"
authority: "ZBS charter rev 3 §4; the operator's direction above, including his authorization to use the Developer ID; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-48-screensaver-and-34.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs (serves the tailnet studio on 4397 from branch #34); /Volumes/ZeoWork/tmp/zbs/wt-screensaver (#35); /Volumes/ZeoWork/tmp/zbs/wt-dryrun (#36)"
branch: "zbs/thumbnail-series-2026-09-29 (#34), zbs/set-screensaver-2026-09-29 (#35), zbs/dry-run-concepts-01-2026-09-29 (#36)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-49/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-49/ (dry-run-cues/: every cue of video 1 at its first and last step; SHA256SUMS sha256 ad89ced5d215a8ebf9b62eb990bfef15e6e7dbead2e190445490b4ba48b14992)"
last_host: Mac-mini
last_head_sow_repo: 2297b0c3
last_head_work_repo: "16985b1 (#34), 8d39f91 (#35), 914efe3 (#36)"
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PRs #34, #35, #36 need the operator's merges, one at a time; the dry run is the operator's"
next_three_acts: ["between merges: bring the next PR up to date with main and make verify at its head (R-41); after each merge: make verify on main", "the operator's decision on the screensaver scenes for f/1.4 at 26 mm (text does not survive; colour fields and big shapes do), then one signing round", "after the dry run: timings against the plan and card fixes; the thumbnail batch; regenerate the recording-day sheet for the real session"]
ledger:
  - claim: the screensaver runs on the set's MacBook
    state: SHIPPED
    commit: 8d39f91
    gate: "the operator's confirmation ('it worked') + make verify"
    check: "native Core Animation saver (a WKWebView version went dark after its first scene inside Apple's screensaver host); the build's check drives it past its first scene change and fails otherwise; Developer ID signed with the hardened runtime, notarized and stapled by the operator's make screensaver-release (Gatekeeper: accepted, Notarized Developer ID); the cause of the last failure was an older copy installed for all users, found from the saver's own log (no lines from the new build); every build stamped in file, version and class names; exit 0, 117/117 at each head"
  - claim: the dry run of video 1 prepared
    state: SHIPPED
    commit: 914efe3
    gate: "make verify + render"
    check: "the tailnet studio loaded with rasa/concepts-01-agent-memory (23 cues); all 23 rendered at first and last step with 0 page errors; DRY-RUN-CONCEPTS-01.md generated in the Director's order and numbering (the generator had ordered by file name and numbered by file prefix)"
  - claim: "PRs #34, #35, #36 merge cleanly into main in any order"
    state: FINDING
    commit: "main 7a9275d"
    gate: "test merges in a throwaway worktree"
    check: "orders 34-35-36, 35-34-36 and 36-35-34 all merge without conflict"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-49: the screensaver on the set, and the dry run

## 1. From a web page to a screensaver that works (PR #35)

What happened, in order:

1. **A real `.saver`.** The MacBook locks its screen, so a web page is not enough. The first `.saver` (a WKWebView around the page, ad-hoc signed) was refused by the MacBook: "Apple could not verify…". Neither Open Anyway nor removing the quarantine attribute helped.
2. **Developer ID.** The Developer ID identity (team 4CY8NU24K8) is in rodbot's keychain on matormini. ZBS's session could not use it (`errSecInternalComponent`). macOS scopes the keychain unlock to the session that types the password, and ZBS's `security` commands are blocked by the session's permission rules.
3. **`make screensaver-release`.** It runs in the operator's own session: it unlocks the keychain, finds the identity, reuses or saves a notarytool profile, then signs, notarizes, staples and publishes. The operator's run was accepted by Apple.
4. **Dark after the first scene.** Signed and notarized, the saver still went dark after its first scene: WebKit suspends a page that the screensaver host treats as not visible. The saver is now **native** (Core Animation): the scenes are stills in the bundle, and the saver draws the background, the drifting glow and the crossfades itself. The build's check drives the saver past its first scene change.
5. **Still dark; the operator suspected stale versions.** Every build now carries a stamp (UTC time and commit) in the archive's name, in `latest.json` with its sha256, in the bundle version, and in the class and module names. The one-line installer (`curl … | zsh`, over the studio's tailnet-only HTTPS, no SSH or keys) checks all of it and stops every screensaver host process by path.
6. **The cause.** The new build installed, but the saver's own log had no lines from it. The cause was an older copy installed for all users, in `/Library/Screen Savers`. The installer now removes it (sudo). **The operator confirmed it works.**
7. **The wallpapers.** An earlier cleanup had deleted the Downloads folder that held the wallpapers. `| zsh -s wallpaper rasa|profrod` keeps them in `~/Pictures/Studio Wallpapers` and sets one.

**Lessons, all in the studio code:**
- Test in the host that will run the thing.
- Give every build a stamp.
- Instrument before guessing.
- Give the operator one line, with no comment lines, no `sudo` he may not have, and no SSH.

## 2. The lens (a finding for the operator's decision)

The lens is 26 mm on full frame, at f/1.4, focused at arm's length (about 0.65 m). The blur disc, as a share of a 30 cm screen's width, is about `0.099 × (D − 0.65)`, with D the MacBook's distance from the camera in metres:

| D | Blur |
|---|---|
| 1.5 m | about 8% |
| 2 m | about 13% |
| 2.5 m | about 18% |

That is 2 to 5 times the blur ZBS had simulated. Renders at the realistic blur (`evidence/.../lens/`) show:
- **No text survives.**
- **What carries:** the full pink field, the white logo block, and the face on red.
- **Wasted at f/1.4:** the lockup and the two Prof Rod word scenes.

The operator has two options:
- keep only the scenes that survive; or
- stop down to f/2.8, or move the MacBook closer, either of which halves the blur.

## 3. The dry run of video 1 (PR #36)

- **The studio.** It is loaded on matormini's tailnet address, with the Director, overlay and prompter. All 23 cues were rendered and checked.
- **The sheet.** `DRY-RUN-CONCEPTS-01.md` holds 23 cards, 15:00 planned, with retake points and notes.
- **A generator bug, fixed.** The day-sheet generator ordered cards by file name and numbered them by file prefix, so the new cards came out misplaced and doubly numbered.

## 4. The three PRs

- **#34:** the thumbnail series.
- **#35:** screensavers and wallpapers.
- **#36:** the dry-run sheet.

Test merges show that they merge cleanly in any order. R-41 passed at each head. Before each merge, ZBS brings the next one up to date with `main` and verifies it again.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
