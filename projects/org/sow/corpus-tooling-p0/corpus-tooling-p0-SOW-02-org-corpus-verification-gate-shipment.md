---
sow: corpus-tooling-p0
n: 2
schema_rev: 17
project: org
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-06
branch: stream/corpus-tooling-p0/sow-02
last_head_sow_repo: 83f27b1da586277fbbcaa920b33f18515faf0fcd
last_head_work_repo: b5ea60a53fd8ae97361171bb487fb88f7b323e54
sow_worktree: /private/tmp/org-corpus-tooling-p0-fresh
supersedes: 1
work_worktree: /private/tmp/org-corpus-tooling-p0-fresh
---

# Corpus tooling P0 — corpus gate shipment

## Outcome

The org corpus now has a root `Makefile` whose `make verify` invokes the complete gate contract found in current workflows and tools. It checks executable prerequisites, Python syntax, the collected corpus tests, message-envelope self-tests, mirror self-tests, brief identities, corpus-wide ruling and SOW identities, fixed-name doctrine bridges and declared revision currency, cold-start skill mirror identity, and every changed SOW/ruling through `zeo doctor --changed`.

The corpus has no configured formatter, linter, or typechecker. The gate states each absence explicitly as `NOT CONFIGURED`; it does not fabricate a green tool result. Any configured command or prerequisite failure stops the Make target nonzero.

The `.claude` and `.codex` cold-start skills are byte-identical to the runtime packaged skill and describe full ten-item evaluation, fail-closed containment, append-only supersession, collision refusal, repeat safety, and the explicit compatibility mode.

## Verification and shipment

- Corpus implementation commit: `b5ea60a53fd8ae97361171bb487fb88f7b323e54`.
- Runtime companion commit: `zero-employee@6fec96672dae1059a27553067a6351b06b9a3085`.
- Runtime filing commit: `83f27b1da586277fbbcaa920b33f18515faf0fcd`.
- `make verify` on the fresh current-main transplant passed with 88 pytest tests, 7 of 7 message-envelope self-tests, 8 of 8 mirror self-tests, 6 explicitly reconciled historical brief collisions, zero ruling-number collisions across 374 files, zero SOW-number collisions across 2,601 files before this chain was added, doctrine identity green, and no changed-document defect.
- The implementation was transplanted byte-for-byte from the superseded worktree after origin/main advanced from `0ce9de6` to `2d451de6`; the exact owned-path overlap audit was empty and the old worktree was preserved.
- Remote runtime equality was verified against `refs/heads/stream/corpus-tooling-p0/runtime-01`. Remote corpus equality is verified against `refs/heads/stream/corpus-tooling-p0/sow-02` after each filing commit.

## Priority-one brief delivery state

The reported priority-one brief was not located by exact phrase across current corpus bytes, remote refs, git history, or durable GitHub issue/PR surfaces. The located LCA handover and PR both record that its bytes were undelivered and unseen. Brief 93 independently grounds the append-only full-survey requirement, but is not equated with the missing brief.

## Remaining risks and honest skips

- Runtime full gate: one documented skip in `tests/test_digest_item4.py` because the sibling org digest hook was absent; structural coverage ran and all other 1,099 tests passed.
- Corpus format, lint, and typecheck categories are absent rather than skipped silently; the Makefile reports them as unconfigured.
- No approved external containment provider is integrated, so target-owned cold-start gate rows remain `CANNOT-COMPLETE` rather than executing with access to host credentials, keychain, network, or outside files.

All decisions and ruling requests this session are filed in the SOW chain: yes.

## Resume pointer

Principal integration should review and merge the runtime branch and corpus branch separately. No merge or production lifecycle action was performed by this stream.
