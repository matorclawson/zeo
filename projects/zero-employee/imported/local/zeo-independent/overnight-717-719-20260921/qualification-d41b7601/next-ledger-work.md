# Next #719 source work: preserve context ledger integrity

Read-only review during canonical publication qualification found concrete gaps in
internal/contextledger/ledger.go. This is a preparation note, not a claim of fixes.

- AddSource checks path components, but AdmitSummary validates only nonempty
  SummaryID and uses caller organization/project/session in source glob paths.
  Manifest, Cursor and AdvanceCursor also join caller scope without validation.
  Require canonical bounded local components on every entry point, before IO;
  reject separators, dot components, glob metacharacters and control characters.
- immutable reads then os.WriteFile, which permits concurrent conflicting writes
  to overwrite a record. Use same-directory temporary file, sync, atomic
  no-replacement publication and exact existing-byte replay; sync parent. Refuse
  unreadable/malformed existing data rather than overwrite. Preserve canonical
  content identities and avoid introducing a separate work-journal format.
- Readbacks trust embedded scope/filename identities and accept unknown fields.
  Validate source/summaries and scope against requested canonical directory;
  bounded strict reads, complete bounded inventories, reject symlink/nonregular
  or changed files. A summary readback must reproduce its admitted source digest
  list and aggregate, not accept independently forged linkage.
- Sequence duplicates across distinct message IDs are allowed and corrupt
  compaction completeness. Admission needs a scoped cross-process lock and
  explicit uniqueness/replay rules. Do not retrofit continuity rules that erase
  existing out-of-order source messages; compaction must still require a
  complete contiguous selected interval.
- AdvanceCursor uses a shared .tmp filename, no monotonic prior check, and can
  regress. Serialize same scope; prove the selected summary; preserve exact
  replay, refuse regression or conflicting identities at the same sequence;
  atomic replace+sync under a lock. Missing cursor is a supported initial state,
  corrupt cursor is not absence. Cursor readback must verify retained summary.

Meaningful tests: path traversal and wildcard scope before IO; concurrent exact
replay versus conflicting append without overwrite; duplicate sequence across
message IDs; malformed/unreadable/foreign scope records; summary source linkage
changes; cursor regression/replay/concurrent advancement and interrupted writes.
Execute on delegated existing zeoci venue with exact plan, then full gate before
source publication. This library integrity work does not by itself implement the
full organization work ledger, actor authorization, cross-lane access logging,
GitHub inbound/outbound reconciliation, or native operator visibility.
