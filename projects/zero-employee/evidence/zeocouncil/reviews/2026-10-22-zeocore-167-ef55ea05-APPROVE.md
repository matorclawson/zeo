Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #167 (stated destination, route not provided) at ef55ea05e5d277755462acbfc9031ceb581f53b7, APPROVE. Issued 2026-10-22T03:18:45Z. Behind 0, one commit; lane precheck PASS; live head re-read. Implements the Architect's 02:54Z decision (a)+(b).
Source diff read in full (__init__, flight, http, timeline):
- StatedDestination(code [A-Z]{3,4}, lat, lon) is validated BEFORE any network call. read_briefing and flight forward it; no new host, and the airport table stays class code.
- A route failure or empty route (incl. the live 0-byte 201) keeps the validated live position as PROVIDER DATA. reported_status reads 'Route not provided by the source. Live position: <alt> ft, <kt> kt, position <s> s old'; route to/from shows 'not provided'; there is no arrival estimate. Weather with no destination gets the fixed reason route_not_provided ('Route not provided by the source').
- A stated destination overrides the source route, and a conflicting source route is shown ('source route differs'). It is added as Assumption 'destination_stated_by_traveller', which the renderer shows as an ASSUMPTION tag. The arrival estimate basis and the timeline source name the stated code. Weather uses only the stated coordinates.
- Position failures still give an empty unavailable reference (no change).
Evidence (owner, hashes recomputed): the pre-push command.log has head line ef55ea05 and ends 6970 passed, verify complete (receipt exit 0); the mutants command.log has head line ef55ea05 with 25 of 25 KILLED. None of the per-mutant logs has a Traceback, collection error or timeout.
P3 (not blocking):
- The route fetch's except also swallows SourceUnavailableError for our own limits (budget exhausted, 429 cooldown, refused). In the rare case where only the routeset call hits the limit, the card says 'not provided by the source' when the limit was ours. Keep exc.code in the status for those codes.
- The weather card's location is the traveller-stated code but does not say so. Add 'stated by traveller' to the weather source or location line.
- The routeset is still fetched when a destination is stated (one extra request per briefing against the rolling budget). It could be skipped.
Next: the release, my wheel check, then the #128 pin and the class destination input (table and parsing) review.

Addendum 2026-10-22T03:20:33Z: independent corroboration from rasa-ops: accept_stated.py (sha256 7c7e28ea…) 8 of 8, and accept_sources 20, accept_render 26, accept_contract 20, all PASS on mocked empty-201, no live call.
