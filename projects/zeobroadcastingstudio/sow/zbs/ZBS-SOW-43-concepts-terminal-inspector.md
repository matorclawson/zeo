---
sow: zbs
n: 43
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Agent Concepts: real rasa shell sessions drawn as an iTerm window, and the real Rasa Inspector captured from rasa inspect (studio PR #30); Inspector shown as the product, not re-rendered, because its code is Rasa's private source under Rasa's licence"
requested_by: "operator 2026-09-29 (chat): 'the visuals must really look like they are coming from the command line … like this was executed directly on iTerm … we must showcase the rasa inspector UI … in theory, you can extract its components and render them directly yourself, but you should check, all branches merged'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-42-concepts-real-mantle-runs.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/concepts-terminal-inspector-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-43/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-43/ (inspector-frames/: every Inspector screenshot at 3840x2160; renders/: 261 studio frames; SHA256SUMS sha256 4cf712b60ea69c1d912b8e45f9bac0a5ff2b7f66f0dda94c7f42e10932c39165)"
last_host: Mac-mini
last_head_sow_repo: 5d7578a1
last_head_work_repo: fbe90c1988548873ea513b3aa9123a7a8a38cf5a
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #30 needs the operator's merge; library #13 is still open although studio main vendors its head 3701c61"
next_three_acts: ["after #30 merges: make verify on the new main, reported under R-41", "after library #13 merges: move the studio's VENDOR.lock to its merge commit in a small PR", "thumbnails phase 2 in the new Rasa brand (SOW-36), and the operator's word on re-recording the series with the new cards"]
ledger:
  - claim: R-41 after #28 and #29 merged
    state: FINDING
    commit: "zeobroadcastingstudio@8d0479f"
    gate: "make verify"
    check: "exit 0 in 16 s in a fresh worktree; posted on PR #29 (with the note that the lock names library #13's unmerged head)"
  - claim: real terminal sessions and real Inspector frames in the six videos
    state: SHIPPED
    commit: fbe90c1988548873ea513b3aa9123a7a8a38cf5a
    gate: "make verify"
    check: "exit 0 in 17 s in a fresh worktree at the exact head (check-vendor 20 files, 102/102, 931 pages); content:lint exit 0 for all six; 261 frames rendered, 0 overflows; the replays and every zoom step looked at; terminal byte streams scanned for key material (none) and kept in evidence"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-43: the terminal and the Inspector

## 1. "All branches merged": what was true

Studio #28 and #29 were merged, and `main` `8d0479f` is green (R-41, posted on #29). **Library #13 was still open.** Studio `main` therefore vendors `3701c61`, a commit not yet on the library's `main`. It builds and check-vendor passes, but the lock names an unmerged commit. The operator was told on #29.

## 2. The terminal: real sessions, drawn as iTerm

**Recording** (`scripts/authoring/concepts-terminal-record.py`):
- a real zsh in a 100×28 pseudo-terminal, with no new dependency;
- scripted keystrokes at 55 ms per key;
- `rasa shell --quiet --conversation-id demo-<run>` on the finance template (`banking-agent`), or the RAG copy (`card-support-agent`);
- the terminal's cursor queries answered as a terminal would;
- every byte kept with its time (evidence/terminal-raw/, scanned: no key material).

**Conversion to a cast:** a small screen model replays the stream (cursor moves, erases, SGR) and emits what becomes visible, append-only. The first take typed ahead of the agent, because waiting for the prompt matched our own echo. The recorder now waits for the agent's blue reply and then a fresh prompt.

**Look.** The replay panel draws `window: iterm` casts with iTerm2's default colours (bold drawn bright), Menlo, 100 columns by 28 rows, macOS chrome and a block cursor. Other casts are unchanged, and a test covers the header field.

## 3. The Inspector: the product, captured

**The licensing check the operator asked for.**
- The Inspector's front end ships inside the rasa-pro wheel (`rasa/core/channels/inspector-nextgen/`).
- Its `package.json` names `@rasahq/rasa-inspector`, marked private, from `github.com/RasaHQ/rasa-private`.
- The wheel carries only a NOTICE; rasa-pro is under Rasa's commercial licence.
- Extracting its components into this repository would copy Rasa's private source. Rebuilding lookalikes would fake the UI.

**What ZBS did instead:**
- **Capture.** `rasa inspect` was served locally, with its browser launch suppressed. `scripts/authoring/concepts-inspector-capture.mjs` drove each run's conversation in a real browser, a fresh context per run, and screenshotted the Inspect view after each turn at 3840×2160.
- **One extra frame.** For video 5, the first `search_knowledge` entry was opened, to show its query and result.
- **What the frames show.**
  - memory with each value's writer (a wrench for a tool, the model's mark for `set_fields`);
  - the active skill and its available tools;
  - `get_recent_transactions` greyed out until `selected_account_id` exists;
  - the skill history;
  - every LLM call and tool call with timings.

**One layout fix.** Full-screen images with zoom now keep a 16:9 frame; the old frame let a zoom pan into an empty band.

## 4. Also

- **A port conflict.** Another session's Astro dev server holds `[::1]:4399`, so ZBS's review server uses 4397.
- **Servers stopped.** Every Mantle server ZBS started was stopped after its captures.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
