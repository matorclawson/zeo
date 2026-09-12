**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# PR115 exact 727ac7cb hosted native receiving v1

PASS for the actual two bounded native jobs below. This is fresh receiving for source `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`, not inherited fdd4b87a evidence. The separate unchanged Operator workflow again failed before creating jobs, with cause UNKNOWN. No all-checks-green, installation, protected custody G13, signing or live courier acceptance is claimed.

The receiver used read-only GitHub APIs and committed-source reads, then data-only ZIP/log/JSON verification. No candidate executable, host build/test, workflow dispatch, service mutation, credential extraction or repository mutation occurred. The entire actual 376-line unit log, 470-line kernel log, qualification log and test-driver log were read. Complete sublogs were then checked for identity, command vectors, every test result and exit, and all hashes.

## Actual runs and source attribution

PR https://github.com/rodriveracom/zero-employee/pull/115, branch `principal/runtime-stable-publication-20260912-v1`, repository ID 1328057021.

| Run attempt 1 | Job | Actual result and interval UTC |
| --- | --- | --- |
| [CI 34717349458](https://github.com/rodriveracom/zero-employee/actions/runs/34717349458), pull_request | macos-unit1 103616879131 | SUCCESS 20:31:49–20:32:30 |
| [Runtime native qualification 34717349461](https://github.com/rodriveracom/zero-employee/actions/runs/34717349461), pull_request | native-kernel-courier 103616881211 | SUCCESS 20:31:49–20:32:27 |

Every provider step in these two jobs succeeded. CI job `go` 103616879738 was skipped. Workflow `zeo` run 34717349444 was also skipped. Neither is counted as passing Go tests; the Principal's separately reported full gate 82e7 belongs to its own receipt.

The unit job executed merge `1f743bd6f001e18dc1cc9f8cc79001dffb5037b0`, parents main `07238c919d865e40e75d1f55e5b308ebe81066f8` and the exact PR head. Provider merge tree `692cee7e0246b813b19f6f0befdadb0bae20b10e` equals the original head tree, verified by local Git. Its compiled source bytes therefore equal the PR head while its embedded commit remains the merge. Do not relabel it as an exact-head binary.

The kernel job actually checked out `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`; source-before and source-after receipts both match. Its executed workflow came from the merge above, ref `rodriveracom/zero-employee/.github/workflows/runtime-native.yml@refs/pull/115/merge`. Both workflow files were received at the actual merge, decoded, checked against Git blob identities, and compared to the exact head bytes.

The committed Makefile, three workflow files, go.mod/go.sum and descended launchd/process/peer sources are byte-identical to fdd4b87a. Data-flow review therefore retains the existing source interpretation, while all runtime observations below are new. `source-bindings-v2.json` corrects an administrative comparison in v1: Ruby's UTF-8 versus ASCII-8BIT string equality labeled the unchanged Unicode-containing Makefile false. Raw-byte comparison, SHA256 and Git blob identity `40582cee63df8d75a2efecdd9b32736f1a6a2777` prove equality; no source bytes or test expectations were altered.

## Actual launchd behavior

Unit venue: macOS 14.8.9 / 23J631, arm64 image `macos-14-arm64` version `20260831.0302.1`, runner 2.337.0, Go 1.27.0 darwin/arm64. Actual checkout v4 tag resolved to `11d5960a326750d5838078e36cf38b85af677262`, setup-go v5 to `40f1582b2485089dde7abd97c1529aa768e1baff`. The tag is mutable; this records its actual resolution. Checkout persisted the read-only Actions credential until post-job removal. A 104231416-byte cache was restored. This venue is not described as credential-free or cold-cache.

`TestRealLaunchdSmoke` ran and passed in 10.26s, package 10.274s, then make go-unit1-gate-macos GREEN. Actual binary receipt: source merge `1f743bd6f001e18dc1cc9f8cc79001dffb5037b0`, SHA256 `bbb3150d546267159908c5a5d9eda6005bbd5b3331601e4c0510d16e1db527d0`. This binary was not received or executed by the reviewer.

The descended test verifies clean embedded source identity, uses a unique launchd label and owned temporary root, installs twice, checks unloaded/non-running initial state, starts and calls the real service, checks private root/socket modes, refuses a second coordinator, and validates launchctl PID plus kernel birth/intended binary across restart. Actual before PID 2405, birth `darwin:FE51C77C-9D4E-4081-90CD-05CDD0F5E169:1789245138:12088`; after PID 2548, birth `darwin:FE51C77C-9D4E-4081-90CD-05CDD0F5E169:1789245148:99603`.

Stop is exercised twice and checked registration absence/non-running status awaited. Provider post-job credential removal and orphan cleanup are recorded. Deferred filesystem cleanup errors are ignored by this test; no independent final global process/socket/filesystem census is supplied. The PASS establishes the checked temporary launchd behavior, not production cutover or two-runtime custody/recovery.

## Actual kernel and courier fixture qualification

Kernel venue: arm64 macOS 15.7.9 / 24G830, image `20260907.0337.1`, Xcode 26.3 / 17C529, SDK 26.2, Go 1.27.0 darwin/arm64. Go binary SHA256 `a19a71df81715c12d9a7e81bab036c12696fec1ddbd4258b48a2131a9080b267`. Actions pins: checkout `11bd71901bbe5b1630ceea73d27597364c9af683`, setup-go `40f1582b2485089dde7abd97c1529aa768e1baff`, upload-artifact `ea165f8d65b6e75b540449e92b4886f43607fa02`. Exact-head checkout removed credentials before tests. Private module/build caches were created, existing locked modules downloaded and verified, then GOPROXY/GOSUMDB disabled for selected tests. NO_LAUNCH=1 and ad-hoc signature selection confer no protected custody or signing authority.

Qualification, tests and final-evidence exit files are all zero. Both module operations have zero command and tee exits; module verification reports all modules verified. Source before/after is exact and clean; final diff is empty. All three source-input hashes and both final lockfile hashes match retained exact committed bytes.

Every selected command matches the executed workflow's literal `go test -count=1 -v -timeout=3m PACKAGE -run ^(NAMES)$` vector. Each saved test list exactly matches the workflow; complete group logs are contained in the complete test-driver log. Every RUN has a PASS with no duplicate/missing name, failure or skip; each command and tee exits zero.

Five groups total 44 passing top-level names and 18 passing subtests. `TestProcessPeerChild` is a top-level no-op helper unless invoked by the actual child-process test: there are 43 substantive top-level cases plus one helper, not 44 independent behavioral proofs. Package times were processidentity 0.010s, service 0.019s, courier guard 0.273s, courier send 0.017s, courier classify 0.007s. The exact 62 results follow and are also retained in verification-v1.json.

The process/peer tests exercise actual connecting-child PID/UID/parent and refuse the waited/dead identity. The service socket test records the kernel caller, cancels on disconnect, and waits for its server goroutine. Courier cases execute fixture guard/send/refusal/classification behavior, with no live provider send. Cleanup claims are bounded to the actual assertions; protected native custody G13, launchd cutover, signing, production service changes and receiving-machine acceptance remain outside this job.

## Separate failures and skips

[Operator run 34717349042](https://github.com/rodriveracom/zero-employee/actions/runs/34717349042) is a push event on this exact head, failure at 20:31:30Z. Actual suite 94036508347 has zero jobs and zero check-runs; no provider validation annotation or setup/test output was returned. Cause remains UNKNOWN. There was no dispatch or retry.

The Operator workflow is byte-identical to fdd4b87a and the already recorded main/PR114 blob `c58c4b478421cf4a651041f0143705e9764c715e`. The previous report's web 404 and gh CLI inference belong to that older run and are not claimed as newly obtained diagnostics. No reason to infer a new 727 source defect, or to silently turn this workflow failure into success, is supplied by these results. Root owns App check disposition. The separate skipped Go job and zeo workflow remain explicitly skipped.

## Exact artifact and durable evidence

Artifact ID 10305031705, name `native-kernel-courier-727ac7cb32e70bfea4220a7c90a38fa6f324ae2c-34717349461-1`, actual finalization 20:32:24Z. ZIP 13939 bytes, SHA256 `217e6e2815d0a977244ca32a20e31a7ce092b98f72891cc91ddc640a90522783`, matching upload log and provider metadata. The proven data-only ZIP verifier checked size/hash, central/local consistency, safe names/types, bounds and every CRC. All 44 members are ordinary evidence text extracted mode0600 under private0700 directories. All 43 embedded digest rows uniquely match the complete member set except the digest index itself. No received candidate binary is present.

Directory `/tmp/zeo-native-pr115-receiving-727ac7cb-20260912-v1`:

- unit-full.log: 39014 bytes, 376 lines, SHA256 `bcdd72417302dfd2055f75a88a84fa443239d551c0517df43f339c0a6bc09d24`.
- kernel-full.log: 39573 bytes, 470 lines, SHA256 `df47c4e41d27c044407839dec5f1420bde032595f63a8c403f0eb8df099d862b`.
- verification-v1.json: 26815 bytes, SHA256 `370be857f3a5f840ba6e4fa1eabd2bb13325afb0f68cd068473cb51bc812aa9b`.
- receiving-index-v1.json: 79 exact paths with sizes/modes/digests, each reread and verified; SHA256 `2b55c79b478d60fc9f9e3b1b101d9bb5d834df7baeaa7b1b63e8aa7828288dd9`. Index excludes itself. Omit only artifact-10305031705.zip for a 78-entry text/source evidence packet.

Whole-log enumeration found zero test failure/skip, panic/fatal or error-exit markers in the two native job logs and all extracted log files. Node deprecation warnings and all cleanup markers are retained, not filtered out. This zero-native-test-failure result does not erase the separate workflow failure or skipped jobs.

## Every selected test result

processidentity — 4 top-level and 0 subtests:

- PASS `TestIncarnationAbsenceIsIndependentOfExecutableAndParent`
- PASS `TestKernelProcessIdentityAndBirthRefusal`
- PASS `TestUnixPeerIdentityComesFromConnectingChild`
- PASS `TestProcessPeerChild`

service-peer — 1 top-level and 0 subtests:

- PASS `TestConsoleRecordsKernelCallerAndDisconnectCancels`

courier-guard — 6 top-level and 10 subtests:

- PASS `TestGeneratedGuardAllowsExactCallAndRefusesSecond`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{"tool_name":"SendMessage","tool_input":{"to":"wrong","message":"anything"}}`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{"tool_name":"SendMessage","tool_input":{"to":"master-zeoruntime-repo1-d5_[e2c2ff]","message":"wrong"}}`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{"tool_name":"Bash","tool_input":{"command":"ls"}}`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/not_JSON`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/[]`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{"tool_name":"SendMessage","tool_input":[1]}`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/#00`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{"tool_name":"SendMessage","tool_name":"Bash"}`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{}_{}`
- PASS `TestGeneratedGuardRefusalCasesNeverConsumeClaim/{"tool_name":7}`
- PASS `TestGeneratedGuardPayloadIsInertData`
- PASS `TestGeneratedGuardSpecificationMutationRefused`
- PASS `TestGeneratedGuardConcurrentClaimsAllowExactlyOne`
- PASS `TestGeneratedGuardDoesNotOverwritePriorEvidence`

courier-send — 5 top-level and 0 subtests:

- PASS `TestSendRefusesUnboundedDeadline`
- PASS `TestSendRefusesIncompleteDispatch`
- PASS `TestSendRefusesUnverifiedClaudeBinary`
- PASS `TestSendRefusesClaudeBinaryDigestMismatch`
- PASS `TestSendRunsAFixtureBinaryAndClassifiesUnrecognizedOutputAsAmbiguous`

courier-classify — 28 top-level and 8 subtests:

- PASS `TestClassifySuccessOnFullCorrelatedMatch`
- PASS `TestClassifyRefusalOnBlockingHook`
- PASS `TestClassifyAmbiguousOnDeadline`
- PASS `TestClassifyAmbiguousOnContextCancellation`
- PASS `TestClassifyAmbiguousOnNoEvidenceAtAll`
- PASS `TestClassifyAmbiguousOnCorrelationMismatchNeverSuccess`
- PASS `TestClassifyAmbiguousOnCorrelationMismatchNeverSuccess/wrong_recipient`
- PASS `TestClassifyAmbiguousOnCorrelationMismatchNeverSuccess/wrong_payload`
- PASS `TestClassifyAmbiguousOnMatchedToolUseButNoAllowingHook`
- PASS `TestClassifyAmbiguousOnMatchedAndAllowedButNoToolResult`
- PASS `TestClassifyAmbiguousOnExitErrorAfterOtherwiseCompleteEvidence`
- PASS `TestClassifyAmbiguousOnLaterRefusedDuplicateAfterEarlierSuccess`
- PASS `TestClassifyAmbiguousOnMultipleToolUsesEvenWhenAllMatch`
- PASS `TestClassifyAmbiguousOnBlockedHookWithContradictoryToolUse`
- PASS `TestClassifyAmbiguousOnTruncatedCapture`
- PASS `TestClassifyIgnoresToolResultNotJoinedToThisAttempt`
- PASS `TestClassifyAmbiguousOnHookResponseWithNoMatchingStarted`
- PASS `TestClassifyIgnoresEventsNestedUnderAnUntrustedPayloadKey`
- PASS `TestClassifyAmbiguousOnMalformedLineAppendedToOtherwiseCleanCapture`
- PASS `TestClassifyAmbiguousOnSuccessFalseWithMsgIDPresent`
- PASS `TestClassifyAmbiguousOnConflictingSuccessBetweenContentAndTopLevel`
- PASS `TestClassifyAmbiguousOnConflictingSuccessBetweenContentAndTopLevel/content_false,_top_true`
- PASS `TestClassifyAmbiguousOnConflictingSuccessBetweenContentAndTopLevel/content_true,_top_false`
- PASS `TestClassifyAmbiguousOnExplicitIsErrorContradictingSuccess`
- PASS `TestClassifyAmbiguousOnConflictingMsgID`
- PASS `TestClassifyAmbiguousOnDuplicateHookIDWithDisagreeingContent`
- PASS `TestClassifyIdenticalDuplicateHookHalfIsNotAConflict`
- PASS `TestClassifyAmbiguousOnDuplicateToolResultWithDisagreeingContent`
- PASS `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders`
- PASS `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders/hook_forward`
- PASS `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders/hook_reversed`
- PASS `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders/result_forward`
- PASS `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders/result_reversed`
- PASS `TestClassifyAmbiguousOnMalformedReceiptContent`
- PASS `TestClassifyAmbiguousOnToolResultWithNoSuccessField`
- PASS `TestClassifySuccessOnRealCaptureReplay`
