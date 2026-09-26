# Operator financial preparation v1

Created 2026-09-10. Implementation contract for the synthetic first-stage
journey. Actual entity, month, accounts and accountant-format agreement are
required before a real-month trial. This document is not evidence that the
real trial or three-month outcome passed.

The existing OperatorShell retains Today, personal tasks, meetings, capture,
console and project navigation. Organization headings open Money. Transactions,
Documents, Month and Review are local views of the same Go records. Quick Find,
work-context links and the existing Ask Zeo text/system-dictation field reach
those identities. Captured facts remain proposals until explicitly linked to
an observed transaction. No voice-specific financial authority exists.

The existing version 1 OperatorGateway carries `scope` and `input`. Input has
`version: 1`, `entity`, optional `target`, `expected_revision`, and `data`.
Mutations require the existing enrolled device and durable `operation_id`.
`read` permits `money.get` and chunked `money.file`; `intake` permits original
uploads, document capture and statement preparation/import; `decide` permits
explicit local corrections, reviews, configuration and package preparation.
No financial method permits sending, money movement or writing external books.

`internal/money` owns private atomic state and original blobs in the existing
runtime root, partitioned by exact enrolled organization/project scope and
verified entity. File reads reject symlinks and non-private files. State commits
use an exclusive process lock, file sync, atomic rename and directory sync.
An internal operation receipt is committed with the mutation, allowing recovery
between that commit and the existing gateway operation receipt. Swift retains
only projections, originals for inspection, drafts and retry identities. It
cannot authoritatively accept an offline change.

Amounts are `{ "minor": "-12000", "currency": "GBP", "scale": 2 }`.
Minor units are strings on the wire; no IEEE754 rounding or currency conversion
is allowed. Pending/booked, evidence, business context, matching and observed
accounting state are separate fields. A venture assignment cannot transfer
ownership of a source account. Transfers and refunds retain both records.

The built-in explicit CSV adapter requires a version, signed decimal amounts,
chosen date layout and delimiter, and zero-based columns `date`, `amount` and
`description`; optional columns are `id`, `status`, `currency` and `linked_id`.
Layouts are `2006-01-02`, `02/01/2006`, `01/02/2006`. Headers are not guessed.
Every source row is retained with a disposition, including rejected and
ambiguous rows. Preview and accepted responses return at most 100 rows; use
`money.get` with view `import`, offset and limit to inspect the entire report.
Stable source identifiers establish duplicates; ID-less overlap remains a
question. Opening/closing statement controls and declared account coverage
gate historical balances and packages. Unsupported cash is omitted, not zero.

Native configuration requires an explicit agreement to `zeo-portable-v1`
packages and `zeo-correction-v1` returns. A different real accountant format
requires its adapter before that trial. Synthetic agreements are labelled and
cannot be used as proof of a real agreement. The portable ZIP includes source
originals, exact transaction/context/allocation schedules, source controls,
every row disposition, unresolved questions, hashes, version delta and a
correction template. Each prepared version remains immutable. CSV schedules
neutralize formula-bearing text while preserving original evidence unchanged.

The return file shape is:

```json
{
  "format": "zeo-correction-v1",
  "correction": {
    "author": "Accountant name",
    "reference": "Attributable response reference",
    "kind": "question",
    "record": "zeo_reference from transactions.csv",
    "record_revision": 1,
    "reason": "The question or correction"
  }
}
```

The app retains this original and binds its source hash and selected package.
Supported return kinds are `question`, `answer`, `assignment` with exact
`assignments`, and `accounting_result` with the designated `ledger`,
`external_id`, `source_version` and read-only `facts`. A stale revision cannot
overwrite a newer fact. Unmapped returns remain visible accountant exceptions.
An accounting result is an attributable mirror, not permission to edit books.

Export only records a local export. Handoff, acknowledgement and accountant
review require separate attributable original evidence and the current package.
Review additionally requires acknowledgement and no unanswered accountant
questions. None establishes ledger closure or filing. Late material evidence
reopens preparation; the next package has a new version and delta.

Grouped financial reviews are projected into the existing Operator decisions
and capacity planner, with a typed `money` subject carrying entity and month.
Review holds and missed slots never alter contractual due dates or approve
unanswered proposals. The saved question, evidence reference and draft survive
interruption. Timers are explicit; an interrupted interval stays unknown until
confirmed. Outside work, setup, close, accountant time and estimates are retained
separately. Recorded intervals alone cannot establish burden reduction.

Validation homes: `internal/money/*_test.go`,
`internal/operator/money_protocol_test.go`,
`internal/service/operator_money_test.go`; native and full regression gates are
`make verify-operator-shell` and `make verify`.
