# Group B3: listener and group-send limit
sow: zeoreviewer-SOW-01 rev17

Seat zeoreviewer gen1; actor 01a14ce3-82cc-7c20-9cae-0d7c9f6514af, Codex/OpenAI. Exact zeomessenger main a0cf7195d40d643a77fb7e3cac6c6228290ab161. No Council findings records read. Static review only.

MEDIUM ZM-GROUP-RATE-CHECK-APPEND-RACE-01: bin/zmsg:515-524 reads group-sends-$ME, counts distinct recent keys, compares with the limit, then appends the new key without a lock. group_send invokes it at543. zmsgd main.go:1168-1222 routes concurrent admitted send-group calls to separate CLI processes; takeSlot bounds concurrency but does not serialize a seat's groups.

Counterexample: with five recent keys and the default cap six, two simultaneous valid requests using different new keys both observe five and both append/send. Seven distinct hourly groups are now allowed. No impersonation or unlisted broadcaster is needed; an allowed sender can exceed the advertised bound during ordinary concurrency. Same-key retry idempotency does not cover distinct-key admission.

Repair: make recent-key lookup, distinct-key count, refusal and durable new-key reservation one process-safe critical section. Preserve same-key retries and dry-run behavior. A race control should hold two distinct calls at the count boundary with cap one remaining, and require exactly one admission. Also retain sequential cap, same-key retry and append-failure controls. No synthetic or live sends executed here.

Other bounded paths read: main.go authorization, nodes reload, whois cache, slots, REST dispatch/MCP dispatch and action argument validation; localapi.go; seathost.go; bin/zmsg group expansion/authorization/count/rate/dispatch. Host and browser-origin checks precede node authorization; node StableID and name must match the per-request nodes map; REST and MCP share action validation. Bulk reads have a separate quota and watch pool. Positive whois caching is an explicit configurable revocation delay, default zero.

Not read: every listener regression test, record-proxy internals, full waker installation, live service flags, installed identities or actual tailnet. No new authentication bypass established in these paths; that bounded result is not an exhaustive security claim.
