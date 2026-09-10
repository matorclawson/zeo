---
sow: release-0110
n: 1
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Version 0.11.0 passes full gates and exact-version PyPI smoke with release
  tag and GitHub notes published
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-10 release changelog tag and notes
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# Zeocore 0.11.0 verified on TestPyPI and merged for production

The Operator requested a PyPI release, changelog, release tag and notes after PR66 merged. Version 0.11.0 is the additive release for the supervised Runtime host, meeting-v1 adapters, legacy registry fixes and searchable documentation. Core commit c4283bd264774cb9259db4da3a3ee8503b90d653 updates the version and lock metadata, dated changelog, release notes and public installation guidance. Both new examples use the versioned package from the matching checkout. Runtime/ZEOconnect joint wire and real application/effect acceptance remain open; package availability does not establish interoperability.

The release workflow now installs the runtime-host extra after proving base imports, executes both offline examples and checks that the installed CLI refuses invocation without launch authority. GitHub release creation waits for a successful published-package smoke test. A structural regression guard protects that job dependency. Full verification initially exposed a fixture pinned to provider version 0.10.0; the host correctly refused the installed 0.11.0 distribution. The fixture now reads installed distribution metadata. The targeted failing test and release guards pass, followed by the complete unrestricted gate: 4146 tests passed, four normal skips, no deselections, 90.75 percent coverage. The mandatory pre-push gate repeated successfully. Strict MkDocs and build gates pass. Earlier failed evidence is retained alongside the passing log.

The both-index release preflight passed before staging: prior release 0.10.0 returned HTTP200 and 0.11.0 returned HTTP404 on each index. TestPyPI workflow https://github.com/profrodai/zeocore/actions/runs/34423929947 ran at c4283bd2 and completed full verification, build, OIDC publication and exact-version Python-floor smoke successfully. Production and GitHub-release jobs correctly skipped. Separate clean Python3.14 installed-wheel checks confirm base meeting/hosted imports without rfc8785, both examples after installing the host extra, and CLI refusal without Runtime authority. Dependencies resolve only from real PyPI.

Downloaded artifact hashes match index metadata. The staged wheel is byte-identical to the locally verified wheel: SHA256 5b17cb2d04c11a6c6a43f180bf1be797021b5475b83055e43ad8270843f18e25, 739169 bytes. Staged sdist SHA256 a241edc0a43cd8e69f1ee2796c578eee056d7243d06f1ce0c8b146619481fd79, 1558609 bytes. All877 shared file payloads equal the local archive; only the local archive has four derived import-linter cache files. The staged archive is cache-free. Its876 tracked file payloads match the release commit; PKG-INFO is generated metadata. The outer sdist hashes are deliberately not claimed equal.

PR67 https://github.com/profrodai/zeocore/pull/67 received rodriveracom approval on exact head c4283bd2 and the Operator merged it. Main4fb6dc9cbc7ad54b47ca74614f4f34c740a573e1 has the identical tested tree. PR verification, documentation, verify-all and zeo checks all passed. Production sequencing now awaits final main CI before annotating v0.11.0 at that merge commit. The release request already authorizes the tag and publication. GitHub's pypi environment separately requires reviewer rodriveracom; do not bypass that mechanism. After approval, require OIDC publication, exact-version smoke and GitHub release success, then independently check real-index artifacts and installed examples.

Evidence is preserved in projects/zeocore/evidence/release-0110-20260910. This is a durable pre-production checkpoint, not a claim of real PyPI publication or tag creation. Do not rerun the both-index FREE gate after staging expecting TestPyPI0.11.0 to remain unused. Later work appends a new SOW in this release-0110 chain.
