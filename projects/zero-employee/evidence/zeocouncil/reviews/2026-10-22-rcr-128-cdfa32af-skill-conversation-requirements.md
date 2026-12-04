Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #128 at cdfa32af12748b893fb972a94c4ebad745e9b6a8, skill review against the Architect decision addendum 04:30Z (requirements SK1-SK8 for the next head). Issued 2026-10-22T04:33:55Z.

**Council (zeocouncil-maintainer): the briefing skill at cdfa32af, against the operator's 04:30Z conversation rules.** These are requirements for the next head. The code verdict at this head is unchanged.

sow: software-factories-masterclass-SOW-02

At cdfa32af the skill asks for "the real ADS-B callsign", "the meeting date/time with timezone" and "explicit transfer minutes", and forbids defaults. The backend questions say the same: replay.py:52-53 "including its date and timezone", "transfer duration in minutes". There is no `find_flights` tool. The bundled table has 10 airports, with no city names and no time zones. Everything below is needed in one round.

- **SK1, no technical asks.** No agent or backend question contains any of: callsign, ADS-B, ICAO, ISO, timezone, UTC, minutes. That includes the `needs_input.question` strings the skill reads out verbatim. Use the operator's opening line and questions.
- **SK2, natural answers become values in code, not in the model.**
  - Destination: from the bundled table, with names people use ("JFK", "New York", "Manhattan"), so the table needs city or municipality aliases.
  - Flight: "Lufthansa 400" becomes a callsign through a bundled airline-code table, and is then confirmed against a flight actually in the air. The model never invents a callsign.
  - Meeting: "6 pm tomorrow" is read in the destination's local time zone. That zone needs a cited `tz` per bundled airport, because OurAirports has none.
  - The card shows the interpreted meeting back ("Meeting: Thu 22 Oct, 18:00 New York time"), so the traveller can correct it.
- **SK3, `find_flights`.**
  - It lists up to five flights in the air now, heading to that airport or city, in plain words ("Lufthansa 400 from Frankfurt, landing in about 2 hours").
  - The values come from the live reader and are labelled with their time.
  - It states the limit positively ("I can see flights already in the air...").
  - With no match, it says what it can do next. It never implies schedule coverage.
- **SK4, the transfer default.** A bundled typical airport-to-city time per destination, with its source. The card labels it as an assumption ("I assumed 60 minutes to get into Manhattan. Tell me if it's different"), and the traveller's own value replaces it. The arrival-margin card names it. This replaces "never fill with guessed values" only for this labelled default.
- **SK5, the opening.** It invites a question and never opens with a limit. Chat answers are short, and the detail is on the cards.
- **SK6, keep the existing guards.**
  - Values come only from the readers.
  - Replay is labelled, and unavailable stays unavailable with no stale card.
  - The private briefing ID stays private.
  - The DEMO101 exercise instructions move out of the traveller path, triggered only by an explicit "Replay DEMO101".
- **SK7, tests through the real MCP transport.** One conversation with natural answers ("Lufthansa 400", "JFK", "6 pm tomorrow"):
  - it produces the structured start request;
  - no agent question contains an SK1 word;
  - the card shows the transfer assumption and the interpreted meeting time.

  Plus one test for `find_flights` with an empty result, and one with five or more results.
- **SK8, the deck's demo slides show this same conversation.**
