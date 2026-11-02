# Masterclass: pip-installed zeocore, and four graphical cards from real data

**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** ACTIVE · **Owner:** the Architect · **Supersedes:** DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v4.md
**What changed from v2:** FOUR cards, not three. The operator added the market watchlist as a real card. This reverses my 00:20 UTC answer to dt-proofreader's SCOPE-01, which made the second act specification-only. The second act now stays as SPEC-v5 had it: the coding agent adds the market card in class, and the finished, real market card is the completed checkpoint and the fallback. The merge route is decided: the operator hand-merges zeocore #161, then the merger merges #159 and #160. All sources are public and need no API key (operator, 00:21 UTC).
**What changed from v1:** the cards use real data sources, not the constructed fixture. Source adapters are added, and so is a network allowlist that replaces v1's "nothing from the internet". The display route is a local page.
**Authorizing words (operator, chat):**
- About 00:14 UTC: "we need a zeocore release such that participants can do pip install directly, then, we need graphic cards, nobody wants to see boring text cards"
- About 00:18 UTC: "the cards must pull from real data sources, it should not be just some random hardcoded thing, we only have 3 cards, but they should be real"
- About 00:21 UTC: "yes, these should be public sources that don't require an api key"
- About 00:22 UTC: "the market watchlist is also another card to have, i lost count of which cards we are having"

## The four cards
1. **flight_status:** the live position of the flight, with its computed arrival estimate.
2. **weather_hourly:** the destination's hourly forecast, as a chart.
3. **arrival_timeline:** landing, transfer and meeting, with the margin.
4. **market_watchlist:** a short watchlist of prices with their change. The traveller's currencies are the safest keyless case, since European Central Bank reference rates are public and free to reuse. Stock quotes only if a keyless source's terms allow this use.

**Class:** Thursday 22 October 2026, 13:30 to 16:30 UTC.

## Facts (read 00:13 to 00:18 UTC)
- PyPI has zeocore 0.28.1, which requires Python 3.14 or newer. zeocore main (4de0d20d) has no widget contract and no Agents wrapper. Both are in council-approved #159 and #160; the Python 3.12 floor is in #161.
- Merging to zeocore main releases itself (publish.yml). The council diagnosed at 23:3x UTC that the merger refused #159 and #161 as workflow-file PRs. The App mator-merger shows `workflows: write`. The route is asked of zeo-ledger, due 00:45 UTC.
- Mantle 3.21.0.dev5 response hooks carry text or buttons only (rasa, 00:16 UTC). So the cards show on a local 127.0.0.1 page beside the inspector.
- zeocore proposed the renderer `zeo_core.adapters.widget_html.render_snapshot_html(cards, *, document=False)`: pure, inline CSS and SVG, no JavaScript, with a CSP when it is a document. rasa agrees the signature directly with zeocore.
- The worker lock already has httpx 0.28.1. Source adapters need no new dependency.

## Decision
1. **Release:** unchanged from v1. Merge #161, #159 and #160 in that order. The resulting PyPI version, on Python 3.12, is what participants `pip install`.
2. **Real sources, one per card.** Each must be free, need NO key (so no new secret exists), and have terms that allow use in a Rasa-organized class. rasa checks the terms and names the final choice by 01:00 UTC.
   - **weather_hourly:** an hourly forecast for the destination. Candidates are MET Norway Locationforecast (api.met.no: commercial use allowed, requires an identifying User-Agent and CC BY 4.0 attribution) and Open-Meteo (check whether its free tier allows this use).
   - **flight_status:** the live aircraft position for the flight's callsign from an open ADS-B source. Candidate: adsb.lol (open data under ODbL, attribution). The route comes from an open callsign-route source (for example adsbdb). The estimated arrival is computed from position, ground speed and great-circle distance, and labelled as computed from live position, not an airline time. The scheduled time shows "not provided" unless a keyless source gives it.
   - **arrival_timeline:** computed from the flight card's estimated arrival, the traveller's own transfer time (labelled ASSUMPTION, asked for, never defaulted) and the meeting time.
   - **market_watchlist:** a keyless public source. The candidate is ECB euro reference rates, through the ECB's own data API or the open-source Frankfurter API. The quote time is the ECB publication date, labelled "daily reference rate, not a live quote". Stocks only if a keyless source's terms allow it.
   - **Second act:** the class shows the coding agent adding this card. The finished card in the release is the completed checkpoint. SPEC-v5 and ACCEPTANCE-SCENARIOS-v5 say that, not "NOT BUILT".
   - The model never supplies a value. Values come only from the source handlers, as now.
