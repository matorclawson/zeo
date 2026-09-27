---
sow: zbs
n: 33
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Studio PR #25: Prof Rod letters without Space Grotesk (Fraunces display, Routed Gothic small print, per DuckTyper's brand file); library at 0515999; the simulation review measures label ink, with a self-test; a numeral-legibility question for the operator"
requested_by: "operator 2026-09-26 (chat): 'operator here, yes, we don't use space grotesk, but somehow it has remained and apparently also profrod-site might use it, or others. the pr are merged'"
authority: "ZBS charter rev 3 §4 (line A); elders' ruling 5836929759 §1 condition 1 and §3 (faces are the operator's; DuckTyper's brand file is the origin, read only)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/profrod-type-2026-09-26
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-33/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-33/ (before and after: brand review 102+34 cue screenshots and reports, 80 simulation screenshots, six before/after pairs; SHA256SUMS, its own hash in evidence)"
last_host: Mac-mini
last_head_sow_repo: c0fd2c75
last_head_work_repo: a145043f17cda607631bd381e043f7667ffa78e4
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #25 needs the operator's approval; whether teaching numerals stay in Routed Gothic is his brand decision"
next_three_acts: ["after #25 merges: re-materialize the library once #12 merges", "the operator's answer on numerals decides whether figures and cards take a distinct-1 face for numbers", "review PROFROD's §3 layers PR when it comes"]
ledger:
  - claim: Prof Rod type without Space Grotesk, the library at 0515999, and the ink-based collision check
    state: SHIPPED
    commit: a145043f17cda607631bd381e043f7667ffa78e4
    gate: "make verify"
    check: "make verify exit 0 at the exact head (tree clean after commit): check-vendor 20 files match 0515999, astro check 0 errors, 102/102 tests including the new guard and its self-test, market pass, 811 pages. review-simulations with the ink measure: 312 states, 78 stalled, 0 issues, self-test stackedBoxes true / stackedInk false / sameLineInk true. review-brand profrod and rasa: 0 errors, 0 overflows, all faces loaded (before and after, large evidence). Seat-attested, not independent; the look is the operator's to judge."
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-33: the Prof Rod show without Space Grotesk

**What:** rodriveracom/zeobroadcastingstudio#25 @ `a145043`. The body is in the evidence as pr25-body.md.

**Where the type comes from:**

- **The operator's words:** Prof Rod doesn't use Space Grotesk.
- **DuckTyper `profrod.brand.yaml` @ `743ea21`, read only:**
  - display: Fraunces (`:50`);
  - small print and annotation: Routed Gothic (`:52`, `:57`);
  - "Prof Rod has NO Space Grotesk" (`:43`).
- **One judgment call:** simulation copy takes Source Serif 4, like the transcripts' message bodies, because the brand file's only other sans is Space Grotesk.

## What changed

- **`profrod.css`:** display is now Fraunces; the small-caps chrome and diagram nodes are Routed; no synthesized bold.
- **`simulations.css`:** new `--sim-label` (Routed) and `--sim-copy` (Source Serif 4) variables; Rasa sets both to Plex.
- **`overlay.css`:**
  - the shared defaults fall back to Plex;
  - the `@font-face` is removed;
  - Rasa's diagram data-slip labels change from Space Grotesk to Plex, the only change on the Rasa side.
- **Assets:** the font files and their license are removed.
- **Guard:** a guard test with a self-test.
- **Docs:** updated.
- **Library:** vendored at `0515999`, with PROFROD's #11.

## The review change, and why it is honest

**What happened.** `review-simulations` flagged 29 overlaps after the retype. ZBS looked at every flagged card before and after, and none shows touching letters.

**The cause.** Routed Gothic's ascent and descent metrics make its text boxes taller than its letters.

**The change.** The check now measures ink height, via canvas `measureText` actualBoundingBox, scaled to the rendered box. It keeps the rendered advance for width.

**Proof.** A self-test runs first, in Routed:

- stacked labels overlap by box but not in ink;
- labels on the same line are still caught.

**This loosens a gate in the same PR that tripped it.** That is stated in the PR, and the before/after screenshots are in the large evidence for the operator's eye.

## For the operator

- **Numerals.** Routed Gothic's "1" is a bare stroke and its "0" is round, so "n1" reads "nl" and "01" reads "OI". This happens in the studio's cards and in library figures since #11. The brand file uses Routed for `mono` too. **Whether teaching numerals stay in Routed is his call.**
- **Upstream.** `src/brand/tokens.ts` (profrod-site's copy) still names Space Grotesk under `display`. That is fixed upstream, by PROFROD. It is relayed on #742.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
