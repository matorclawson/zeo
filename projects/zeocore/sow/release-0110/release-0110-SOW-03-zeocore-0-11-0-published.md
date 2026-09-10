---
sow: release-0110
n: 3
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Version 0.11.0 passes full gates and exact-version PyPI smoke with release
  tag and GitHub notes published
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-10 release changelog tag and notes
ledger:
- claim: release-0110-gate-and-versioned-documentation
  state: SHIPPED
  commit: zeocore@4fb6dc9c
  check: make verify
- claim: release-0110-published-and-independently-installable
  state: SHIPPED
  commit: zeocore@4fb6dc9c
  check: Production Actions run 34424599507 success; exact PyPI 0.11.0 artifact hashes
    equal TestPyPI; clean Python 3.14.3 exact-version base and runtime-host installations
    execute both offline examples and CLI refusal; GitHub release body equals RELEASE_NOTES.md
supersedes: release-0110-SOW-02-tag-pushed-and-production-approval.md
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# Zeocore 0.11.0 published and independently verified

Closes the release requested by the Operator and advances SOW02 after the Operator confirmed the production deployment approval. Workflow https://github.com/profrodai/zeocore/actions/runs/34424599507 completed verification, build, PyPI trusted publication, exact-version installed-package smoke and GitHub release creation successfully. The TestPyPI job correctly skipped. GitHub release https://github.com/profrodai/zeocore/releases/tag/v0.11.0 is public, non-draft and non-prerelease, published at 2026-09-10T01:33:05Z. Its body equals the tagged RELEASE_NOTES.md exactly.

Remote annotated tag v0.11.0 retains object 789ca81e9529ba9308c3cf5feb3d04e012ce1259 and peels to reviewed merge 4fb6dc9cbc7ad54b47ca74614f4f34c740a573e1. The changelog, version, lock metadata, README, examples guidance and release notes are delivered in that tree. The full local gate passed 4146 tests with four skips and 90.75 percent coverage; PR, main and production CI passed. The release includes supervised Runtime hosting, meeting-v1 adapters, registry corrections and searchable documentation.

Both real PyPI artifacts were independently downloaded and verified against index metadata and the TestPyPI rehearsal. They are byte-identical to the staged files. Wheel SHA256: 5b17cb2d04c11a6c6a43f180bf1be797021b5475b83055e43ad8270843f18e25, 739169 bytes. Source archive SHA256: a241edc0a43cd8e69f1ee2796c578eee056d7243d06f1ce0c8b146619481fd79, 1558609 bytes. The package metadata confirms version 0.11.0 and Python >=3.14.

An independent empty Python3.14.3 environment installed exact zeocore==0.11.0 from real PyPI with no cache. Base meeting and hosted imports passed without rfc8785. Installing zeocore[runtime-host]==0.11.0 then passed both complete offline examples and the actual CLI refusal without inherited Runtime authority. The first resolver attempt briefly reported no matching version despite successful hosted smoke and artifact metadata; the Simple index was then verified to list both0.11.0 files, and an unchanged retry succeeded. This is consistent with short index propagation, not evidence of a package correction. No configuration, index order, version or published bytes were changed to obtain that pass.

The final production artifact record, complete workflow log and independent smoke log live under projects/zeocore/evidence/release-0110-20260910. Earlier staging evidence and approval checkpoints remain intact. All requested release work is complete. The separate Runtime/ZEOconnect joint wire and real application/effect acceptance sequence remains open under runtime-app-interoperability; this package release does not close or certify that scope.
