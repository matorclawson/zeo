**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Installer layout public API compatibility and native evidence

This revision records the next compiler failure after the Operator shell decomposition and supplies a narrow Swift compatibility bridge plus a real-file runtime fixture. Base: `f5295e07ce65a450b7597b0f1b46bcfc6dc556b8`. Native compilation and fixture execution of this revision remain unqualified until the hosted venue runs them. No candidate was compiled or executed on the Operator host.

## Complete preceding native run

[Run 34695281011](https://github.com/rodriveracom/zero-employee/actions/runs/34695281011), job `103557588827`, qualified source `24f1e9b93c0c47b91c75b4c2ee301654c32e839b` against the checked hosted pins: arm64, macOS 15.7.9 build 24G830, image `20260907.0337.1`, Xcode 26.3 build 17C529, SDK 26.2, Swift 6.2.4. The complete Operator shell target passed, including 139 assertion lines and the app build/ad hoc signature; team compilation and tests also passed. Renderer tests were not reached.

The installer helper then produced ten compiler diagnostics: one `[Int]` to `[UInt32]` allocator mismatch; missing `AliasHandle`, `FSNewAliasFromPath`, `Handle`, `DisposeHandle`, `HLock`, and `GetHandleSize`; two contextual-nil errors and one uninferred generic arising from those missing declarations. The helper compilation exited 1, its tee exited 0, and the enclosing native gate correctly failed. Final source/lock cleanliness and failure evidence collection passed. No additional operational failure was found in the complete logs.

Artifact `10298468324` is evidence only, not a release payload. Its raw ZIP SHA256 is `c17216433766ab9939f00d7b931650218b8286b5dfcabcd569f40339565cbca0`; run-log ZIP SHA256 is `ca86069d0bc0d08d8143723324f6466418363be960cc63daf39b19326754a94a`. All 27 artifact members and 11 run-log members were received as private regular files after explicit ZIP member admission. All 26 embedded file digests and eight source-input digests were independently checked. Full private review: `/private/tmp/operator-native-evidence-34695281011-20260912-v1/review-v1.txt`, SHA256 `cd56062f0daac31e6500197146f63aae07bb4c49988944f931fc8b509fbb6f88`.

## Preserved alias data path

`InstallerLayout.swift` continues to store the actual Alias Manager record in the `icvp.backgroundImageAlias` property. It resolves four public system symbols from the fixed `/System/Library/Frameworks/CoreServices.framework/CoreServices` image using Darwin `dlopen`/`dlsym`. There is no alternate library search, private symbol, bookmark substitute or empty alias fallback. Missing exports refuse before layout creation.

The [documented Alias Manager](https://developer.apple.com/documentation/coreservices/1444363-fsnewalias) creates alias records containing pathname and target/volume search information. The installed Apple SDK declares the exact `FSNewAliasFromPath` signature in `CarbonCore/Aliases.h:482`; it is deprecated in macOS 10.8. Native Swift compilation above confirms that the direct names are unavailable to that compiler. This bridge deliberately retains this deprecated public ABI for the legacy Finder field; it does not describe the ABI as modern or guaranteed indefinitely.

| SDK declaration | Swift C calling convention binding |
| --- | --- |
| `OSStatus` | `Int32` |
| `OptionBits` | `UInt32` |
| `Boolean *` | `UnsafeMutablePointer<UInt8>?` |
| `AliasHandle *` | pointer to optional pointer-to-pointer |
| `Handle` | pointer to optional raw byte pointer |
| `Size` (`long`) | `Int` on supported 64-bit macOS |
| `FSNewAliasFromPath` | two nullable C strings, flags, output handle, optional directory flag → `Int32` |
| `HLock` / `DisposeHandle` | handle → `Void` |
| `GetHandleSize` | handle → `Int` |

Grounding: `MacTypes.h:250–252,281,290`; `MacMemory.h:726,1279,1357`. `CoreServices.tbd` re-exports CarbonCore, whose export list contains all four symbols. Read-only SDK inspection was against local macOS SDK 26.5; it is source/ABI evidence, not a claim that the hosted SDK 26.2 runtime has been exercised by this patch.

The output handle is disposed on success and failure, before closing the framework. Its bytes are copied only after locking and a 6...65535-byte bound. A verification copy is converted using [CFURLCreateBookmarkDataFromAliasRecord](https://developer.apple.com/documentation/corefoundation/cfurlcreatebookmarkdatafromaliasrecord(_:_:)), whose documented Swift result is `Unmanaged<CFData>` and is consumed once with `takeRetainedValue`. URL resolution disallows UI and mounting, rejects a stale or different target, and never replaces the stored original record bytes. This adds a fail-closed identity check; it does not claim protection against arbitrary concurrent same-user filesystem mutation.

SDK file SHA256 values:

- Aliases.h: `393bda3b24d234b48720f90618b3d90b18cfdc60184d6b1d79fa0db522bb58ed`
- MacMemory.h: `2abe95d2be983ebc2e874129b7c1e467c62b31c188b360355af0b674bfaf4364`
- MacTypes.h: `986ddcfb66124a66cf3d21770d375b22780c6341d3ebe4a0a80dfde7d2622e92`
- CoreServices.tbd: `216e3008272c0167a6ab9c4840f24bb79c61e2b61634e69eb0a2e2ebcf40a73f`
- CarbonCore.tbd: `4dda404d3593e565f0c6f04a7dbf56cce466e60ebc338e590e82effe62b8d7e9`

The allocator expression now gives each bitwise expression explicit UInt32 context; encoded values, positions, record inventory, window geometry, mounted-image packaging order and installer artwork are unchanged.

## Hosted runtime qualification required

The new `app/Support/InstallerLayoutTests.swift` drives the actual helper against an owned private temporary directory and real background file. It independently parses the output Bud1 allocator, DSDB node and all six records, checking window geometry, icon positions, sizes and the original AliasRecord. It resolves the stored record and compares both filesystem device and inode plus canonical path. A second invocation checks repeatability. A same-volume file rename then exercises retained file identity through the stored record; missing background, incorrect Applications link and missing argument must refuse. The fixture does not start Finder, create a DMG, request signing credentials or grade any visible output.

Exact commands for the already qualified hosted native job, after its image/source checks:

```sh
xcrun swiftc app/Support/InstallerLayout.swift -o build/operator-client/installer-layout
xcrun swiftc app/Support/InstallerLayoutTests.swift -o build/operator-client/installer-layout-tests
build/operator-client/installer-layout-tests "$PWD/build/operator-client/installer-layout"
```

The Principal owns workflow wiring and actual hosted execution. These commands must be logged with the existing fail-closed exit collection; compile-only is insufficient. At this checkpoint only source review and `git diff --check` ran. The existing packaging path still creates the final alias on its mounted image. Actual distributed-volume remount behavior, Finder appearance and signed/notarized receiving-machine acceptance remain separate required evidence, not outcomes of this tempfile fixture.
