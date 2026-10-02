The operator asked (2026-09-29) to turn the screenshot approach into something reusable: "we will be reviewing so many libraries that are pure code, or with UI or a mix, imagine something such as supabase, where you have the 3 of them and you want to showcase them."

## What it adds

**Three surfaces, each the real thing.** Documented in `docs/capture/README.md`:

| Product surface | Cue | Made with | Drawn as |
| --- | --- | --- | --- |
| Code | `code` | the real file pasted into the card | code panel |
| Command line | `replay` | `make capture spec=captures/<topic>/terminal-<name>.json` | iTerm window |
| Web UI | `image` | `make capture spec=captures/<topic>/browser-<name>.json` | **browser window** (new) + zoom steps |

**Capture tools:**
- `scripts/capture/terminal.py` records a real zsh in a pseudo-terminal. Keystrokes are typed at a human pace and every byte is kept in a raw stream. It uses only the Python standard library.
- `src/lib/terminal-screen.ts` is the screen model that turns the raw stream into a cast. It is a TS port and reproduces all six committed casts exactly.
- `scripts/capture/browser.mjs` drives the page in Chromium through clicks, typing, `untilMore` turn detection and shots. Its manifest holds the spec hash, the capture time and each frame's hash.
- `scripts/capture/run.mjs` picks the tool by the spec's `kind`.

**Browser window for image cues.** The card field is `window: {kind: browser, url}`; the change covers the Zod schema, the `Cue` type, validation, the manifest and `FocusImage`. It draws window controls, navigation buttons and the address bar. The bar stays still while the camera zooms and pans inside the page, the zoom caption sits inside the window, and in full mode the page keeps 16:9 below the bar.

**Agent Concepts.**
- The six runs are now specs in `captures/mantle/`, with their raw terminal streams.
- The seven Inspector cards use the browser window.
- The evidence entries name the specs and raw files.
- The two one-off scripts from #30 are removed.

**Worked example.** The docs walk through a Supabase lesson using all three surfaces. It is **marked as an example that has not been run**: its CLI output and Studio labels must be checked by hand before recording.

## Checks
- The tests `src/lib/terminal-screen.test.ts` (5) and the window checks in `live-model.test.ts` are in `npm test`; the suite now has 107 tests, all passing.
- **Both tools were run for real into scratch:**
  - The terminal spec `terminal-gate`, on Mantle, took 37 s and produced a full `rasa shell` session with the same output as the committed cast.
  - The browser spec `browser-gate`, on `rasa inspect` on port 5099, took 26 s and produced 2 frames. The first shows the gated tool greyed out.
- All seven Inspector cards were rendered at every step (16 frames) and inspected.
- Every capture and raw stream was scanned for key material (decoded, not just the hex); nothing was found.

## R-41
`make verify` was run in a clean worktree at the head `43b283eb4b1d6ab235d64f8157c03e7a22e8e725`: **exit 0, 17 s**, 107 passing and 0 failing. The last lines:
```
13:35:36 [build] 931 page(s) built in 4.71s
13:35:36 [build] Complete!
Built dist-server/live.mjs
```
The branch is up to date with main at `3b16cf4`, whose own run was exit 0 in 16 s with 102 passing.

Record: ZBS-SOW-44 (records/zbs).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01HN7wmuLNyWdZxUnQWymr35
