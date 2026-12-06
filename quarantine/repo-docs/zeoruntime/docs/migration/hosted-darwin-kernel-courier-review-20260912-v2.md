**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — source correction and fixture wiring review

# Exact Go setup correction and InstallerLayout invocation

Reviewed the complete workflow/report correction
`f210d914312b13653f9cc19382fcf9a80eef2a0f` and the earlier fixture wiring
`abe31904be3fcc8239cd0c121164817a499c0cef`, following
[revision 1](hosted-darwin-kernel-courier-review-20260912-v1.md). No candidate,
compiler, test or workflow was executed by this reviewer.

**Verdict:** no source blocker found. The setup correction selects the already
required compiler; it does not admit the version that caused the observed
refusal. The fixture wiring reaches the actual reviewed helper and test.

## Compiler selection cause and correction

The exact module source declares `go 1.27` and `toolchain go1.27.0`. The reviewed
setup action's version-file parser reads the former directive, producing the
1.27 version range; its explicit go-version input bypasses that parser. The
locally received pinned main.ts/installer.ts were read at these branches and
their hashes independently matched those recorded by the receiving report.

The received artifact's go-version.txt reports go1.27.1 darwin/arm64. Its
qualification exit is zero, tests exit is one, and setup succeeded before the
test step failed. The empty driver log and lack of selected-test output are
consistent with the retained shell version assertion failing before tests.
The author's full raw-log receiving account was read in the correction report;
this reviewer did not independently repeat its complete archive certification.
None of the 44 selected names is counted as having run from that failure.

The only workflow change in f210d914 replaces go-version-file with the literal
quoted go-version 1.27.0. It retains the setup action commit, cache setting,
GOTOOLCHAIN=local, actual GOVERSION=go1.27.0 assertion, Darwin/arm64 checks,
selected test list, dependency locks, logging, image checks and source/evidence
checks. It leaves the Swift job unchanged. Consequently a silently selected
different patch still refuses rather than acquiring new acceptance.

## Installer fixture wiring

abe31904 adds the reviewed fixture source to the recorded input digests. After
the existing helper compilation, it compiles InstallerLayoutTests.swift, records
both executable hashes, and invokes the actual fixture with an absolute path to
the actual helper through the existing command/tee exit logger. The command
occurs after the native image/source checks and before renderer tests. It does
not replace the helper with a mock or weaken failure propagation.

This closes the source wiring gap identified in
[the ABI review](installer-layout-abi-review-20260912-v1.md). The separate
kernel/courier job is unchanged by that fixture wiring. Its fixture still proves
owned-file AliasRecord/layout mechanics only, not a Finder render or final
mounted-image receiving result.

A new exact-source hosted execution must establish that Go 1.27.0 is actually
selected and that every substantive selected test runs and passes. Likewise,
the fixture needs its actual native result. Retained full logs, source identity
and independent receiving remain necessary; a source correction or successful
artifact upload is not a behavioral pass.
