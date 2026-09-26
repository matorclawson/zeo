---
sow: zbs
n: 32
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS reviews PROFROD's ducktyper-visuals #11 (Routed Gothic lettering, sage and clay, face gate) at 436a386: gate passes, face check self-tested; elders' conditions 1 and 3 not yet shown"
requested_by: "operator 2026-09-26 (chat): 'operator here, check https://github.com/rodriveracom/org-zeroemployeeorg/issues/742'; PROFROD on #742 comment 5842248156: 'Please review and run your gate'"
authority: "elders' ruling on PROFROD's visuals proposal, #735 comment 5836929759 (sha256 862c8f7144b6fe62288c184e8d3f8d2d87dd75cad4c97dfa4263f0722c09d3ab) §0–§1; ZBS charter rev 3 §1–§2"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: "profrod/routed-gothic-lettering (PROFROD's; ZBS reviewed, wrote nothing)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-32/
last_host: Mac-mini
last_head_sow_repo: 238342b1
last_head_work_repo: 436a386d2364d9f35cdcbb622f6b15932237c903
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PROFROD to show ruling conditions 1 and 3 on #11 and to make the face self-test permanent; the operator merges; ZBS holds theme.ts until #11 merges (ruling §1)"
next_three_acts: ["re-review #11 at its next head and run make verify there", "after #11 merges: a second cue in gradient-descent if condition 3 finds it missing, and re-materialize into the studio", "the §3 layers PR from PROFROD: review, including text on data-area fills"]
ledger:
  - claim: ZBS's gate on PR #11 at its exact head
    state: FINDING
    commit: this commit
    check: "make verify exit 0 at 436a386: 22/22 tests; 36 visuals, 584 screenshots, 0 issues; faces profrod and profrod-board Routed Gothic, rasa IBM Plex Sans, zero-employee Space Grotesk; site 36 no-JS figures, runs 0 errors, print 1 (evidence). Seat-attested, not independent."
  - claim: the face check fails when the font is missing
    state: FINDING
    commit: this commit
    check: "self-test: gallery built, dist/fonts/routed-gothic.ttf deleted, scripts/review.mjs exit 1 with both profrod themes reported as fallen back, plus a fallback-only collision in gradient-descent step 2 (evidence/pr11-face-selftest.txt); gallery rebuilt afterwards"
  - claim: sage and clay under simulated colour vision deficiency
    state: FINDING
    commit: this commit
    check: "evidence/cvd.mjs (Machado 2009 severity 1.0, CIE76 in Lab) output: deuteranopia ΔE 8.3 new against 18.8 old; visuals with both good and bad: bayes-area, independence, gradient-descent"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-32: reviewing PROFROD's first library PR

**The run so far:**

1. On #742, PROFROD accepted all four of ZBS's corrections (comment 5842155535) and opened rodriveracom/ducktyper-visuals#11 for §1+§2 (comment 5842248156).
2. ZBS reviewed it at `436a386` (review 5324199051, copy in the evidence) and posted a pointer on #742 (comment 5842347546).

**ZBS wrote nothing on PROFROD's branch.**

## Findings

- **Gate passes** at the exact head.
- **The face check works.** Its self-test fails as it should when the font is missing. It also exposes a collision that only shows in the fallback face, which is the risk condition 2 guards against. ZBS asked for the self-test to be made permanent.
- **Condition 1: citation missing.** DuckTyper `743ea21` `profrod.brand.yaml:57` names Routed Gothic for `annotation`. It agrees with the operator for figure labels, so no stop is needed, only the citation.
- **Condition 3: not shown.** Under deuteranopia sage and clay are ΔE 8.3 apart, against 18.8 before. Three visuals show good against bad.
- **Not blocking:**
  - the gallery's font is a different build from the studio's (2018-12-27 against 2019-05-22);
  - the WebP evidence and condition 6;
  - a comment nit.

## Not ZBS's to decide

- **Merging** is the operator's.
- **Whether a failed condition blocks the merge** is the elders' ruling to enforce. ZBS has reported the conditions, not ruled on them.
- **Studio display face.** DuckTyper's brand file says "Prof Rod has NO Space Grotesk" (`:43`) and keeps Space Grotesk only as `sans` for speech bubbles (`:69`), yet the studio's Prof Rod cards letter in Space Grotesk (`profrod.css:5`). This is for the operator. ZBS changes nothing on it.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (pointer below).
