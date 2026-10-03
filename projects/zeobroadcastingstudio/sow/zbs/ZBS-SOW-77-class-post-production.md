---
sow: zbs
n: 77
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#73 2026-10-01T14:55Z–16:55Z (merged b7539f5)", "#77 2026-10-01T22:39Z–23:27Z (merged 686821c)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: a class goes to YouTube from Post with study notes, a chalkboard thumbnail and an unlisted upload (studio PR #73); chalkboard thumbnails find a Python with Pillow (PR #77)"
requested_by: "operator 2026-10-01 (chat, quoted in #73): 'uploading internally to youtube as unlisted but we should add some notes … autogenerate cards for the thumbnails, we don't need nano banana or even photos'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41; council ruling #735 comment 5958383562 item 2 (retrospective records)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-76-itam-mcp-node-kinds.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: "zbs/class-to-youtube-2026-10-01 (#73); zbs/chalkboard-python-2026-10-01 (#77)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-77/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 686821c
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "both PRs merged and deployed; the upload path has not been exercised against YouTube"
next_three_acts: ["the operator's OAuth client and `make yt-auth channel=profrodai`, then one real unlisted upload", "check that the uploaded video's visibility and thumbnail match the pack", "keep the chalkboard for unlisted classes only (#79, SOW-83)"]
ledger:
  - claim: "Study notes from the real take; a chalkboard thumbnail from profrod-site's vendored renderer; a resumable unlisted upload from Post"
    state: SHIPPED
    commit: b7539f5
    gate: "R-41 at 9cdc9b5; content:market; chalkboard renders; the description built from the 10-01 class's real log"
    check: "r41-pr73-9cdc9b5.txt: pass 209, fail 0, exit 0; three chalkboard images; itam-2026-10-01-description-from-real-take.txt"
  - claim: "Chalkboard renderer finds a Python that can import Pillow"
    state: SHIPPED
    commit: 686821c
    gate: "R-41 at 270a40e; Homebrew first on PATH resolves to the pyenv Python"
    check: "exit 0, 203/203 (PR #77 comment); no file in the folder"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-77 (retrospective): class post-production

**Retrospective record.** Implemented 2026-10-01 (#77 merged at 23:27). Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.** #73 adds three things to class post-production:
- study notes, placed at their moments in the finished video, which follow the take rather than the plan;
- a chalkboard thumbnail, seeded by episode id and drawn by profrod-site's renderer vendored unchanged, with no photo and no image model;
- a resumable, unlisted YouTube upload, with its thumbnail, captions and playlist, that never uploads the same video twice.

#77 fixes the thumbnail's Python lookup. The studio's `python3` was Homebrew's, which has no Pillow.

**Commits.** #73 → `b7539f5` (head 9cdc9b5) · #77 → `686821c` (head 270a40e).

**Evidence.** `ZBS-SOW-77/`:
- three chalkboard images: Chapter 6, Chapter 14, and six seeds;
- the 10-01 class description, built from its real take;
- R-41 of #73.

**Validation.** R-41 exited 0 at both heads: 209/209 (in the folder) and 203/203 (PR comment). The description was generated from the real class log. The upload was **not** run against YouTube, because the studio had no OAuth client or channel token.

**Deployment.** #73 went live in `082ef49` at 22:37 on 10-01. That deploy showed no thumbnail for the class, and the failure led to #77. #77 went live in `c3d7fe0` at 00:08 on 10-02.

**Remaining defects.**
- The upload path is untested end to end. Whether the channel's OAuth has since been set up is not recorded.
- YouTube may hold uploads private until the Cloud project passes its API audit.
- The folder holds no evidence for #77.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
