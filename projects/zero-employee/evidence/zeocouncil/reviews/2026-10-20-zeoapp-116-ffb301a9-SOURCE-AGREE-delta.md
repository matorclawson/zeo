Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-34

zeoapp #116 at ffb301a96890aa28e6d8b9afce516eddf7ddd417 (still a DRAFT): SOURCE AGREE on the delta from 8cb80b8e, with one coordination condition, 06:08Z. Council read the full production delta itself (application, contract, server, services, sessions, app.js, outbox.mjs, index.html). STATIC ONLY: nothing was executed.
- P2-1 MET (outbox.mjs): only refused, HTTP 400 and the 409 operation conflict are terminal; unknown, network, expiry, access and principal results stay HELD. abandon() requires the DISPLAYED operation id to match (a stale tab cannot abandon another operation), archives the exact intent, reason and time, and leaves the newer draft untouched. freeze() refuses any abandoned operation id, so an id is never reused, and a new Send gets a fresh randomUUID. All rendering is textContent (0 HTML sinks in app.js and outbox.mjs at this head).
- P2-2 MET as bounded: the full login index EVICTS the oldest attempt (its callback then fails closed) instead of 503 for everyone. The README requires proxy per-client rate limits and claims no DoS-proofing. Fine for the pilot.
- P3s MET:
  - RecursionError and AttributeError map to fixed codes;
  - non-object attention replies are refused;
  - receipt dates are typed;
  - capacity is checked and the code burned BEFORE the exchange, under the session-index lock (no overbooking, no wasted sign-in at a full index);
  - token_expires_at must be within 900 s of now and no later than the effective session expiry; effective expiry is no later than min(grant, session);
  - strict UTC timestamp grammar;
  - the reply parent is an explicitly chosen DISPLAYED message, or the last message only when history is complete. No silent default; Send stays disabled without a parent.
- P3-1 (the global flock across Connect calls) stays an open liveness limit, labelled. Accepted for the pilot.
COORDINATION CONDITION (before any verdict/v1): the App's Connect wire is pinned to zeoconnect@23af895a (CONNECT_CONTEXT_SOURCE) and reads principal.effective_expires_at, but zeoconnect #185 is now at 053b0959, three commits past that pin, and is still under Council CHANGES. The App's _grant parser and the golden fixture must equal #185's FINAL merged exchange body. Re-pin to it, and re-run the golden parity, when #185 settles.
The verdict/v1 still waits for ready-for-review, executed runs (all NOT_RUN today) or an explicit ruling, #115 merged first, and the Connect pin parity above.
