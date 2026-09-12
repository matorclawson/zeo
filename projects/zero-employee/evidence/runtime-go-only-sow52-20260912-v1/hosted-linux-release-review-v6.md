**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — producer refused release qualification; no payload

# Hosted Linux policy-tools receiving, revision 6

[Run 34704842530](https://github.com/rodriveracom/zero-employee/actions/runs/34704842530), attempt 1, failed for exact source `9801dd4d5ba17e9632d1b5ad9eb33c41b3d417c1`. The Go gate passed; the subsequent release-fragment gate refused. No payload was assembled or uploaded, and the independent receiving job was skipped. No prior successful payload is substituted for this source.

The preserved private evidence directory is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/hosted-release-receiving-34704842530-v1`. Its `receiving-failure-receipt-v1.json`, SHA-256 `17be232c9c2a53ad2267271da7a20335171dd9eeef43b0694e092e31868eacc5`, binds 29 actual regular files and rechecked every size and SHA-256. Directories are mode 0700; files are mode 0600. The prior successful report's 42-file inventory is not this failed attempt's inventory. No binary was downloaded or executed on the host.

| Actual job | ID | UTC interval, 2026-09-12 | Conclusion |
| --- | --- | --- | --- |
| build | 103582924726 | 16:18:53–16:29:13 | failure |
| receive | 103584359025 | 16:29:13–16:29:13 | skipped, no steps |

The source workflow and producer were read in full at the exact commit and preserved as data. The run uses the dedicated `principal/ci-policy-release/go-only-20260912-v2` branch. Actual logs confirm checkout of the exact detached source, removal of checkout authentication, Go 1.27.0 Linux/amd64, Ubuntu 24.04.5, image `20260907.300.1`, and runner 2.337.0. The builder invokes the producer with `HEAD^`; that base is `4858b648e794e9fb1d6c7f5aa298c9236cccd80a` for this source.

I read the complete 474-line, 46,753-byte job log and the complete 85-line, 6,158-byte gate log. The gate records 69 successful package results and nine packages without test files, including successful registry, watchdog, org brief, policy gate and command tests. There are zero package failure lines. It then records:

```
=== make verify-go GREEN ===
zeo: public paths changed without a current-diff release fragment
make: *** [Makefile:109: verify-release-fragment] Error 1
```

The hosted step exits 2. The complete job log contains one corresponding error annotation; these are observations of the same failure, not separate failed tests. Node action/runtime and JavaScript API deprecation warnings remain preserved. The full repository gate does not pass merely because its Go stage passes.

The source diagnosis is direct: `ReleaseFragment` at this commit checks `base...HEAD` plus working/untracked changes, treats `cmd/` and `internal/` as public prefixes, and requires a valid `.release/` fragment among those changed paths. The actual last-commit diff changes `cmd/zeo-cutover/watchdog_workflow_test.go` and three `internal/cipolicygate` fixture/test paths, with no changed release fragment. An older cumulative fragment cannot satisfy this specific `HEAD^` comparison. This source and the emitted refusal agree; no gate weakening or retry has been performed by this receiver.

Exactly one artifact exists: `ci-policy-tools-build-evidence-34704842530-1`, ID `10301648402`. Its ZIP is 1,273 bytes with provider and actual SHA-256 `9fcc0a39160990449aba6917d74c2091a760baf4b4b7c63e9c73e6255f978868`. The copied, previously reviewed ZIP inspector verified its size/digest, member names/type, central/local headers, bounds, decompressed size, CRC and SHA-256. It contains exactly one regular file, `full-gate.log`. No payload/provenance/checksum/receiving artifact exists for this attempt.

| Retained data | SHA-256 |
| --- | --- |
| `build-full.txt` | `9a8fb928ef0ddf837804e28b01e6d2793196bc48b777eeea0426e20233535b7e` |
| `artifact-10301648402/full-gate.log` | `9342854afc1d2b5518a636ec94165bddfabbb60dbaa161681da5c6e40107b055` |
| `run-logs.zip` | `e88eb9d230ddfb65fef4d68be3cde6e16e7862fca5ad7dec7144d6c3323b5c4a` |

The raw run-log ZIP has nine members, all passing CRC inspection. Its complete build member is byte-identical to the independently fetched job log. The skipped receiving job has no log or smoke evidence to inspect. The raw job-log download initially refused terminal escape bytes; an explicit raw-data capture then succeeded. Administrative receipt assembly initially encountered the installed Ruby version's lack of `filter_map`; a preserved new v2 script uses compatible map/compact and completed all 29 readback checks. Neither event ran candidate code or retried the hosted workflow.

Verdict: **FAILED_PRODUCER_NO_PAYLOAD**. This attempt establishes passing Go package results on this hosted Linux venue and an enforced release-fragment refusal. It provides no received binary identity, mirror-upload pins, installed authority, policy activation, Swift result or native macOS acceptance. Principal owns any source correction and a newly qualified release attempt.
