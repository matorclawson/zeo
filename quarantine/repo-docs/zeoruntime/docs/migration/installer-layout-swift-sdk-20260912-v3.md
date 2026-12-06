**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Direct AliasRecord rename qualification

This revision follows [revision 2](installer-layout-swift-sdk-20260912-v2.md). It records the actual hosted discriminator and adds an independent direct Alias Manager resolver to the fixture. **Production AliasRecord creation is unchanged.** This revision's native behavior is unqualified until its hosted run completes; no candidate was compiled or executed on the Operator host.

## Complete actual source 4875 evidence

[Run 34698083329](https://github.com/rodriveracom/zero-employee/actions/runs/34698083329), attempt 1, Swift job `103564924725`, tested source `4875aa84a219b83ba9ea9f8d00686dcd029a84a9`. Both helper invocations succeeded, and both independent DS_Store readbacks matched the target device, inode and canonical path. Each helper observed `verification_bookmark_stale=true` while file-URL status, canonical URL/path equality, device equality and inode equality were all true. This establishes the previous combined guard's stale predicate as its refusal cause.

After the fixture renamed its owned background, its CF conversion/resolution/identity path threw `NSOSStatusErrorDomain -43`, `fnfErr`. The available log did not distinguish bookmark resolution from the later file-attribute query. The original AliasRecord's direct resolution after rename was not tested. The fixture correctly failed; no rename success is claimed. Missing-background/link/argument controls and the subsequent broad Operator/team/renderer suites were not reached on this source. Both installer compilations passed with expected CFURL deprecation warnings. Image/source checks, final source/lock checks, digests, upload and cleanup passed; no other Swift operational failure was found in the whole logs.

Actual image: arm64 macOS 15.7.9 build 24G830, image `20260907.0337.1`, Xcode 26.3 build 17C529, SDK 26.2, Swift 6.2.4. Executed merge `396f423fbacf4b1aad09c01d3f47e015b7931637` uses workflow blob `001b5ea7057a978cb0d800a785a92b998a6285f2`, independently equal to the exact source workflow bytes.

Artifact `10298709475`: 7,861-byte ZIP SHA256 `4ca197fbed5da4965563db68a5aeb4e3a73a72db6537327fd82a43fe10ed8ffc`, matching API and upload log. Whole run-log ZIP SHA256 `b06748d8e10cd866a0bc7b43e4c2a91d01820e68bd8517d9fa592bc5297b800b`. All 25 artifact members and 11 explicitly selected Swift run members were received as private regular inert data, with per-entry bounds/type/path/CRC/size admission. All 24 embedded evidence SHA256 values and nine exact Git source hashes passed. All three complete operation logs exactly concatenate to the native driver; all 313 aggregate Swift run lines are covered by individually read step logs. Final status/diff files are empty, source hashes exact and Swift lock unchanged. Kernel/courier evidence is a separate worker's scope.

Private full report: `/private/tmp/operator-native-evidence-34698083329-20260912-v1/review-v1.txt`, SHA256 `7fc5b23bb2772aadc56ddb9b95eccefe673c1df336549eac9bc58a4e8856be3e`; sibling `received-manifest.json` lists every received digest. No binary payload was received or executed.

## Principal's bounded test contract

The mandatory rename gate is **direct resolution of the original stored AliasRecord to the exact renamed file identity**. Initial CF conversion/readback remains mandatory. CF conversion/resolution after rename is an explicitly reported diagnostic; its result cannot substitute for the direct AliasRecord gate. This distinguishes two APIs instead of assuming a converted bookmark's failure proves the original legacy record cannot resolve. If direct resolution fails, the fixture still fails. It never replaces the alias bytes with bookmark bytes or updates the stored record.

The fixture captures regular-file device/inode before invoking the helper and retains that identity through both runs and rename. Both resolver paths compare against that captured identity and the expected canonical path, including verification that the expected file still has its original identity. Refusal-output byte-preservation controls remain.

## Exact public resolver and bounded memory

The independently reviewed [FSMatchAliasBulk contract](https://developer.apple.com/documentation/coreservices/1444389-fsmatchaliasbulk) accepts an AliasRecord handle directly and returns candidate FSRefs. The fixture resolves a fresh `NewHandle` copy of the exact DS_Store alias before and after rename. It locks only while copying, unlocks before resolution, retains no raw storage pointer across resolver calls, and disposes the handle before closing the fixed public CoreServices framework. It never manufactures a handle from a Swift pointer.

SDK `Aliases.h:54–60,506` and Apple's [Matching Constants](https://developer.apple.com/documentation/coreservices/1444405-matching_constants) ground rules `kARMNoUI (0x2) | kARMSearch (0x100) | kARMTryFileIDFirst (0x800) = 0x902`. `kARMMountVol`, `kARMMultVols` and `kARMSearchMore` are absent: no mounting, UI or exhaustive volume search is requested. No strict quick-search execution deadline is invented; the hosted job retains its outer timeout.

The exact C ABI uses `OSStatus/Int32`, `unsigned long/UInt` rules, `short/Int16` result capacity/count, `Boolean/UInt8` update output, and optional filter/data pointers passed nil. Capacity is one; status 0 and count 1 are required before examining the result. One returned candidate is not described as uniqueness proof: its captured device/inode and path are independently required. `needsUpdate` is reported; no `FSUpdateAlias` is invoked.

`Files.h:335` defines an opaque 80-byte FSRef; the fixture allocates bounded, aligned storage and never parses it. `FSRefMakePath` (`Files.h:4087`) writes into a 4096-byte buffer; status, NUL termination, nonempty absolute path and UTF-8 validity must all pass before identity lookup. `MacMemory.h:452` defines `NewHandle(Size)` with C `long/Swift Int`. CoreServices re-exports `_FSMatchAliasBulk`, `_FSRefMakePath` and `_NewHandle`; the established handle operations retain their reviewed ABI. Each allocation is released in a bounded lexical lifetime.

The fixture separately logs CF conversion success, CF URL-resolution success/failure and postrename CF outcome, without raw target paths. It then enforces direct native AliasRecord rename identity and confirms stored layout bytes did not change. This is source-level machinery, not a claim that the next native result will pass. Finder appearance, distributed-volume remount, signed/notarized receiving, native custody and both-relays-unavailable recovery remain separate obligations.
