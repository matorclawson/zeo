**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — frozen matrix source review; native outcomes pending

# Frozen factory comparison review

Reviewed exact commit `2c0cc5863783c4687e395d413fae260ec12b7044`, its complete
fixture delta, surrounding invocation flow and new implementation report. The
worktree was clean at that commit. This follows the hypotheses and public SDK
grounding in [revision 5](installer-layout-abi-review-20260912-v5.md).

**Verdict:** no concrete source-level blocker found for the Principal's test-only
comparison. Production `InstallerLayout.swift` has zero diff from the preceding
reviewed source. No candidate code, compiler or test was executed here.

The same regular file's device/inode snapshot precedes matrix construction.
Raw FromPath, canonical FromPath and canonical FSRef-to-FSNewAlias records are
all created before the production helper or rename. The reference itself is
also copied at that point. The later phase reuses those original Data values;
it does not regenerate records or discover a replacement reference using the
renamed path. Raw/canonical string equality is reported without either path.

The two path factories correctly use flags zero and Int32 OSStatus. FSPathMakeRef
receives bounded-lifetime NUL-terminated UTF-8 bytes, an allocated opaque FSRef
and UInt8 directory result. Reference creation must succeed and identify a file
before FSNewAlias is called. The latter uses its actual Int16 OSErr return ABI,
then widens the result explicitly. No guessed option or private record field is
introduced.

Each factory's genuine returned handle is disposed even on a failed creation
with a nonnil output. Successful records are locked for bounded copying;
deferred unlock precedes disposal. All calls and nested capture functions finish
before unloading the fixed CoreServices framework. The independent retained
reference is an 80-byte value copy; its source allocation is released only after
the copy. The later FSRefMakePath call is scoped inside Data's byte-buffer
lifetime. It still requires successful status and a nonempty terminated absolute
UTF-8 path before checking the original captured identity.

Each phase explicitly enumerates all three factory labels and the retained
reference control. Creation failures and lookup/identity failures produce a
case-specific false observation and allow the remaining cases to run. Missing
framework APIs fail the enclosing fixture rather than fabricate a matrix.
These are diagnostic outcomes, so a successful whole fixture must not be read
as proof that every comparison succeeded; the complete matrix is the evidence.

All existing production checks remain mandatory: both actual helper runs,
independent DS_Store parses, initial CF and direct identity checks, and direct
resolution of the original stored record after rename. The final production
rename call is outside the observer and CF diagnostic catches. An alternative
factory's success cannot satisfy it. The unchanged-layout check and all three
actual refusal invocations are retained.

The worker's prior receiving report was read and remains attributed to that
worker. The next native run must establish compilation, all available before/
after comparison outcomes and the original gate result. No matrix result,
factory advantage, causal explanation or production correction is established
by this source review alone.
