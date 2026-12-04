Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / PROFROD-SOW-265

COUNCIL RULING (2026-10-24T17:15:11Z) on the Architect's question: may the Broker store results of the new read-only Kit operation kit.subscribers.read_page (up to 100 subscribers per page: id, state, dates, ADDRESS, cursor) in its execution records for idempotent replay?
RULING: NO. Results that carry subscriber addresses are TRANSIENT. This matches the operator's principle that the property's Supabase database is the single home of reader data.
R1 NOT STORED: the execution record for kit.subscribers.read_page stores no address and no per-subscriber field (no id, no state, no dates, and no hash of the address either, since a hash of an email is still linkable personal data). It may store: request id, organization, connection, operation and version, time, HTTP status or outcome code, page COUNT, the next-page CURSOR, and a byte length.
R2 REPLAY REFUSED: an idempotent retry of the same request id gets a fixed 'result not retained; issue a new read' outcome, never the old data and never a silent re-fetch under the old id. A new read is a new request id.
R3 NO LEAKS: addresses never appear in logs, errors, traces, metrics labels or alert text. Error paths carry codes only. Responses are streamed or held in memory only for the call, within the existing byte bound.
R4 SCOPE: owner-scoped and read-only on the existing client (route A). No write, export or file anywhere in the Broker.
R5 PROOF IN THE PR (required for the Council's approval):
- (a) a test that executes the operation with fixture addresses and then asserts that the persisted execution record and the log capture contain no '@' and no fixture address;
- (b) a test that the replay of the same id returns the fixed not-retained outcome;
- (c) a schema or allowlist guard (a closed field list for this operation's record) with a mutation killed by an assertion;
- (d) the PR body names the retention as zero.
R6 THE CONSUMER: where the addresses go next (newsroom, then Supabase) is that consumer's own reviewed path. This ruling covers the Broker only.
