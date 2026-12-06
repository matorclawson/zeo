**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Installer alias search-order diagnostic, revision 5

This revision follows v4's actual hosted factory comparison. It changes only the
fixture; production AliasRecord creation and the mandatory stored-record rename
gate remain unchanged. Compilation and runtime results for this revision are
pending the isolated hosted native venue. No candidate code ran on the Operator host.

Run `34700451354`, source `7b818f7e6353fd132d3e9b9eec8f2fe005213916`,
showed all three factories creating 532-byte records and resolving the captured
identity before rename. Raw and canonical paths were equal. After rename every
factory failed direct resolution with status `-43`, count zero, rules `0x902`.
The retained pre-helper FSRef still resolved to the exact captured device/inode
and renamed canonical path. Both production helper invocations and complete
layout readbacks passed; production's final original-record rename gate failed.
The later refusal checks and broad Swift suites were not reached at this source.
These observations falsify a canonical-path or FSNewAlias-only correction.

Full inert receiving report:
`/private/tmp/operator-native-evidence-34700451354-20260912-v1/review-v1.txt`,
SHA256 `5386763725f068d2449f060c3eb9968817318c57b6fb67f799c11a164b5a7696`.
Actual artifact `10299364009` raw ZIP SHA256
`c51860810501565280c8e5c3d0b563783f350519bf389f94f9d803008fc3cf74` matched
the API and upload log. All 24 embedded payload hashes, nine exact source input
hashes, executed workflow identity and all 313 aggregate Swift job lines were
verified. The source and renderer lock stayed clean. This is failed native evidence.

Under the Principal's bounded diagnostic ruling, the fixture now compares
`FSMatchAliasBulk` rules `0x902` and `0x102` for all three factories and the actual
stored production AliasRecord, before and after rename. Each operation gets a
fresh real handle copied from unchanged original bytes. Only the optional
file-ID-first bit differs. Both retain no UI and quick search; neither permits
mounting, multiple-volume search or exhaustive search. Status, count, update
indicator and captured identity are observed independently for each case. The
existing final `0x902` gate is outside all diagnostic catches and still must pass.
If only `0x102` succeeds, search ordering is implicated in this venue. If both
fail, that hypothesis is falsified. No automatic production correction follows.

The diagnostic also invokes public `FSCopyAliasInfo`, which the SDK explicitly
documents as reading record data without disk I/O. Its exact C ABI returns
`OSStatus`/`Int32`; `FSAliasInfoBitmap` is `UInt32`. Three string/name outputs are
nil. Status and validity bits are checked before reading selected public output
fields. `Aliases.h` and `UTCUtils.h` use two-byte packing: two eight-byte
`UTCDateTime` values, two four-byte OSTypes, parent/node UInt32 IDs at offsets
24/28, filesystem/signature UInt16 values at 32/34, five Boolean bytes at 36–40,
and one trailing padding byte give a 42-byte `FSAliasInfo` output. Native-endian
unaligned loads read the public structure; no opaque AliasRecord layout is parsed.
Only valid IDs and the valid persistent-file-ID flag at offset 39 are reported.
Legacy UInt32 IDs are never equated to or derived by truncating the captured
UInt64 POSIX inode. Their presence alone cannot prove the cause of resolution failure.

The exact declarations and exported `_FSCopyAliasInfo` symbol were checked in
the installed public CarbonCore SDK and independently grounded by authoring.
The fixed CoreServices path, real-handle copy/lock/unlock/disposal lifetimes,
bounded buffers and source-only verification restrictions remain in force.
No new dependency, mounting option or production implementation was introduced.

`FSResolveAliasWithMountFlags` is deliberately excluded: its public flags expose
no UI and file-ID-first options, but no explicit no-mount contract. No UI does
not establish no mounting. Primary references:
[FSMatchAliasBulk](https://developer.apple.com/documentation/coreservices/1444389-fsmatchaliasbulk),
[Matching Constants](https://developer.apple.com/documentation/coreservices/1444405-matching_constants),
[Volume Mount Options](https://developer.apple.com/documentation/coreservices/1444436-volume_mount_options),
[FSResolveAlias](https://developer.apple.com/documentation/coreservices/1444297-fsresolvealias).

Static `git diff --check` passed; source grew from 383 to 464 lines. This report
does not claim a passing fixture, full Swift qualification, Finder appearance,
signed installer acceptance, native custody or daemon recovery acceptance.
