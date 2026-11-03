**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE · **Supersedes:** BRIEF-masterclass-2026-10-22-brief-me-before-i-fly-v1.md

# Masterclass brief, Thu 22 Oct 2026 (13:30 to 16:30 UTC): "Brief me before I fly"

The operator's direction, given at 12:29Z on 2026-10-21. It **SUPERSEDES** the earlier desk-widgets plan (rasa-ops, 12:22Z). The operator's own words are quoted in full below. They are the specification.

## What changed from v1 (the operator, 12:3xZ, verbatim; these OVERRIDE v1 where they differ)

> "instead of the dashboard, we are building a rasa mantle agent that will give us that information and will display the UI via the widget cards through zeocore. I propose we first have the end to end experience and then we disassemble it into step by step didactic session"

> "Remember that this is a class organized by Rasa, so ultimately, it is about showcasing Rasa Mantle as much as possible while staying under the idea of dark software factories"

**Architect reading, binding:**

1. **No separate browser dashboard.** The product is a Rasa Mantle agent. The user talks to it, and its answers carry the information as widget cards defined in zeocore, rendered where Mantle's conversation is shown.
   - zeocore supplies the card contracts (the four components, the upsert and revision rules, provenance and honesty labels) and the payloads.
   - The renderer is the thin client side of Mantle's own channel, kept as small as possible.
   - Whatever Mantle already renders natively is used first: its responses, buttons and voice. Never claim an unsupported Mantle widget feature.
2. **Rasa Mantle is the centre of the class.** It is a Rasa-organised class, so the session shows Mantle doing as much as possible: skills, flows, its MCP imports, its responses, voice, and its own testing and acceptance where it has them.
   - The OpenAI Agents API is the specialist behind one Mantle-imported MCP tool, not the star.
   - The dark software factory is the method used to build and extend the Mantle agent: spec, protected acceptance, factory loop and release gate.
3. **The order of work:** first a complete end-to-end experience that works, rehearsed. Then the session takes it apart into a step-by-step didactic sequence, each step a working increment the audience sees.
   - The pack text is written from the working product, not before it.
   - The v1 timeline stands: the build until 16:00Z, the pack text 16:00 to 17:00Z (the didactic breakdown), the fresh-clone run at 17:00Z, the full rehearsal at 19:00Z, and the 21:00Z cutoff with the frozen-pack fallback.

## The operator's rule on the platform (verbatim)

> "For the masterclass, we are not using zeoconnect, as zeoconnect is not opensource, but we can use zeocore and zeocore handles openai and only needs to have the routing for the widgets UI, anyway, if we want this work to be available in zeoconnect, it must be first implemented in zeocore"

## Architect directives, binding for this build

1. **Platform:**
   - No ZEOconnect anywhere in the masterclass code.
   - OpenAI is reached through **zeocore** (open source), with the OpenAI Agents API (`beta.agents`). The OpenAI Agents SDK (`openai-agents`) is never used.
   - zeocore gains the widget-routing types the dashboard needs: the component registry, the `widget.upsert` event and data references with provenance.
   - Anything later wanted in ZEOconnect is implemented in zeocore first.
2. **Owners:**
   - **rasa-ops:** the pack, the narrative, the feature specification and the acceptance scenarios. The acceptance scenarios are kept apart from the implementation, and rasa-ops is the factory's spec owner.
   - **rasa:** the runnable product in RasaHQ/rasa-community-resources: the briefing service (an MCP interface with start_briefing, get_briefing and revise_briefing), the data adapters, the browser dashboard with the four components, and the Mantle project that imports the MCP tools.
   - **zeocore:** the OpenAI Agents API support and the widget-routing contract in zeocore, released or pinned so that rasa can depend on it today.
   - **dt-proofreader:** the routed delta read of the pack text.
3. **The core story for tomorrow:** flight, weather and the arrival timeline. The market watchlist is the second act, added by a coding agent from a specification inside the factory.
4. **Honesty rules, said aloud in the session:**
   - The widgets are our dashboard's, not a Mantle feature.
   - Any replayed fixture is labelled as replay.
   - A transfer-time assumption is stated as an assumption, never as live traffic.
   - Delayed market data is labelled delayed.
5. **Keys:**
   - No key in a repository, a seat, mail or a file a seat writes.
   - The live mode uses only keys in the facilitator's own environment on the facilitator laptop. The key needs api.agents.read, api.agents.write and api.responses.write.
   - A flight provider with schedules may need its own key. The same rule applies, and its availability must be proven today before the live flight demo is promised.
   - The default demo runs complete and rehearsed on labelled replay data.
