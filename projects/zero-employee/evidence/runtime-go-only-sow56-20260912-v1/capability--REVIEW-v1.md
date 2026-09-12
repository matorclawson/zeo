**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — existing Installer identity and notarization profile observed usable for their bounded queries

# Actual Apple release capability metadata

Principal authorized only public signing-identity/certificate inspection and a read-only history query using the source-selected existing `ZEO_NOTARY` profile and `/Users/rodbot/Library/Keychains/login.keychain-db`. No credential creation, private-key read, unlock, notarization submission, signing, installation or candidate execution occurred.

`/usr/bin/security find-identity -v` returned two valid identities: Developer ID Installer Rodrigo Rivera team4CY8NU24K8, SHA1 `F5816EC717B6632D1B5342C3D89E2A643EE81A4F`; and Developer ID Application Rodrigo Rivera team4CY8NU24K8, SHA1 `18518F308DBD22D522C9E89E627278C81D5BC754`. The name is not used as a substitute for the digest.

The bounded `security find-certificate -a -c` exact Installer name query returned exactly one public PEM certificate. Its parsed CN and SHA1 were checked against the identity observation. Public DER SHA256 is `db552639e8d5def73040f5215393bdd1cd6baa20f3fda4fac8fd88b1d2d1aaed`; validity is2026-09-03T17:47:46Z through2031-09-04T17:47:45Z. Public bytes and metadata are preserved in sibling `../zeo-runtime-release-capability-metadata-20260912-v1/installer-public.pem` and `installer-metadata.json`. This is metadata/identity availability, not proof that a future package was signed with it.

First history attempt18:58:08Z was terminated by signal25 SIGXFSZ with both output streams empty. The instrument's global1MiB RLIMIT_FSIZE affected every child write, so this was not an observed profile/authentication failure. Which file caused that signal was not observed. Its exact original invocation/result and empty logs remain in v1. Principal explicitly admitted retry with bounded pipe readers and no global file-size limit.

The corrected query invoked `/usr/bin/xcrun notarytool history --keychain-profile ZEO_NOTARY --keychain /Users/rodbot/Library/Keychains/login.keychain-db --output-format json` with the complete environment replaced by HOME and fixed system PATH. Each output stream was capped at1MiB and the owned process group at55seconds. It completed18:59:21Z with exit0, no timeout/limit stop and empty stderr. Exact invocation and outcome are in `notary-invocation.json` and `notary-result.json`.

The entire8212-byte `notary-stdout.json` was read. SHA256 `59da5fc090878a09cf83d2b542ef001d14da16ff3945fdb49c165f9e1cf27ff8`; it reports53 historical submissions, all Accepted. That includes earlier runtime ZIP and app submissions and proves the selected profile authenticated for history now. It does not grant a new submit operation or establish notarization/receiving of407 or any future runtime pkg. Neither Developer ID Installer identity nor this profile should be described as absent or trigger a request for replacement credentials.

The package-producing/signed-receiving operations still require exact source, full executable inventory, version, final artifact receipts and their own admitted execution. Apple signing authority does not replace the separate Ed25519 cutover authority or protected GitHub mirror inputs. Those unrelated boundaries were not mutated or requalified here.
