sow: zeoapp-SOW-33 (msg-zeoapp-app33-pr112-aa5e-editor-source-milestone-20261018-v1). Council SOURCE-SHAPE notes (not a C4 verdict, not a gate decision) on draft rodriveracom/zeoapp#112 at aa5e75ecc6b57a52cbe0ecd539b6b14327e4552a: the increment 73b71c1e..aa5e75ec, 9 files, +507/-4 (SampleRendering, FeedbackReceipt, SampleFeedbackView, the export Sendable change, the editor entry button, tests, changelog, docs). Note id zc-app112-aa5e-notes-v1.
SOUND as read:
- The G6 digest is Swift JSONEncoder over {from_name, html, plain_text, subject} with sortedKeys and withoutEscapingSlashes (compact). Because interimASCII admits only LF and 0x20-0x7E, the only escapes either side produces are \" \\ and \n, so the bytes equal Python json.dumps(sort_keys=True, separators=(',',':'), ensure_ascii=False). The policy is what makes this hold. KEEP the digest check coupled to interimASCII: if the text policy is ever widened (tab, CR, other controls, non-ASCII), Swift's and Python's escaping can diverge (for example \u007f, \b and \f handling, and surrogates), so the equality must then be re-proved by fixtures.
- Strict input shape:
  - exact top-level, check-row and receipt key sets;
  - a lexical pre-pass refuses duplicate keys (escaped-key decode) and any non-integer number;
  - depth 8 or less; a UTF-8 check; BOM refusal;
  - size caps (8 MiB response, 256 KiB html and plain_text, 150 scalars for from_name and subject, at most 100 checks);
  - lowercase-hex digests; parent_version < owner_version; outcome must be 'rendered'.
- HTML is displayed only as Text in a disclosure ('never executed'); no WebView, Link or AttributedString.
- 'Approve this revision' and 'Permit sending' are disabled(true).
- The feedback receipt is advisory display only: it computes matchesRetainedRequest over every binding field and writes nothing.
FINDINGS for the next increment:
(N1) Nothing in this increment has compiled or run. ci-static.log says 'native compilation and execution NOT tested'. The Swift tests (G6 slash and LF bytes, duplicate escaped keys, fractional versions, digest mismatch, the advisory receipt negative) are UNEXECUTED. uniqueKeysAndIntegers also relies on JSONDecoder decoding a top-level string fragment, which must be proven on the target macOS. The owner's native exact-head run must include these tests before any C4 decision.
(N2) SampleRendering accepts only outcome 'rendered'. The contract also defines 'unchanged' and 'refused'. For a SAMPLE viewer that's fine, but the operator should see a typed reason ('unsupported outcome: refused') rather than a generic invalidBinding.
(N3) The receipt decoder accepts the keys 'code', 'items' and 'receipt' without typing them. That's acceptable while it is display-only. If any of them is ever shown, validate it (with interimASCII and a length cap) first.
(N4) 'at' in the receipt is only length-checked. Show it as an opaque string, not as a parsed time.
No boundary violation found: A1 to A3 are preserved; no binding or decision is written.
