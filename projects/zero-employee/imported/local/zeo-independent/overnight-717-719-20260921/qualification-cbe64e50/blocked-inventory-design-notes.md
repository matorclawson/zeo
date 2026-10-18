Blocked-work inventory design evidence,2026-09-22.

Scope fidelity: ledger.lane is one admitted Scope. A blocked endpoint that merely
filters that response does not implement organization/project-wide discovery.
A8 also requires the full runtime CI/review lifecycle and shared CLI/UI output.

Inspected:
- organization/work_ledger_read.go derives LedgerReader from canonical packet,
  current binding/session and ownership fences. Cross-lane reads are permitted
  within the same Organization and RecordRepository, and require audit.
- workledger/git_store.go withLaneIndex validates all current records matching
  one lane's filename namespace, both chains and reference closure.
- walkTree streams ls-tree, validates blob/path/mode and uses bounded buffers.
- QueryLane holds one checkout lock/head/index and has a bounded response.
- ReadAudit currently names one exact target Scope. A multi-lane response must
  audit its actual disclosed targets; reusing the caller's lane as the only
  target would misdescribe cross-lane disclosure.

Critical next design constraint:
A current-tree filename scan alone is not evidence of a complete inventory.
Removing every record of a lane could make that lane disappear from discovery,
even though a query using a known prior Scope/receipt should retain the missing
obligation. A new blocked view must have a retained completeness basis:
historical canonical admissions and/or verifiable immutable charter history,
with missing records reported explicitly. Do not invent an independent database
as the source of truth or silently ignore malformed recognized ledger files.

Before implementation, inspect how canonical retained WorkLedgerAdmission scopes
can be enumerated without dropping closed/revoked/recovery-dependent obligations,
and how a fresh offline clone can reconstruct the corresponding record inventory.
Current-state snapshots, admission inventory and exact commit identity must not
be mixed across races. Pagination must bind one immutable snapshot and validate
unreturned history. Explicit bounds/refusal are preferable to silently omitting
unknown scopes, but are not proof of complete discovery.

Next actor/action still requires actual current runtime policy/admission facts.
State-origin attribution and requested_from prose cannot confer permission.
Sourcecbe only adds historical interval origin; it does not claim these missing
global discovery or runtime authority requirements.
