---
sow: zbs
n: 83
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#79 2026-10-01T23:33Z–23:50Z (merged c3d7fe0)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: standard calls to action in every episode, from the show file and grounded in research; thumbnails follow visibility (studio PR #79)"
requested_by: "operator 2026-10-02 (chat, quoted in #79): 'at the end of the videos you aren't providing calls to action … ground it … and after that, we introduce it everywhere'; 'for public youtube content we need to maximize views'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41; council ruling #735 comment 5958383562 item 2 (retrospective records)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-82-concepts-03-youtube.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: zbs/cta-standard-2026-10-02
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-83/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: c3d7fe0
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "merged and deployed; the standard is reasoned, not yet measured"
next_three_acts: ["after a few uploads: subscribers per 1,000 views and end-screen click-through in YouTube Analytics", "revise wording or placement in docs/youtube/CTAS.md from that", "quote ByteByteGo's wording only once its captions can be read"]
ledger:
  - claim: "Early subscribe ask after THE ANSWER (public only); like + community before the Next card; end screen in the last 20 s; description links; built from each show's file, never doubled; ITAM classes unlisted with chalkboard thumbnails, public videos need a booth photo"
    state: SHIPPED
    commit: c3d7fe0
    gate: "R-41 at 709c5c5; ctas.test.ts on placement and every built episode; research with sources read 2026-10-02; the two asks rendered on camera"
    check: "r41-709c5c5.txt: pass 208, fail 0, exit 0; CTAS.md; standard-ctas-on-camera.jpg"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-83 (retrospective): standard calls to action, thumbnails by visibility

**Retrospective record.** Implemented and merged on 2026-10-01 at 23:50. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.**
- **Calls to action.** `src/lib/ctas.ts` adds the asks at build time from each show's `ctas`:
  - none in the hook;
  - a subscribe ask after the first answer (public videos only);
  - a like and the community before the Next card;
  - an end screen in the last 20 s, plus description links.
- **Thumbnails.** They follow visibility. Public videos use a booth photo. Unlisted classes may use the chalkboard. The five ITAM class episodes became `unlisted`.

**Commits.** #79 → `c3d7fe0` (head 709c5c5).

**Evidence.** `ZBS-SOW-83/`: `CTAS.md` (the research and the rule), a render of the asks on camera, and R-41.

**Validation.** R-41 exited 0, with 208/208 tests. `ctas.test.ts` checks the placement, and every built episode against the rule. The sources were read on 2026-10-02. Percentage claims without traceable data were left out, and the case against asking at all is recorded too.

**Deployment.** Live in `c3d7fe0` at 00:08 on 2026-10-02, together with #77 and #78.

**Remaining defects.**
- This is a reasoned standard, not a measured result; no analytics have been compared yet.
- ByteByteGo's on-screen wording is unquoted, because YouTube rate-limited the caption download.
- End screens are still set by hand in YouTube Studio.
- Whether the published Agent Concepts 3 carries both asks is not recorded.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
