**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — resolver and metadata diagnosis; cause unproved

# Resolver comparison without mounting

This follows [revision 6](installer-layout-abi-review-20260912-v6.md). The
Principal reports matrix run `34700451354`: raw and canonical paths were equal;
all three factories produced 532-byte records and passed initial direct identity;
all failed direct resolution after rename with -43 and zero matches. The retained
FSRef still resolved to the captured renamed file. These outcomes falsify a
canonical-path or FSNewAlias-only repair. They demonstrate reference tracking in
this venue, but do not yet isolate alias metadata from alias-search behavior.
Complete receipt verification remains attributed to the receiving worker.

## Resolver boundary

Apple's [FSResolveAliasWithMountFlags contract](https://developer.apple.com/documentation/coreservices/1444279-fsresolvealiaswithmountflags)
describes FSResolveAlias with additional options and permits record updates.
The inspected [Volume Mount Options](https://developer.apple.com/documentation/coreservices/1444436-volume_mount_options)
contain no-UI and file-ID-first flags, not a no-mount flag. The underlying
[FSResolveAlias contract](https://developer.apple.com/documentation/coreservices/1444297-fsresolvealias)
explicitly permits automatic mounting. Therefore setting its no-UI bit is not
evidence that no mounting can occur. This review does not recommend executing
that route under the existing strict no-mount constraint.

A finite permitted comparison is the same original record through
FSMatchAliasBulk with `0x102` and `0x902`. This toggles only the documented
file-ID-first preference; both retain no UI and quick search and omit automatic
mounting, multiple-volume and exhaustive-search options. Initial and postrename
results must each be checked against the same pre-helper captured identity.
Each invocation must start from a fresh copy of the original record, preserving
the current one-result/status/identity rules.

The hypothesis is that file-ID-first selection causes the observed failure for
these records despite a working filesystem reference. A 0x102 success with a
0x902 failure would support that narrow difference. Equal failures disprove
that option change as a sufficient fix; no production substitution should be
inferred merely from a second unsuccessful probe. The required stored-record
rename gate remains unchanged while the comparison is diagnostic.

## Public metadata rather than private record guesses

[FSCopyAliasInfo](https://developer.apple.com/documentation/coreservices/1444271-fscopyaliasinfo)
reads metadata from the record without disk I/O. It returns a validity bitmap;
fields must not be interpreted as valid without their corresponding bit.
Relevant public outputs are the target and parent IDs, and whether the described
volume has persistent file IDs. Log validity and these values, not private
record offsets or assumed metadata inferred from the 532-byte length.

SDK Aliases.h declares an Int32 OSStatus result, AliasHandle input, optional
target-name, volume-name and CFString outputs, followed by UInt32 validity-bitmap
and FSAliasInfo outputs. The first three outputs can be nil. The public structure
uses pack(2); UTCUtils.h independently defines each UTCDateTime as eight bytes.
From these declarations, FSAliasInfo is 42 bytes: parentDirID at 24 and nodeID at
28 are UInt32; filesystemID/signature at 32/34 are UInt16; volume flags occupy
36–39 and isDirectory 40, followed by padding. These are grounded offsets of a
public output structure, not the opaque AliasRecord. Bounded native-endian reads
must respect the packed alignment. CarbonCore exports FSCopyAliasInfo.

The IDs-valid bit is 0x10; volume-flags-valid is 0x40. Missing ID validity or absent
persistent-ID support would be evidence for a limited recorded identity, not an
automatic explanation of the whole failure. Conversely, populated metadata
does not prove the resolver uses it correctly. A 32-bit Carbon target ID must
not be equated to a truncated 64-bit POSIX inode without a documented mapping.

No source was changed or executed. Exact implementation review and isolated
observations remain required. Mounting, exhaustive search, bookmark replacement
and weakening the rename requirement are outside this proposed discriminator.
