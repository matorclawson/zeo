At the operator's request (2026-09-29), the six Agent Concepts videos now show each real run as a real **terminal** session and in the real **Rasa Inspector**. Both were recorded, not live.

## A real terminal, drawn as iTerm

`scripts/authoring/concepts-terminal-record.py` runs a real zsh in a 100×28 pseudo-terminal. It types the `rasa shell` command and the customer's lines at an even human pace, answers the terminal's cursor queries, and records every byte with its time. The raw stream is kept in the records.

**Keystrokes are scripted; everything printed is real:** the prompt, Rasa's startup notice, a real library warning, and the agent's replies in Rasa's own blue with their literal `**` Markdown.

A small terminal screen model then replays that byte stream (cursor moves, erases, colours) and writes an asciinema cast of what a viewer sees appear. The cast header says `"window": "iterm"`.

**The replay panel draws such a cast as a terminal window:**
- iTerm2's default profile colours, with bold drawn bright as iTerm does;
- Menlo;
- the recording's own 100 columns and 28 rows, with long lines wrapping at 100;
- macOS window chrome and a steady block cursor.

The only studio text is a slim caption under the window: "REAL MANTLE RUN · RECORDED". Other casts, such as Prof Rod's class replays, render as before. A test covers the new header field.

## The real Rasa Inspector

**Why screenshots, not rebuilt components.** The Inspector is Rasa's own web app, from their private `rasa-private` repository. It ships inside the rasa-pro wheel under Rasa's licence. Copying its components into this repository, or rebuilding lookalikes, would either take Rasa's code or fake its UI. So ZBS shows the product itself.

**How it was captured.** `scripts/authoring/concepts-inspector-capture.mjs` runs `rasa inspect` and drives it in a real browser, one fresh conversation per run. It screenshots the Inspect view after each turn at 3840×2160.

**Each video gets a full-screen image card** that zooms to the panel that matters:

| Video | What the Inspector shows |
|---|---|
| 1 memory | Memory, where each value carries its writer's mark: a wrench for a tool, the model's mark for `set_fields` |
| 2 context | The active skill's instructions and available tools, and the memory in scope |
| 3 skills | History (Session start completed, View transactions active) and the skill's description |
| 4 reliable | `get_recent_transactions` **greyed out** under Available tools before the account is set, then available after: the `requires:` gate, visible |
| 5 RAG | The expanded `search_knowledge` call: the model's query and the FAQ text it returned |
| 6 loop | Every LLM call and tool call of the turn, in order, with timings |

**Full-screen images with zoom** now keep the image's 16:9 frame, so a zoom or pan stays inside the image. No other slide uses this layout.

## Episodes

- **Evidence.** The `run` entry now describes the terminal session, and a new `inspector` entry covers the screenshots.
- **Narration.** The replay cards' narration matches what the terminal shows, and hands over to the Inspector.
- **Files.** The earlier event-log casts and their capture script are removed; SOW-42 and git history keep them.
- **Length.** Planned lengths are 13:15 to 13:42, under the brief's 14-minute ceiling.

## Checks

- **`make verify`** at `fbe90c1` in a fresh worktree: exit 0 in 17 s (check-vendor 20 files, 102/102 tests, 931 pages). The R-41 record follows.
- **Content lint** for all six: exit 0. Video 5 keeps its two advisories.
- **Every card and step rendered:** 261 frames, 0 overflows. ZBS looked at the replays and at every zoom, and fixed a zoom that panned past the image and a black-on-black log word.

## Note on the library

`main` vendors library `3701c61`, the head of ducktyper-visuals#13, which is still open. Merging #13 puts that commit on the library's `main`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01HN7wmuLNyWdZxUnQWymr35
