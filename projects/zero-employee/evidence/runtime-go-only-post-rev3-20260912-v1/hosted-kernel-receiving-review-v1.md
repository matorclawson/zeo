**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Current-source hosted kernel and courier receiving review

PASS for the bounded hosted mechanical job at `4875aa84a219b83ba9ea9f8d00686dcd029a84a9`. This is a new receiving record, preserving the earlier run 34697694779 record. It does not report the separate Swift job as passing.

GitHub run [34698083329](https://github.com/rodriveracom/zero-employee/actions/runs/34698083329), attempt 1, job [103564924831](https://github.com/rodriveracom/zero-employee/actions/runs/34698083329/job/103564924831), ran from 2026-09-12T14:02:01Z to 14:02:39Z. All eleven reported steps, including source admission, exact Go setup, tests, final source evidence, upload and cleanup, completed successfully. The actual executing workflow came from merge commit `396f423fbacf4b1aad09c01d3f47e015b7931637`; its separately received raw bytes equal the tested source's workflow blob, SHA256 `52f49a63140cb1a755bfbe9925f45e45e52d7a23bf4c4bbaba46849aaaae3f15`.

The full 470-line, 39,594-byte job log and complete 9,440-byte driver log were read. The latter is byte-for-byte the ordered concatenation of both module logs and all five selected-test logs. All seven command exits and seven tee exits are zero; qualification, tests and final-evidence exits are zero. There are no reported failed or skipped tests. Provider warnings concern Node 20 actions being forced onto Node 24 and Node library deprecations; no insecure runtime override was introduced.

The received ZIP contains exactly 44 flat regular files, 28,921 bytes uncompressed. All 43 SHA256 manifest entries and the complete inventory match the extracted bytes. The actual source-before/source-after identities match the requested source, both status files and final diff are empty, and both lockfile hashes equal their original source blobs. All three source-input hashes were independently compared with raw Git blobs. Exact selected names, package paths, anchored run expressions, timeout and count flags were compared against the source workflow. The selected Go packages and lockfiles have no changes between source 142c29c898353e3466c580913b2c436da6556df0 and this source.

| Observed group | Top-level names passing |
| --- | ---: |
| Process identity | 4 |
| Service kernel caller and disconnect cancellation | 1 |
| Courier guard | 6 |
| Courier send with inert fixtures | 5 |
| Courier classification | 28 |

All 44 literal selected names pass, with 18 passing subtests. This represents 43 substantive top-level cases plus `TestProcessPeerChild`, whose standalone invocation returns when its fixture environment is absent. Its substantive child behavior is exercised by `TestUnixPeerIdentityComesFromConnectingChild`; source `internal/processidentity/identity_test.go:77` confirms the distinction. It is not 44 independent behavioral proofs. Complete names and outcomes remain in the five `.tests` and `.log` files.

Actual venue observations are macOS 15.7.9 build 24G830, arm64 image 20260907.0337.1, Xcode 26.3 build 17C529 and SDK 26.2. Setup explicitly selected and downloaded Go 1.27.0, and the actual test driver recorded `go version go1.27.0 darwin/arm64`. The job recorded compiler SHA256 `a19a71df81715c12d9a7e81bab036c12696fec1ddbd4258b48a2131a9080b267` at `/Users/runner/hostedtoolcache/go/1.27.0/arm64/bin/go`; compiler bytes were not separately received, so this is a job measurement rather than an independent binary rehash. Tests used the existing locked modules after verification with dependency resolution disabled during tests.

| Received artifact | Bytes | SHA256 |
| --- | ---: | --- |
| ZIP, artifact 10299243291 | 13940 | d46e1889a34a60f13d2dcfef51e92f1dce6680f5aa81a6a1a282dae6b5b99575 |
| Full job.log | 39594 | a9d065204eefc0ef825ae6768e58f3cc1156871b9fda1de5ae12b5b59f15bc9c |
| extracted/test-driver.log | 9440 | ecc3f46195e36a2e33d2913e9e2243305a43b21e8544316d57b069988c280447 |
| extracted/evidence.sha256 | 3730 | 57abfe76172f49edb3ffd39a6f8245d22b4a410f004611c0de21167ed0b0d987 |
| verification.json | recorded locally | 69848f95eb05ba07696bca759bc5f3554a527dcf90462efd82bfbc8df174f7e8 |

The received ZIP hash agrees with both the artifact API digest and upload log. Source/evidence data and the factual verification output are retained together in `/tmp/zeo-kernel-courier-receiving-34698083329-v1`. A trailing metadata-display command initially had an extra closing parenthesis; the complete verifier had already succeeded and written its output, and the corrected read-only metadata display then succeeded. No candidate code was executed locally.

Limits: this is hosted kernel/socket and offline courier mechanical evidence. It does not establish protected native custody, Tart equivalence, launchd lifecycle, live provider send, daemon cutover or crash recovery, root publication authority, signing or release receiving acceptance. Ordinary GitHub job metadata and artifact checksums are not the separately required protected publisher receipt. This worker authored the workflow earlier; this task independently checked actual provider evidence against frozen source, and is not a claim of independent source-author review. No product files, service state, VM state, Git refs or remote publication were changed for this receiving review.
