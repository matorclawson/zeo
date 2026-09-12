**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded fresh hosted Linux producer and receiving qualification

# Hosted Linux policy tools receiving evidence v4

This report records a fresh producer and independent recipient for source `4875aa84a219b83ba9ea9f8d00686dcd029a84a9`. It preserves v1–v3 and their actual successful, failed, and mixed-attempt histories. Both jobs and all three artifacts below belong to **attempt 1**, avoiding the earlier `1154a509` cross-attempt mirror-protocol mismatch. This receipt does not itself admit or execute a protected mirror.

[Run 34698115556, attempt 1](https://github.com/rodriveracom/zero-employee/actions/runs/34698115556) concluded success on `refs/heads/principal/ci-policy-release/go-only-20260912-v2` in `rodriveracom/zero-employee`, workflow `.github/workflows/ci-policy-release-v1.yml`. Its actual API source matches the exact pin above. Principal supplied publication receipt `62f97ddc55e37f8bdd01d9762596d24b8c0ea104b8ec707723edccafcc2df818`; the subsequent run and binary identities were independently measured.

## Actual execution

Build job `103565010212` succeeded on 2026-09-12, 14:02:39–14:13:03 UTC. Separate hosted receiving job `103566353809` succeeded 14:13:05–14:13:14 UTC. Every recorded step in both jobs concluded success.

The workflow, `scripts/ci-policy-release-v1.sh`, and `internal/cipolicyrelease/repack.go` are byte-unchanged from the previously reviewed producer contract. The producer requires clean source, uses `umask 077`, runs `make verify RELEASE_BASE=HEAD^`, builds the tools with `-trimpath -buildvcs=true`, `CGO_ENABLED=0`, `GOOS=linux`, `GOARCH=amd64`, and checks clean source again. The actual full gate includes Go formatting, vet, fresh race tests, project registry, release-fragment, no-Python and test-host-safety checks. The retained full gate ends in the successful umbrella result. This is the active runtime/repository gate, not a claim that Swift or native macOS tests ran.

The independent hosted recipient downloaded the exact producer artifact by ID, verified five flat regular files and four checksum rows, and checked source/platform provenance. It ran `zeo --version`, `zeo-org-governance --help`, and `gh --version` without source checkout, using an empty process environment apart from private HOME and system PATH. Its captured outputs show ZEO `0.13.0` with exact `4875aa84a219b83ba9ea9f8d00686dcd029a84a9`, the actual governance CLI flags, and GitHub CLI `2.100.0`.

## Exact received artifacts

All three raw ZIPs were independently downloaded and matched the GitHub API's exact sizes and SHA256 digests. All were unexpired when received.

| Artifact ID and name | Bytes | Raw ZIP SHA256 | Expiry UTC |
| --- | ---: | --- | --- |
| `10299875220`, `ci-policy-tools-34698115556-1` | 39910982 | `12c23b82b4f89ed196dea6398766acf04f6bd30e30286508f7097d3d96d3632b` | 2026-10-12 14:12:53 |
| `10299069490`, `ci-policy-tools-build-evidence-34698115556-1` | 4739 | `dabeeedff814a770c0c47e058486dca9d4d5be08b23b8d8e9594bd82362a86a3` | 2026-10-12 14:12:58 |
| `10299139235`, `ci-policy-tools-receiving-34698115556-1` | 3290 | `b1bba4563feb3e50ff74aec82540c6987a9b68a32154b9ebb9a304154664000e` | 2026-10-12 14:13:11 |

Data-only ZIP inspection checked central/local member identity, type, path, bounds, CRC and decompressed digests. The payload has exactly five flat regular members; its checksum file has exactly four unique rows, all of which match the actual bytes:

| File | Actual SHA256 |
| --- | --- |
| `zeo` | `8499eaa5bdb8cee630e0e62c5923afa8797fc7166ae5f709c894a7d8406271c7` |
| `zeo-org-governance` | `c6a988c95334a8467bcdf8e8a48c20e7b9189424fa0b8804d930a5af6da8bd11` |
| `gh` | `553949e2efa12842771efe6012aa4de21f1d591530ec17fc435f610f10e017ee` |
| `provenance.json` | `7a66b5608acf4cb590758f96213bb6666a91669f10aab08e6cb4c8b34c3338eb` |
| `SHA256SUMS` | `dd01832c27c9cb4fea94ee1d111e28e8a2a7f88522c0b0737856fb43087304c0` |

The producer evidence binds the same checksum-file digest. Both `provenance.json` and `SHA256SUMS` in the independent receiving artifact are byte-identical to the payload copies. The actual receiver log identifies artifact `10299875220`, its downloaded ZIP digest `12c23b82b4f89ed196dea6398766acf04f6bd30e30286508f7097d3d96d3632b`, and the exact source pin.

The installed host `go version -m` metadata reader inspected the two ZEO binaries as inert data. Their command paths, `vcs=git`, `vcs.revision=4875aa84a219b83ba9ea9f8d00686dcd029a84a9`, `vcs.modified=false`, `GOOS=linux`, `GOARCH=amd64`, and `CGO_ENABLED=0` match actual provenance. All three ELF headers identify 64-bit little-endian x86-64 executables. No received executable ran on the host.

GitHub CLI retains the exact previously qualified vendor payload digest above. The actual source repacker binds official archive SHA256 `e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be` and tag commit `45437bc7eeeb3359bbfddd1742f79de7652fd3e2`. Independent local inspection checked the extracted CLI bytes; it did not download a second upstream archive.

## Full logs and custody

Private root is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/hosted-release-receiving-34698115556-v1`. Directories are mode 0700 and all files, including inert binaries, mode 0600. `receiving-receipt-v1.json`, SHA256 `9e3c7d5c0981f50bce967f679a744ea7b1f7ef93dda928913cc52159e8e317e3`, binds 44 retained files: raw API observations, original artifact ZIPs, actual build metadata, inspector versions, logs and per-file verification. No executable or credential is committed with this report.

| Full evidence | Bytes | SHA256 |
| --- | ---: | --- |
| `run-logs.zip`, all 19 job/step log members | 37616 | `956d1c085528c14165719138b9d5409043eab4c3f1a0439299995f37e2282c81` |
| `build-full.txt` | 57452 | `f0bc102badfb8e6840bc023227fae600346c7fdb5e26619dceb72458086a8764` |
| `receive-full.txt` | 9973 | `4465f70fafe879c02fd9984bbca90f0ecc8301d5ecc274ef1a5c9e5a3f0f89f1` |
| `artifact-10299069490/full-gate.log` | 12023 | `1848d7b4da1965aff2dff29f4246ad382a4677a6da76ef25dfc9973d3b76ab49` |

Whole aggregate build, receiving, and full-gate log enumeration found no explicit nonzero process exit or error annotation. Actions Node deprecation warnings and the runtime test-host-safety advisories remain preserved. The actual full gate and every successful job/step, independent execution outputs, and byte checks jointly support this bounded result; absence of an error marker is not the sole test.

## Remaining limits

The evidence now provides a fresh producer/receiver pair within one attempt for the current source. Protected cross-repository mirror execution and admission remain separate, including actual target environment, reader-secret provisioning, mirrored artifact and target receiving. No authority, environment or secret name is admitted by this report.

Hosted consumer execution covers version/help smoke, not installed signed authority, provider policy effects, or a real org governance corpus run. Linux arm64, Darwin distribution/signing/notarization, Swift and native service operation require their own receipts. No host payload execution, installation, source edit, new worktree, commit, push, remote mutation or retry was performed by the receiving worker. Prior reports and all original evidence remain unchanged.
