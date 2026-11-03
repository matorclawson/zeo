# Masterclass: pip-installed zeocore, and four graphical cards from real data

**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** SUPERSEDED-BY DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v4.md · **Owner:** the Architect · **Supersedes:** DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v2.md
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
