**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — corrected target-identity source review; native result pending

# Alias identity and verification-bookmark correction

Reviewed the complete source/test/report correction
`1660a0e4f809b8e3c2ac6e60d36ef5f6f0e65dce` and workflow reorder
`5b74fbef35f9b5c46582d01f38e222afbf1be00b`. The frozen helper and fixture match
the working bytes independently reviewed before commitment. This follows
[revision 1](installer-layout-abi-review-20260912-v1.md), whose stale-refusal
description is superseded by the corrected contract below. No native code,
compiler, fixture, signer or provider operation was executed here.

**Verdict:** no concrete source-level blocker found. The correction separates
bookmark refresh information from actual target identity and strengthens the
target check without altering the stored AliasRecord or public ABI.

## Contract and actual failure distinction

Apple's [URL bookmark resolution contract](https://developer.apple.com/documentation/foundation/url/init(resolvingbookmarkdata:options:relativeto:bookmarkdataisstale:)-3ic6f)
was independently read through its official published declaration/parameter
data. A stale flag directs an application to refresh stored bookmark data using
the returned URL. It does not itself say that resolution failed or that the
returned URL names the wrong file. This helper's converted bookmark is a
temporary verification copy; it never stores that copy as its output.

The implementation report records actual source 1154a509 helper and fixture
compilation followed by a runtime failure of the original combined
stale/file-URL/URL-equality guard. The report and its full stated receiving scope
were read. This reviewer does not infer which operand failed or independently
recertify the entire earlier artifact. Successful compilation does not establish
that the unvisited readback/rename/refusal controls passed.

## New target checks

Before alias creation, the helper resolves the expected canonical file path and
captures regular-file type, device and inode. After converting a copy of the
original AliasRecord and resolving it without UI or mounting, it separately
requires a file URL, a regular resolved file, matching canonical path string,
matching device and matching inode. Missing and mismatched cases have distinct
refusal reasons. URL-value equality remains diagnostic rather than being used
as a substitute for file identity.

The stale flag and each identity comparison are logged as booleans without raw
paths or file contents. The four symbol bindings, handle lifetime, finite copy
and original AliasRecord return remain unchanged. No bookmark data replaces the
Finder field. Device/inode capture precedes creation, so comparing two readings
of an already-replaced target cannot silently redefine the intended file at
that later point. This remains an owned packaging operation, not an atomic
security guarantee against unrestricted concurrent same-user mutation.

The fixture retains actual helper execution twice, independent DS_Store parsing,
resolved device/inode/path checks and same-volume rename recovery. It now records
readback staleness and uses canonical path strings consistently. Its three
negative invocations additionally compare the existing layout bytes after
refusal; those checks strengthen rather than remove the existing assertions.

## Workflow ordering

The complete 5b74fbe diff moves the existing helper/fixture compile, executable
hashes and logged actual invocation ahead of the broad Operator and team suites,
while retaining renderer tests afterward. It explicitly creates the output
directory before these earlier compiles. A separate static comparison found an
identical complete workflow line multiset after removing only the new mkdir
line, and byte-identical kernel/courier job content. Manual ordering descent
confirms that image/source admission, input hashes and logger definition still
precede every moved command. No required test or failure-propagation step is
removed; earlier failure now avoids waiting through unrelated long compilation.

The next exact-source hosted result must establish actual identity booleans and
complete readback/rename/refusal success. This review does not predict that the
previous failing operand was stale, nor does it certify mounted-volume remount,
Finder appearance, signed receiving or native custody. Those existing acceptance
steps remain separate.
