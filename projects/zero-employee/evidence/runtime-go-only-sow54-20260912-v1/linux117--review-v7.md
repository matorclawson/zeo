**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — exact hosted Linux producer and independent receiving passed

# Hosted Linux policy-tools receiving, revision 7

[Run 34706683883](https://github.com/rodriveracom/zero-employee/actions/runs/34706683883), attempt 1, PASSED for exact source `117e8972a1cd5270ac757191d34d3ba8a81e9b83`. This independently receives new bytes; previous successful v5 and failed v6 remain historical evidence for their own source commits.

The private evidence root is `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/hosted-release-receiving-34706683883-v1`. Its `receiving-receipt-v1.json`, SHA256 `b1ea8ad1ca513f3fe19ced4136ac4884854fbf1d0ecb12cd5c0bffa247f3f655`, binds exactly 42 actual regular files. Every size/hash was rechecked after assembly. Directories are 0700 and all retained files, including the three payload binaries, are 0600. No received program was executed on the host. GitHub access was read-only through the existing principal credential profile; no rerun, dispatch, publication, mirror or installation occurred.

| Job | ID | Actual UTC interval, 2026-09-12 | Result |
| --- | --- | --- | --- |
| build | 103587890433 | 16:55:30–17:05:38 | SUCCESS |
| receive | 103589249030 | 17:05:41–17:05:46 | SUCCESS |

All actual steps succeeded. The run belongs to repository `rodriveracom/zero-employee`, ID1328057021, dedicated branch `principal/ci-policy-release/go-only-20260912-v2`. Both jobs used hosted Ubuntu24.04.5, image `ubuntu-24.04/20260907.300.1`, runner2.337.0. The producer installed exact Go1.27.0 Linux/amd64. The receiver ran separately without checkout.

The exact source workflow and producer were read in full and preserved: `workflow-source.yml` 4431 bytes SHA256 `2a470c7786a8b4e98617012702c7d0deb1f03cde2ff6096a41d28a442bf42cac`; `producer-source.sh` 2361 bytes SHA256 `89ba02da0e88388d17f17e0e616b3668b0bd73042c5b75bd63e3153fae1a0357`. The actual log records detached checkout of117e897, removal of checkout authentication, and the producer invocation using the exact source and HEAD^ release base. The complete active-project gate passes, including its release-fragment check. The old9801 refusal is not retried or relabeled as success.

I read all556 build-log lines,109 receiver-log lines and127 full-gate lines. The gate records69 successful package results and nine packages without test files. Both make verify-go and full make verify finish GREEN. All42 host-operation advisories remain preserved, including the Darwin launchctl test advisory. The project registry records zeo-runtime ACTIVE and zeo-app PLANNED; Linux passing does not claim an executed Swift application or a Darwin acceptance test.

| Actual artifact | ID | ZIP bytes | ZIP SHA256 |
| --- | --- | ---: | --- |
| ci-policy-tools-34706683883-1 | 10302411223 | 40127358 | `f23b42b2085f24a5108b42dd46764a45ce999b8b7935d4df1963858481cadbd0` |
| ci-policy-tools-build-evidence-34706683883-1 | 10301797370 | 4830 | `8aac169c4331e243116e4667ccd34b8e6fa6cc7a1b6aac6accce28ae38cee3c2` |
| ci-policy-tools-receiving-34706683883-1 | 10301807313 | 3294 | `3abd9f5a561d5ebce31be46bfff13fff54ccf72b4f4bd1ae37c81f821ff2a592` |

All three were unexpired in the final API observation, matched exact run/source metadata and their provider digests. Their recorded expiry is2026-10-12 at17:05:29Z,17:05:34Z and17:05:45Z respectively. Each ZIP has exactly five regular files. The copied prior verified ZIP inspector checked size/digest, central/local headers, safe paths/types, bounds, decompressed sizes, CRC and member hashes before writing ordinary private files; ZIP executable modes were not restored.

| Actual payload file | Bytes | SHA256 |
| --- | ---: | --- |
| zeo | 32418969 | `66ccf1e3e835217b880c5c35b2445141d48da2023b544708b51c640c3961e9d2` |
| zeo-org-governance | 13613924 | `2fdf6f9a45fdbf44ed6f9e835bfa0cdf6f5d9e57a2d40f3d62b5c4739ae42947` |
| gh | 42188962 | `553949e2efa12842771efe6012aa4de21f1d591530ec17fc435f610f10e017ee` |
| provenance.json | 5514 | `84fead9947e8b4e50d623d0defac69c282a97f34f454d09cfcea82aaca78405e` |
| SHA256SUMS | 306 | `6582c7bd8835d4f30463806484258099dd2e382c00521766c740cdfd9b5705a4` |

All four checksum rows match their raw payload bytes. Build SOURCE_COMMIT is exact117e897 plus newline; the build manifest binds the actual checksum-file digest. Parsed producer repack equals payload provenance; receiver provenance and checksum files are byte-identical to payload copies. The complete metadata and embedded license texts were read. Vendor provenance pins official gh2.100.0 Linux/amd64 archive SHA256 `e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be`, tag commit `45437bc7eeeb3359bbfddd1742f79de7652fd3e2`; the actual vendor binary matches the provenance digest above.

All three payload headers identify 64-bit little-endian x86-64 ELF. The existing installed Go metadata reader, used only as an inert data reader, confirms both runtime commands were compiled with Go1.27.0, expected cmd import paths, Linux/amd64, CGO_ENABLED=0, trimpath=true, vcs=git, exact117e897, vcs.time2026-09-12T16:47:55Z and vcs.modified=false. Actual metadata settings match producer provenance. Neither received command was launched on this host.

The actual independent receiver downloaded artifact10302411223 from this attempt and recorded the identical ZIP digest. Its fail-on-error step required exactly five ordinary non-symlink files, checked the build-bound SHA256SUMS digest, all four rows, and exact provenance schema/source/platform/names. Only inside that hosted receiver did it chmod the binaries and execute zeo --version, zeo-org-governance --help and gh --version under env-i, fresh temporary HOME and PATH=/usr/bin:/bin. Actual output is zeo0.13.0 at117e897, the expected four governance flags, and gh2.100.0. Each receiver smoke file is present in producer smoke output. This proves received-byte version/help execution; governance help alone does not establish behavior against the real private org corpus.

| Complete retained log | Bytes | SHA256 |
| --- | ---: | --- |
| build-full.txt | 58214 | `b2bd5a9e3c2a89847096221cd8e1f9c90b1f30c7ae0859fa6d0a78a453865214` |
| receive-full.txt | 9965 | `334e017257162eda08879e87a2d4171b990a80ddb5829a6b299c1efff4c7e7db` |
| artifact-10301797370/full-gate.log | 12571 | `279101976d42be499e452f37389bfcb25259df213565e2221255f6bc8b29e010` |
| run-logs.zip | 37883 | `0bd84301dbca3b509482691d9ff65ebbb3776ee78f37e79157bc42445b01b898` |

All19 run-log ZIP members passed CRC inspection; whole build and receive members equal the independently downloaded job logs byte-for-byte. The full gate is also equal to its timestamp-stripped segment in the job log. No error annotations or explicit process-exit failures appear in the complete enumeration. Node20-to24 action migration warnings, punycode, url.parse and Buffer deprecations are retained, not counted as candidate failures or silently omitted.

One administrative probe initially reported a full-log mismatch because Ruby compared UTF-8 and binary-tagged strings containing the BOM. Independent byte comparison showed identical lengths and no differing byte. The preserved new verify-evidence-v2.rb explicitly compares binary strings and passed; v1 remains unchanged. No artifact was altered and no hosted test was retried. Evidence verification SHA256 `7a1e02f785a1f486f8b744f2c061b1e0c874bfc94b368186a150d1630ab34f1d` records the CRC/member and equality results.

Verdict: PASS for exact117e897 Linux/amd64 production and independent hosted receiving. This supplies concrete artifact identities for a separately admitted mirror plan; no mirror upload, protected environment/credential, signing authority, installed launcher/MCP/daemon cutover, native custody or Swift visual acceptance is implied. Retention deadlines remain relevant; hosted receiving does not constitute permanent distribution.
