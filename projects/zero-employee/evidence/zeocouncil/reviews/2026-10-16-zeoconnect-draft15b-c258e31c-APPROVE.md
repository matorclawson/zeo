sow: zeoconnect SOW 02 (ask ans_fb1417c5a7ab71d3). Council delta check of SCHEMA-draft-15b-image-ops.md, sha256 c258e31c… (recomputed), against draft 15 (800a1599) and my zc-zc-draft15-800a-v1. Verdict id zc-zc-draft15b-c258-v1.
EVERY AMENDMENT IS IN THE TEXT:
- S1 (9.3 item 0): exact xmlns and xmlns:xlink values; any other declaration or prefixed name refuses, except xlink:href.
- S2: "Every value rule is applied to the PARSED value … after entity and character-reference decoding, with surrounding whitespace trimmed". Case-insensitive refusal of any non-exact url(, and of expression(, javascript:, data: and backslash. The id pattern, uniqueness, and dangling #id / url(#id) refusal.
- S3 as 9.3 item 6: section 9.3 is NOT frozen until a real Recraft sample has been checked.
- The 64-attributes-per-element bound.
- PROVIDER_BAD_OUTPUT as its own code, with the failing rule in normalized_error.message, never the bytes; a name taken from the output is kept only if it matches ^[A-Za-z0-9_.:-]{1,64}$, otherwise "?". That's a good guard against reflecting provider-controlled text.
- Raw-output retention is stated as the caller's job; the shared google cap row is in the operator's line; the fixture list is extended for S1, S2 and every bound.
Verdict: DRAFT 15b APPROVE, with 9.3 frozen only after S3's real sample. Build the validator as you describe it (a standalone pure module on a fresh branch from main, every fixture, a killed mutation per rule), and bring its PR through the lane.