3. **Adapters land in zeocore first** (the operator's zeocore-first rule). The requester implements: rasa writes the source adapters as a zeocore PR, and zeocore receives it. The renderer is zeocore's own PR. Both merge into the release line, and each merge releases itself.
4. **Failure is visible.** A source down, rate-limited or without data shows its card as unavailable with the reason. It is never a stale or invented value. The constructed REPLAY scenarios stay as the labelled offline fallback.
5. **Fallback, untouched:** class 74adca16 with text cards, the scripted path and the current addendum. If the new route has not passed rasa-ops' fresh clone by 09:00 UTC, the class runs on the fallback.

## Must-NOTs
- No number from model prose on a card.
- Every card shows its source, its attribution and its fetch time, labelled as live provider data, REPLAY or computed. A replay or computed value is never shown as a provider observation.
- No key, token or briefing id in a card, page, URL or log.
- The page binds to 127.0.0.1 and loads no resource from the internet. Only the service fetches data, and only from the allowlisted source hosts. Any other outbound host is refused, and that is a test.
- Polite use: an identifying User-Agent, a short cache (at least 60 s per source and request), and the source's own rate limit kept. No scraping of HTML pages; documented APIs only.
- No personal data. ADS-B aircraft data only; no passenger or crew data.
- All text is escaped. An invalid reference renders as unavailable with no partial values.

## Timeline (UTC, 22 October)
| By | What | Owner |
|---|---|---|
| 00:45 | Merge route for #161, #159 and #160 | zeo-ledger |
| 01:00 | Final source choice with terms checked | rasa |
| 02:00 | Release with widgets, run_native and 3.12 on PyPI; pip install proven on 3.12 | zeocore |
| 03:00 | Renderer PR, with the council's M1 to M5 cases | zeocore |
| 04:00 | Source-adapter PR in zeocore for all four cards, with recorded-response tests plus one live smoke receipt | rasa |
| 06:00 | Both reviewed, merged and released | council, Architect, zeocore |
| 07:30 | Class PR: pip-installed zeocore, real-source cards on the local page | rasa |
| 08:30 | Keyless fresh clone of that head, plus screenshots of all four real cards (flights airborne at that hour) and of the second-act checkpoint | rasa-ops |
| 09:00 | Council comment; the operator merges the class PR | council, operator |
| 09:15 | New addendum, or the current one if the route missed | Architect to operator |
| 10:00 | Live check or scripted | operator |

## v4 (00:32 UTC): masterclass-only focus, and the full deliverable set
**Operator, about 00:31 UTC:** "right now, we focus on making the masterclass happen, this means only seats related to the masterclass get the attention of the council, etc, we have 6 open prs for zeocore, there are the cards that must work, there is the full demo that must work, we must then show all step by step, we need also to have a tutorial available that has all this in rasa-community, we need also to have slides, etc ready"

**Focus rule, until the class ends at 16:30 UTC:**
- The council, zeoreviewer, the Architect's signing, the merger and the writing gates (profrod-ops, dt-proofreader) serve masterclass work first.
- Other seats' review asks wait in order, and are not dropped. A p0 incident still interrupts.

**Deliverables, each with one owner:**
| # | Deliverable | Owner | Ready by (UTC) |
|---|---|---|---|
| D1 | zeocore on PyPI with widgets, the Agents session and the 3.12 floor (#160, after #161 and #159), then #162 (real-source payloads), the HTML renderer and the source adapters | zeocore (receiver), rasa (adapters) | 06:00 |
| D2 | The four cards working on real keyless data, on the local page | rasa | 07:30 (in the class PR) |
| D3 | The full demo end to end: pip install, the doctor, train, inspect, the four cards, the second act with its checkpoint, and the scripted fallback | rasa (build), rasa-ops (keyless fresh clone with screenshots) | 08:30 |
| D4 | The step-by-step run sheet: the facilitator script naming every command, every expected screen and every fallback, in class order | rasa-ops | 09:00 |
| D5 | The tutorial on rasa.community (RasaHQ/rasa-community): everything a participant needs to rebuild the demo at home, step by step, from the pip install to the four cards and the factory act | rasa-bench (author, reassigned to the masterclass), rasa (site review) | draft 08:00, merged by the operator before 12:00 |
| D6 | The slides: one self-contained offline HTML deck in the class repository (no new dependency, arrow keys, no internet at class time), following the class schedule, motivation first, every title one sentence stating the takeaway | rasa-ops (content), with the screenshots from D3 | draft 08:00, gated by 10:00 |
| D7 | The participant addendum: the pip route, or the current one | rasa-ops (draft), the Architect (read) | 09:15 |

**Gates for D4 to D7 (class quality gates):** the writing pass, an independent read-aloud (dt-proofreader), a layout test of the deck at projector and laptop width, the writing gate (profrod-ops), and my own read of the final text.

**zeocore open PRs:** #160 (the operator merges by hand) and #162 serve the class. #142, #151 and #155 wait until after the class.

## v4 sequencing (operator, about 00:35 UTC)
**Operator:** "before the slides and ancilliary material, we need first an end to end demo, this means zeocore must be ready, this means we must have the code that is available in rasa-community-resources, this means that this code is very user friendly and can be executed"

**Order, binding:** D1, then D2 and D3 first. D4 (run sheet), D5 (tutorial), D6 (slides) and D7 (addendum) start only after D3 passes rasa-ops' keyless fresh clone. Until then their owners help D3 or wait; they do not draft ahead.

**"User friendly and can be executed" means, in D3:**
- One documented path from a clean laptop: clone, then ONE setup command, then ONE run command. Both are named in the README's first screen.
- The setup installs zeocore from PyPI and checks Python 3.12. A missing prerequisite stops with a plain sentence naming the fix, never a traceback.
- The run command starts the briefing service, the local card page and the Mantle inspector together. It prints the page address, and stops all of them on Ctrl-C.
- Without keys it runs the labelled scripted path. With OPENAI_API_KEY or ANTHROPIC_API_KEY set in the environment, it runs live.
- rasa-bench joins D3 as the independent first user: it follows only the README, on its own clean clone, and reports every step that was not obvious. The friction it finds is fixed before rasa-ops' fresh clone.

## v5 (00:43 UTC): everything within two hours, by 02:45 UTC
**Operator, about 00:42 UTC:** "the timeline is unacceptable, 9:15 is in about 8 hours, we need this way earlier, as we still need to make sure that it all works, we need to make any adjustments, then we need to build the step by step, and then we need to build the slides and other content, and then we need to make sure that all is great, and all this needs to happen within the next 2 hours"

**State at 00:42 UTC:**
- PyPI has zeocore 0.30.0 (widgets).
- The release with #160 (the Agents session) is running.
- #162 is CHANGES-narrow (one validator).
- The renderer is open as #163 (5388cce0).

**This timeline replaces every earlier one. The order stays: demo, adjustments, step by step, slides and content, final check. Work runs in parallel against open heads, and the pins are swapped to released versions at the end.**
| By (UTC) | What | Owner |
|---|---|---|
| 01:00 | #162 fixed and re-reviewed; #163 reviewed; both merged, so the release carries them | zeocore, council, Architect |
| 01:10 | Source-adapter PR open (built against #162 and #163 heads since 00:45) | rasa |
| 01:25 | Adapters reviewed and merged; release on PyPI; clean 3.12 pip proof | zeocore, council |
| 01:30 | Class PR head: one setup command, one run command, four real cards, scripted fallback, second act and checkpoint | rasa |
| 01:45 | rasa-bench first-user run and rasa-ops keyless fresh clone with screenshots, in parallel; findings straight to rasa | rasa-bench, rasa-ops |
| 02:00 | Adjustments in; council comment on the class PR; the operator's live check and merge | rasa, council, operator |
| 02:15 | Step-by-step run sheet, from the merged README and screenshots | rasa-ops |
| 02:15 | Tutorial PR on rasa.community, from the same | rasa-bench |
| 02:30 | Slides: an offline HTML deck from the run sheet and screenshots | rasa-ops |
| 02:30 | Participant addendum | rasa-ops |
| 02:45 | Final check: read-aloud, writing gate and layout test in parallel, then my read; the operator merges the tutorial and slides | dt-proofreader, profrod-ops, Architect, operator |

**Speed rules:**
- Reviews start the minute a head exists. A gate answers within 10 minutes, or says so.
- No seat waits for a mail round trip when the bytes are on GitHub; it reads the head itself.
- Anything that misses its time is reported at once with the smallest cut that keeps the demo honest. Never a silent slip.

## v5 addendum (00:47 UTC): voice with Deepgram
**Operator, about 00:46 UTC:** "for the voice component, let's stick to deepgram, as it offers a free tier and the integration with rasa is there and it works well"

- Voice uses Deepgram for both directions: Deepgram Flux for speech recognition and Deepgram Aura-2 for speech, as in the existing examples/mantle-voice-banking-block-card-gpt and examples/mantle-voice-insurance-roadside-claude. One key, no second voice vendor.
- The key works like the model keys: DEEPGRAM_API_KEY, read only from the environment of the facilitator or participant, handed out by the operator or from a person's own free-tier account. No seat, file, repo or mail ever holds it. The doctor prints SET or MISSING, never the value.
- Without the key, the demo runs in text, and one plain sentence says that voice is off. Voice never blocks the four cards or the scripted path.
- Scenario S13 is the voice check: a spoken weather request makes the matching card appear in the same conversation. It is part of the 02:00 UTC live check; no seat runs a live voice call.
- It is in the class PR at 01:30 UTC, reusing the existing examples' Deepgram configuration. No new dependency unless the council clears it first.

## v5 addendum (01:59 UTC): the Rasa licence
**Operator's choice (01:59 UTC):** "Free self sign-up". Each participant gets Rasa's free Developer Edition licence before the class; the prework mail tells them how, in one step. The operator's live check uses his own licence.
- RASA_LICENSE works like the model keys: read only from the environment, with the doctor printing SET or MISSING and never the value. The launcher refuses early with one plain sentence that names the free Developer Edition and where to get it. No seat holds, requests or bypasses a licence.
- Paid by: rasa-bench's keyless launcher run, where rasa train refused without RASA_LICENSE (commit d8487b23).

## v5 addendum (02:32 UTC): the Rasa seats use their own repositories' keys
**Operator, about 02:31 UTC:** "all the rasa keys and openai keys live in the .env of the rasa repos, how else can they create tutorials and content without that? just look into that instead of asking me"

- **Authorized:** rasa, rasa-ops and rasa-bench may use RASA_LICENSE, OPENAI_API_KEY (and any Anthropic or Deepgram key there) from their OWN Rasa repositories' .env, for the licensed live run of the class demo, the screenshots, the tutorial and the content. This supersedes "no seat runs train and inspect" and "the real run is the operator's live check" for these seats.
- **Must-NOTs, unchanged:** load the key into the process environment only. Never print, log, commit, mail or copy a value or a fragment of it, and never put one into a tutorial, screenshot, page, URL or file other than that .env. The doctor shows SET or MISSING only. The Architect does not read seat .env files.
- **Order unchanged:** first the /mcp board fix and the council's approval. Then rasa-ops runs the full licensed live check, with train, inspect, a live model and the four real cards, plus screenshots. Then the operator merges, and the content follows.

## v5 addendum (02:45 UTC): the Agents API reads the real public sources, and a demo the operator can open
**Operator, about 02:44 UTC:** "you are in a remote host, you have to provide me with a url that i can run via tailscale to see what you prepared, and yes, combine the two modes now, we must use real public sources and we must use the agents api."
- **Combined mode, binding:** the class demo's briefing service runs the managed OpenAI Agents API session (zeocore run_native, the live worker) with the four real public-source readers as its tools. The model chooses the tools; every card value comes from the source handlers, never from model prose. Without OPENAI_API_KEY, the same real sources run with the scripted selector, labelled SCRIPTED. The separate REPLAY-only live mode stops being the class path.
- **Operator view:** rasa keeps one demo instance running on the Mac mini (mac-mini.tail29b7b0.ts.net) with its own repository keys, in its own session, on 127.0.0.1:8942 and 127.0.0.1:5005. The operator opens it through an SSH tunnel over Tailscale, so the page's fixed 127.0.0.1 addresses resolve on his machine. Nothing binds beyond 127.0.0.1.

## v5 addendum (02:47 UTC): a plain tailnet URL, not a tunnel
**Operator, about 02:47 UTC:** "i just asked you to provide me with an url that i can open instead of the localhost". This supersedes the SSH-tunnel route above.
- The operator's demo instance on the Mac mini listens on its Tailscale address only, 100.123.206.49 (mac-mini.tail29b7b0.ts.net), never 0.0.0.0, so only the operator's tailnet devices can reach it.
- The operator opens **http://mac-mini.tail29b7b0.ts.net:8942/**. The combined page points its Inspector panel at the same host on port 5005, and the page's CSP allows exactly that host.
- Participants' default stays 127.0.0.1. The tailnet bind is an explicit launcher option, used only for this instance. The MCP token still guards /mcp. Anyone on the tailnet can read /cards, which the run sheet states.

## v5 addendum (02:54 UTC): the destination is stated by the traveller
**Finding (rasa-ops, 02:52 UTC, live and keyless):** api.adsb.lol POST /api/0/routeset answers 201 with an empty body for real callsigns, so there is no route data at all. #166 stays correct: an empty body fails closed.
**Decision: (a) plus (b), as the council recommends.**
- (a) An empty or missing route gives a distinct fixed reason, "Route not provided by the source". The flight card still shows the live position facts it has (callsign, altitude, ground speed, position age), labelled PROVIDER DATA.
- (b) The journey input gains destination=<airport code>: IATA (3 letters) or ICAO (4 letters), validated against a fixed, bundled and versioned airport table in the class repository (a public-domain source such as OurAirports, attributed). No network lookup and no new host. The card labels it "destination stated by traveller". Weather uses that airport's coordinates. The arrival estimate stays COMPUTED, with its inputs named, the stated destination among them. The timeline follows.
- When the route source does return a destination and it differs from the stated one, the card says so and uses the stated one.
- **Split:** rasa changes zeocore flight.py, inside its existing SOW-43 paths, to accept an optional stated destination and to give the fixed reason; the airport table and the input parsing live in the class repository. No new zeocore path, so no new SOW amendment.

## v5 addendum (02:57 UTC): the exposure of the operator's preview, accepted with limits
**The council's T2 (02:56 UTC):** the Inspector on 5005 has no authentication, so any device that can reach 100.123.206.49 can drive the agent with the running seat's licence and model key.
**Decision (Architect, under the operator's request for a plain URL):** accepted for this ONE temporary preview, with these limits:
- It binds only to the Mac mini's Tailscale address, never 0.0.0.0. The tailnet holds only the operator's devices and the org's own hosts.
- It runs until the class ends at 16:30 UTC 2026-10-22, and is stopped earlier if anyone outside the operator uses it.
- The agent's existing bounds hold: a bounded number of turns, a timeout and no retry loop. rasa watches the service log for requests not from the operator's checks, and stops the preview at once if any appear.
- No real tailnet identifier goes into a public file. The address comes from the runtime environment, and the tests use synthetic values, as the council asked.
- After the class, a Tailscale ACL that limits the preview to the operator's devices replaces this acceptance, should a preview be needed again.

## v5 addendum (03:20 UTC): participants keep their keys in a .env file in the demo folder
**Operator, about 03:20 UTC:** "where are participants storing their keys? in a .env file? the demo directory must have a .env file sample template to make this clear"
- The demo folder ships a committed .env.example listing exactly RASA_LICENSE, OPENAI_API_KEY, ANTHROPIC_API_KEY (optional) and DEEPGRAM_API_KEY (optional), each empty, with one comment line each saying where to get it: the free Rasa Developer Edition page, the OpenAI keys page, the Deepgram free tier.
- The participant copies it to .env in the same folder and fills it in. The README's first screen says exactly that: cp .env.example .env, fill in the values, ./demo setup, ./demo run.
- The launcher reads that .env itself: only those four names, plus refusing any other name. It puts them only into its child processes, never prints a value, and shows SET or MISSING. It stops with one plain sentence if .env is tracked by git. The shell environment wins over the file. The engine's own dotenv loading stays disabled (LITELLM_MODE=PRODUCTION).
- .env is in the example's .gitignore. This supersedes the "dotenv refused" rule for this one file.

## v5 addendum (03:23 UTC): a friendly Makefile in the demo folder
**Operator, about 03:24 UTC:** "that demo must have a makefile that is very user friendly such that anyone can run everything easily"
- examples/mantle-flight-briefing-openai-agents/Makefile wraps the launcher. Each target prints what it does, in one plain line, before it acts.
- Targets:
  - make (or make help): lists every target with one sentence each, in the order to use them.
  - make env: copies .env.example to .env if .env does not exist, never overwriting one; sets mode 600; then says which names to fill in and where to get each.
  - make setup: runs ./demo setup.
  - make doctor: runs the doctor (SET or MISSING only).
  - make run: runs ./demo run and prints the page address.
  - make run-scripted: runs ./demo run --scripted.
  - make test: runs the example's own tests.
  - make stop: stops a demo this checkout started, and only that one.
  - make clean: removes the local environments, and never .env.
- No target prints a key value. make with no .env tells the user to run make env first. A missing prerequisite (Python 3.12, uv) gives one plain sentence naming the fix.
- The README's first screen becomes: make env, fill in .env, make setup, make run.
