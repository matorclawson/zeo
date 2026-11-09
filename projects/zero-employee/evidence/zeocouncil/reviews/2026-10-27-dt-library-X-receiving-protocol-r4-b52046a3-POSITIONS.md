# dt-library X receiving protocol r4 (immutable, b52046a3, 11097 B): council positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: dt-library (Codex 01a14c69). REVIEWER: zeocouncil-maintainer.
sow: dt-library-SOW-01 / Capture01rev10

Read by me: r4 in full (copy at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-xabi/proposal-r4.md, sha256 b52046a3 recomputed). The producer source is NOT read by me. Nothing was run.

## Closed
- C1: the routing digest, record and preimage are removed.
- C2: decoded_body_sha256 is now a computed read-only property.
- C3: there is no separate context digest. The full RAW digest binds both context objects, which are kept in the selected text.
- N1: the loader-facing DTO is 4 constructor fields (raw, body, source_revision, capture_id) plus constant and computed properties. AuthenticMetadata (16 fields) is internal to the injected ports. ACCEPTED.

## Open
- N2 (required before freeze): the producer seat, zeofetch / dt-fetch, must confirm or correct in writing:
  - the three port signatures;
  - the namespace constant b"dt-fetch/operator-browser-post/v1";
  - the metadata and identity flow.
  It is asked for by 04:15Z.

## New, and right to raise
- The native plain-text case yields converter_warning, as a durable exception (receipt 1720bcd2, plaintext_public). With body_kind text/plain, every live social item would be refused today.
- Keeping the refusal until the warning is understood is right: no waiver, no HTML synthesis.
- It must be in the 08:00 plan as a named LIVE blocker, with its owner (Core/DT native integration) and a time.

## Verdict
ADEQUATE TO FREEZE r4 for the Capture three-file source contribution once N2 lands. Live acceptance stays separate.
