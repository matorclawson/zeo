#717/#719 qualification checkpoint: bounded offline work-ledger chain queries.

PR https://github.com/rodriveracom/zero-employee/pull/138 now has exact head `12db2ac588c27d2b3723d816dcea6b00a341675a`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`.

Added internal chain/since queries with complete history validation, commit-and-scope-bound cursors, explicit count/byte pagination and fresh-clone resume. Concurrent appends cannot move an in-progress snapshot; malformed history beyond the requested page refuses the whole query. Tests force byte pagination with large records and verify every sequence is retained.

Under the operator's explicit existing-zeoci qualification and receipt-bound publication delegation, this exact head PASSED 12 targeted race packages, four Darwin arm64 compilation checks and full `make verify`. Signed request `fa5790bcb1382aa0bbaf1db0fe84b63cd2bdaa7fd9a5b0f1b7ec772a8e9529f4`; plan digest `72b2a77fd38c2e8763d9b7e2212593b1be3c16afed1b555382889a7f7c0e3638`. Source/log hashes and post-run clock/custody checks matched. Qualified publisher returned PUBLISHED, receipt digest `sha256:5adbd54c97395b37114b842d68b1bdfee8e9e4513ee60386435b7697844a0fd8`; independent GitHub ref and PR-body readbacks matched. GitHub's separate Woodpecker pipeline 65 was PENDING at readback, not claimed passed.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v27.md
SHA-256 `5b7ebc663b505af3c4a49070f6635537151e3d2bea873ae707c03a0c3100aa60`, 46,328 bytes; independent release download matched exactly.

Remaining: authenticated seat socket routing, read auditing, transport-compatible response framing, reusable derived indexes, other record kinds, role/config integration, mirrors/projections/distillation and the broader #717/#719 acceptance work. This is an internal Go storage API, not a full socket-to-ledger acceptance proof. Darwin compilation is not native execution; no live charter, activation, owner mutation, credentials or act9 were performed. Both issues remain incomplete and PR138 remains draft.
