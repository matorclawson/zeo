**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded hosted launchd and kernel/courier receiving passed; protected custody excluded

# PR114 hosted native receiving at195f97e4

The required real launchd job and separate kernel/courier job both passed for PR114 head `195f97e4e740401a3829141c7b4918626b69d7f9`. The launchd job actually compiled and executed GitHub's PR merge commit `725fb95b615e996ac6f159d53132e2ecc60eaebe`; the separate kernel job checked out exact195f97e4. These commit identities are kept distinct.

| Actual job | Run / attempt | Job ID | UTC interval, 2026-09-12 | Result |
| --- | --- | --- | --- | --- |
| macos-unit1 | 34713394619 /1 | 103606126036 | 19:10:49–19:11:26 | SUCCESS |
| native-kernel-courier | 34713394672 /1 | 103606125972 | 19:10:49–19:11:27 | SUCCESS |

Runs: [CI34713394619](https://github.com/rodriveracom/zero-employee/actions/runs/34713394619) and [Runtime native34713394672](https://github.com/rodriveracom/zero-employee/actions/runs/34713394672). Repository1328057021 is `rodriveracom/zero-employee`; event is pull_request, branch `principal/runtime-only-reconciliation-20260912-v1`. All steps of the two selected jobs succeeded. Other jobs in the general CI run are outside this bounded receiving claim.

All data is retained privately at `/tmp/zeo-native-pr114-receiving-195f97e4-20260912-v1`, directories0700 and ordinary files0600. `receiving-inventory-v1.json`, SHA256 `dc5105cb0307ffe3917fea05543038ea58a6486cd61d7bc16328d6de3d8a540d`, binds71 actual evidence/source/verification files whose size and SHA256 were rechecked. `verification-v1.json`, SHA256 `95a0cd6bca08663507f99f2400ef1ed919201c16d8138adcca758f5475f7f09b`, enumerates every observed selected test/subtest, exit/skip/failure, complete log and job step. No source was edited, no received executable or candidate test was run on this host, and no service, VM, signing, credential or remote mutation occurred.

## Source and executed workflow identity

GitHub's retained merge-commit metadata identifies725fb95 parents as `89bda71f293cbd571f0088fa50a3417ab508f40c` and195f97e4. Its tree is `ebd3d3fafb5c50e8e300b78d7240f14f2507abf8`, independently compared equal to the local195f97e4 tree. The merge object was not present locally, so its exact API metadata and both workflow files were received read-only; no local fetch/ref mutation was used. Both executed workflow Git blobs were recomputed from decoded bytes and equal the exact-head source files.

- General CI workflow `.github/workflows/ci.yml`, ID330109321,1606 bytes, SHA256 `edac4e6ad1b0ff54c192c1588b6ce58345423aa3bdb440c84722bb73db4480b2`.
- Kernel workflow `.github/workflows/runtime-native.yml`, ID356697573,11214 bytes, SHA256 `514af2b3d84940d3a9eb5aaf8048bb49b1f1eb0ce5dd463a89df5a9f05f84608`.

Kernel qualification records workflow_sha725fb95 and workflow_ref at refs/pull/114/merge, but before/after checkout SHA195f97e4. Both status files and final diff are empty. The three initial source hashes and two final lock hashes match the exact local Git bytes: workflow above, go.mod `8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98`, go.sum `dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9`.

The unit workflow selects actions/checkout@v4, which actually resolved to `11d5960a326750d5838078e36cf38b85af677262`; setup-go@v5 resolved to `40f1582b2485089dde7abd97c1529aa768e1baff`. Its checkout default persists a read-only Actions credential until post-job removal and restores a Go cache. It is not the credential-free exact-head kernel route. Kernel checkout is pinned `11bd71901bbe5b1630ceea73d27597364c9af683` with persist-credentials=false, setup-go is pinned40f1582b, and artifact upload is pinned `ea165f8d65b6e75b540449e92b4886f43607fa02`. Logs confirm removal of kernel checkout authentication before tests.

## Real launchd behavior and cleanup boundary

The unit venue is macOS14.8.9 build23J631, image macos-14-arm64 `20260831.0302.1`, runner2.337.0, actual Go1.27.0 Darwin/arm64. The Apple Silicon assertion succeeds. This workflow does not measure/pin Xcode or SDK; the separate kernel venue's compiler measurements are not attributed to this job.

Actual `make go-unit1-gate-macos` builds the runtime with embedded VCS identity and runs exactly `TestRealLaunchdSmoke` with count1 and ZEO_RUN_LAUNCHD_TEST=1. Complete log records one RUN, one PASS in10.30s, successful package and gate GREEN, no skipped test. Binary attribution is merge725fb95, SHA256 `05c5ed1542228530a5f163f1e9f01ddbce1ea83aa72524f28975f856e2788e2f`; the test checks embedded clean source. The executable itself is not an uploaded distribution artifact and was not independently downloaded here.

Source descent of the actual tree's `internal/service/launchd/real_darwin_test.go` connects that PASS to idempotent install, installed/unloaded state, actual launchctl start, reachable service API, runtime root0700 and socket0600, competing-coordinator refusal, and restart. The test observes the launchd PID and kernel identity of the intended executable before and after restart. Actual restart evidence:

- Before PID38660, birth `darwin:3DF2530E-72AC-4474-B185-16F920354A45:1789240273:692368`.
- After PID38904, birth `darwin:3DF2530E-72AC-4474-B185-16F920354A45:1789240283:786959`.

The test then performs Stop twice and waits for manager status loaded=false/running=false. Actual Manager.Stop waits for launchctl registration absence; unrelated launchctl errors are not accepted as absence. Thus the completed PASS includes checked idempotent bootout and registration absence for this test's own label. It does not independently prove a global process/socket/filesystem census: deferred root/plist deletion ignores errors, and no separate post-job census artifact exists. Post-job credential removal and runner orphan cleanup are logged, not substituted for stronger protected daemon recovery/custody proof.

## Exact kernel artifact and tests

Artifact10303837046 is `native-kernel-courier-195f97e4e740401a3829141c7b4918626b69d7f9-34713394672-1`,13933 bytes. Actual SHA256 equals the provider digest `38483900074736a07b2d3913e9383c37e21d96e06bcd94d777d1569220641b2e`. It was unexpired at readback; recorded expiry2026-09-26T19:11:23Z. The prior verified ZIP inspector checked provider size/hash, member bounds/names/types, local/central header agreement, decompressed size and CRC before writing44 regular data files. All43 internal evidence.sha256 rows were verified against raw files and cover exactly the other43 members.

Qualification, tests and final-evidence exits are all0. Checkout/setup_go/tests outcomes are success. Modules-download and modules-verify command/tee exits are all0; module verification reports all modules verified. The admitted kernel venue is macOS15.7.9 build24G830, macos-15-arm64 image `20260907.0337.1`, Xcode26.3/17C529, SDK26.2, Go1.27.0 Darwin/arm64. Recorded Go binary SHA256 is `a19a71df81715c12d9a7e81bab036c12696fec1ddbd4258b48a2131a9080b267`; this is actual hosted evidence, not an independently downloaded compiler measurement. The workflow seeds only the existing modules, then disables proxy/sum resolution during tests. NO_LAUNCH=1 and ad-hoc signing identity remain recorded; no live provider or signing key is supplied by these steps.

| Exact selected group | Top-level PASS | Additional subtest PASS |
| --- | ---: | ---: |
| processidentity | 4 | 0 |
| service-peer | 1 | 0 |
| courier-guard | 6 | 10 |
| courier-send | 5 | 0 |
| courier-classify | 28 | 8 |
| Total | 44 | 18 |

Every requested name equals the workflow selection, every command vector is exact go test/count1/verbose/3m/package/anchored-name-pattern, and each selected invocation's command and tee exits are0. All62 observed test/subtest RUN names have corresponding PASS records; there are zero test failures/skips or unexpected top-level names. Five package invocations complete successfully. All five entire test logs occur verbatim in the complete9440-byte driver log.

The44 names are43 substantive top-level cases plus `TestProcessPeerChild`, which returns immediately in ordinary top-level execution. Its real child behavior is exercised by `TestUnixPeerIdentityComesFromConnectingChild`; that test checks connecting-child PID/UID/parent, waits for its exit and refuses verification of the dead identity. Service-peer confirms kernel caller attribution and cancellation after socket disconnect. Guard/send/classifier tests exercise the selected offline fixtures, bounded refusals, duplicate/correlation rules and replay; fixture sending is not a live courier delivery. The received verification record preserves all names and subtests without presenting helper PASS as an independent behavioral proof.

Cleanup remains scoped: peer tests close owned listeners/connections, wait for their child and clean temporary directories; service-peer cancels and closes its API server and waits for the goroutine. The artifact has clean final source status. Deferred filesystem cleanup calls do not publish independent deletion observations. Kernel workflow final-evidence, upload and Actions post-job cleanup all succeed; none establishes protected UID, custody, two-relay outage or installed-daemon cutover acceptance.

## Complete log disposition

| Fully read record | Lines / bytes | SHA256 |
| --- | --- | --- |
| unit-full.log | 376 /38945 | `d90a9d18df0e2635196c808ed3477f23822e65889b9bf55a5625cf2dea4ec16b` |
| kernel-full.log | 470 /39595 | `099649f767456bbab0d186221137b0707d187e9da3d42d16cb4acf05c4730868` |
| extracted/test-driver.log | complete /9440 | `bb12ba6f38602d55da9d3da3f297ebd28208db205fea4d27908c9ba4e4faecc3` |

Both complete job logs and all received logs were enumerated for exits, test failures/skips and error annotations; none was present. Node20-to24 action warnings and punycode/url.parse deprecations remain in the record. Successful Go cache restore in unit1 is logged; kernel's test caches are fresh private job paths. The receiver performed no candidate rerun. Two malformed administrative Ruby projection expressions and absent local merge-object lookup produced no evidence claims; corrected read-only projections/API receiving supplied the exact metadata above without source mutation.

Verdict: PASS for the explicitly observed hosted real-launchd smoke on merge725fb95's identical195f97e4 tree, and exact-head195f97e4 kernel/offline courier tests. This is not protected custody G13, both-relays-unavailable recovery, installed runtime/alias/MCP cutover, signing, native artifact distribution or Operator visual acceptance.
