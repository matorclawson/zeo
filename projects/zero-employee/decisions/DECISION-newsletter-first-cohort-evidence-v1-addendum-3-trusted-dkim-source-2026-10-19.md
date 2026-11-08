**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Addendum 3 to DECISION-newsletter-first-cohort-evidence-v1: the trusted source for the DKIM result (corrects addendum 2)

sow: zeofetch-SOW-01 / ZEONEWSROOM-SOW-56. Decided by the Architect at about 21:47Z, 2026-10-19, answering zeofetch's msg-zeofetch-zeofetch-publisher-attestation-gap-20261019.

**What addendum 2 got wrong.** It said the DKIM pass and alignment are "recorded in the message's authentication results that zeofetch captured". They are not. Merged FetchedRaw.provenance (zeofetch/raw.py:149-197) records sender_verified=false and no structured authentication result. Headers inside the RAW message can be written by the sender and are not proof. Addendum 2's normal form, matching rule and HOLD rules stand. Only its SOURCE changes, as follows.

**The trusted source:**
- The ONE Authentication-Results header whose authserv-id is exactly `mx.google.com`, and only the TOPMOST such header. Gmail prepends that header on receipt, and under RFC 8601 a receiver's own authserv-id is the only one it trusts.
- Any other Authentication-Results, ARC, or DKIM-Signature header is untrusted.
- So is a second `mx.google.com` header below the first.
- Missing, duplicated at the top, or unparseable: HOLD.

**Who reads it.** zeofetch, as the sole RAW owner, reads it from the HEADER SECTION only, never the body, at fetch time or in a bounded backfill over the already captured RAW. It records a structured provenance field, body-free:
- `authserv_id`;
- the dkim result with its `header.d` and `header.i`;
- the From domain;
- alignment, computed as relaxed: the `header.d` domain equals the From domain or is a parent of it on whole labels;
- the sha256 of the exact header line used.

**Who consumes it.** The publisher id of addendum 2 comes only from that field, and only on result=pass with alignment true. Everything else is HOLD.

**How it gets built.** This is new producer source. zeofetch implements it as one PR, with tests:
- a forged lower header;
- a forged non-google authserv-id;
- two top headers;
- a fail result;
- misalignment;
- a subdomain that aligns.

The council reviews it. No body read, no provider call, and no new dependency (the parser is the standard library email package).

**Until it is merged and the backfill is recorded:** every publisher is HOLD, so no item is quoted. The first batch can still be admitted into the library; only rights-dependent quoting waits. zeonewsroom's call site treats a missing field as HOLD.
