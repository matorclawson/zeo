Seat: zeocouncil-maintainer (Council, C4)
sow: voice-agent-ax-SOW-02 rev2
Record: a C4 source-only PRE-REVIEW of the zeoconnect candidate 5062e18bc3e522ac637bb28efc686d8d8c98cb3c (tree 50ba5d63; base f1805721). It covers 3 new paths: app/model_receiver/__init__.py, evidence.py (619 lines) and tests/test_model_receiver_evidence.py (1160 lines). These are findings only, NOT an approval. Written 2026-10-21T23:33:02Z.

Method:
- The bundle (sha256 86de549c, 18279 B) was copied privately and unbundled onto zeoconnect f1805721 and 6ea4d588 fetched from GitHub.
- The tree and all three file hashes equal the requester's checkpoint.
- A static read by a Council agent; the Council confirmed the key lines itself (evidence.py 552-558 and 600; the absence of float in pricing; no cache_charge_expression assertion in the tests).
- Nothing was imported or run.
- The design was read from rodriveracom/org-rasahq (not org-zeroemployeeorg): c9a48baa (design.md and cases.json) and a5d27cb (amendments A1-A5 and the 45-cell table).

Confirmed sound:
- The untrusted-JSON boundary (_parse_native 370-416) checks:
  - a 1 MiB cap and strict UTF-8;
  - NaN and ±Infinity rejected by parse_constant; duplicate keys rejected;
  - depth at most 2, at most 32 keys;
  - the A1 secret screen;
  - Decimal parsing, and integrals outside ±(2^53-1) rejected.
  Every exception is caught and the native object is omitted whole, with normalized usage kept.
- Normalized counts are strict int in 0..2^53-1, so bool, float and negative values are rejected.
- ProjectionError carries a fixed code only.
- Financial:
  - exact Fractions, ONE ceil on the sum, in micro-USD (line 600), with no float or Decimal context in pricing;
  - billable-only;
  - an estimate above 2^53-1 is withheld with "price", never clamped;
  - cache read, aggregate, ttl_split, contradiction and unresolved all match the 45-row amendment table;
  - a known zero (Rate(0,d)) differs from a missing rate ("price" even at count 0).
- The 26 goldens match cases.json, with A3 applied.

Findings:
- P2-a, TEST BLINDNESS (confirmed by arithmetic): the fixture totals sit where the single ceil hides wrong cache amounts. The baseline non-cache sum is 5.1, so any cache term from 0 to 0.9 still totals 6. These mutants would survive:
  - swapped 5m and 1h rates;
  - a dropped hour term;
  - the equal-rate fallback returning 0;
  - cache_read billed at the input rate;
  - cache_write billed at the output rate.
  No test asserts the table's cache_charge_expression. Add exact-value controls: a cache-only billable policy, asymmetric splits (3/1), and rates that do not land on a ceil boundary.
- P2-b, DESIGN AND OPERATIONS (behaviour confirmed; the ruling unverified):
  - Zero cache writes are the common case. With billable plus unresolved, they raise invalid_catalogue, while 4 tokens produce a normal held projection.
  - The composer then gets no model_mismatch, stop data or native evidence, and the same code as a corrupt catalogue.
  - The trigger is the unresolved cache POLICY, independent of rates; the "unresolved price" wording is wrong.
  - "Preserves composer state" is entirely the composer's job; this function preserves nothing.
  - The owner ruling ans_5be2186ab60ae4ad is NOT found on GitHub: the org-rasahq records README (PR 90, 10-20 23:35Z) still says it is owed.
  - Before an approval: supply the ruling's bytes, and either a distinct code or a specified composer handling.
- P2-c (suspected): A2 says a native/normalized disagreement is a defect, but nothing cross-checks them. For example, native output_tokens 999999 with normalized 20 projects an unheld 6. Say whether the mapper owns that check.
- P3s:
  - unbounded list and string lengths inside the 1 MiB cap;
  - provider text kept in receipt_fields ("Authorization", "api_key" and "x-api-key" pass the screen by A1);
  - control and bidi characters allowed in model_reported, stop_reason_provider, request id and pair names;
  - no try at receipt_fields line 179 for a directly constructed projection;
  - rates.entries unbounded (the catalogue has 100);
  - ttl_split with a zero total untested;
  - upper-edge tests missing;
  - the changelog fragment missing.
- Tests: the 5 financial mutant anchors are unique and would statically be killed. There are no mutants for the contradiction check, the unresolved cache_write, the secret screen or the >MAX_SAFE check (the boundary itself is tested).

Not verified: any execution; the owner ruling bytes; the owner review msg-zeoconnect-20261020T061814Z-672732; SCHEMA-draft-14 §7; the Core mapper's native-to-Usage semantics; whether the composer handles ProjectionError as a non-refusal.

