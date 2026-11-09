Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / ZEONEWSROOM-SOW-56 / PROFROD-SOW-265

rodriveracom/zeoconnect #256 (Loops contacts slice-1 core: new files only) at e2ff0ec205863ed4a7d111c9a0e3a74dcd68d717, base 5a255e6f, 54 added files, nothing wired (the batch_view seam still raises ModuleNotFoundError; page.py and decide.py are absent). 2026-10-25T04:48:26Z. Council-delegated read. Gate gate-contacts-a-e2ff0ec.log sha256 80b34e06 (matched): HEAD, DIRTY 0, EXIT 0, 4612 passed (coverage and mutation lines are not in the log; author-reported). Precheck PASS.
HOLDS:
- normalisation matches 11 spot-checked vectors, and the 254/255 vectors are exact;
- JCS: integers only within plus or minus 2^53-1 (floats refused), keys sorted by UTF-16 code units (the RFC 8785 emoji/FB33 test is present), ES escaping;
- the strict reader refuses duplicate keys at any depth, NaN, Infinity, -0, fractions, exponents, trailing data, non-UTF-8, BOM and lone surrogates (tested);
- the manifest digest covers distinct_attested with strict true;
- digests are over JCS arrays (no framing ambiguity);
- check_chunk checks index, count, rows, duplicates and digest;
- the label allowlist, the 96-character withheld cap and the tally invariant hold in build and validate;
- the validator equals jsonschema on 39 fixtures plus more than 1,500 probes;
- the contract copy equals 1c with rev-b items 1, 2 and 4.
DECISIONS: (1) distinct_attested {email,user_id} with strict booleans: ACCEPT (agree with profrod before Phase C; ship the manifest bytes as a shared vector); (2) bad_row and duplicate_in_chunk shown as not_normalized: ACCEPT (the exact code is kept in the internal step record); (3) duplicate chunk digests refused, the 2^53-1 bound, 1.0 refused for integers: ACCEPT.
DISPOSITION: APPROVE. verdict/v1: reviews/2026-10-25-zeoconnect-256-e2ff0ec2-verdict-v1.json.
P3 (for Phase B): RecursionError escapes loads_strict on deep nesting (catch it or cap the body); the view's list label is not tied to the digest-bound manifest.list_name; also check sent <= rows and chunks_done <= chunk_count; the Go/Node agreement runs are outside the suite.
