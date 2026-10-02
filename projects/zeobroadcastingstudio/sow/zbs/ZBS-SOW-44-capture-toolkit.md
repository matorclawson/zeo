---
sow: zbs
n: 44
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "A reusable capture toolkit for product reviews (studio PR #31): real code, a real terminal drawn as iTerm, and a real web UI drawn in a browser window, each made from a spec with make capture; the Agent Concepts runs moved onto it"
requested_by: "operator 2026-09-29 (chat): 'ok, the screenshot approach is good, and will help us with other tools, i suggest you convert this into a component that we can reuse, as we will be reviewing so many libraries that are pure code, or with UI or a mix, imagine something such as supabase, where you have the 3 of them and you want to showcase them'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-43-concepts-terminal-inspector.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/capture-toolkit-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-44/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-44/ (cue-renders/: all seven Inspector cards at every step, 16 frames, and a contact sheet; validation-frames/: the two Inspector frames from the browser-tool validation run; SHA256SUMS sha256 832f980268353bdb0c1e75734b11035e38d435d8ba570a7eee92f51490bbf9b8)"
last_host: Mac-mini
last_head_sow_repo: 3b4d8974
last_head_work_repo: 43b283eb4b1d6ab235d64f8157c03e7a22e8e725
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #31 needs the operator's merge; library #13 is still open although studio main vendors its head 3701c61"
next_three_acts: ["after #31 merges: make verify on the new main, reported under R-41", "after library #13 merges: move the studio's VENDOR.lock to its merge commit in a small PR", "thumbnails phase 2 in the new Rasa brand (SOW-36), and the operator's word on re-recording the series with the new cards"]
ledger:
  - claim: R-41 after #30 merged
    state: FINDING
    commit: "zeobroadcastingstudio@3b16cf480e053116298733d72209c7cea8caffb9"
    gate: "make verify"
    check: "exit 0 in 16 s in a fresh worktree, 102/102, 931 pages; posted on PR #30 (issuecomment-5890433282)"
  - claim: reusable capture toolkit, browser window for image cues, Agent Concepts moved onto it
    state: SHIPPED
    commit: 43b283eb4b1d6ab235d64f8157c03e7a22e8e725
    gate: "make verify"
    check: "exit 0 in 17 s in a fresh worktree at the exact head, 107/107 (5 new screen-model tests, 2 window checks), 931 pages; both tools run for real into scratch (terminal 37 s, browser 26 s, 2 frames); 16 cue frames looked at; captures scanned for key material, decoded (none)"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-44: a capture toolkit for product reviews

## 1. "All PRs merged": what was true

- **Studio #30 merged** at `3b16cf4`. R-41: `make verify` on that main passed (exit 0, 16 s), and the result is posted on #30.
- **Library `ducktyper-visuals#13` is still OPEN** at the time of this record. Studio `main` still vendors its head `3701c61`, and the lock stays there until #13 merges. This was said on #30.

## 2. What the toolkit is

A product under review shows up on screen in one of three ways. Each is the product itself, never an imitation (`docs/capture/README.md`):

| Surface | Cue | Made with | Drawn as |
| --- | --- | --- | --- |
| Code | `code` | the real file | code panel |
| Command line | `replay` | `make capture spec=captures/<topic>/terminal-<name>.json` | iTerm window |
| Web UI | `image` | `make capture spec=captures/<topic>/browser-<name>.json` | browser window, with zoom steps |

**The pieces:**
- **Terminal recorder** `scripts/capture/terminal.py`. A generic, spec-driven version of SOW-43's recorder: a real zsh in a pseudo-terminal, standard library only. The env file is loaded into the shell and never printed.
- **Screen model** `src/lib/terminal-screen.ts`. Ported to TypeScript so the studio owns it. It reproduces the six committed casts exactly, and a test holds every committed cast to its raw stream.
- **Browser capture** `scripts/capture/browser.mjs`. Clicks, typing, turn detection through `untilMore`, and shots. It writes a manifest with the spec hash, the capture time and each frame's hash.
- **Browser window** for image cues: `window: {kind: browser, url}`. The bar stays still while the camera moves inside the page, and the zoom caption sits inside the window.

**Agent Concepts:**
- The six runs are now specs in `captures/mantle/`, with their raw streams in the repository.
- The seven Inspector cards use the browser window.
- The evidence entries name the specs and raw files.
- The two one-off scripts from #30 are removed.

**Worked example.** The docs walk through a Supabase review: a migration as code, `supabase db reset` in the terminal, and Studio's table and policies. It is **marked as an example that has not been run**, because the labels and CLI output are not checked. No Supabase capture was made or claimed.

## 3. Validation

- **Terminal.** A scratch copy of `terminal-gate` was recorded for real on Mantle (37 s). The output matched the committed cast turn for turn, including the same pydantic warning the real terminal prints.
- **Browser.** A scratch copy of `browser-gate` was run against `rasa inspect` on port 5099 (26 s, 2 frames). The first frame shows `get_recent_transactions` greyed out, as in the committed frame.
- **Rendering.** The studio build was served on 4397 (checked free first). All seven Inspector cards were shot at every step and looked at (evidence cue-renders/).
  - First pass: the zoom caption overhung the window's left edge.
  - Fixed by anchoring the caption inside the window.
- **Cleanup.** The Inspector and the studio server were both stopped afterwards, and port 5099 was confirmed free.
- **Key scan.** Every capture and validation file was scanned for key material, the raw streams decoded from hex first: none found.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
