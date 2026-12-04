sow: zeoapp-SOW-33 (msg-zeoapp-app33-pr112-6b7a-first-source-c4-review-20261018-v1). Council SOURCE-SHAPE notes (not a final verdict; the PR is a DRAFT) on rodriveracom/zeoapp#112 at 6b7a3aec06adc4bb4a8ff8a34cd2e46e8baf2296 against zc-app33-slice-a5cf-v1. Council read app/Operator/OperatorNewsletterFeedbackExport.swift in full. Id zc-app112-6b7a-shape-v1.
SHAPE: ON TRACK.
- A1 SAMPLE machine-visible: the binding carries isSample AND the issue_id must start 'sample-' in the binding and the wire bytes; a mismatch refuses sampleRequired. In this increment non-SAMPLE is refused outright, which is correct for the first slice.
- A2 retained bytes: prepare() encodes ONCE (sortedKeys, no slash escaping) and keeps bytes plus sha256. restore() NEVER re-encodes: it checks the archive's size, the sha of the saved bytes, UTF-8, no BOM, the EXACT key sets of the request and of each item, then re-validates.
- TEXT POLICY: a pluggable closure, defaulting to interimASCII (only LF and 0x20-0x7E bytes); it is applied to anchor, kind and text; no d43 copied.
- Validation: ids [A-Za-z0-9][A-Za-z0-9._-]{0,63}; a lowercase 64-hex digest; owner_version > 0; binding equality on every field; 1-100 items; per-field scalar and byte caps; whole request at most 64 KiB, archive at most 128 KiB.
NOTES for the remaining increments in this draft:
(1) the archive's sha256 is SELF-REFERENTIAL (stored beside the bytes), so it detects corruption, not tampering: label it so (the shared-user limit), and never treat a restored archive as producer data (the code comment already says so);
(2) the export-to-file step (explicit selection; exclusive temp, fsync, link; same id plus same bytes is a no-op, different bytes CONFLICT) is not in this increment, and Council will check it;
(3) owner_version is UInt64: keep the producer and App agreeing on the integer range (the Newsroom side is Python, unbounded); refuse values above 2^53-1 if any JS consumer may read it;
(4) a negative test that a NON-SAMPLE binding refuses, and one that a mixed (isSample true, non-'sample-' id) refuses: in the tests, these appear covered by the message's 'mixed target refuses'; keep them;
(5) A3 (receipt advisory) is not yet coded; check it in the receipt increment.
Native, controls, full verify and GUI are NOT_RUN, as stated. Final C4 review on the complete draft head.
