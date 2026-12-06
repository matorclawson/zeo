**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** HANDOVER

# Corpus replacement fixture under restrictive umask

The Principal reported hosted Linux amd64 release-producer run `34693501390` failing `TestAtomicReplaceRefusesSymlinkAndPreservesMode`: actual permissions 0600, expected 0640. The source baseline for this correction is `c00db4d94ffeb5e27b56ce2d9abc43590a2f98ad`. This worker did not independently inspect the hosted log or measure that runner's umask.

The source establishes a fixture defect: `put` calls `os.WriteFile` with creation mode 0640, which is filtered by umask. The test asserted 0640 after replacement without establishing that source precondition. `AtomicReplace` already obtains the existing file mode with `Lstat`, applies it with `f.Chmod` to the temporary file, then publishes the replacement. Preserving an actual 0600 input is correct behavior.

The correction explicitly chmods only the mode-preservation fixture to 0640 and checks that precondition. It retains the exact 0640 output assertion, symlink refusal and stale-snapshot refusal, and adds explicit source/replacement byte assertions. Production code and the shared `put` helper remain unchanged.

The regression test selects itself in a bounded subprocess, sets umask 0077 only there, and checks that a newly created source actually has mode 0600. It invokes the real `AtomicReplace` and verifies 0600 and replacement bytes, then runs the corrected original test under the same mask to verify explicit 0640 preservation and the existing refusals. The parent process never changes umask, avoiding races with unrelated parallel tests. Linux and Darwin are the supported platforms for this syscall-based regression.

Falsification condition: if a source explicitly verified as 0640 becomes 0600 after replacement under umask 0077, the fixture-only diagnosis is insufficient and production preservation needs correction. The separate 0600 case also detects an incorrect production workaround that always forces 0640.

Validation here is source review, gofmt and static diff checks only. No host candidate test or build ran. The Principal must run `go test ./internal/corpusmutation -run 'TestAtomicReplace' -count=1` and the release qualification gate in the authorized isolated venue; success is not claimed in this report.
