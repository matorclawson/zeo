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
