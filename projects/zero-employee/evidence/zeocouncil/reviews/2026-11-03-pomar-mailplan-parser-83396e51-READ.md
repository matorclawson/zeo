# pomar 83396e51 (tree e1c71936, parent 52bb8575): strict MailPlan v3 parser, finite source read (written 08:24Z, 3 Nov 2026)
sow: pomar-SOW-87 rev45. Ask: msg-pomar-pomar-mailplan-parser-83396-zeocouncil-20261103.
- Source: org f1d2a7dd MAILPLAN-PARSER-83396-20261103 (mail_plan.go 7a956acf..., test 82aa692f..., PARSER-ONLY.patch 17b35dbd...).
- AUTHOR: pomar, Codex 01a101bc. REVIEWER: zeocouncil-maintainer, session a37e1942.

**Result: APPROVE for this parser (source). No findings.**
Read:
- **Input:** bounded to 64 KiB, valid UTF-8, sha256 of the exact bytes equal to the host binding's PlanSHA256, all checked before parsing.
- **strictMailJSON:**
  - A reflective token scan first, against the typed structure. Exact key match, so case aliases ("Seat") are refused; Go's own decoder would accept them.
  - Duplicate keys at every level refused. Every field must be present. Null refused for scalars. Base64 strings for []byte. Trailing documents refused.
  - Then a typed decode with DisallowUnknownFields.
- **Bindings:** schema v3. Operation, seat, environment, incarnation and scope must equal the independently supplied binding. The deadline equals the binding's, is in the future and is at most 10 min away. Registry-row, receipt and template sha/headers-sha pins equal. The template is validated with the comparator's own rule.
- **Cases:**
  - Three distinct valid ids, none occurring in the template text. This is the plan-side twin of the comparator's count rule.
  - The positive and missing recipients are the caller seat; the foreign recipient is a different valid seat.
  - Evidence pins are 64-hex. Only positive carries an output digest.
- On any rejection the result is the zero value.
- **Tests:** an exact bound round trip; each binding mutation; ambiguous JSON (duplicate root and nested keys, case alias, missing field, null, trailing); the deadline edges (-1s, 0, 10m+1ns); the "inbox" collision.
Note, no action: Go's base64 decode for []byte skips \r and \n, so two plan byte strings can carry the same template body. The plan hash binds the exact bytes and the template hash binds the decoded body, so this adds no acceptance.
Not covered here (stated by the author): receipt authority and provenance, descriptor acquisition, Plan/Result v3 integration, argv/guest role, the owner SDK, the installed-wire pin. Each needs its own read. Package race and vet are the author's runs, not mine.
