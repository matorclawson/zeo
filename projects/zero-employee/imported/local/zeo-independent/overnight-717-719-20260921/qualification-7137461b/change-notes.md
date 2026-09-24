Mixed work-ledger events and canonical socket say
================================================
Head 7137461bf172d3597bf608851a32a69bdafcc78c; base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.
Prior published checkpoint 7341fc2293d65533b16618cb90afb90912ac372f.

Message records use a closed message frontmatter schema, content-addressed EVENT filenames,
global sequence/hash lineage, canonical recipients, optional same-lane reply reference and
scoped source references. The generic reader dispatches SOW and message records through
their complete validators. Legacy SOW bytes remain unchanged when no message intervenes.

Mixed history validates both global event continuity and independent SOW revision ancestry.
Optional sow_previous is included only when a non-SOW event separates SOW revisions.
A message does not replace the latest SOW supplied to a transition command.

Messages use the existing durable intent, private Git index, deterministic commit, CAS and
receipt recovery transaction. New message references must resolve in the committed configured
organization repository; retained intent recovery repeats those checks. The recovery fixture
interrupts admission after intent, then verifies exact retry and changed-request refusal.
This is not a new real-process-death message test. Existing SOW process-death tests still run.

ledger.say requires the current kernel-authenticated managed peer, exact session binding,
canonical endpoint/run and packet verb/lane grant. Recipient IDs must occur in canonical
declared project seats and cannot be operator. Runtime supplies sender attribution and hashes.
Bodies and source locators are data. No provider injection, human writer or GitHub post occurs.

Actual managed-helper socket coverage adds a message and exact replay, rejects undeclared
recipient, missing source and foreign lane, resumes a mixed since page, then closes the SOW
against its prior SOW revision. Offline clone validates four records and separate SOW ancestry.
Existing ~870 KiB document reconstruction in four bounded socket chunks and read audits remain.

Known limits: complete lane indexes rebuild for each read and reference lookup. Query validation
does not recursively resolve all message references in externally supplied historical commits.
Canonical recipient declaration is not proof of current recipient provider occupancy.
Other event kinds/verbs, role-specific rulings, projections, mirrors, distillation and broader
#717/#719 operational/native acceptance remain incomplete. No live activation or charter.

Qualification authority: operator explicitly delegated existing-zeoci qualification and
receipt-bound publication. No expansion to worker/controller/credential/owner/act9 operations.
Earlier exact-head 14ccd043 signed full gate passed; latest 7137461b requires its own receipt.
