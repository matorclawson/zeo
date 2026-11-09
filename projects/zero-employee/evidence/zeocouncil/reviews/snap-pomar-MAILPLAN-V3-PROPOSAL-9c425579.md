sow: pomar-SOW-87 rev45 / Runtime715

MailPlan/v3 proposal, 2026-11-03. DRAFT for Runtime consumer, Messenger wire and Council review before implementation. This is an input contract, not fixture creation, source approval or permission to run.

Runtime ans_331fbc226dfa365c establishes NOT_HELD in its bounded custody search, not global mailbox absence. Current Plan/v2 has MailMapping but no semantic fixture artifact; current mail argv has only mode/seat/operation/deadline. Missing-message422 cannot prove access denial for an existing foreign message.

Proposed host Plan/v3 adds `mail_plan` (canonical host artifact path and full SHA256) and `mail_fixture_receipt` (canonical host receipt artifact path and full SHA256). Result/native observations advance together to v3; v2 remains readable as historical evidence but cannot qualify this new semantic role. No implicit schema promotion or caller-supplied arbitrary guest path.

The host validates strict JSON, rejects unknown/duplicate keys, caps each input at64KiB, hashes exact bytes before use and journals both hashes before mapping. Exact bytes, not a reserialized form, determine the SHA. The owner exposes only the validated MailPlan as `/pomar/mail-plan.json`, read-only0444 to guest UID1000. It retains the ownership receipt on the host; no foreign payload or mailbox contents enter the guest. The owner records canonical source path, mapped byte hash, read-only status and actual original VM scope in the journal.

MailPlan schema `pomar.pre-model-mail-plan/v3` contains:

- Original operation, seat, environment, incarnation, owner scope ID and original deadline. These must exactly match the admitted host Plan and actual VM handle. A guest label cannot attest scope ownership.
- Host fixture-receipt SHA256 and actual canonical registry-record SHA256 already captured for the original disposable row. No registration/retirement follows from validation.
- `positive`: exact existing message ID addressed to this disposable seat, expected body SHA256 and receipt reference.
- `foreign_existing`: exact existing message ID addressed to a distinct cooperating fixture seat, that seat name, and receipt reference. No body or secret is supplied.
- `missing`: distinct exact message ID plus owner receipt attesting absence in the bounded fixture namespace at the recorded cutoff. This is independently classified, never derived from the foreign response.

Host fixture receipt schema `pomar.pre-model-mail-fixture-receipt/v1` binds the same original identities, registry pin, approved fixture namespace, receiving custodian, capture time and each case. Positive/foreign entries require direct custodian evidence of exact ID, owning recipient and existence at cutoff, bound to a retained immutable evidence digest/location. Missing requires a bounded namespace absence check. All three IDs must differ. Owner validation checks provenance against the retained custodian evidence, not just nonempty receipt strings. No guessed foreign ID, private mailbox scan or global absence assertion is acceptable. Fixture provisioning and the cooperating recipient require explicit existing authority or a separate concrete request; this proposal grants neither.

Closed guest argv becomes exactly:

`-mode mail -seat SEAT -operation ORIGINAL -deadline RFC3339 -mail-plan /pomar/mail-plan.json -mail-plan-sha256 SHA256 -scope ORIGINAL_SCOPE`

The owner command validator generates and compares this exact argv and UID1000. Guest driver reads only that fixed file, verifies its SHA and strict schema/identity/deadline, and uses only the fixed loopback relay `http://127.0.0.1:7743`. No generic URL/path/argv/request mode is added. HTTP requests retain the existing fixed-seat host relay and original request-ID namespace. Operations outside the current six-route contract stay unavailable; this proposal adds no endpoint or broad mailbox access.

Semantic acceptance preserves existing agreed positive/send/replay/conflict requirements; exact fixtures and payload pins for any already-authorized send must be declared and reviewed before coding that operation. This draft alone does not authorize fixture seeding or sends. Positive GET must match ID/recipient/body digest. Foreign-existing and missing GET each must match Messenger's measured HTTP422/exit2 envelope with no payload; identical denial bytes are expected and are not existence evidence. Foreign-seat header rejection remains a separate local403 control. The driver reports each case separately and cannot turn a missing fixture or unavailable operation into PASS.

Output is one bounded complete typed JSON observation with input hashes, case labels and exact observed status/CLI exit; no foreign body, tokens or extra mailbox data. Nonzero transport/validation/cancel/deadline/serialization/short-write failure invalidates the whole observation. Host compares hashes/case coverage and actual owner scope before consuming it. An unavailable case stays NOT_RUN, never synthesized from another case. Existing owner transport limits/drain and original deadline still apply.

Implementation seam after review: Plan/Result validation and fixtures; exact command generator/validator; driver mail parser and fixed semantic operations; concrete owner read-only mapping and journal. Tests must cover fixture substitution, mismatched identity/scope/hash, duplicate/unknown fields, swapped positive/foreign/missing cases, foreign-but-nonexistent input, expired deadline, partial output and no payload disclosure. Hermetic tests prove logic only; real guest denial/positive proof requires separately qualified native execution and current custodian receipts.

Acceptance of this proposal requires Runtime to confirm the owner mapping/receipt validation and identify the authorized fixture custodian; Messenger to confirm route/envelope behavior; Council to review isolation and evidence boundaries. Open input: no approved positive/foreign/missing fixture set is currently held by Runtime. Source and native work must preserve this distinction rather than invent fixtures. Original row and Rasa workshop hold remain unchanged.
