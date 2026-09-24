#717/#719 checkpoint: protected runtime work-ledger startup configuration.

PR https://github.com/rodriveracom/zero-employee/pull/138 now has exact head `ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`.

The runtime now loads existing organization ledger checkouts from a private, exact-byte SHA-256-pinned closed configuration. All entries validate before the mapping is installed; duplicate organizations/repositories, overlapping roots, unsafe permissions/aliases, wrong origins and executable pins refuse. Every Git command rechecks its executable pin. Run-only flags refuse other daemon actions. Loading creates no checkout, ledger control state or actor grant. The actual managed-helper Unix-socket integration now uses this loader, with additional adversarial and read-only configuration tests.

Under the operator's explicit delegation of existing-zeoci qualification and receipt-bound publication, this exact head PASSED the socket integration, 13 targeted race packages, six Darwin compilation checks and full `make verify`. Signed request `eb4653387ff33f7877eefaf9d260f5586a38523ae158a3ef7d94fc58186ad945`; plan digest `0c843955b92544ed90ef2becfc13a4e10fdc64d497585bf84f872ff517a5d480`. Source/log hashes and post-run clock/custody checks verified. The qualified publisher returned PUBLISHED with receipt digest `sha256:d267b08661e5cfbdfe1f2932685ba24f7ca583fee53c2edbc26275a804d56297`. Independent GitHub ref and PR-body readbacks matched.

GitHub Woodpecker pipeline 67 was PENDING at readback, separate from the PASSED zeoci gate. The preceding checkpoint's Woodpecker pipeline 66 is now independently confirmed SUCCESS.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v29.md
SHA-256 `e869a98eb033287b5d8559930041b3d7428a1be39635c57fd5977ba58d2f98f6`, 69,755 bytes; independent release download matched exactly.

Remaining: authenticated read socket and cross-lane audit, frame-compatible query output, other kinds/verbs, mirrors/projections/distillation and broader #717/#719 acceptance work. No store is configured by default or installed live. Runtime UID/platform libraries remain trusted; pinning is not hostile same-UID containment. Darwin compilation is not native execution or power-loss proof. No live charter, controller/worker activation, live owner/credential operation or act9 was performed. Both issues remain incomplete and PR138 remains draft.
