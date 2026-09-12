**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded hosted Linux producer and independent receiving verified

# Go-only hosted Linux policy-tools receiving — revision 5

This revision records successful production and independent receiving of the Go policy-tools payload from exact runtime source `ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df`. Both jobs in [run 34699600811](https://github.com/rodriveracom/zero-employee/actions/runs/34699600811), attempt 1, completed successfully. Revisions 1–4 remain historical evidence for their own source pins. This report does not carry their receipts forward as proof of this source.

The report was completed from preserved actual evidence after the receiving worker had verified the packet. I read the complete producer, receiver and gate logs, inspected the recorded verification source as data, and independently rehashed all 42 files bound by the receiving receipt. I also compared the payload and receiver metadata byte-for-byte, checked all four checksum rows, compared the producer repack record with the payload provenance, and inspected the three inert ELF headers. No received program was executed on this host, and this recovery performed no download, retry, installation, product edit or remote mutation.

## Exact execution and custody

The workflow was `.github/workflows/ci-policy-release-v1.yml`, triggered by a push to `principal/ci-policy-release/go-only-20260912-v2` in repository `rodriveracom/zero-employee`, repository ID `1328057021`. The run was created and started at `2026-09-12T14:32:47Z`, and its final recorded update was `2026-09-12T14:40:15Z`.

| Job | ID | Actual UTC interval on 2026-09-12 | Result |
| --- | --- | --- | --- |
| build | 103568895834 | 14:32:49–14:40:02 | SUCCESS, all 10 reported steps successful |
| receive | 103569824613 | 14:40:04–14:40:14 | SUCCESS, all 5 reported steps successful |

Both jobs used hosted Ubuntu 24.04.5, image `ubuntu24.04/20260907.300.1`, runner `2.337.0`. The builder installed Go `1.27.0` for Linux/amd64. The receiver was a separate job with no checkout step.

The preserved private evidence root is:

`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/hosted-release-receiving-34699600811-v1`

Its `receiving-receipt-v1.json` has SHA-256 `d51debd294fab2f771d12efb575a8fa9d38e124a0f9f27bc90c8eb5cb3e95457`. Every one of its 42 listed regular files matched its recorded size and SHA-256 on this independent readback. The receiving directory was mode `0700`; the inspected receipt-bound files, including the inert payload binaries, were mode `0600`. This is local retained custody, with no claim of a separate physical backup.

## Producer behavior actually observed

The build log shows the exact detached checkout `ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df`, removal of checkout authentication, and invocation of `scripts/ci-policy-release-v1.sh` with that source, the private runner output directory and `HEAD^`. It records the complete active-project gate, successful Go package results, payload assembly, producer smoke checks and both producer uploads.

The gate log contains 63 successful package result lines and eight packages with no test files. It ends with both `make verify-go GREEN` and `make verify GREEN (registry + active projects)`. All 42 host-safety advisory lines remain in the full evidence, including the Darwin launchd test advisory; they are not silently omitted or counted as failed tests. The project registry identified `zeo-runtime` as ACTIVE and `zeo-app` as PLANNED. The Linux gate therefore establishes the active Go runtime gate, not an executed Swift application or Darwin acceptance test.

The producer smoke evidence records `zeo 0.13.0 (Go; ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df)`, actual governance help, and `gh version 2.100.0 (2026-09-03)`.

## Uploaded artifacts and exact payload

All artifact names carry this run and attempt, and all were unexpired in the retained API observations.

| Artifact | ID | ZIP bytes | ZIP SHA-256 | Recorded expiry UTC |
| --- | --- | ---: | --- | --- |
| ci-policy-tools-34699600811-1 | 10299383497 | 39,911,002 | `85f791d267751c5c440e8a1d0f71fd45d2cbece74c426ff4418eaec6796a77bf` | 2026-10-12T14:39:54Z |
| ci-policy-tools-build-evidence-34699600811-1 | 10299398417 | 4,736 | `816584a093941cdd8258d28856f410ee36751d6095bf6a6f9ceccfb84c6d3df3` | 2026-10-12T14:39:58Z |
| ci-policy-tools-receiving-34699600811-1 | 10299488294 | 3,295 | `3b30f21253bd41d0fb50c8cbde7f7bab760067023465c318a9c37719b2a96e9f` | 2026-10-12T14:40:11Z |

The payload, build evidence and receiving evidence were created at `14:39:58Z`, `14:39:59Z` and `14:40:12Z`, respectively. Each retained raw ZIP was independently rehashed against its receipt and recorded provider digest.

The payload has exactly five flat regular files:

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| zeo | 32,011,827 | `e5b03d12c97a684cc52524c98f2eebbb13b3d7d237fa851a147c333089824a5b` |
| zeo-org-governance | 13,613,252 | `b23a405d1d9d2463b225ff46569700b8b874a6835603a8c7515cba154572b9b8` |
| gh | 42,188,962 | `553949e2efa12842771efe6012aa4de21f1d591530ec17fc435f610f10e017ee` |
| provenance.json | 5,514 | `9216d0a2ca59e3b020e43078bde89b28cda4bc4857d62bf19891b1dd3273a834` |
| SHA256SUMS | 306 | `a3067dd54345c797f38fdaa0c2e09a23f3563e0392f9ff3c2fe1ad795b0d058f` |

The checksum file has exactly four entries binding the three binaries and provenance. All four matched actual payload bytes. The producer's `payload-manifest.sha256` binds the checksum file itself; `SOURCE_COMMIT` contains the exact source followed by a newline. Parsed `repack.json` equals the actual payload provenance. The receiver's copies of `provenance.json` and `SHA256SUMS` are byte-identical to the payload copies.

The preserved ZIP inspector checked the provider ZIP size/digest, central/local header consistency, safe relative names, member types, compression methods, bounds, decompressed size, CRC and member SHA-256 before writing private ordinary files. Its actual inspection records and script are bound by the 42-file receipt. This report rehashed the resulting records, archives and files; it did not re-extract the archives or execute that inspection script.

## Inert source identity and actual receiving behavior

All three actual payload headers identify 64-bit little-endian x86-64 ELF binaries. The preserved installed-Go metadata-reader output for both runtime commands identifies Go `1.27.0`, the expected `cmd/zeo` and `cmd/zeo-org-governance` import paths, `GOOS=linux`, `GOARCH=amd64`, `GOAMD64=v1`, `CGO_ENABLED=0`, `-trimpath=true`, `vcs=git`, exact `vcs.revision=ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df`, `vcs.time=2026-09-12T14:22:43Z` and `vcs.modified=false`. Reading binary metadata did not execute the binaries. The metadata output files were rehashed and read in full here.

Provenance pins the vendor CLI to `gh_2.100.0_linux_amd64.tar.gz` from the official `cli/cli` release, archive SHA-256 `e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be`, tag commit `45437bc7eeeb3359bbfddd1742f79de7652fd3e2`, and the actual `gh` file digest above. The provenance includes the recorded license texts. This readback made no new vendor request.

The actual receiving log shows download of artifact ID `10299383497` from this run, including its matching ZIP digest. Under a fail-on-error shell, the receiver required exactly the five regular, non-symlink files, checked the build-bound checksum-file digest, required four checksum rows, verified all four checksums, and checked the provenance schema, exact source, Linux/amd64 platform and three binary names.

Only inside that hosted job, the receiver made the three payload files executable and exercised them under `env -i`, a fresh temporary HOME and `PATH=/usr/bin:/bin`: `zeo --version`, `zeo-org-governance --help`, and `gh --version`. It then uploaded the actual five-file receiving evidence. That establishes execution of the received bytes without source checkout or inherited credentials in these smoke commands. The governance help advertises `--base`, `--head`, `--preflight-only` and `--root`; a successful help command does not establish governance effects on a real org corpus.

## Complete logs and finite disposition

| Preserved record | Bytes | SHA-256 |
| --- | ---: | --- |
| build-full.txt, 549 lines | 57,440 | `e1e7973270e72a19f90038bb4293623a8b589ce82a092473bc7f08a1d300fb3e` |
| receive-full.txt, 109 lines | 9,967 | `494d866123cd123ee8b1fe6b8d89fe4bd1e0703416c7c4619ad0a0decde5c608` |
| artifact-10299398417/full-gate.log, 120 lines | 12,021 | `6bcecd813e0d46b623a8ac7aebb8ee5e1eef46fff8443ab1f922cd63ff3d41e1` |
| run-logs.zip, 19 named log members | 37,432 | `4c61483a9aa824765317c76b477f7d05a7a7374ceff477e89c7976d2b785f939` |
| log-enumeration-v1.json | 1,606 | `3c1de852a3aab2687147f72a0075bf4511fe137eefd5f9f602286894490dcfff` |

The complete log read agrees with the successful job and step conclusions. There are no recorded error annotations or explicit process-exit failure lines in the retained enumeration. Both jobs retain Node.js 20 action-deprecation warnings, with those actions actually forced to Node.js 24; the builder also records the `punycode` deprecation warning. These observations are preserved, not presented as a warning-free run. The verdict rests on the actual successful steps, gate output, received bytes and smoke output together.

**PASS for this exact Linux/amd64 producer and independent receiving scope.** The Go runtime source pin is explicitly the current `ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df`, not an earlier successful run. This report does not admit a protected mirror target or reader secret, establish a completed mirror upload or its downstream receiving, switch installed runtime authority, activate provider policy, or certify a native macOS/Swift session. Those scopes require their own actual evidence. The three hosted artifacts also have the recorded retention deadlines above; successful receiving does not make them permanent distribution.

