**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — frozen metadata and search source review; native outcomes pending

# Frozen metadata and search-order comparison

Reviewed exact commit `3c423d2733907b11ef7e261e6f24cffff2b2600d`, its complete
fixture diff, final invocation flow and new implementation report. The worktree
was clean at that identity. This follows [revision 7](installer-layout-abi-review-20260912-v7.md),
which grounds the permitted resolver options and public metadata ABI.

**Verdict:** no concrete source-level blocker found for this diagnostic. The
production writer has zero diff; no candidate compilation or execution occurred
in this review. Actual metadata and comparative lookup results remain pending.

The direct resolver now admits exactly 0x902 or 0x102 before opening the
framework. Its default remains 0x902. Each invocation still allocates a fresh
real handle, copies the original Data, and requires successful status, exactly
one returned candidate and the original captured identity. Neither mask adds
mounting, multiple-volume search or exhaustive search. Logs report the actual
mask rather than an unconditional label.

FSCopyAliasInfo uses its grounded Int32 result and UInt32 validity output.
The three unused name/string output pointers are nil, avoiding returned-string
ownership. Its 42-byte, two-byte-aligned public output matches the SDK's packed
FSAliasInfo and UTCDateTime declarations. The initialized finite buffer remains
alive through the call and every read. Status must succeed before interpretation;
bit 0x10 gates native-endian unaligned UInt32 reads at offsets 24 and 28, while
bit 0x40 independently gates the UInt8 persistent-file-ID flag at offset 39.
Missing validity produces an explicit false observation and no invented field.
There is no conversion between these legacy IDs and the captured POSIX inode.

Metadata input is another bounded copy in a genuine NewHandle. Copying occurs
while locked; unlocking occurs before the public metadata call. Deferred output
deallocation and handle disposal occur before unloading the fixed public
CoreServices framework. The code reads the public output structure and never
parses private AliasRecord fields.

All three pre-helper factory records and the actual second stored production
record receive metadata observations plus both search masks before and after
rename. The retained FSRef remains a separate identity control. Each metadata
failure is observed without suppressing either search; each search failure is
observed without suppressing the other mask. Missing factory records remain
explicit failures for their labels. These comparisons are diagnostic, so a
whole-fixture exit alone must not be substituted for the individual results.

Both mandatory initial production readbacks are retained. After all diagnostic
cases, the original stored record still must satisfy the default 0x902 direct
rename gate outside every catch. A successful 0x102 comparison cannot satisfy
that call. Byte preservation and the three actual helper refusal invocations
remain unchanged. No alternate factory or metadata result authorizes a
production correction by itself.

The implementation report's prior failed receipt was read and remains attributed
to its receiving worker. Next qualification must establish exact-source
compilation, each validity/result observation and the original gate outcome.
No factory, metadata or search-order cause is established by this source review.
