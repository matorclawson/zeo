**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Installer alias identity and disposable bookmark staleness

This revision follows [revision 1](installer-layout-swift-sdk-20260912-v1.md). It records actual hosted compilation and the first runtime failure, then separates target identity from staleness of a disposable verification bookmark. It preserves the public API bindings and original AliasRecord bytes. The Principal approved this bounded correction; no host candidate execution occurred.

## Actual run and complete receiving evidence

[Run 34696917372](https://github.com/rodriveracom/zero-employee/actions/runs/34696917372), Swift job `103561861520`, source `1154a5096077f666b8cbcb96a234be01d08e7e37`, failed its first installer helper invocation. Both `InstallerLayout.swift` and `InstallerLayoutTests.swift` compiled successfully, with only the expected CFURL converter deprecation warnings. The helper reported `Background alias does not resolve to the mounted image background`; the fixture correctly refused exit 1. The old guard combined staleness, file-URL status and URL equality, so the actual failing predicate is **not proven** by this run. This is not an assertion that the Alias Manager ABI or target identity failed.

Before that failure, the full Operator suite passed all 139 reported assertions and built/ad hoc signed the app; team compilation/tests passed. The fixture did not reach layout readback, rename or refusal controls; renderer tests were not reached. Final source/lock checks, evidence digests, upload and cleanup passed. The separate kernel/courier job is reviewed independently and does not change this Swift disposition.

Actual pins passed: arm64, image `20260907.0337.1`, macOS 15.7.9 build 24G830, Xcode 26.3 build 17C529, SDK 26.2, Swift 6.2.4. The executed workflow merge `c3b55938f7ceaceef48bd4a49478e025af78d201` uses blob `d8136c8ecced16d11dc46fa1e293cf32867a0380`, independently verified equal to the source workflow bytes.

Evidence artifact `10298643482`, 19,918 bytes, raw ZIP SHA256 `276765bb21bc4ed736521fefbf2199c1aef5982f02495b3b5e2860f76e9e3bbf`, matches API metadata and upload log. The complete run ZIP is 44,723 bytes, SHA256 `568203c1cf42aa278bfbc26f8360bfe69d2a68042e5e92dee8fc3da0de4e7e7e`. All 35 artifact members and 11 explicitly selected Swift run members were received as private regular inert data with CRC/size/hash verification; no binaries were extracted or executed. All 34 embedded checksums and nine exact-source input digests passed independent comparison. All six complete operational logs exactly concatenate to the native-driver log; the 312-line aggregate Swift log adds no content beyond individually read step logs. Source-before/after SHA and empty status/diff evidence agree, and the Swift lock stayed unchanged.

Private full report and payload digest manifest: `/private/tmp/operator-native-evidence-34696917372-20260912-v1/review-v1.txt` and `received-manifest.json`. Report SHA256: `c27f795530a2ddd9172c28959aab7ab3df13cbac5ba9c13f206f5d11800128b9`. Report and artifact remain available as inert local evidence. Runner-recorded helper and fixture binary hashes are `315fdbbd2b9cb76415bde36f2b05880d103b8c9769a45b2a1e64d210e065dfc9` and `83bddd1283a1931de336bcb4e052c098576fa4a893e6975447f9a9cff6b27a90`; this receiving pass did not possess those binaries.

## Correct interpretation and stronger target check

Apple's [URL bookmark resolution contract](https://developer.apple.com/documentation/foundation/url/init(resolvingbookmarkdata:options:relativeto:bookmarkdataisstale:)-3ic6f) permits a returned URL with the stale flag set and directs applications to regenerate any stored bookmark copies from that URL. Its [Core Foundation equivalent](https://developer.apple.com/documentation/corefoundation/cfurlcreatebyresolvingbookmarkdata(_:_:_:_:_:_:_:)) separately identifies resolution failure by an absent returned URL/error. Staleness alone therefore does not establish that the returned URL identifies a different file.

This helper stores an AliasRecord, not its converted bookmark. The converted bookmark exists only for immediate validation and is discarded. Updating it would not update the stored AliasRecord and must never replace that record in `backgroundImageAlias`. Accordingly, this revision reports the disposable bookmark's stale flag as evidence while separately enforcing target identity:

1. Before creating the AliasRecord, capture the target's regular-file type, filesystem device and inode at its canonical path. Missing identity refuses.
2. Resolve the conversion without UI or mounting. Non-file URLs refuse with a distinct reason.
3. Read the resolved regular file's identity. Its canonical **path string**, device and inode must all equal the precreation target. Missing or different identity refuses with a distinct reason.
4. Report staleness, file-URL status, path equality, URL-value equality, device equality and inode equality as booleans. Raw paths and file contents are not logged.
5. Return the original copied AliasRecord unchanged. No new bookmark, fallback format or altered alias bytes are stored.

Canonical path-string comparison expresses pathname identity directly; URL value equality is retained in the diagnostic to distinguish that prior predicate on the next real run. Device/inode comparison strengthens the original path-only check. This is an owned packaging operation, not a claim of atomic immunity to hostile concurrent same-user filesystem mutation.

The existing actual-file fixture now reports the readback stale flag and verified identity outcomes, and asserts that missing-background, wrong-Applications-link and missing-argument refusals preserve existing `.DS_Store` bytes. The original repeated-run, actual readback and renamed-file checks remain. These checks are not skipped or weakened.

## Next qualification and limits

The workflow owner may move the same helper compile, fixture compile and fixture execution before the broad Swift suite, creating `build/operator-client` first and retaining every other gate. This changes diagnostic latency, not required coverage. The next hosted log must show which previous predicate differed and must pass the actual readback/rename/refusal fixture before any acceptance claim.

At this revision only source review and `git diff --check` ran locally. No compiled or runtime success is claimed for this correction. The earlier report's blanket stale refusal description is superseded by the documented identity contract above. Distributed-volume remount behavior, real Finder appearance, signed installer receiving, native custody and both-relays-unavailable recovery remain separate acceptance obligations.
