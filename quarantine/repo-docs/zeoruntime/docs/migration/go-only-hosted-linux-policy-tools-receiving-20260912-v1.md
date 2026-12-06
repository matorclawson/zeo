**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded hosted Linux producer and receiving qualification

# Hosted Linux policy tools receiving evidence v1

This report records an actual successful hosted run and independently received bytes. It adds delivery evidence for the Go migration; it does not declare mirror publication, installed policy authority, native macOS qualification, or the entire migration complete. No source or executable changed while this receipt was prepared.

## Frozen source and actual execution

Repository `rodriveracom/zero-employee`, repository ID `1328057021`, ran workflow `.github/workflows/ci-policy-release-v1.yml`, workflow ID `356492515`, from exact clean source `24f1e9b93c0c47b91c75b4c2ee301654c32e839b` on `refs/heads/principal/ci-policy-release/go-only-20260912-v2`.

[Run 34695296721, attempt 1](https://github.com/rodriveracom/zero-employee/actions/runs/34695296721) completed successfully on 2026-09-12. The build job `103557630648` ran 13:02:11–13:10:58 UTC; the separate receive job `103558714209` ran 13:11:01–13:11:10 UTC. Every recorded step in both jobs concluded success.

The producer ran `scripts/ci-policy-release-v1.sh` from that source. It required a clean checkout, used `umask 077`, and ran `make verify RELEASE_BASE=HEAD^`. At this source the gate includes project registry validation, Go formatting, `go vet ./...`, `go test -count=1 -race ./...`, release-fragment validation, test-host-safety inspection, and the no-Python gate. The retained full gate log ends in the successful umbrella gate. The registry marks `zeo-runtime` ACTIVE and `zeo-app` PLANNED; this Linux gate is not evidence that Swift builds or native macOS integration ran.

The producer built the ZEO tools with `-trimpath -buildvcs=true`, `CGO_ENABLED=0`, `GOOS=linux`, and `GOARCH=amd64`, checked clean source again, and used the actual `internal/cipolicyrelease` repacker. The separate hosted recipient downloaded the payload by immutable artifact ID, checked its inventory and digests, and ran `zeo --version`, `zeo-org-governance --help`, and `gh --version` with an empty environment apart from private HOME and system PATH. The receiver performed no source checkout. Its captured ZEO version is `0.13.0` with the exact source commit; GitHub CLI reports `2.100.0`.

## Received immutable artifacts

All three raw ZIP files were retained privately. Their actual byte lengths and SHA256 digests match the GitHub artifact API and the corresponding upload/download evidence. All were unexpired when received.

| Artifact ID and name | ZIP bytes | ZIP SHA256 | Recorded expiry UTC |
| --- | ---: | --- | --- |
| `10298591469` — `ci-policy-tools-34695296721-1` | 39910896 | `16b3443fb343d2062f24f2ad94bb64621fb6c445de25c32f8ee1b96794449ab2` | 2026-10-12 13:10:51 |
| `10299025436` — `ci-policy-tools-build-evidence-34695296721-1` | 4740 | `29b0f255ac31504ff9151736e28f6a0a9ef3fd8886fcc6d92e7579eaf36406c2` | 2026-10-12 13:10:54 |
| `10298885654` — `ci-policy-tools-receiving-34695296721-1` | 3296 | `d503c475dd218ee0974a12877ff170d49b4f11f189e28758d3b710bea456323c` | 2026-10-12 13:11:07 |

Data-only ZIP inspection checked central and local member identities, ordinary member types, path safety, lengths, CRCs, and decompressed SHA256 values. The payload contains exactly five flat regular files:

| File | Actual SHA256 |
| --- | --- |
| `zeo` | `a1c3e3f15c54a90616c158f032f0f210aff7324457123303a87c86f5c53a3a92` |
| `zeo-org-governance` | `03e890f8c2078b277fa37f4c90a198bec5159598aab3fc8ab782595a0d87613a` |
| `gh` | `553949e2efa12842771efe6012aa4de21f1d591530ec17fc435f610f10e017ee` |
| `provenance.json` | `d4779babd16d5504d9f49c3fca29c2b40c02b05c2340551bc850eec2fa03da8d` |
| `SHA256SUMS` | `3d23d1d656062941b89179619fd0f52f65cf54380d688520116b0b6745fc4c8f` |

`SHA256SUMS` has exactly four unique rows covering the other four files. Every digest matched. The producer evidence binds that same checksum-file digest, and both `SHA256SUMS` and `provenance.json` are byte-identical in the independent receiving evidence.

The installed host Go metadata reader, `go version -m`, read the received ZEO binaries as inert data. Both embed the expected command path, `vcs=git`, `vcs.revision=24f1e9b93c0c47b91c75b4c2ee301654c32e839b`, `vcs.modified=false`, `GOOS=linux`, `GOARCH=amd64`, and `CGO_ENABLED=0`. Their embedded settings match the provenance strings. ELF headers independently identify 64-bit little-endian x86-64 executable images for all three binaries. No received executable ran on the host.

The GitHub CLI input is the repacker's pinned official `gh_2.100.0_linux_amd64.tar.gz`, archive SHA256 `e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be`, tag commit `45437bc7eeeb3359bbfddd1742f79de7652fd3e2`. The source and actual hosted repack enforce that upstream archive digest. Local receiving independently checked the extracted CLI digest above; it did not perform a second upstream archive download.

## Full logs and private custody

Private evidence root is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/hosted-release-receiving-34695296721-v1`. Its directories are mode 0700 and files mode 0600, including the inert extracted binaries. No credentials or binary payloads are committed with this report.

`receiving-receipt-v1.json`, SHA256 `eab8de6cf735e2d9bb7b5836a5471c7bd45aed9ff9a53230a2ba6b582d930505`, inventories 44 retained files with exact hashes, sizes and modes, including raw API records, ZIPs, inspection outputs and metadata-reader outputs.

| Retained evidence | Bytes | SHA256 |
| --- | ---: | --- |
| `run-logs.zip`, all 19 full job/step log members | 37482 | `c4268c7f29cba3f0ddb7e5332351ffb5b674c55fe72e19e31e41009d1585d02e` |
| `build-full.txt` | 57449 | `b237da8a31f2897b4dfd453d61ac4439c26679b5f20977d8a480e23d574c3572` |
| `receive-full.txt` | 9967 | `fb4880173e29523fe3a57295cc18baf068645691f43bbe89729744cd9c382d5f` |
| `artifact-10299025436/full-gate.log` | 12023 | `5428769f41af21ad31e0b93e0acb81d2783bb38e9a6978e7a8b1b237d4e32641` |
| `run-final.json` | 13071 | `36806cc746cd89f0dc1d9e72d8231549b79a88aefb1cd8a9a8a0f6297538ec6e` |
| `payload-verification-v1.json` | 1719 | `d5fb6d2b98f85e74f3569f89d813400a3f41acd62436912163dc08ea81875ed2` |

Whole aggregate build and receiving logs contain no GitHub error annotation or explicit nonzero process-exit report. Both contain an Actions Node.js deprecation warning; the full runtime gate also emits its test-host-safety advisories. These observations are preserved rather than discarded. Success rests on the actual complete gate, every recorded step's result, receiving execution, and independent byte checks together, not merely absence of an error marker. This report applies only to this run and attempt; it does not replace or relabel evidence from earlier failed producer attempts.

## Remaining delivery boundaries

- The protected cross-repository mirror has not run as part of this receipt. Actual target environment admission, source-reader secret provisioning, rendered workflow identity, immutable mirrored artifact, and target receiving evidence remain separate obligations. No environment or secret name is admitted by this report.
- The independent hosted consumer exercised version/help commands. It did not run an installed authority bootstrap, signed approval admission, provider mutation, or a real org governance corpus qualification. Those require their own actual receipts.
- The payload and proof are Linux amd64 only. They do not qualify Linux arm64 or Darwin packaging, signing, notarization, Swift behavior, or installed launchd service operation.
- No host payload execution, installation, mirror publication, push, or remote policy mutation was performed during independent receiving. The frozen producer source remains `24f1e9b93c0c47b91c75b4c2ee301654c32e839b`; later documentation commits cannot inherit this receipt as proof of different executable bytes.
