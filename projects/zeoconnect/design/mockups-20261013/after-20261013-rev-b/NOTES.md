# After shots, 2026-10-13, from branch zeoconnect/design-v2 (stacked on #101)

Rendered through the test harness on SQLite with fake providers (no production
session, no real account), at desktop (1280) and phone (390) width, with
chrome-headless-shell, like the "before" set.

- 01 to 14: the same 14 states as before-20261012.
- 20 to 23: the new My connections, Add a connection, a connection's details
  and the named Disconnect confirmation. Their data is the test fixture's
  (Google and Bluesky accounts), not the operator's HubSpot and Kit.
- "Last used" reads "not tracked yet": WEB can't read the Broker's execution
  records, so "never" would be a guess.

## Revision (2026-10-13, after the Architect's review of shot 20)
- Shots 20 to 23 were re-rendered at #102 head 88efbac4: fixture names only
  ("Rasa HQ", ana@example.test); no real person's address appears.
- "Own <organization>" in the first rendering was the test fixture's literal
  organisation name (it contains angle brackets to prove escaping), not a
  template bug; the page escaped it correctly.
- The Google cards have no Reconnect: it shows only for a service that
  connects by key (HubSpot, Kit), to an owner. Fixed in 88efbac4.
