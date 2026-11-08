# Receiver review of pure Anthropic v2: four amendments

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Owner response `ans_48655cf33fdd713f` reports full read/hash check of
067c70d design/vectors against filed draft14 sections2/4/6/7. This is an actual
candidate design review, unlike earlier confirmation of our interpretation.
Verdict: signatures/types **COMPATIBLE WITH FOUR AMENDMENTS**, no adoption,
placement/start authority or source approval.

Accepted choices: conservative truncated=true for max_tokens/content_filter/other
and excluded blocks; refusal maps to content_filter with verbatim native stop;
optional request id becomes omitted receipt field, never null; receiver computes
mismatch/cost/status; whole native usage omission when section7 bounds are
exceeded. Receiver derives incomplete blocks from excluded_blocks, not truncated.

## Amendments to send to sole implementer

1. **Supersedes earlier raise-on-invalid-usage guidance.** Preserve completion
   and model evidence after possible spend: return usage=None plus a closed
   usage_defect (owner words: absent | invalid | out_of_domain), retaining bounded
   native usage where representable. Receiver holds/alerts. Structural parse or
   size failures can still raise. Correct the old no-partial-result/invalid_usage
   rule and negative vectors accordingly. The design must explicitly define
   valid/no-defect and missing-usage representation, not invent a receipt status.
2. Reasoning is evidence only; no sum/subtraction by adapter. Owner accepts
   thinking_tokens mapping conditionally but requires provider documentation in
   rates source before catalogue asserts inclusion in output. Until inclusion
   semantics are established, receiver must avoid adding reasoning to output.
   This is an owner instruction, not independently verified provider billing
   evidence; contributor must supply the cited primary documentation.
3. Cache TTL counters are subsets of cache_write_tokens, never additional usage.
   Receiver prices complete splits without also adding the aggregate. If only
   total is known and catalogue has differing TTL rates, receiver marks
   incomplete cache_write/held. Include explicit design and golden vectors.
4. Explicit parser limits remain receiver-selected. Receiver must bound its
   admitted output so valid completion fits text_bytes (worst bytes/token times
   output ceiling), or raise reviewed implementation ceilings. Oversize after
   dispatch remains possibly charged/held; do not treat parser ceiling as a safe
   refusal or permit adapter limits below admitted valid output. Native body
   digest remains distinct from canonical Broker argument digest.

Send corrected immutable successor to owner for one delta review when supplied.
Golden vectors must cover invalid/out-of-domain usage retaining completion and
TTL-total-only ambiguity as well as complete split behavior. Rasa-bench remains
implementer and Core owns the library/start lane; no second mapper or receiver
implementation by this seat. Receiver held/confirmed decisions, pricing,
catalogue, route and exact released version composition remain with their owners.

This supersedes conflicting guidance in earlier 331b9c0/067c70d review records;
do not continue asking contributor to raise invalid_usage as previously required.
Current newsletter tests-only checkpoint47f1894 and SOW32 producere1d3634 are
separate preserved work items, not displaced or qualified by this design review.
