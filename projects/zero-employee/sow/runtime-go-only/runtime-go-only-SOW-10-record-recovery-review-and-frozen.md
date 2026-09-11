---
sow: runtime-go-only
n: 10
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-11 implement elders acceptance under Judge
  Dredd authority
supersedes: 9
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — implementation continues; archive retirement and deployment unqualified

## Continuation and independent review

Operator Judge Dredd authority and elders acceptance in issue688 remain the charter. Product integration master/runtime-go-only-20260911 is committed through 77ca47dc367c3e241cbcd456a44275e84660dc05. Org PR690 remains the implementation record. No product push or live installation has occurred.

Independent source reviews are preserved in docs/migration/go-only-cutover-review-20260911-rev1.md and rev2.md. Rev1 found incomplete durable event publication, readiness retry collisions, restoration exceeding apply-only authorization, recovery before the old process was fenced, staging collisions, executable/path custody issues, and unsigned CI policy authority. Commits6423488 and f1fb77c plus CLIee912b9 implement repairs; the latter signed CI approval changes still need isolated qualification and independent review.

Rev2 at source6423488 retains two unresolved findings. After restoring the old writer, a later attempt could reuse its original work snapshot and omit newly accepted work or rewind acknowledgements. A new custody epoch must snapshot actual fenced state on every attempt. Filesystem ancestor checks also have a gap between validation and mutation: held directory handles and deterministic exchange tests are required. These repairs are underway, not accepted by the earlier package pass.

The projection writer now uses the same relay principal.lock and exact snapshot comparison as other writers (root9bfb5ec and7a65873), preserving metadata and refusing changed ownership or stale authority. Atomicity is per file; no all-or-nothing crash transaction across a batch is claimed.

## Qualification evidence

Signed request72cb7075c5dca57355c1f110aa8547086ab29668b358d067ae27201828311c69 at60af373f0297a2f28b828fcab4176e28d4224dfc FAILED. Formatting and vet passed; race tests passed except a hook diagnostic test. The installed Go1.27 gofmt now returns failure for -d formatting differences. Commit37ec60a uses -l to distinguish formatting from syntax failures without weakening the test. Later isolated package verification includes that repair.

Request3e567f48bb1ce54786cc0b5b80a232fc39b3fb8e65ab20eb70b0b93cb400712b at a673d0afb078cf1b15f864578f1c4cb4b95c118d PASSED its selected archiveaudit, release support, repositorycheck, relay, service and runtimecutover packages and completed history inspection. Log SHA25645a42b6406d6ecc03ed511b1f258e4a10c041cfcc35f407440a5e63ac5c55f64. This is not the final full gate.

The archive audit scanned748 commits,2840 trees,3336 blobs and zero annotated tags, including raw commit messages and identities. Status is review_required, scanner exit3; the execution receipt accepts inspection completion, not clean history. Report SHA256794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951 and content manifest SHA25638f2ade15d5b613c767dc06458bbd8994e560a74519ca77b16ae1900f62a1c34. The report was retrieved read-only and its hash matches the signed log. Redacted findings need disposition before transfer; no universal secret-absence claim is made. The existing complete bundle remains staged locally. Destination access for rodriveracom/zero-employee-python-archive is still pending Operator action; no Python source files have been removed.

## Compatibility and narrow safety corrections

Inventory docs/migration/go-only-source-inventory-20260911.md accounts for190 Python sources, three disguised programs and108 consumer views at the stated baseline. Inventory coverage does not establish behavioral equivalence. Human command tables and text output have been restored at77ca47d; lint formatting and actual runtime version propagation are being completed.

Principal decision: duplicate frontmatter keys and unterminated frontmatter must be refused as ambiguous or malformed governed metadata. These are explicit safety-contract corrections, not parity claims. Frozen legacy outcomes remain unchanged in the reference fixture, with only named cases carrying distinct Go expectations and rationale. No other discrepancy is preapproved. Cosmetic JSON-only output is not authorized by a language migration.

The one-time legacy comparison is isolated and temporary. Request8da17f0bc1b3410b8e0c282ae2d1efd53831204d434e119aa6d2a5de825f2f7f is running at77ca47d with plan digest f214d0cdf4cf4b0c1b53d68d8fd8d8878a203c35b0dbc44d43b9e0a7300d4101. It extracts frozena3ce04bf, installs its existing frozen uv.lock dependencies inside the credential-free worker, and runs externally supplied hash-bound reference scripts. Tooling runner SHA2563d852da6ebbf2fc2557d5fcb1cb09ac1feaa39f0c3e85be29cfa6b7cbc26e136 and corpus runner SHA256d438f8e9eaab470343edb2405b337cb3972b177e72e76fe0be6a2f1e5a89ae66. Only captured neutral JSON and provenance enter final Go tests, which must run without Python and without silent reference skips. No reference results are claimed before the receipt is read.

## Remaining work

Finish recovery repairs and independent review, resolve actual reference differences, run full isolated gates and received-artifact/native checks, verify archive access and history disposition, transfer and independently verify the private archived destination, then remove retired source and packaging and enforce the no-Python gate. Qualify the Go CI image and real console replacement. Actual macOS process interruption, installer/signing and recipient proof remain unqualified; unit tests are insufficient. Installed consumers remain unchanged. Product publication must use trusted signed receipt authority. Original staffing obligations and five actual operating days remain separate.

All decisions and review findings through this checkpoint are filed in this SOW chain or the referenced immutable review artifacts. Work continues.
