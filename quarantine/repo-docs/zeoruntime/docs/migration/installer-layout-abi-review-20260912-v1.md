**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — source and public ABI review; native fixture pending

# InstallerLayout public ABI bridge review

Reviewed the complete three-file correction
`7f307798cd7a8a605a76fb1bac70b36887bbaa6b` against base
`f5295e07ce65a450b7597b0f1b46bcfc6dc556b8`. The frozen helper and fixture blobs
match the files independently read in full:
`9336768acf8ee6434307cddf3a909b06b4851eee` and
`8772bb5677d91074cbd422bdb843ff75a2510246`, respectively. No compiler, helper,
native test, Finder process, signing command or installer was run here.

**Verdict:** no concrete source-level ABI, lifetime or format-preservation
blocker found. The complete native fixture must run before treating the bridge
as qualified. The author's preceding-run receipts were read in its report but
not independently received again for this source review.

## Public symbol and type descent

Independently read the installed Apple macOS 26.5 SDK declarations in
CarbonCore/Aliases.h:482, MacMemory.h:726/1279/1357, and
usr/include/MacTypes.h:250–252/281/290. FSNewAliasFromPath takes two C string
pointers, UInt32 OptionBits, an output AliasHandle pointer and optional UInt8
Boolean pointer, returning 32-bit OSStatus. Handle is pointer-to-pointer; Size
is C long. The explicit Swift C-convention bindings therefore match these public
signatures on the supported 64-bit macOS target, including Int for GetHandleSize
and Void for HLock/DisposeHandle.

The SDK CoreServices stub reexports CarbonCore, and its public export tables
include all four selected symbols. The implementation opens only the fixed
system CoreServices path, uses local immediate binding, and refuses missing
framework or symbols. There is no fallback to a candidate-selected library or
private symbol. This evidence is from SDK 26.5; it does not substitute for the
actual hosted SDK 26.2/runtime call required by the qualification plan.

Apple's [CFURLCreateBookmarkDataFromAliasRecord documentation](https://developer.apple.com/documentation/corefoundation/cfurlcreatebookmarkdatafromaliasrecord(_:_:))
was also checked through its published declaration data: the Swift return is
Unmanaged<CFData>, matching the single takeRetainedValue call. This conversion
operates on a verification copy and does not change the AliasRecord bytes stored
in the Finder property list.

## Ownership, bounded copy and retained format

The Alias Manager output starts nil; the post-call defer disposes any returned
handle on success or refusal. That defer executes before the earlier framework
close defer, so the disposal function remains loaded. After successful creation,
the code locks the handle, requires a nonnil data pointer and a 6...65535-byte
size, then copies into owned Data. The returned Data does not depend on the
handle lifetime. Disposing a locked handle follows the original implementation's
ownership pattern; no borrowed pointer escapes.

The verification conversion resolves without UI or mounting and rejects a stale
or different canonical target. The unchanged original record is returned to
makeLayout. This is a fail-closed additional check, not a bookmark replacement,
empty-record fallback or promise about hostile same-user filesystem races.
The allocator fix supplies explicit UInt32 context to the same numeric bitwise
values. The fixed record inventory, byte layout, positions and geometry remain
unchanged by the diff.

## Actual fixture path and limits

The new fixture invokes the separately compiled actual helper against its own
private temporary directory, real background file, app directory and exact
Applications symlink. It independently parses the generated Bud1 header,
allocator/DSDB offsets, leaf and six records, then checks explicit expected
geometry, record keys, icon positions and property-list values. It rejects
bookmark-format replacement and resolves the stored AliasRecord to the expected
device/inode and canonical path.

A second helper invocation checks repeatability through actual output readback.
Renaming the same background file then resolves the retained original record to
that file's new path and inode. Missing background, wrong Applications link and
missing argument require a normal nonzero helper exit. These negative controls
claim refusal, not independently checked preservation of a preexisting output.
The fixture contains no Finder launch, DMG construction or signing operation.

This commit does not wire or execute the fixture in a workflow. The Principal
must add the explicit fixture compilation and helper invocation after the
existing native image/source admission and retain their full exit/log evidence.
A helper-only compile is insufficient. Actual mounted-image remount behavior,
Finder appearance and signed/notarized receiving acceptance remain the separate
existing product gates; an owned-tempfile alias test cannot certify them.