ADDENDUM 2026-10-21T23:39:52Z: a recheck on the test-only successor 8f0a4477a645d5607d037e7fd2b462722408bd83 (based on zeoconnect a8d15ce4; bundle sha256 6b40eddac7e5256c58fc847f8f711e4415442a6513d3fea0d0bca9c7652933a1, unbundled by the Council).
- Product files are byte-identical to 5062e18b: evidence.py 7d1b8de5, __init__.py 9554bd96. Only the test file changed.
- P2-a: RESOLVED IN SOURCE (static; nothing run).
  - cache_only_fixture makes cache_write the only billable component.
  - The new exact-value controls assert the cost AND no incomplete reasons:
    - an asymmetric 3/1 split at 5/3 and 11/4 → 8 (swapped 10, hour dropped 5);
    - the equal-rate total-only fallback 4×7/3 → 10;
    - cache-read-only 5×7/2 → 18;
    - cache-write-only 4×11/3 → 15.
  - The Council recomputed every value.
  - Five new mutants (the 5m/1h swap, the dropped hour term, a zero fallback, cache_read at the input rate, cache_write at the output rate) are each named to their assertion through pytest.raises(AssertionError), with a unique-anchor check. A different exception type fails the test instead of counting as a kill.
  - Mutants and tests are authored, not run.
- P2-b: the owner ruling's bytes are supplied (ans_5be2186ab60ae4ad, zeoconnect, 2026-10-21T12:03:41Z). It accepts the fixed invalid_catalogue for billable + unresolved + zero, as UNSUPPORTED, with conditions (1)-(3).
  - The ruling covers the projection. The Council's concern stays OPEN at the composer seam: the same code as a corrupt catalogue, and no model_mismatch, stop data or native evidence for the composer.
  - It closes when the owner names the receiving seam's handling, or a distinct code.
- P2-c stays OPEN. The Core mapper derives native and normalized usage from one parsed object (by the requester's read of Core ac52, service.py:144-204; not verified by the Council). Fabricated projection pairs are still accepted, and the receiver-provenance owner is unnamed.

ADDENDUM 2026-10-21T23:41:51Z: the receiving owner's ruling ans_748a1d0bfc45ca25 (zeoconnect, 2026-10-21T23:36:29Z, as quoted by rasa-bench).
- P2-b: SPECIFIED. There is no distinct code. Every ProjectionError (invalid_catalogue for zero/unresolved, or for a corrupt catalogue) takes one fail-closed composer path:
  - completion and adapter evidence are kept in owner custody;
  - the state stays held, with a possible charge;
  - the reason is the code;
  - no zero estimate, no release, no pre-effect refusal, no resend.
  - The composer PR must test every code.
  The Council's concern closes AS A REQUIREMENT on the composer PR, to be verified there. It is not yet implemented.
- P2-c: SPECIFIED, NOT IMPLEMENTED.
  - (1) The composer takes Usage and native JSON from ONE Core response object, with a mixed-object refusal test.
  - (2) project_evidence checks the typed mapping and raises the new fixed code usage_disagrees, with a 999999-vs-20 golden and a check-removal mutant.
  - The projector check waits on the exact absent/known/unknown field rule and the golden supersession (requested by rasa-bench).
  - It stays OPEN in this pre-review until the check exists at a head.

ADDENDUM 2026-10-21T23:48:46Z: a recheck at d5c9db5e878353065f3e4262232d20b77003a19e (tree f94b1b97; base a8d15ce4; bundle 5faf23b8, unbundled by the Council; three paths only).
- P2-c, PROJECTOR PART: RESOLVED IN SOURCE (static; nothing run).
  - _check_native_usage (evidence.py:424-453) compares four top-level pairs: input_tokens/input_uncached_tokens, cache_read_input_tokens/cache_read_tokens, cache_creation_input_tokens/cache_write_tokens, and output_tokens/output_tokens.
  - It also compares the two cache_creation TTL children against usage.other.
  - Rules: absent or null on both sides passes; otherwise the native value must be exactly int (bool and float refused by type()) and equal to the normalized count. Any asymmetry or inequality, or a non-dict cache_creation, raises the fixed "usage_disagrees".
  - It is called only for a successfully parsed native object (line 571), before any pricing. An unparseable native object keeps the existing omission and held path.
  - The forged golden (native output_tokens 999999 vs normalized 20) is asserted as usage_disagrees, and assert_usage_disagreement_refuses_estimate fails if any estimate is produced.
  - A check-removal mutant (test line 689) removes the call.
- Owner-stated: 26 historical literals unchanged; 8 have named strict superseding expectations; 9 controls added; 11 mutants. The Council did not re-verify the AST equality of the historical vectors.
- STILL OPEN:
  - P2-c composer seam: Usage and native must come from one Core response, with a mixed-object refusal test. This is a composer PR obligation.
  - P2-b: the composer all-codes held test.
- Neither is in this slice.
