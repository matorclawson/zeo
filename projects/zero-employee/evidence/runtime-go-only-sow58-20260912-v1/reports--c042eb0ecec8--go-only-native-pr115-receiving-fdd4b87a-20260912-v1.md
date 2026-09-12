**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Runtime PR115 independent hosted native receiving v1

Verdict: PASS for the two bounded native jobs described below. A separate, unchanged Operator workflow failed before any jobs were created; its cause remains UNKNOWN. This is not an all-checks-green assertion and does not close protected native custody G13 or authorize installation, signing, cutover, or live courier sending.

The receiver performed read-only GitHub API, local committed-source reads and data-only receipt verification. No received executable, candidate build/test, workflow dispatch, service mutation or credential extraction occurred on the host. The entire 376-line unit log and 470-line kernel log were read, together with the entire kernel qualification and test-driver logs. The receiver then checked every selected command, test result, phase exit and embedded digest mechanically. Earlier PR114 results were not substituted for this run.

## Exact source, events and execution

PR: https://github.com/rodriveracom/zero-employee/pull/115

Head `fdd4b87a8f882f2402f6b58795f4bb247101c43f`, branch `principal/runtime-stable-publication-20260912-v1`, repository ID `1328057021`.

| Actual run | Actual job | Result and interval UTC |
| --- | --- | --- |
| [CI 34716042388](https://github.com/rodriveracom/zero-employee/actions/runs/34716042388) attempt 1, pull_request | macos-unit1 103613344628 | SUCCESS, 20:05:14–20:05:52 |
| [Runtime native qualification 34716042409](https://github.com/rodriveracom/zero-employee/actions/runs/34716042409) attempt 1, pull_request | native-kernel-courier 103613344608 | SUCCESS, 20:05:14–20:05:54 |

Every step in these two jobs has provider conclusion success. The separate CI job `go` 103613345348 was skipped. No full Go-suite result is attributed to that skipped job; the Principal's separately supplied full-gate v30 result is outside this receiving proof.

The unit job actually checked out PR merge `f2f806518db73bfb2ad2101532c03c5bac4dbff1`, with parents main `07238c919d865e40e75d1f55e5b308ebe81066f8` and the PR head. Its tree `f821769dd9735222ef8ced61ac1482b0a3326ef3` equals the original head tree, verified from local Git and provider commit metadata. Thus its bytes equal the head, while its embedded commit identity is the merge. It must not be relabeled as an exact-head binary.

The kernel job actually checked out the exact PR head. Its workflow identity is the PR merge above, with ref `rodriveracom/zero-employee/.github/workflows/runtime-native.yml@refs/pull/115/merge`. Both executed workflow files were retrieved at the actual merge via provider contents API, decoded, checked against Git blob identity, and found byte-identical to their head versions. The saved Makefile, Go lockfiles and descended launchd/process/peer source files are also byte-identical to those already reviewed for PR114.

## Native launchd evidence

The unit runner was macOS 14.8.9 / 23J631, arm64 image `macos-14-arm64` version `20260831.0302.1`, runner 2.337.0, Go 1.27.0 darwin/arm64. Checkout used the v4 tag resolving in this actual run to `11d5960a326750d5838078e36cf38b85af677262`; setup-go v5 resolved to `40f1582b2485089dde7abd97c1529aa768e1baff`. The tag is not described as an immutable pin. Checkout persisted its read-only Actions credential until recorded post-job removal; a 104231416-byte Go cache was restored. This job is not described as credential-free or a cold-cache build.

`TestRealLaunchdSmoke` actually ran and passed in 10.36s, package result 10.378s, followed by make go-unit1 GREEN. The actual binary source receipt is merge `f2f806518db73bfb2ad2101532c03c5bac4dbff1`, SHA256 `04b483509a2624eb9af0f4530c7f27a15ebed2e0cb1089212e191cd44d38608c`. The binary was not downloaded or executed by this receiver.

The test checks build revision and clean-source status; uses an owned temporary root and unique launchd label; installs twice; asserts unloaded/non-running initial state; starts and calls the actual service API; checks private root/socket modes; refuses a second coordinator; and observes real launchctl PID and kernel process identity before and after restart. Actual restart evidence:

- before PID 17293, birth `darwin:701A7E8E-6805-4906-A6B6-F08BCBEB1630:1789243539:64853`
- after PID 17622, birth `darwin:701A7E8E-6805-4906-A6B6-F08BCBEB1630:1789243549:157960`

It stops twice and waits for checked launchd registration absence and non-running status. Provider post-job credential removal and orphan cleanup are in the complete log. Deferred filesystem cleanup errors are ignored in the test source; there is no independent final global process/socket/filesystem census. This evidence proves the checked temporary launchd behavior, not production service cutover or protected custody.

## Kernel, socket and fixture-courier evidence

The kernel runner qualified arm64 macOS 15.7.9 / 24G830, image `20260907.0337.1`, Xcode 26.3 / 17C529, SDK 26.2. Go is exactly 1.27.0 darwin/arm64; installed compiler SHA256 `a19a71df81715c12d9a7e81bab036c12696fec1ddbd4258b48a2131a9080b267`. Checkout is pinned `11bd71901bbe5b1630ceea73d27597364c9af683`, setup-go `40f1582b2485089dde7abd97c1529aa768e1baff`, upload-artifact `ea165f8d65b6e75b540449e92b4886f43607fa02`. Exact source checkout did not persist credentials. The job used private module/build caches, downloaded existing locked dependencies, verified them, and disabled proxy/sumdb for the selected tests. `NO_LAUNCH=1` and ad-hoc signing selection do not claim protected signing authority.

All three phase exit files are zero. Both module command/tee outcomes are zero; module verification says all modules verified. Source before and after equals the head, both status files and the final diff are empty. All three source-input hashes and both final lockfile hashes match the retained exact source. Every selected test command is the literal workflow vector `go test -count=1 -v -timeout=3m PACKAGE -run ^(NAMES)$`; exact test-list files, command vectors and full sublogs agree. Every command and tee exit is zero.

The five groups total 44 passing top-level names and 18 passing subtests, with zero failing or skipped tests. `TestProcessPeerChild` is a child helper which returns in the top-level invocation; its substantive behavior is exercised by `TestUnixPeerIdentityComesFromConnectingChild`. This is 43 substantive top-level cases plus one helper, not 44 independent behavioral proofs. The exact names and all 62 results are retained in `verification-v1.json` and the artifact logs.

The process test checks actual connecting-child PID/UID/parent, waits for that child, and then refuses its dead identity. The service peer test checks kernel caller attribution and cancellation after disconnect, and waits for the server goroutine. Courier tests use fixtures and refusal/classification controls; no live provider message, protected courier custody, daemon cutover or receiving-machine acceptance is claimed. The artifact coverage statement explicitly says so. Filesystem cleanup is not independently certified beyond the descended tests' assertions.

## Separate zero-job workflow failure

[Operator workflow run 34716009799](https://github.com/rodriveracom/zero-employee/actions/runs/34716009799) is an actual push event on the same head, completed failure at 20:04:31Z. The provider run and suite 94033185605 show zero jobs and zero check-runs. No validation annotation, setup result or test log is available through these responses. `gh run view` says it “likely failed because of a workflow file issue”; that is the CLI's inference, not a provider diagnostic. One read-only GitHub web request returned 404 and supplied no additional evidence. No retries or workflow mutations were made.

The Operator workflow blob is exactly `c58c4b478421cf4a651041f0143705e9764c715e` at this PR head, PR114 head `195f97e4e740401a3829141c7b4918626b69d7f9`, and main base `07238c919d865e40e75d1f55e5b308ebe81066f8`. A local data-only YAML document parse succeeds; this does not validate GitHub expressions or establish the cause. The failure therefore remains a pre-job workflow issue of unknown cause in unchanged bytes, separately recorded from the passing native tests. Root owns the App check publication and disposition; this receiver does not convert the failure into success.

## Artifact and complete receiving record

Kernel artifact `10304633778`, name `native-kernel-courier-fdd4b87a8f882f2402f6b58795f4bb247101c43f-34716042409-1`, was created 20:05:50Z and is unexpired in the received provider record. ZIP length 13929, SHA256 `24564c1eb80b27dd428cd7631a291dbdb8d88146de7ad5444e7da6fd145dac8c`. The previously qualified data-only ZIP receiver validated provider size/hash, central/local records, safe member names, regular types, boundaries and each CRC. All 44 members are ordinary evidence text, written as inert mode 0600 files under a private 0700 directory. All 43 embedded evidence SHA256 rows are unique and match the complete member set excluding the digest index itself. No binary is in this artifact.

Receiving directory: `/tmp/zeo-native-pr115-receiving-fdd4b87a-20260912-v1`.

- `unit-full.log`: 39020 bytes / 376 lines / SHA256 `43adbb7de0d2e209f6ee9736e0b893bab21c96bd0725f58dc264b9219acb0ed0`.
- `kernel-full.log`: 39597 bytes / 470 lines / SHA256 `6e2bcc052ad9e1a5d154836d417e6b68df4caafafed2fa02ce0cfb920d301383`.
- `verification-v1.json`: 26821 bytes / SHA256 `9cdf99c836c8bd75faa034840dece6ffdd02812fb1cead3302a21fb89285a674`.
- `operator-diagnosis-v1.json`: 1008 bytes / SHA256 `7ac039283d2f16ed7a0f7645c19eb1c80782d0a4b6da20bed74083df9be03afc`.
- `receiving-index-v1.json`: 79 exact paths with lengths/mode/digests, every entry reread and verified; SHA256 `94ccdefec396bd8683945cac5ea7194ea820bcc62be09a404c93112fd54cbab9`. The index excludes itself. For a text evidence packet, omit only `artifact-10304633778.zip`; the other 78 indexed files are data/source text.

Full-log enumeration records zero test failures, skips, panic/fatal errors or error exit markers in the two selected native job logs and all extracted log files. It also retains every detected warning and cleanup marker, without suppressing whole logs. The known skipped separate Go job and zero-job Operator failure are explicitly outside that zero-native-test-failure statement.

## Exact top-level test census

processidentity: 4 top-level PASS, 0 subtest PASS.

- `TestKernelProcessIdentityAndBirthRefusal`
- `TestUnixPeerIdentityComesFromConnectingChild`
- `TestProcessPeerChild`
- `TestIncarnationAbsenceIsIndependentOfExecutableAndParent`

service-peer: 1 top-level PASS, 0 subtest PASS.

- `TestConsoleRecordsKernelCallerAndDisconnectCancels`

courier-guard: 6 top-level PASS, 10 subtest PASS.

- `TestGeneratedGuardAllowsExactCallAndRefusesSecond`
- `TestGeneratedGuardRefusalCasesNeverConsumeClaim`
- `TestGeneratedGuardPayloadIsInertData`
- `TestGeneratedGuardSpecificationMutationRefused`
- `TestGeneratedGuardConcurrentClaimsAllowExactlyOne`
- `TestGeneratedGuardDoesNotOverwritePriorEvidence`

courier-send: 5 top-level PASS, 0 subtest PASS.

- `TestSendRefusesUnboundedDeadline`
- `TestSendRefusesIncompleteDispatch`
- `TestSendRefusesUnverifiedClaudeBinary`
- `TestSendRefusesClaudeBinaryDigestMismatch`
- `TestSendRunsAFixtureBinaryAndClassifiesUnrecognizedOutputAsAmbiguous`

courier-classify: 28 top-level PASS, 8 subtest PASS.

- `TestClassifySuccessOnFullCorrelatedMatch`
- `TestClassifyRefusalOnBlockingHook`
- `TestClassifyAmbiguousOnDeadline`
- `TestClassifyAmbiguousOnContextCancellation`
- `TestClassifyAmbiguousOnNoEvidenceAtAll`
- `TestClassifyAmbiguousOnCorrelationMismatchNeverSuccess`
- `TestClassifyAmbiguousOnMatchedToolUseButNoAllowingHook`
- `TestClassifyAmbiguousOnMatchedAndAllowedButNoToolResult`
- `TestClassifyAmbiguousOnExitErrorAfterOtherwiseCompleteEvidence`
- `TestClassifyAmbiguousOnLaterRefusedDuplicateAfterEarlierSuccess`
- `TestClassifyAmbiguousOnMultipleToolUsesEvenWhenAllMatch`
- `TestClassifyAmbiguousOnBlockedHookWithContradictoryToolUse`
- `TestClassifyAmbiguousOnTruncatedCapture`
- `TestClassifyIgnoresToolResultNotJoinedToThisAttempt`
- `TestClassifyAmbiguousOnHookResponseWithNoMatchingStarted`
- `TestClassifyIgnoresEventsNestedUnderAnUntrustedPayloadKey`
- `TestClassifyAmbiguousOnMalformedLineAppendedToOtherwiseCleanCapture`
- `TestClassifyAmbiguousOnSuccessFalseWithMsgIDPresent`
- `TestClassifyAmbiguousOnConflictingSuccessBetweenContentAndTopLevel`
- `TestClassifyAmbiguousOnExplicitIsErrorContradictingSuccess`
- `TestClassifyAmbiguousOnConflictingMsgID`
- `TestClassifyAmbiguousOnDuplicateHookIDWithDisagreeingContent`
- `TestClassifyIdenticalDuplicateHookHalfIsNotAConflict`
- `TestClassifyAmbiguousOnDuplicateToolResultWithDisagreeingContent`
- `TestClassifyAmbiguousOnDuplicatesInBothArrivalOrders`
- `TestClassifyAmbiguousOnMalformedReceiptContent`
- `TestClassifyAmbiguousOnToolResultWithNoSuccessField`
- `TestClassifySuccessOnRealCaptureReplay`
