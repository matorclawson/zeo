sow: zeoapp-SOW-32

# Closed interim export schema: contract review draft

This completes the previously deliberately-disabled item definition as a NEW
proposal. It does not amend frozen PR111, implement a store/validator, authorize
publication or satisfy producer integration tests. Prior envelope remains an
immutable historical draft. Council K1 through K3 remain binding.

The schema closes envelope, checkpoint, item, feedback and published-reference
objects with additionalProperties=false and explicit required fields. Only
interim-local-operator-session is allowed in this interim schema; a future
received gateway contract requires its own reviewed schema/version, preserving
historical kinds. advisory must be true and the iMac checkpoint id/SHA is required.
A decision value is historical advisory information, never publish permission.

Proposed bounds:1MiB raw UTF8 JSON document,100items,20feedback entries/item,
20published references/item and20reference links/feedback entry. Item/card/
receipt/checkpoint identifiers are explicit; file digest must be64lowercasehex.
Card number starts1; reveal step is nullable or zero-based, subject to producer
fixture agreement. The actual manifest card/step mapping is not inferred here.
Zero feedback items are allowed for any decision; rejected requires nonempty
reason. Further context and non-rejection reason may be empty strings.

Correction/reject reason max2048UTF8bytes, context8192bytes, card id128Unicode
scalar values. JSON Schema maxLength is a character ceiling only; it does NOT
implement UTF8byte limits. Enforce both separately, along with rejecting invalid
UTF8, unpaired surrogate escapes, C0 controls other than LF/TAB and DEL. Reject
rather than silently rewrite authoritative text. Render all text inertly, escape
markup, never evaluate commands/terminal escapes. Boundary limits count the
encoded JSON transport document including escapes, not decoded text only.

Strict parsing must reject duplicate object keys, trailing content and nonfinite
numbers before schema validation. Timestamp regex is syntax only; require valid
Gregorian UTC dates and exact20ASCIIbytes. Decimal numeric representations must
not be silently coerced to identifiers, strings, boolean or integers.

Beyond schema: reject duplicate item/feedback/reference ids, missing feedback
reference targets, unresolved published references and mismatched SHA/version or
checkpoint provenance. Referenced ids resolve within that item's references.
Receipt identities must match durable authoritative records; uniqueness alone
is not proof. Checkpoint digest must be verified by the authoritative iMac owner
under its retained head contract. The consumer file can be tampered with under
shared rodbot authority and therefore never authorizes publication or overrides
iMac dispute resolution. This schema introduces no artifact URL/path reader.

Export failure preserves authoritative store data and reports the precise gap;
no truncation/paging/omission that appears to be a complete snapshot. If bounded
history cannot fit, export is unavailable until explicit paging is agreed.
No credentials, author-login secrets, local paths, arbitrary attachments, upload
or import field exists. No publisher path may accept this document as authority.

Acceptance needed before wiring: owner/Council agree field names/enums/limits,
producer confirms card/reveal indexing and reference mapping at its deferred fit
review; implementation supplies rejection vectors for every boundary above and
an independent producer guard proving no publish path consumes advisory export
as approval. Those tests have NOT RUN. Draft validation here is JSON parsing,
recursive closed-object audit and diff whitespace only. This local records
addition is not filed and is outside the earlier one-file b49d9a09 carry.
