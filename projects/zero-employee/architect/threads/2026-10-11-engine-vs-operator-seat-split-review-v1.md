# Which projects need an engine seat and an operator seat (review v1)

**Created:** 2026-10-11 · **Status:** RECOMMENDATION, for the operator's ruling · **Author:** the Architect (runtime seat)

**The operator, 2026-10-11:** "just like we are doing it with you of having one seat dedicated on improving you and another seat on running you, we will need exactly the same for ducktyper ... The newsroom is likely something similar ... based on hard bytes and what makes sense, do a review of which of our repos and projects will need this split: 'seat that works on the engine' 'seat that operates the engine'. This is nothing else like the classic 'library producer' vs 'library consumer'."

## The test
A project needs two seats when it has **recurring operating work with its own cadence** that competes with engine work for the same seat's attention. Examples: daily content, desk review rounds, benchmark runs, and episodes. The Architect's own failure is the reference: a seat doing both drops one. A library or service whose "operation" is rare installs needs no split.

## The bytes: origin/main over the last 14 days, as files touched per top-level area (2026-10-11)

| Project | Commits | Engine areas (files) | Operating or content areas (files) | Seats today |
|---|---|---|---|---|
| ducktyper | 123 | packages/comic-primitives 256, packages/cli 59 | content/rigging 364, content/emoji 45 | ducktyper (one) |
| zeobroadcastingstudio | 221 | src/lib 118, src/components 95, server 82 | src/content 1553, public/episodes 69; the separate -assets repo had 1 commit | zbs (one) |
| zeonewsroom | 64 | src/zeo_newsroom 69, tests 51 | none yet; the always-on desk starts with S1 | zeonewsroom (one) |
| profrod-site | 367 | src/diagrams 1275 | public/book-downloads 2417, content/figure-media 1772, content/book 1601, content/researchers 569, content/courses 265 | profrod (one) |
| profrodai-resources | 111 | none | courses 1310, articles 366 | profrod |
| rasa-community | 212 | src/content 208 (site), scripts | docs/internal 38617, editorial/receipts 715 | rasa (one) |
| rasa-community-resources | 255 | none | tutorials 1745, examples ~700 | rasa |
| rasa-community-benchmarks | 25 | scripts/benchmarks 90 | data/benchmarks 4815, archive 21746 | rasa-bench |
| zero-employee (zeo-rt) | 265 | internal/service 179, lifecycle 88, cmd/zeo 83, relay 61 | none in the repo | zeo-rt |
| zeoconnect | 178 | app/connectors 30, tests 108 | supabase/receipts 31 | zeoconnect |
| zeocore | 124 | src/zeo_core 142, tests 57 | none | zeocore |
| zeomessenger | 89 | cmd/zmsgd 46, bin 35 | none | zeomessenger |
| zeoapp | 83 | app/Operator 104 | none (the operator is the human) | zeoapp |
| zeorecorder | 28 | cmd and internal only | none | zeorecorder |
| zeocreator | 20 | src 22, tests 8 | none | zeocreator |
| pomar | 92 merged PRs (GitHub; the local copy is stale) | the manager and the CLI | fleet operation: admissions, host joins, upgrades | pomar, plus pomar-cc, which builds the Claude Code adapter, so it is a second engine seat |
| zeoarchitect | 13 | cmd and internal | the org itself | ruled: split |

## Recommendation

**Split now (operating cadence is real today):**
1. **DuckTyper.** Content is already 409 of 724 files touched in the window, inside the engine repo, by the one seat.
   - Engine seat `ducktyper`: renderer, props, poses, LLMaLS, CLI, scenes as capability.
   - Operator seat `ducktyper-studio`: produces each day's comics, submits them to the newsroom desk, takes the desk's and the Architect's feedback, and amends.
   - The operator seat never edits engine code; it files needs to the engine seat.
2. **Broadcasting Studio.** 1553 content files sit inside the engine repo, while the -assets repo meant for them had one commit.
   - Engine seat `zbs`.
   - Operator seat `zbs-producer`: classes, episodes, post-production, the publish queue.
   - Content moves to the -assets repo it was built for.
3. **profrod.ai.** The masthead's content outweighs its site code about 5 to 1 by files.
   - Masthead seat `profrod`: the editorial line, content, and the profile under D1.
   - `profrod-site` engineering seat: site code, components, the build, the slider and the pages.

**Split when the operation starts:**

4. **Newsroom.** Engine seat `zeonewsroom`. Operator seat `newsroom-desk`, which runs the always-on desk once S1 ships: review rounds, feedback to authors, calibration labels with the operator, and delegation requests. Today all 64 commits are engine work.
5. **rasa.community.** The same shape as profrod: an editor seat for the tutorials and content, and a site seat. rasa-bench already operates the benchmarks. This needs Rasa's agreement, since it is an external tenant.

**No split (library producer with no operating cadence):**
- zeocore, zeocreator, zeorecorder, zeoapp and zeoconnect. For zeoconnect, watch its supabase receipts: if live connection operations grow, revisit.

**One shared operator for the factory, not one per product:**
- zero-employee (runtime), zeomessenger and pomar each have operating work: installs, host joins, upgrades, incidents.
- That work is infrequent, similar across the three, and today falls on the operator by hand.
- One **`factory-ops`** seat could operate all three through their own product verbs: install, check, apply, rollback, join.
- The three engine seats stay as they are.
- This is the operator's "one less manual step" without three more seats.

## Rules for every split
- **The operator seat runs only released versions of the engine, never a checkout.** It files bugs and needs to the engine seat by zmsg, as the runtime Architect does with zeoarchitect.
- **The engine seat ships PRs and releases.** It never does the operating work, such as daily content, desk rounds or episodes.
- **One editorial voice per masthead seat** (the masthead-seat ruling).
- **Each new seat gets a charter in its repo, a mailbox registration and a wake-map line**, in that order, as for zeroemployee and zeoarchitect.

## Order proposed
1. DuckTyper.
2. Broadcasting Studio.
3. profrod.ai.
4. Newsroom, with S1.
5. factory-ops.
6. rasa.community, with Rasa.
