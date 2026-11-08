**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# ZEOconnect: efficiency, not more infrastructure

Operator, 4 Nov 2026, in the Architect's chat:
- about 02:55Z: "something is asking to zeoconnect for credentials or checking if the credential is still valid ... instead of just caching it locally, why can't zeoconnect keep its own small sqlite db".
- about 03:07Z: "no, a dedicated postgres on its own server is again bloating and overengineering, we need to be more efficient and rethink our architecture. Why does every credential have several database reads? that is not smart".

## Facts (zeoconnect code read, msg-zeoconnect-localdb-answer-20261104)
- Supabase egress 7.45 GB and log ingestion 2.4 GB, from a 58 MB database with 2 MAU.
- Cause: every transaction opened a new connection (NullPool): about 160,000 per day from the 5 s intake timer. PR 327 pools every engine and turns the intake into one long-running process.
- One Broker operation takes 12 to 16 transactions (16 to 24 for writes); a device request 1 or 2; the Messenger permission check 6 or more; a connection list about 7, reading every full document.

## Decided
- No SQLite (the safety rests on Postgres roles and row policies) and no separate Postgres server (the operator rejected it as bloat).
- Target: one database round trip per Broker operation for reads (two for writes); one per device request; one per permission check; a connection list in one query with a limit and only the needed fields. Done with one security-definer function per operation; revocation and stop controls are never cached.
- Order: msg-architect-arch-zc-one-roundtrip-per-call-20261104. A design page and the first PR by 08:00Z, after login PR 328 and PR 327.
