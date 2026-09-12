**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — test-only discriminator implemented; actual compilation and behavior pending

# Swift legacy AliasRecord discriminator implementation v1

The Principal admitted this bounded design after actual native run34705382393 failed unchanged-record rename on both ambient and ownership-verified writable APFS. The complete report /private/tmp/operator-native-evidence-34705382393-20260912-v1/review-v1.txt was read. Its SHA256 is 80f10388c992e78ee678097d808c285a1e864fd7e1ca14ae3f593985beacca30. Both volumes advertise persistent IDs independently; all tested Carbon records lack valid recorded IDs, both bounded masks fail after rename, and retained FSRef controls succeed. This implementation does not repeat or rely on the falsified ambient-filesystem-only explanation.

## Exact scope and pins

Fresh isolated worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/installer-alias-v2-discriminator-20260912.
Branch: stream/installer-alias-v2-discriminator-20260912.
Base: e31ce9e380d54bf4bc90d24b0f27013cd4b752f4.
Commit: 7c0e1446dd221870d6eb638854769b7a57b39c90.
Only committed path: app/Support/InstallerLayoutTests.swift, 339 insertions and one changed matrix-label line.
Final test SHA256: 47b675cc46cac18959b465d535bf35767ede92ffc49f3197f15a24a5b3f88507.
Production app/Support/InstallerLayout.swift is byte-identical to the base, SHA256 0545a89bed75146011071909fbfb049fa897709033181968cf5dc1308ad3ebef.
The tree is clean. No dependency, script, compile input, release fragment, production gate or shared root tree changed. No candidate compilation, test, native program, original Python or archive program executed on the host. Static diff checking passed; literal-vector byte counting was a data-only inspection, not a run of the candidate.

## Source contract

The prior independent contract report /tmp/installer-alias-legacy-contract-independent-review-20260912-v1.md, SHA256 73f4f001b862883c8498606911fff98b77631e6ba098b07a44fa6418598f5cf5, grounds the archived original product source and cached dependency identities. mac_alias 2.2.3 alias.py:463–562 obtains filesystem metadata and :565–748 manually writes a version2 record. dmgbuild stores these bytes inside the icvp binary plist. The upstream source is https://github.com/dmgbuild/mac_alias/blob/v2.2.3/src/mac_alias/alias.py. Neither the original driver nor this experiment supplies historical transitive dependency attestation.

New LegacyAliasInput and legacyV2Record produce only a comparison record. The fixed 150-byte header encodes application bytes, checked record size, version2, regular-file kind, Pascal volume name, volume creation seconds, legacy H+ signature, fixed-disk code, parent ID, Pascal filename, target ID/date, creator/type, search-level sentinels, zero legacy volume flags and filesystem ID, then reserved bytes. The ordered tags are folder0; high-resolution volume/target dates16/17; ancestor CNIDs1; Carbon path2; Unicode target/volume14/15; relative POSIX path18; mountpoint19; final -1/0. Odd tag payloads receive zero padding. The total and each tag fit the original signed16 length. Legacy H+ and zero volume flags are explicitly labeled format constants and never misreported as measured APFS capability.

Metadata uses the public Darwin statfs and getattrlist APIs. The source requires ATTR_VOL_INFO for a volume request, FSOPT_NOFOLLOW and FSOPT_REPORT_FULLSIZE, and ATTR_CMN_RETURNED_ATTRS. The first packed payload follows the length and twenty-byte returned-attribute set at offset24. Supported requested bits, bounded returned length and unused groups are checked before payload interpretation. Naturally aligned Swift structures are not overlaid on four-byte-packed kernel output: timespec and UInt64 reads use loadUnaligned.

The volume query requests creation time and name together, matching the original request instead of assuming that a separate mount-directory timestamp is equivalent. The combined payload begins with sixteen-byte timespec; its attrreference begins at offset16, and its signed data offset is checked relative to that position. The name must be bounded, nonempty, valid UTF8 and end in its sole NUL. Target FinderInfo is exactly32 bytes. Target file/parent IDs and ancestor IDs are obtained independently of the existing POSIX identity oracle, with no assumption that recorded Alias Manager UInt32 IDs themselves prove POSIX inode identity.

The canonical target must be below the statfs mount ancestry. Ancestor walking is bounded to64 same-volume directories. The target remains a regular file; captured device/inode and queried file/parent IDs are rechecked after metadata collection. This is an owned-fixture comparison, not a new privileged or adversarial directory-custody subsystem. On an ambient firmlink whose canonical path is outside statfs's reported mount prefix, capture explicitly refuses instead of inventing a path translation.

Representability is fail-closed: zero/sentinel/out-of-range IDs, wrong parent-chain shape, unsafe/empty components, embedded NUL, name truncation, invalid nanoseconds, seconds outside version2's range, malformed FinderInfo, oversized tag and oversized whole record all refuse. Dates use integer conversion from Unix seconds to the 1904 epoch, and exact truncation to unsigned16.16 ticks. This is a grounded format experiment, not a claim of byte identity to Python's intermediate floating-point/microsecond date conversion.

## Independent controls and native dataflow

testLegacyV2Encoding runs before fixture creation. Its complete232-byte expected value is hand-laid source data, independent of the serializer. It checks the entire150-byte header and all82 tag bytes, including parent offset46, target offset114, creator offset122, exact tag order and padding. Separate controls cover odd-length padding and half-second16.16 quantization. Eighteen negative cases cover ID overflow/sentinel/zero, date overflow/underflow/fraction, Pascal truncation, FinderInfo length, path escape/NUL/parent mismatch, tag overflow and total-record overflow. A static literal inspection corrected three surplus zero bytes during authoring; final literal has464 hex digits and independently inspected target bytes at offset114. These controls have not yet executed in an admitted venue. Malformed kernel-buffer cases are guarded in source but are not separately injected unit controls in this revision.

makeFactoryMatrix adds legacy_v2_manual after the existing factories. It records creation refusal or exact record size and reports actual filesystem separately from legacy format constants. observeFactoryMatrix invokes the existing public record-metadata API and both0x902/0x102 direct resolver masks for the new record at both phases. Every resolver receives a fresh handle from the same original Data bytes; the post-rename case does not rebuild the record. The independent captured target identity remains the oracle.

Crucially, the new record is never written into .DS_Store and never substituted into the original-record assertion. Its refusal or successful observations cannot turn the current production gate green. The existing production helper executes twice, its actual generated DS_Store is read, the target is renamed, and the unchanged production record must still resolve directly to the captured identity while stored layout bytes remain unchanged. That mandatory call and all subsequent refusal controls are unchanged.

## Qualification requested from Principal

Run the existing native compilation and ambient/owned-APFS wrapper on the integrated commit through the already admitted venue. No new command surface or extra build input is needed. First verify the independent vector/negative-control PASS or exact failure. Then read every manual-record creation/metadata/resolution observation alongside Carbon and retained-FSRef controls in both venues.

A manual record that resolves initially but fails after rename falsifies this precise producer hypothesis in that venue. A manual record that resolves after rename while Carbon still fails is a useful discriminator, not overall native or production acceptance. An unrepresentable-ID or metadata refusal is an explicit inconclusive manual comparison, not a fallback or PASS. Any later production replacement needs separate review and qualification, including actual DS_Store/Finder/remount behavior; this commit does not authorize it.

Root and independent session reviewer read the coherent initial diff. The final narrow correction combines the volume date/name query and adjusts relative attrreference bounds. The final source pin has been sent for delta review. Actual hosted compiler results, native behavior and independent final verdict remain pending at this report boundary.

