**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — frozen discriminator source review; native proof pending

# Frozen direct AliasRecord fixture review

Reviewed exact commit `b5aa38f318c78fef23b1c904ae7888067b90f37b`, its complete
fixture changes and revision 3 implementation report. This follows the public
SDK grounding in [revision 3](installer-layout-abi-review-20260912-v3.md).
The reviewed worktree was clean at that commit. The diff from `1660a0e` contains
only the fixture and new report; production `InstallerLayout.swift` is unchanged.

**Verdict:** no concrete source-level blocker found against the Principal's
bounded discriminator contract. Native compilation and actual rename success
remain unproved by this review. No candidate code, compiler or fixture was
executed here.

The fixture captures the regular target's device and inode before either helper
invocation. Both generated layouts are independently parsed, and each extracted
record must pass both the original CF conversion/readback and the new direct
Alias Manager resolution. All resolved files and the expected file are checked
against that original snapshot and the expected canonical path. Expected and
actual identity therefore cannot be silently redefined together after creation.

The direct resolver follows the independently grounded C ABI: signed native
Size for NewHandle, UInt rules, Int16 capacity/count, UInt8 Boolean, Int32 status
and a correctly typed optional C filter. The optional starting reference,
filter and filter data are nil. The new HUnlock binding was additionally checked
against `MacMemory.h:792` and the CarbonCore export table; it shares the existing
void Handle operation ABI.

A genuine NewHandle receives a bounded 6–65535-byte copy. The raw data pointer
exists only while locked inside a lexical block, and unlocking occurs before
the resolver can operate on the handle. Deferred disposal precedes framework
unloading on every exit. The opaque 80-byte FSRef allocation is sufficiently
aligned and freed separately. No fabricated handle or private record layout is
used. Rules are exactly 0x902, excluding mounting, other-volume search and
exhaustive search, as grounded in Apple's [matching constants](https://developer.apple.com/documentation/coreservices/1444405-matching_constants).

The one-result capacity and successful status/count are required before
FSRefMakePath reads the result. Its separate status must succeed; the finite
4096-byte path buffer must contain a nonempty, terminated, absolute UTF-8 path
before file identity is examined. A single returned match is not presented as a
global uniqueness guarantee. Both `needsUpdate` and CF staleness remain
diagnostic; no record-update API is invoked.

After rename, the fixture separately attempts the CF path and records its
success or failure. Its catch cannot satisfy or skip the following mandatory
direct check. A fresh handle copy of the exact AliasRecord extracted from the
second stored layout must resolve to the renamed file with the original
captured identity. The fixture then compares the complete stored layout bytes
with their pre-rename value. Direct resolution failure still reaches the outer
nonzero exit; no PASS marker substitutes for this result.

The three existing actual helper refusal invocations remain: missing background,
wrong Applications symlink and missing arguments. Each still requires nonzero
normal exit and byte-identical existing DS_Store output. Production retains its
initial CF verification and original Finder AliasRecord field.

The implementation report was read in full. Its earlier native receipt is
attributed to the receiving worker, not independently recertified here. The
next hosted run must compile this exact new binding and reach direct initial
readback, direct rename identity and every refusal control. A bounded result
buffer is not a measured execution deadline; the existing hosted timeout remains
the outer bound. Finder appearance, mounted-volume receiving and other native
acceptance obligations remain separate.