6. **The outbound MCP limit:** the Agents API calls MCP tools from OpenAI's side, so a localhost endpoint on the Mac is not reachable by that route. rasa and zeocore choose and state the route before building around it: a reachable authenticated endpoint, function tools inside the session, or the briefing service calling the adapters itself.
7. **Timeline (UTC, today):**
   - 13:30 spec and acceptance locked (rasa-ops);
   - 13:30 to 16:00 build (rasa, zeocore);
   - 16:00 to 17:00 pack text;
   - 17:00 fresh-clone run, offline;
   - 18:00 routed delta to dt-proofreader;
   - 19:00 full rehearsal;
   - 21:00 hard cutoff. If it is not green, the class runs the frozen PASSED pack at 95512574 unchanged.
8. **Prework:** unchanged. The demo runs on the facilitator machine.

## The operator's brief (his text; the only edits: links stripped of their ?utm_source tracking parameter, and dashes and curly quotes written as plain ASCII)

Rod, I would build the masterclass around **a voice-controlled travel briefing that assembles a live dashboard while you talk**. The audience should see a complete product: Mantle handles the conversation, an OpenAI agent investigates the request through MCP tools, and predefined widgets display the results.

The compelling second act is showing how a coding agent adds a new capability to that product from a specification and acceptance scenarios. That connects the user experience to dark software factories.

**The demo: "Brief me before I fly."**

Start with a spoken request:

> "I'm flying from London to New York today on [flight number]. Check my flight, show the weather when I land, and bring up my market watchlist."

The screen progressively fills with three cards:

| Widget | What it shows | Follow-up interaction |
|---|---|---|
| Flight status | Route, scheduled and estimated times, terminal, reported status, source timestamp | "Refresh my flight." |
| Arrival weather | Forecast around arrival time, precipitation, temperature, hourly chart | "Show tomorrow morning instead." |
| Market watchlist | Selected symbols, prices, change, chart, market status and data timestamp | "Compare the first two." |

The spoken answer stays short. The screen carries the detail.

Then demonstrate a more meaningful follow-up:

> "My meeting is at 5 p.m. in Manhattan. Does the updated arrival time leave enough time?"

The agent combines the flight information with an **explicitly stated transfer-time assumption**, asks for missing information, and displays an arrival timeline. Without a transport source, it must not present that assumption as live traffic data.

This is where the OpenAI agent earns its place: resolving a question across sources, identifying missing information, and producing a coherent result. For tomorrow, I would make **flight + weather + arrival timeline the core story**, with market data as the extension that demonstrates the same architecture working in another domain.

**The precise OpenAI architecture**

Your linked documentation now distinguishes three products:

- **Agents API:** OpenAI runs the managed Codex harness and maintains session progress.
- **Agents SDK:** your application runs the agent loop.
- **Responses API:** the lower-level model interface.

For your requested masterclass, use the **Agents API**, through the OpenAI SDK's `beta.agents` interface. We should not quietly replace it with an `openai-agents` SDK demo. [OpenAI API](https://developers.openai.com/api/docs/guides/agents)

"Load the OpenAI Agents API as an MCP" becomes:

> **Expose a task-oriented MCP server whose implementation starts and continues OpenAI Agents API sessions. Connect Mantle to that server.**

That MCP wrapper is something we build. The Agents API's own MCP support operates in the other direction: it lets the OpenAI agent call MCP tools. Both directions are useful here. [OpenAI API](https://developers.openai.com/api/docs/guides/agents-api/tools/mcp)

```mermaid
flowchart TD
    UI["Browser: microphone, conversation, widgets"]
    M["Rasa Mantle"]
    B["Briefing service: MCP interface"]
    O["OpenAI Agents API"]
    D["Flight, weather and market tools"]
    V["Validated dashboard state"]

    UI <-->|"Speech and conversation"| M
    M <-->|"Briefing requests and results"| B
    B <-->|"Sessions and events"| O
    O <-->|"MCP tool calls"| D
    B --> V
    V -->|"Application event stream"| UI
```

Mantle already documents importing remote MCP tools through `integrations.yml` and explicitly allowing them in a skill's `import_tools`. That gives us a documented integration point. [Mantle](https://mantle.rasa.com/concepts/tools)

**Give each layer a clear responsibility**

| Layer | Responsibility |
|---|---|
| Mantle | Conversation, clarification, remembered user choices, skill routing and spoken responses |
| OpenAI agent | Multi-source investigation, tool selection, synthesis and follow-up analysis |
| Briefing service | Session mapping, timeouts, result validation, data provenance and dashboard updates |
| Frontend | Rendering predefined components and sending clicks back as user actions |
| Data adapters | Fetching and normalizing provider data |

Mantle should remain the conversational owner. The specialist receives a bounded task and relevant context; it does not independently start interviewing the user.

For example, the specialist can return `needs_input: flight_date`. Mantle then asks the question naturally and resumes the task.

**The widgets require an explicit implementation**

The important distinction is between **selecting and populating existing widgets** and generating frontend code during a conversation. Your proposed preconfigured widgets are the right approach.

Define a small component registry:

