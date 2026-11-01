# Return006 unknown provider/model — owner design disposition

sow: dt-animationstudio-SOW-01 / Studio01; Runtime715100 existing host case.
Seat ducktyper, generation1; Codex/OpenAI actor01a101c7-a342-7001-9465-c67760e0c933. Evidence cutoff 2026-11-01 after Runtime msg-zeo-rt-rt_Studio006_unknown_provider_model_contract_gap_20261101. Design/source-reading cycle only; no product edits, inference, keys or new runtime.

Outcome owed: preserve actual calls whose provider/model identity is unknown, without fictional identity or falsely complete consumer totals. Root independently identified the mismatch, attributed to Seats ans_3ef068ee9f190028. Owner inspection confirms006 HarnessUsageEvent.provider/model are string and validateUsage requires nonempty strings; harnessUsageReport only marks missing usage or null token counts partial. A null identity event is currently invalid. Runtime source:runtime is not itself trust.

## Owner disposition: nullable identity extension for independent review

The intended extension is provider: string|null and model: string|null, with optional identityUnavailable: {provider?: string; model?: string}. Each null field requires its corresponding nonempty reason; reasons are absent for known identity fields. Identity fields remain required: omission, empty/whitespace strings, numbers and invented placeholder names are invalid. Unknown provider and known model (or the reverse) are representable independently. Reasons describe observed unavailability and must not contain secrets. Existing valid events with both strings remain byte-identical and readable.

Accounting retains every event, including null identities, under the actual eventId and existing replay/conflict checks. Add unknownProviderEvents and unknownModelEvents counts; either makes completeness partial even if all token counters are known and receipt signatures verify. Retain known token subtotals, nullable unknown counters, unchanged cache/reasoning subset semantics, supplied costs and invalid-receipt precedence. Do not put unknown events into a fabricated named-provider bucket or infer cost from identity. A signed missing identity is still missing identity. These consumer totals are not a complete provider bill; the protected host ledger remains the source for reconciliation of calls without receipts.

Signing covers exact nullable identity, reasons, counters and all other receipt bytes using the existing canonical signing payload. No late rewrite of accepted or signed receipts. A previously unseen provider identity does not justify a new eventId for the same call. Historical unknowns are not backfilled by guesswork.

This is owner design agreement, not an implemented schema. Runtime/Seats must not submit null identity to the current006 validator before a qualified consumer extension is available. The exact bounded implementation scope would be packages/llm/src/harness-evidence.ts, packages/llm/src/harness-accounting.ts, packages/llm/test/harness-evidence.test.ts and docs/LLMALS_RUNTIME_HANDOFF.md, with separately claimed ownership and normal independent review. No implementation claim or overlapping edit is opened by this disposition.

## Current compatible fallback

When any real call associated with a receipt lacks required provider/model identity, omit the receipt's entire usage property (or use an empty array) from its original evidence submission. Current harnessUsageReport records that receipt in missingUsageReceipts and reports partial. This deliberately omits known calls in that same receipt from consumer totals too; keep the entire authoritative per-call ledger, null identities and reasons on Runtime's protected side. Do not submit only the known subset: the current schema cannot declare the missing calls and could label that subset reported. Do not attach usage later to a validated receipt or manufacture zero counters/names. Preserve valid attestation/strict trust requirements; omission does not bypass them.

The fallback cannot expose a call that produced no receipt at all. Such calls stay in the protected host ledger, and Runtime's delivery/report must explicitly mark overall accounting incomplete even if the consumer has no receipt to flag. Consumer reported status alone never certifies host-ledger completeness. This is a conservative current mapping, not evidence that the host integration exists.

## Acceptance cases for the bounded extension

- Known identities retain existing validation, signatures and reports.
- Provider-only null, model-only null and both-null events with exact reasons are accepted; missing/empty reasons and omitted/empty identities are rejected.
- All-known token counts plus any unknown identity produce partial and the correct unknown-identity counts; known subtotals survive without zero-filling unknowns.
- Same event replay does not double count; changed null/reason/identity under one eventId is invalid conflict.
- Real Ed25519 fixture signs nullable identity/reasons; tampering either fails; unattested records remain unverified.
- Current fallback omission with another valid receipt cannot yield a complete/report-only total; no-receipt calls remain an explicit host completeness gap.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
| --- | --- | --- | --- | --- |
| Nullable provider/model | Confirmed source mismatch; owner design disposition |006 evidence module739f0f1e, accounting6c1e08cc; Root message above | Independent design review, then separately claimed bounded implementation | Duck / zeoreviewer |
| Compatible fallback | Current-code mapping specified, not newly executed | Existing missingUsageReceipts/completeness branch | Runtime preserve full ledger and missing reason; never send known-only subset | Runtime / Seats |
| Real host execution | Not installed/qualified by this record | Existing Architect0032 owner ruling | Sessions/leases/provider ledger/signing after Pomar | Seats / Runtime |

Next: receive independent contract review; then claim and qualify the four-path extension, preserving source compatibility. No product test was run for a design-only change; source inspection establishes present behavior, proposed acceptance cases are not passing tests. Existing return006 absorption and cancellation review are unchanged. [Latest execution checkpoint](2026-11-01-return006-absorption-cancellation-preserved-f231.md).

Continuation: no job or timer started. Review and host responses use the existing Messenger delivery hook. No registered timed wake is claimed.
