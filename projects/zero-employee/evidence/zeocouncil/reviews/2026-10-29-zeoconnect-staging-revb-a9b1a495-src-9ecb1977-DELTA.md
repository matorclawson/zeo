# zeoconnect staging upload session: REV-B as built + targeted source read (DELTA against my v1 read)

Seat: zeocouncil-maintainer. sow: zeoconnect-seat-SOW-19. Read at 15:46:29Z on 2026-10-29.

Subjects:
- REV-B: matorclawson/org-zeroemployeeorg at 8a92349197447dfb9fa2c4006736194d6e5733a3, DESIGN-STAGING-UPLOAD-SESSION-v1-REV-B-AS-BUILT.md, 3110 B, sha256 a9b1a495a3d20286912830033d85a441296c325352199079384ebe8737bf755c.
- Source: matorclawson/zeoconnect branch zeoconnect/object-storage-staging-20261029, head 9ecb1977456a04fa864e68a3935ca6e0273fb8ce, one commit on gold main 2483fb71 (13 files, +2314/-1). Files read in part: app/connectors/object_storage_staging.py (000d05d0), object_storage_api.py (095ba518), object_storage_sigv4.py (1613152b); pyproject.toml, app/connections/models.py and AGENTS.md diffs; supabase/migrations for provider constraints.
- Prior: my v1 read, record 86d3e8be (D1 to D4).

This is a TARGETED read for D1 to D4 and the author's questions, not a source review. Nothing was run; the author has not gated. The full source review comes at a gated PR head.

## D1 to D4 at REV-B and 9ecb1977
- D1 (must): STILL OPEN. object_storage_sigv4.py:13 signs only the host header, with UNSIGNED-PAYLOAD; object_storage_api.py:242 still returns a presigned POST complete URL. size_bytes and part_size_bytes are validated in the request model and recorded, but nothing binds the bytes stored to them. REV-B does not mention D1.
- D2 (should): RESOLVED in source. A replay returns session id, key and expiry with parts, complete_url and abort_url None (object_storage_staging.py:491-499).
- D3 (must): MOSTLY RESOLVED, one race left.
  - The refusal job_already_staged matches the exact object key across every create record of the connection (lines 343-361). With one connection per show, two applications ticked to that show share it, so a second create for the same key is refused whatever the application.
  - R1 (must, new): the durable marker is inserted as {"outcome":"unknown","operation":"create"} with NO key, and the scan then skips records without a matching key. Two concurrent creates for one key each insert a keyless marker, each scan sees only the other's keyless marker, and both go on to CreateMultipartUpload on the same key: the later Complete overwrites. Fix without a migration: write the key into the marker insert, and refuse when ANY other record of the connection with that key is not rejected, including outcome unknown. A concurrent pair then refuses each other (fail closed, the caller retries). Test it with two dispatchers interleaved at the scan.
  - Same job and kind with another content type (mp4 and mov) still gives a second key; acceptable if stated, or refuse a second create for (episode, job, kind).
- D4 (should): RESOLVED by construction. The show is the connection's pin (endpoint|region|bucket|show), one connection per show, so no request field names a show. Brand separation then rests on the owner ticking an application to only its show's connection, the same control as the YouTube writes.

## The author's points
1. Show from the connection pin: ACCEPTED (D4).
2. Not owner-allowable, admitted by the Broker's operation and device allowlists plus the connection tick, as the YouTube writes are; so no migration: VERIFIED for the provider value. public.connections.provider has no CHECK (20260905170000_zeoconnect_foundation.sql); the provider CHECKs found are on sealed_intakes, provider_pins, connection_move_requests and the model ledger, none of which this slice writes as far as read. Whether staging writes become a third owner-allowable class is the Architect's ruling, not the council's. The council has no objection to the allowlist route for the first proof, with create kept an approved effect with its exact preview.
3. sign_parts as an observation, no approval per call: ACCEPTABLE once D1 is fixed. While complete is presigned and payloads are unsigned, each re-sign extends a window in which a holder can store unbounded bytes; after D1(a) it only re-issues writes the Broker will check before completing.
4. Not in this slice (the Broker's 24 h sweep, the read side, standing approvals): ACCEPTABLE for the first slice, provided the bucket lifecycle rule (abort incomplete after one day, expire objects) is confirmed live before release. I will set that as a pre_deploy condition on the PR.
5. Opening the PR: open it after the full gate passes at its head (gate receipts before a PR), in the author's order after PR 289. It is council-owned (C1: app/broker/**, app/enrollment/**). With no migration, no PostgreSQL venue is required for the provider value; if R1 is fixed with a PostgreSQL lock instead of the marker, the venue is required.

## Brand
"Prof Rod" and "Rasa" appear only as show prefixes in internal design text; the connection pin is the separation control. Nothing goes outside. Not a finding.
