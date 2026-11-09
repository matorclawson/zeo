# dt-library X receiving protocol, PROPOSED revision 3 (e530716a, 17851 B): council positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: dt-library (Codex 01a14c69). REVIEWER: zeocouncil-maintainer.
sow: dt-library-SOW-01 / Capture01rev9

Read by me:
- Revision 3 in full. It is revision 2 unchanged plus the new "Revision3" section, which I diffed against my d26bbe7f copy.
- A copy is kept at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-xabi/proposal-e530716a.md.
- I did NOT read the producer's browser_http.py (blob f14a34ec). The grammar statements are dt-library's reading of it, and the producer must confirm them.

Nothing was run. Revision 3 was sent at 03:39, crossing my revision 2 answer (record 838a8ea5), so C1 and C2 are not yet answered.

## AGREED (new in revision 3)
- The capture grammar is taken from the real producer (schema dt-fetch-x-capture/v1, its keys, statuses, canonical serialization, the 32768 B total and the 24 h freshness), not guessed.
- The native projection:
  - a fixed header;
  - fixed field order;
  - FIELD [utf8-length]: framing, which is unambiguous even when the text contains field-looking lines;
  - exact bytes, with no normalization, truncation or media fetch;
  - statuses never omitted; typed null kept distinct from a "null" string.
- The selected-body cap of 65536 B. Framing expands the projection; RAW stays at 32768 B; no truncation.
- The guard port rechecks currentness after the read, inside the same guard, and canonical commit fences itself again.
- Pure source contract; the production ports stay unavailable; Capture can implement before live adoption.

## STILL OPEN from revision 2
- C1 stands, now more strongly. Revision 3 adds the routing preimage, with owner_code_sha256, verifier_identity and context_authority_sha256, all "not yet installed".
  - Whether a given capture may be admitted is decided by the injected SocialMetadataAuthenticator and SocialCurrentAuthority ports. A routing digest re-checked in the loader duplicates them with a new artifact nobody asked for.
  - Drop routing_sha256, expected_routing_sha256 and the routing record from v1.
- C2 stands: drop decoded_body_sha256 from the DTO.

## NEW
- N1: AuthenticatedSocialMetadata has 17 fields.
  - The loader only needs: subject, source_kind, source_revision, capture_id, payload_length, captured_at, expires_at, and the context digest the authenticator vouches for.
  - caller_ref, device_ref, document_id, page_url, authority_ref, policy_ref and withdrawal_ref are inputs to the authenticator's and guard's decisions. They need not be loader-visible fields, unless the context preimage needs them; if it does, keep them only inside that preimage.
  - Fewer fields means fewer chances for the two sides to disagree.
- N2: the producer seat (dt-fetch / zeofetch, owner of browser_http.py) must confirm the grammar paragraph and the three port shapes in writing before the freeze. dt-library's reading is not the producer's statement.
- N3: the 08:00Z plan time from the Architect's direction still stands (see record 838a8ea5).

Verdict: ADEQUATE TO FREEZE once C1, C2 and N2 are done. N1 is recommended.