```text
flight_status
weather_hourly
arrival_timeline
market_watchlist
```

The service supplies validated data and the selected component identifier. The browser renders it. Numeric values, timestamps and source labels should come directly from normalized tool results wherever possible.

An illustrative application event (not a built-in OpenAI or Mantle schema) would be:

```json
{
  "type": "widget.upsert",
  "request_id": "briefing-123",
  "widget_id": "arrival-weather",
  "component": "weather_hourly",
  "data_ref": "weather-result-456",
  "revision": 2
}
```

The referenced result holds the actual measurements, location, timezone and provenance. Updating the same `widget_id` changes the existing card rather than adding duplicate cards.

**Do not assume Mantle's Inspector automatically renders these widgets.** The documentation I checked establishes voice, MCP tools and response buttons; it does not establish arbitrary MCP widget rendering. We should build a small browser dashboard and prove the voice/session integration early. Mantle's voice tutorial provides a starting point for speech configuration. [Mantle](https://mantle.rasa.com/concepts/responses)

A practical implementation is a dashboard event stream alongside the conversation channel. Both use the same authenticated application session. That lets cards update while Mantle speaks, without forcing chart data through the language model.

**Keep slow investigations out of the voice turn**

I would expose three task-oriented MCP tools:

| Proposed tool | Purpose |
|---|---|
| `start_briefing` | Start the investigation and return a job identifier promptly |
| `get_briefing` | Return progress, completed results or missing inputs |
| `revise_briefing` | Apply a follow-up to the existing briefing |

The service owns the mapping between the Mantle conversation, briefing job and OpenAI session. The model should not choose another user's session identifier.

While a job runs, the dashboard shows actual progress: "Flight retrieved", "Weather retrieved", "Preparing timeline". Mantle acknowledges the request immediately. Completion reaches the conversation through a tested application integration; the MCP call itself should not be assumed to deliver unsolicited speech later.

The Agents API exposes session events and saved outcomes. A disconnected stream or an idle session is not proof of success, so the wrapper should inspect the turn and tool results before marking a briefing complete. [OpenAI API](https://developers.openai.com/api/docs/guides/agents-api/sessions/events)

**Make the dark-factory element visible and consequential**

Use two connected demonstrations:

1. **The running product:** speak a request, watch real data populate the dashboard, ask a follow-up, and show a provider failure handled cleanly.
2. **The product evolving:** give a coding agent a bounded specification to add the market-watchlist capability, using the established MCP and widget contracts.

For that second act, provide:

- A feature specification and data contract.
- Existing component and adapter examples.
- Acceptance scenarios maintained separately from the implementation.
- A repeatable build and preview command.
- A release gate based on observed behavior.

The evidence of completion is that **the new feature works through Mantle in the browser**. Show the resulting interaction, its data source and the acceptance results.

A particularly good acceptance scenario is:

> "The quote provider returns delayed data. The widget labels it delayed, and the spoken response never calls it real time."

Another:

> "The user changes the destination while the first weather request is running. The old result cannot overwrite the new destination's card."

These connect factory discipline directly to product quality.

**What I would build today, in order**

1. **Prove access and the smallest complete integration.** Make one Agents API request, invoke it through Mantle's MCP connection, and update one browser widget. The documented API prerequisites include `api.agents.read`, `api.agents.write` and `api.responses.write`; verify these before building the presentation around it. [OpenAI API](https://developers.openai.com/api/docs/guides/agents-api/quickstart)
2. **Prove voice and screen share the same session.** Speak a weather request and see the correct card appear. This is the main integration risk.
3. **Add flight data and the arrival timeline.** Verify an actual provider response today. Flight availability and freshness must be established before promising a live flight demo.
4. **Add follow-up updates and partial failures.** Weather should still render if flight lookup fails. Every card should show its source time.
5. **Prepare the factory extension.** Rehearse the market-widget addition from a known baseline, with a working completed checkpoint.
6. **Rehearse with live data and recorded fixtures.** Fixtures should be visibly labelled as replay data. They also make the failure scenarios reproducible.

For the Agents API's outbound MCP calls, remember that service-origin connections must be reachable from OpenAI. A localhost endpoint on the Mac is not reachable by that route; private tools require an appropriate environment connection or a reachable authenticated endpoint. [OpenAI API](https://developers.openai.com/api/docs/guides/agents-api/tools/mcp)

I haven't inspected `/Volumes/AIPEMedia1/code/rodriveracom/veyrax-platform`, so I would treat its adapters, widget registry, event transport and provenance handling as **candidates for reuse**, pending a local inspection, not assume those pieces already exist.

My proposed masterclass framing is:

**"Build a voice-controlled live dashboard with Rasa Mantle and the OpenAI Agents API, and extend it with a dark software factory."**

The audience leaves understanding how conversation, specialist agents, live data and visual interfaces fit together, and how to specify and verify an agent-built extension to a real user experience.
