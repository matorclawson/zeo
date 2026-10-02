**This PR is stacked on #28 (the Rasa rebrand): merge #28 first,** then GitHub retargets this one to `main`.

At the operator's request (2026-09-29), each Agent Concepts video now shows a **real Mantle run**. The runs were recorded, then shown by the replay card as a playback, not live.

## The runs

- **The agent.** Rasa's own `rasa init --engine mantle` finance starter template, on rasa-pro 3.21.0.dev1 in an isolated venv, using OpenAI `gpt-5.2` as the template configures. Its skill is `view_transactions`, with two fictional demo accounts.
- **The RAG run** uses a copy of the same agent with one invented `references/shipping_faq.md`. It was trained; the index holds one document as one chunk.
- **How they were captured.** `scripts/authoring/concepts-mantle-capture.mjs` sends scripted customer turns to the REST channel and reads the tracker through `GET /conversations/{id}/tracker`.
  - It writes a `.cast` from the tracker's own events and timestamps: replies, skill activations, tool calls, memory writes and the tracker's event count.
  - It attributes each memory write to its writer: the model via `set_fields`, or the tool's code. That attribution was checked against the template's `tools.py`, where `context.memory.set("selected_account_label", …)` is in `get_recent_transactions`.
  - It leaves out noise events (stack patches, slot mirrors, MCP mirrors). The raw captures are kept in the stream records.
  - `--from-raw` rebuilds a cast from its capture.
- **Nothing on screen was typed by hand.** One run's quirk was kept: the agent greeted twice in the "skills" run.

| Video | Card | What the real run shows |
|---|---|---|
| 1 memory | 15.5 | The model wrote `selected_account_id` through `set_fields`; the tool wrote `selected_account_label` in code |
| 2 context | 15.5 | The tracker held 33, then 36 events; the follow-up answer came from what the skill had loaded |
| 3 skills | 16.5 | A greeting activated nothing; a transactions request activated `view_transactions` |
| 4 reliable | 17.5 | Asked for "no questions", the agent still asked; `get_recent_transactions` ran only after the account was set |
| 5 RAG | 14.5 | `search_knowledge` answered from the FAQ (5 to 7 business days); on the metal card it found nothing and said "not certain" |
| 6 loop | 13.5 | Session start, activation, tools, memory write and replies, in order |

**What else changed:**
- Each episode gains a `measured` evidence entry, `run`.
- The scope note, the YouTube description and four narration lines no longer say "Mantle was not run".
- The illustrative cards stay labelled as illustrative.
- Planned lengths are now 12:35 to 13:07, under the brief's 14-minute ceiling.

## Checks

- **`make verify`** at `f4590da` in a fresh worktree: exit 0 in 17 s. check-vendor 20 files, 102/102 tests, 924 pages.
- **Content lint** for all six: exit 0. Video 5 keeps its two advisory dense-frame warnings.
- **Every card and step rendered:** 245 frames, 0 overflows. Replays were captured after they finished playing, and ZBS looked at them.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01HN7wmuLNyWdZxUnQWymr35
