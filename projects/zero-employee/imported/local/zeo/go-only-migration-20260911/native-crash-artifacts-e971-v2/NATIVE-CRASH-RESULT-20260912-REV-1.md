**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Native crash instrument v2 isolated build and private receiving review

The bounded receiving review passed. The received data matches the principal's
isolated qualification result and reviewed inputs. This disposition covers inert
admission tests, pure Go tests, Darwin crossbuilds and artifact readback. It does
not qualify real Darwin cutover execution, R436 custody, release signing, accepted
work delivery or Swift render acceptance.

## Exact result identity

- Request:9e03b062af3a0ea970234575a2546cf31e47fb0e16d6a57ed95164545bb39466
- Runtime:e971f3737bdc1d39bd014021f5bbde05dc270011
- Private instrument:b54d65ab84cecf43cff4e56a261c9b0c58a0cb42
- PlanDigest:be26d298e689f14fd7a09c4178bbed066f85ede5c8d2d3fb08b7ccb95eaa6c7b
- Image:sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a
- Receipt disposition:PASSED, exit0,2026-09-12T02:28:30.562975Z through02:29:27.866004Z.
- Complete job log:37853 bytes,
  SHA256 fdf56be4c91ddf869e94bac058a84a432b979d5f49bc1704c9085aeed8c6727a.

Receipt and original log remain at
`../local-ci/requests/9e03b062af3a0ea970234575a2546cf31e47fb0e16d6a57ed95164545bb39466/`.
The principal admitted the qualification result. This receiving review compared
the receipt's source/plan/image/worker/state/log fields and independently hashed
the full log; it did not rerun the controller's cryptographic receipt verifier.

## Safe data extraction and complete hashes

The received compressed archive is11284162 bytes, SHA256
`42a6c95b53208b6b614ffe37a54b0d0bff2cb0201e55217184e4e3062dae22c4`.
Streaming decompression produces tar SHA256
`532cbec3b0a30128ac854eae74e4c26d45590bcc5dcff6987913f40ec5e4926c`,
matching the isolated log. The compressed SHA was checked before and after
extraction and stayed unchanged.

The tar catalogue was required to match `expected-members-v1.txt` exactly:
one `./` directory and19 explicitly named regular files. The verbose type
catalogue required its first entry to be a directory and every other entry a
regular file. Unexpected names, duplicate catalogue entries, absolute/traversal
paths, nested paths, hardlinks, symlinks and special files therefore refuse.
Each allowed regular member was streamed separately through system tar -xO into
an explicitly named new file under `extracted-v1`, using noclobber and umask077.
No archive pathname was allowed to create an on-disk path. Archive executable
modes were discarded: both received binaries and every other file are0600; the
parent and new extraction directory are0700. `observed-modes-v1.txt` records it.

All18 entries in the payload's SHA256SUMS passed, including the two binaries,
the manifests, source/script copies, metadata, source pins and logs. The outer
archive digest also binds SHA256SUMS itself. All4 artifact-manifest entries
passed. `received-files-sha256-v1.txt` separately lists the actual hashes of all19
extracted regular files. Original and staged four-file Go source manifests are
identical and independently match the committed org v2 source files.

| Artifact | Bytes | SHA256 |
| --- | ---: | --- |
| native-cutover-crash-darwin-arm64 | 13383026 | 6d1a09012e30bf690c2f3b80185a495e88f0cbbcecffb5d0fa5792fdd2a4a909 |
| zeo-cutover-darwin-arm64 | 6114738 | eee9969b8d9fc526d54e00f35961dfd00571e93e744cdedae3650d42575aacc3 |

The embedded private source archive and complete qualification script compare
byte-for-byte with the prior pinned input packet. Their hashes remain
f6dfcebff2fe3c8537d22d6628a4fde7cf32f66ba2c7c9b7e58e5dd29f0e7a39 and
401acf14d8df2f412aa307ffb33172b4ee8076bf4874484fd27fd48f6526de40.
The reported v2 build script hash56f58bca59c21937df94352dbda9f9a2a44cb5478b3ea7a5284a6cd032d6ebc2
matches the reviewed source. A fresh read-only git archive of exact runtimee971
matches the recorded runtime tar hash
d78ea9b2b1766c7b3545afee4c1cdf70c8fe6f64513d30f42a15064d35a859f4.

## Metadata and full operational result

System file inspection identifies both data files as Mach-O64 arm64 executables.
The trusted host Go tool read embedded build metadata without executing either
artifact. All metadata fields match the saved build records, excluding only the
first line's original build-path prefix. Both are Go1.27.0, CGO0, Darwinarm64/v8,
trimpath. The standalone CLI embeds vcs.revisione971f3737bdc1d39bd014021f5bbde05dc270011
and vcs.modified=false. The private harness deliberately has no false runtime-only
VCS stamp: its recorded runtime tar and reviewed org source jointly bind it.
All11 dependency metadata entries across the two binaries match the exact runtime
go.sum, including the shared dependency repeated in both records.

The whole job log was hashed and all operational lines reviewed, including the
initial checkout/worker setup. `operational-log-v1.txt` preserves every line
except replacing five long literal base64 input-echo lines with explicit notes;
those archive/script bytes were independently compared against the input packet.
It is a readability derivative, not a replacement for the original log or a
failure-marker filter.

The two visible Git-status failures are intentional negative controls. The inert
test script required the v2 build script to return2 at the initial and final
status boundaries; the underlying fake Git returns23. Both cases and the clean
control passed; INERT_ADMISSION_TEST_EXIT=0. No unexplained failing operation is
present in the reviewed operational log. Locked module verification and unchanged
go.mod/go.sum checks passed before offline tests/builds. The real private Go
package race test passed in1.035s, REAL_ISOLATED_BUILD_EXIT=0, and both Darwin
artifacts were produced. The complete test.log is85 bytes. The actual build.log
is empty, which matches its SHA and the successful checked build exit; it is not
being treated as independent proof of success.

No candidate binary was executed or granted executable mode during this review.
No key, signing identity, service, VM, root transport or template was changed.
The next native rehearsal still requires the separately admitted protected guest,
actual signed candidate and operator approval, actual service/fleet fixture and
recipient effect ledger. Its real after-fence interruption and recovery have not
yet run; the retained disposition explicitly says UNPROVEN for that behavior.
