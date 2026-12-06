**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Alias factory counterfactual experiment

This revision follows [revision 3](installer-layout-swift-sdk-20260912-v3.md). Actual native evidence disproved the conversion-only hypothesis. The Principal authorized a finite **test-only** factory comparison before changing production code. The production writer and mandatory stored-AliasRecord rename gate are unchanged. This experiment is not yet compiled or executed; no candidate ran on the Operator host.

## Complete actual ee88 receiving

[Run 34699410837](https://github.com/rodriveracom/zero-employee/actions/runs/34699410837), attempt 1, Swift job `103568397864`, source `ee88b1bd6f86a2ff3786c4d149bbf8524a0e47df`, failed. Both installer compilations passed with the expected CFURL deprecation warnings. Both real helper invocations and DS_Store readbacks passed: initial CF conversion/resolution and direct `FSMatchAliasBulk` with rules `0x902` matched the pre-helper captured device, inode and canonical path. Both initial direct calls returned status 0, count 1, needsUpdate 1. The disposable bookmark stale flag was true, with all initial identity predicates true.

After rename, CF conversion returned bookmark data but URL resolution threw `NSOSStatusErrorDomain -43`. Direct resolution of the unchanged original AliasRecord also returned status -43, count 0, needsUpdate 1. The mandatory rename gate correctly failed. Thus bookmark conversion alone does not explain the failure. The factory, path interpretation and direct search behavior remain hypotheses. No claim that the current API produces a minimal/path-only record is established by this result.

Image and exact-source checks, final source/lock checks, evidence digests/upload and cleanup passed. No additional Swift operational failure was found in the complete logs. Negative refusal controls and broad Operator/team/app/renderer suites were not reached in this early-failing run. Kernel evidence is independently reviewed elsewhere.

Actual image: arm64, macOS 15.7.9 build 24G830, image `20260907.0337.1`, Xcode 26.3 build 17C529, SDK 26.2, Swift 6.2.4. Executed workflow merge `4bd1d9f79d315d1f6888959644725256460d1730` uses blob `001b5ea7057a978cb0d800a785a92b998a6285f2`, independently equal to exact source workflow content.

Artifact `10300105916`: 8,113-byte ZIP SHA256 `a8667af975e75dd92245c335c3f8816c47700f35163faedc53e64fb90e914228`, matching API and upload log. Whole run ZIP SHA256 `2433f781540d431426dcf57617b4d8a0f9c13798efdf328ed8e9d7b6856d3ccd`. All 25 artifact members and 11 explicitly selected Swift run members were received as regular private inert data with path/type/bounds/CRC/size admission. All 24 embedded evidence digests and nine exact Git source hashes passed independent comparison. Three whole operation logs exactly concatenate to the native driver; all 313 aggregate Swift lines are covered by individually read full step logs. Source-before/after, empty status/diff and unchanged lock agree.

Private complete receipt: `/private/tmp/operator-native-evidence-34699410837-20260912-v1/review-v1.txt`, SHA256 `0a6a2f3c7cf92680c64f4402dd79dc53317fff0edad3f4be4d6d299afe225168`; the sibling received manifest binds every payload. No binary payload was received or executed.

## Finite experiment and exact ABI

Apple's [FSNewAliasFromPath](https://developer.apple.com/documentation/coreservices/1444431-fsnewaliasfrompath) contract explicitly reserves its flags and requires zero. The current call is correct on that point. Its name does not establish that it creates a minimal record. [FSNewAlias](https://developer.apple.com/documentation/coreservices/1444363-fsnewalias) accepts an existing target FSRef and documents pathname plus target-locating information; that is a valid comparison path, not a guarantee it will solve this failure.

Before invoking the production helper, the fixture creates three records for the same captured regular file: raw path through FSNewAliasFromPath; canonical path through FSNewAliasFromPath; canonical path through FSPathMakeRef followed by FSNewAlias. It also retains an opaque copy of that original FSRef for independent path/identity lookup after rename. It logs whether raw and canonical paths differ, without printing them.

The independently reviewed SDK declarations are exact: `Files.h:4116` gives FSPathMakeRef an `OSStatus/Int32` result, NUL-terminated UTF-8 `UInt8*` path, opaque FSRef output and optional `Boolean/UInt8*` directory flag. `Aliases.h:185` gives FSNewAlias an **OSErr/Int16** result, nullable source FSRef, existing target FSRef and output AliasHandle; it has no flags parameter. The result is widened to Int32 only after calling with its correct 16-bit ABI. CoreServices re-exports both symbols. All other handle operations retain their prior reviewed bindings, fixed framework path and bounded lock/copy/unlock/disposal lifetimes.

Each factory's creation outcome is logged independently. Records are copied unchanged; no FSUpdateAlias or bookmark substitution occurs. The retained FSRef is a copied opaque 80-byte value, never parsed. Before and after rename, each record runs the same direct `0x902` resolver and captured-device/inode/path comparison; the FSRef control independently uses bounded FSRefMakePath and the same identity comparison. Failures are caught per comparison so the complete matrix is emitted before the production record's mandatory final rename gate can fail. A matching alternative factory or control cannot satisfy that production gate.

Interpretation is deliberately conditional: canonical FromPath success with raw FromPath failure would implicate path interpretation; only FSRef-created alias success would implicate the factory path; all aliases failing while the retained FSRef resolves would leave alias generation/search suspect. A failing retained FSRef would question the reference/filesystem assumption itself. These are discriminators, not accepted explanations. The next hosted evidence must decide them before any production change.

Local validation is source review and `git diff --check` only. Existing early fixture workflow wiring needs no change. Rename, refusal-output preservation, broad Swift suites, Finder rendering, mounted distribution behavior and signed receiving obligations remain in force.
