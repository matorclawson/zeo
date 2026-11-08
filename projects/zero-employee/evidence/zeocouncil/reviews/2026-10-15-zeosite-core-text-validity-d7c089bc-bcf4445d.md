sow: zeroemployee SOW-59/60 and SOW-61/62 (routed by ZEO-LEDGER). Council scoped SOURCE review, a follow-up to (not a substitute for) the queued core98 critical review; 98f82459 stays frozen. Read in full; nothing run. The 31 and 33 test counts and the consumer recon are author-reported and unchecked.
Inputs: matorclawson/zeo-site d7c089bc2872d1c36e30f44c1849195d27881cbe over 98f82459 (4 files, +42/-3), and the addendum bcf4445d48e5a462fa82e44dd46d4fde9e24979b over d7c089bc (README + tests, +26/-1; runtime identical, since index.mjs is not in the diff).
Verdict: APPROVE as a source proposal for a fundamentals package. 0 P1/P2/P3, 3 INFO. This isn't owner qualification, installation or adoption, and the qualified core stays 98.
- Scope is appropriate: a minimal display-metadata validity invariant (well-formed; not empty once Default_Ignorable_Code_Point is removed and the text trimmed). It contains no rendering, escaping or editorial policy, and bcf4445d says so: C0/C1 and blank-looking non-ignorables stay consumer-owned.
- Unicode is correct:
  - text() first requires a string that is non-empty and trim()-stable.
  - metadataText then checks isWellFormed() (lone surrogates, either half) BEFORE the /\p{Default_Ignorable_Code_Point}/gu removal plus trim.
  - Tests cover ​, "​ ‌", ⁠, \u{E0100} (refused) and \uD800, \uDC00, "ok\uD800text" (refused).
- Callback refusal is real: metadataText runs during registration of EVERY document (index.mjs registered map), which completes before any validateSource or selectPublication call (:101 comment, and the code order). The tests count 0 callbacks for approved and pending docs.
- Meaningful text is preserved: the original string is returned, with no normalization, replacement or truncation. Tests show ZWNJ in Persian, e+U+0301, a ZWJ emoji sequence and "Visible​text" unchanged in input and output.
- No leak: errors are "<Field> must be well-formed Unicode" / "must contain visible content". The test asserts neither the value nor a sentinel appears.
- The exports, index.d.ts and package.json are untouched (they're not in the diff).
INFO:
1. This is STRICTER than my SOW-53 P3-1 (compiled output only). A hidden or draft document with an invisible-only placeholder title now refuses the WHOLE inventory at build. That's intended ("cannot silently vanish"), but consumers must clean their drafts before adopting. The reported recon (ProfRod 75/77/16, Rasa 62/17/51) suggests none exist today.
2. Combining-mark-only text (e.g. "́") and U+2800 count as visible. That's correct for this bounded predicate and documented as the consumer's.
3. The consumer recon used qualification copies, not an installed artifact, as stated. The SOW-56 installed-to-compiled provenance still governs adoption.
