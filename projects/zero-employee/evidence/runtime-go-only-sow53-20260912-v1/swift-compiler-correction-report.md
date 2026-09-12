**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — actual Swift compiler failure diagnosed; minimal source correction awaiting hosted qualification

# Installer AliasRecord discriminator compiler correction v1

Actual native run34706662874 attempt1, source117e8972a1cd5270ac757191d34d3ba8a81e9b83, Swift job103587831681 failed before any test execution. The full job log and every compiler/driver/qualification/final log and exit record in the received artifact were read. The fatal diagnostic is InstallerLayoutTests.swift:480:50: the call Darwin.statfs(path, &filesystem) receives arguments while the imported structure initializer accepts none. The Swift C-function/type name collision is the concrete failure; byte-vector, metadata capture, manual-record resolution, rename, APFS provisioning and later app suites did not run.

The production helper compiled successfully with its existing nonfatal CFURL deprecation warning. The test compiler returned1 with log capture0; the native driver returned1. Qualification and final evidence capture returned0. The fixture compiler warning about the same deprecated CFURL conversion is nonfatal. Actual qualification identifies macOS15.7.9 build24G830, macos-15-arm64 image20260907.0337.1, Xcode26.3 build17C529, SDK26.2 and Swift6.2.4. This failed run provides no new evidence for or against the manual AliasRecord producer hypothesis.

## Exact inert evidence

The first gh job-log read refused terminal escape output and left an empty version1 file. A second read explicitly allowed raw escapes and preserved the complete version2 bytes; only the displayed view removed ANSI controls. This was a data-receiving correction, not a workflow retry.

- Complete raw job log: /tmp/installer-alias-job-103587831681-diagnostic-20260912-v2.log, 314 lines, 28355 bytes, SHA2563e24cf33b07e57a9037b46a974d3d92ed9c02af2d328f682b0d0cdcd220eee1f.
- Exact artifact10302675168: /tmp/installer-alias-artifact-10302675168-diagnostic-20260912-v1.zip, 7008 bytes, SHA256077d7fa85e1ae70ef4d1670102eb8d2768c44cbf109bf6bec5f000ba9faa843c. This equals provider metadata and the actual upload log.
- Provider metadata: /tmp/installer-alias-artifact-10302675168-metadata-20260912-v1.json, SHA25688ce6087f3877e85bb17e2d45a9be7c5da69c78a5694468a93fc19e2cb01476c.
- Data-only ZIP reader: /tmp/installer-alias-zip-diagnostic-reader-20260912-v1.rb, SHA256eb31a715e52460725c8402494ea54ddaa8b7e14ba63d3f2c94e0bab70fd9bf70. This reuses the retained hosted-release-receiving-34699600811-v1/verify-zip-v1.rb inspection core, replacing extraction with an inventory and in-memory log display.
- Inspection: /tmp/installer-alias-artifact-10302675168-inspection-20260912-v1.json, SHA2564f8c19758586ff6a265360a65e0a685d80a781e21353a77909924b01011cf5ca.

All21 members passed central/local header and name agreement, path/type/method/encryption bounds, decompressed size and CRC checks; expanded total8992 bytes. No member was extracted or executed. Raw files and inventories are retained0600. This is the bounded early diagnosis requested by Principal, not the separate complete receiving acceptance: app_support retains responsibility for source/checksum/manifest reconciliation and independent final report.

The1468-byte test compiler log has SHA25684b3a61ae1b8d24d94bfd48eb80a22df83e62238b34088ab7478d8cda9634e65. The2505-byte native-driver log has SHA256e0b5c759aa5eb0eadef199a397c23d2c413755b83d89a77d0c38da4b15cff6ec. The1037-byte production compiler log has SHA256722743d603b048665b93f1194b44a83f9e6f03cb95a1e82e66c184217178e7dc.

## Corrective source

The proposed fix was sent to Principal before coding. Public Darwin SDK sys/mount.h declares the distinct fstatfs descriptor function, avoiding the colliding statfs function name while retaining the imported statfs structure. Principal admitted this route and required independent descriptor identity verification before the filesystem query.

Owned worktree remains /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/installer-alias-v2-discriminator-20260912. Only app/Support/InstallerLayoutTests.swift changed. Two incremental commits must be imported in order:

1. c668f95d60ce76ad81d024b851d8af1457bf9dd3 opens the owned canonical target with O_RDONLY, O_NOFOLLOW and O_CLOEXEC, closes on every return via defer, and calls fstatfs on that descriptor.
2. 5127f7739d0409634f2350a3fafa2439173ec6d4 verifies the descriptor using fstat: regular-file type, representable device number, exact captured device and inode, before fstatfs.

The second commit preserves the first because Principal's additional descriptor requirement arrived immediately after the initial correction commit. Final test SHA256 is d5db8683702f790d0caf384018d71e35572f65f01a9c3ae4c0a9364615cffd19. Production InstallerLayout.swift remains exactly0545a89bed75146011071909fbfb049fa897709033181968cf5dc1308ad3ebef. The mandatory original Carbon-record rename gate, manual serializer, known vector, rejection cases and matrix are unchanged. The tree is clean and git diff --check passed. No candidate compiled or executed on the host, and no workflow was retried or remote ref changed by this worker.

Independent source reviewer received both exact corrective commits and evidence paths. Actual compilation is the next falsification check: if the imported fstatfs or fstat ABI call still fails compilation, this correction is not qualified. If compilation succeeds, the previously unexecuted byte-vector controls and both native venues must run before any claim about the discriminator or migration defect. No source-only native PASS or production fix is claimed.

