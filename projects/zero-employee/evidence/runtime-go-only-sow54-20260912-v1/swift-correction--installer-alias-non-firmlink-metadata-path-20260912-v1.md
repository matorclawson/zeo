**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** IMPLEMENTED — HOSTED NATIVE QUALIFICATION PENDING

# Descriptor-derived non-firmlink metadata path

This records the separately admitted, test-only continuation after the FinderInfo correction. Commit beb6f64f6bbe5c5088b2ba1cba31847b9a0c6979 changes only app/Support/InstallerLayoutTests.swift atop e25f875f2991e06787572deaa58fe398b9a9852d. It adds 39 lines and removes five. The isolated donor worktree is /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/installer-alias-v2-discriminator-20260912 on stream/installer-alias-v2-discriminator-20260912; the committed tree is clean.

The complete committed test source SHA256 is ed855b75f66ade49562c7d973408083407cd9522da80662ba7543884476342b2. Production app/Support/InstallerLayout.swift remains byte-identical, SHA256 0545a89bed75146011071909fbfb049fa897709033181968cf5dc1308ad3ebef. The original Carbon-record rename requirement, its stored bytes, and the independent canonical-path resolution oracle are unchanged.

## Direct evidence and hypothesis

The actual diagnostic run 34708402265 for integration 220affa reported an ambient target below /var/folders and a measured statfs mount at /System/Volumes/Data. The existing lexical mount-prefix check refused before constructing a manual AliasRecord. The APFS fixture separately reached target FinderInfo and exposed the missing attribute already addressed by e25f875. Neither manual record existed, and production-record rename continued to fail. The artifact was 10302403137, 22315 bytes, SHA256 05e656cfeaef04b2885fc3c04e14aa1d66eede9bddc0049259fa7c2dcb846f6a. Receiver custody is /private/tmp/operator-native-evidence-34708402265-20260912-v1.

The bounded hypothesis is that asking the kernel for the already-held target vnode's non-firmlink path provides the actual path under the measured mount needed for legacy volume-relative metadata. No hardcoded volume prefix is prepended and no path spelling is guessed. A syscall refusal, malformed path, identity mismatch, or path still outside the actual mount falsifies this acquisition route and remains an explicit refusal. Even successful acquisition does not prove that the resulting manual AliasRecord resolves after rename.

## Grounded interface

The local MacOSX15.4 SDK public sys/fcntl.h line 327 defines F_GETPATH_NOFIRMLINK as 102. Its public fcntl.2 manual lines 154–159 specifies a non-firmlink path of the supplied descriptor and requires a buffer of at least MAXPATHLEN. The public Darwin Swift interface exposes the three-argument UnsafeMutableRawPointer overload at line 32. The source uses that declared overload with a MAXPATHLEN-sized byte buffer.

Apple XNU xnu-11417.140.69, commit 43a90889846e00bfb5cf1d255cdc0a701a1e05a4, bsd/kern/kern_descrip.c lines 3781–3806, obtains the descriptor's vnode and calls vn_getpath_ext with VN_GETPATH_NO_FIRMLINK. The output copy is bounded by the returned path length after initialization to MAXPATHLEN. Read-only retained source /tmp/installer-alias-xnu-kern-descrip-11417-140-69-20260912-v1.c has SHA256 c48620658b18b34427cdaa5227b7460025f7bfbc76773f63f1b3d29f7a5a6c64. This pins the inspected public implementation; it does not claim that the hosted kernel has that exact source revision.

## Exact data flow and refusal conditions

The new helper at test source line 527 uses the already-open O_RDONLY, O_NOFOLLOW, O_CLOEXEC descriptor, whose regular-file device/inode was verified against the originally captured target. It requires syscall success, a nonempty NUL-terminated prefix within the buffer, valid UTF-8, an absolute path and unchanged standardized spelling. It rechecks the held descriptor with fstat, requires regular-file mode and representable device identity, compares its device/inode with the capture, and independently requires the returned path's FileIdentity to match the capture. Diagnostics distinguish syscall failure, bounded path decoding, normalization, descriptor stat/type, descriptor identity, path identity and eventual mount-prefix refusal.

FileIdentity, at lines 100–113, contains only volume and inode. It does not contain a canonical-path string; therefore the physical and ambient spellings are not incorrectly required to be identical during this acquisition. The existing requireResolvedIdentity, at lines 114 onward, still separately checks canonical path equality as well as original device/inode. That behavioral oracle has not been changed.

The new helper is called only when the original canonical target is outside the measured mount prefix. Its result must still be under that actual mount. Only the legacy relative components, ancestor walk and filename/folder metadata use this measured physical spelling. Existing target ID and creation-time queries and the original resolution oracle retain the original canonical target. All ancestor same-volume/directory/ID bounds, original ID representability checks, strict attribute requirements, serializer checks and mandatory production gate remain intact.

## Review and proof limits

Independent reviewer /root/session_migration reviewed the complete exact source bytes without a concrete blocker. The review /tmp/installer-alias-nofirmlink-independent-review-20260912-v1.md has SHA256 da8b61b961e0fe625bf5b7568877ba44e4bd7cddf0f6625a44346173424f0b2f. It was written against the uncommitted ed855b75 source; the subsequent commit contains exactly those bytes. Principal also read the complete 44-line diff and admitted this separate commit before the next qualification.

Static git diff --check passed and the explicit commit path was the sole staged file. No candidate compiler, test, binary, original Python program or native syscall experiment was executed on the host. This delta adds no injected syscall/buffer-negative unit tests; native compilation and the real F_GETPATH_NOFIRMLINK result remain unmeasured until hosted qualification. Existing serializer and FinderInfo controls remain in the test source, but their presence is not reported as a new execution PASS.

The next actual run must report whether the ambient path acquisition returns the measured physical path with matching identity and reaches serialization, whether the independently corrected FinderInfo read succeeds on both venues, and how each manual record behaves before and after rename. The original production rename gate stays mandatory regardless of any diagnostic result. No production repair or completed native migration is asserted here.
