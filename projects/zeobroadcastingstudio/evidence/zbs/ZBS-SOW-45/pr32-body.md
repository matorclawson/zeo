The operator's feedback to an outside creator about a Rasa Mantle video, applied to our six Agent Concepts videos. The operator's framing: these are **not promotional videos**. The viewer comes to learn a concept (agent memory, context, skills and so on), doesn't know Rasa and probably doesn't care. We teach the concept well, use Rasa Mantle as the worked example, and build awareness along the way.

## What changed, per video

| Feedback | Change | Learner-first because |
|---|---|---|
| Have a hook | **Cold open** (0:25): a real Inspector frame that asks the video's question ("Two values in an agent's memory. Who wrote each one?"). The Inspector card later pays it off ("Remember the frame we opened with?"). | It opens on a concrete, visible problem instead of a title card. The product isn't named yet. |
| Show rasa.com when introducing Rasa | Where the worked example starts: **rasa.com**, then the **Rasa Mantle docs page** the code cards come from. Both are captured with the capture toolkit (`captures/rasa-site/browser-site.json`) and drawn in the browser window. | Rasa appears where the example needs it, and the docs page tells viewers where to check every line of code. |
| Call it Rasa Mantle | "Rasa Mantle" wherever the product is named (it is also the docs' own logo). Descriptions lead with Getting Started and rasa.com. | Video titles stay concept-first, for search. |
| More Inspector, shorter chat | Replay cards go from 0:50 to 0:30; the recordings are only 22–28 s. Inspector cards gain a step: "No code needed: talk to the agent, then read what it did", and the narration names who on the team can check what. | The Inspector is the proof of the lesson, not an add-on. |
| Clear CTA | **Try it yourself** before the end card: the Getting Started page, pushing in on `rasa init --engine mantle`, then on "Opens the Inspector". It says a Rasa license key and an LLM key are needed. | A practical next step, placed after the payoff. |

## A bug found on the way (it affects main)
STK Bureau's contextual alternates (`calt`, in all three faces, **mono included**) draw `--e`, `--s` and `->` as arrows. The problem surfaced in the new CTA, where `rasa init --engine` rendered as "rasa init →ngine". Two Office Hours terminals on main also show `--self-test` as "↘lf-test". The fix turns contextual alternates off on every element in the Rasa canvas; it has to go on every element because the `font` shorthand resets the property. Re-rendered and checked: both terminals now show `--self-test`.

The fix also corrects episode 6's framework chapter, which still said Mantle wasn't run for the video.

## Checks
- **Lint:** `content:lint` for all six, against a main baseline, introduced **no findings**; the three pacing warnings on the new cues were fixed. Episode 5's two existing visual warnings are unchanged.
- **Rendering:** every new or changed cue was rendered at every step (73 frames) and looked at. That caught the CTA and ligature problems and episode 2's cold-open caption, all fixed.
- **Not done:** the semantic `episode-review` reviews were **not** re-run, so these episodes are still unreviewed for quality; the older reviews are stale by content hash. Nothing was read aloud against the timings, so the planned durations are estimates.
- **Audience:** the primary audience is unchanged (AI product engineer). No secondary audience was added: the Inspector segment speaks to the engineer's team rather than retargeting the video.

## R-41
`make verify` in a clean worktree at the exact head `2493575`: **exit 0, 17 s**, 107 passing and 0 failing, 955 pages; the U.S. market check passed for 31/31 episodes. The last lines:
```
14:23:02 [build] 955 page(s) built in 4.51s
14:23:02 [build] Complete!
Built dist-server/live.mjs
```
The branch is up to date with main at `1cf74e3`.

Record: ZBS-SOW-45 (records/zbs).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01HN7wmuLNyWdZxUnQWymr35
