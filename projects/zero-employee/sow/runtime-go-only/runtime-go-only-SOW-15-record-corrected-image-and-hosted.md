---
sow: runtime-go-only
n: 15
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
supersedes: 14
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — corrected CI image built; updated full gate running

## Image failure and correction

The SOW14 build route executed successfully, producing image `sha256:103c9a63ee9ae8a5c23cd4bcb3cd79812ef666308ee3396a3a2772434d815e83`. Qualification request `98bb34a3033a3126cc3dbfb3f72bafa65aa6390982fce043e75a0ffc222ec36c` FAILED because `/usr/bin/python3` remained in the pinned upstream Go base. The image was not admitted for final verification. Package measurement request `8d63afa129d7d2b7a404e1d68c7dae47d42a25a580cc928b26a21813200a0b47` captured all 208 package/dependency rows; independently received artifact SHA256 is `e9d4de9b7673fbd65378db19a42a956027a0ac9bbfb22524a95b57a3b15a92d5`. An earlier measurement request failed before execution due to workflow interpolation; its original failed receipt remains intact.

Product correction `93db78f` verifies the exact nine measured package versions, removes that explicit Python/Mercurial dependency closure offline with dpkg, and refuses dependency errors, package audit findings, package/executable/file residue or missing retained tools. It invokes no dependency resolver or forced dependency bypass. Tests execute the actual rendered Docker RUN against inert command fixtures, including version drift, removal failure and three residue cases; the independently captured package table checks the removal closure.

Request `8137d673598460efefe1fa29647962c34b8e5b8fc66ce1e5f84d7ca0f1845e8f` PASSED isolated bootstraptools and guestcleanup race tests plus corrected context generation at `9152df0b942f2f5d0dd690c6678fee4f0ec4629c`. Plan digest `98e9511bbd85dd3a65c5ee68a68c37c1d358263d7cb0a236d582eeb95dcd2ee7`; full log SHA256 `5399716b15da0ca60e4814b29ffab4319713ebc28d9e6b7c1f38ec2107995ed5`. The Principal read the complete log and independently verified the received four-file tar, directory, modes, sizes and content hashes. Context SHA256 `c909e51dfb0b62b8c5d88564edcc319bf25baf887b8d123f1879e57737ec0193`; manifest `8fa3e01e0da15ff35ddfd3cdf40f6bfc0dbd4d22da92e15d10aada3c10376fd1`; generated Dockerfile `f23ec2791a4e1a7c896ffe3be5f712b37ba3dcd57829a0ac799c69ff0fdfadfd`.

The same pinned guest-only Docker route built image `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`, unique tag `zeo-ci-toolchain:go-only-9152df0b-v3`. Trusted build script `/tmp/zeo-ci-image-build-v3.sh` SHA256 is `58669169a1c2f8ef4cd5993ccb0dc663f5f3d335cabb00936d8b26150ba5baf0`; full build log SHA256 `821cec4ebdcac3e734d89746a86ddb77d296c333f1ff368a7a6c645cb5073268`. All 14 build instructions completed. Two package-maintenance diagnostics reported an already absent `/usr/lib/python3`; dpkg completed, its audit was empty, and the independent post-removal checks passed. These diagnostics are retained rather than filtered from the log. This is build evidence; full-image verification remains pending below.

## Controller and helper correction

Product `1973578` replaces the helper's pathname-only `/Users` refusal with bounded kernel mount evidence, owned canonical HOME and credential/agent checks, repeated at cleanup boundaries. Existing request/source/outcome, Docker overlap, durable marker and replay checks remain. Independent review `6688cb7:docs/migration/go-only-ci-controller-acceptance-review-20260911-v2.md` found no new scoped source blocker; it explicitly distinguishes local filesystem checks from VM identity supplied by the pinned Colima transport. No hostile-root containment is claimed.

Product `7e2744f` also reserves native command names before the migrated corpus-path fallback. Isolated request `6a2996695ee19dce813df2f3395f54fbee712bb25fe1f9a51e2b8a90f9ad4393` PASSED the real CLI file/directory shadowing and explicit relative corpus-path tests. Full log SHA256 is `963705907e1dfa3a570e7a00334bd8cc41ea137b954520bef6f39ea4d4ce7f9b`. Actual helper installation and owned-job retirement remain unperformed, requiring received-binary checks and scoped Principal acceptance first.

## Native mechanical verification and publication sequence

The Principal adopts product `8d4b016:docs/migration/go-only-native-qualification-route-review-20260911-rev2.md`. The existing `.github/workflows/operator-native.yml` explicitly qualifies draft PRs on pinned GitHub-hosted macOS, checks out the exact source without persisting credentials, and runs Swift suites, Operator compilation, team tests, InstallerLayout compilation and renderer tests with ad hoc signing. This finite mechanical route does not depend on Tart's unfinished protected transport. It does not prove service/window behavior, native custody, signed distribution or receiving-machine acceptance.

The SOW14 final sentence combined review-branch publication with final retirement publication too broadly. Under the existing implementation directive and RULING437, the Principal authorizes publishing an explicitly draft simulation review branch **after** its exact SHA passes the full required gate and the existing trusted publisher verifies the original signed receipt, source cleanliness and allowed repository/ref. This supplies hosted mechanical evidence without importing deletion into active integration or main, changing a live installation, or claiming archive completion. History and original source remain preserved. Final retirement import/merge and deployment still require the accepted archive and replacement gates. No gate is weakened and no product branch has yet been published during this migration.

## Frozen next qualification and outstanding work

Active integration is `8d4b01662544e731a9f9fe2906fa135dd34551f4`; simulation is `fb92ed06b3a97c4c62053cb646e14a6251652ad9`, clean with only the original 262 manifest-bound deletions as its difference. Full gate/build request `326cb72a11bea8c213cfac943657fddcecd019b8acf36ab077bea4d62d26286a` is running on the corrected image under plan `runtime-go-only-new-image-20260911-v2`, digest `69a6dba9ee8bb119358c2614e9948ba30c5c277246af1edbdaddf05938a477f7`. It checks image contents/tool hashes, runs full make verify and builds exact-source Darwin controller/Linux helper artifacts. Its result must be read and recorded; this SOW does not predict success.

Archive creation access and provenance of the remaining 22 findings across 12 values still await the two existing Operator questions. No identity switch, secret transfer, history rewrite or archive claim occurred. Finish helper/controller qualification, hosted/native behavioral and installed-enforcement checks, distribution/recipient acceptance, and independent archived-destination verification. CI remote policy writes remain held on the unsupported provider guarantee recorded in SOW11. Staffing and five actual operating days remain separate. Implementation continues.
