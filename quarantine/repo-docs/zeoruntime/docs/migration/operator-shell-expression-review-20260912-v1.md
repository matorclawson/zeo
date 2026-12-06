**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded source equivalence review

# OperatorShell expression decomposition review

Reviewed the complete original OperatorShell at
`9d7c2ff9ee73b2f2d3842d62ad3f705ea56b8181` and the proposed replacement file with
Git blob identity `f2dfe23f7dcea83736dba843ec6f4ad16c97ae8d` in the isolated
operator-shell-compiler-20260912 worktree. This exact blob is the reviewed
artifact, regardless of its eventual containing commit. No candidate, compiler,
native executable, UI or test was run in this review.

The Principal's received evidence review at
`/tmp/operator-native-evidence-34694554370-20260912-v1/review-v1.txt` was read in
full. It records successful pinned native image/toolchain admission and actual
renderer product construction, followed by an OperatorShell body type-check
timeout before the first test executable ran. This source review neither
independently recertifies that archive nor treats renderer construction as a
passed Operator test or completed native app build.

## Equivalence descent

The replacement separates the expression into workspaceLayout, presentedShell,
commandShell and the remaining body. Expanding this helper chain places the
original layout first, then presentation and environment modifiers, command
subscriptions, asynchronous tasks, change handlers and exit handling in exactly
their previous order. No AnyView, additional container, conditional wrapper,
separate View instance, state owner or stored property was introduced.

The former onAppear closure becomes configureWriting, still invoked at the same
modifier position. Its recording-context selection, source access, original
recording callback, one-time promotion configuration, task lookup/navigation,
and task-body copy wiring retain their order, arguments and weak captures.
The task-body conversion retains both notes and checklist projection. The other
existing shell helpers, including sidebar/navigation, refreshLoop, find and
financial capture, remain unchanged.

An independent static byte comparison extracted the original full body and each
new helper from read-only file/Git output, expanded the three property references,
and restored configureWriting into the former onAppear closure with its original
indentation. The result equals the original body exactly: **11,727 bytes on each
side**. This comparison did not remove whitespace, normalize tokens, or execute
the Swift source. The independently read complete diff agrees with that result.

All existing StateObject, ObservedObject, State, FocusState and AppStorage
declarations remain on OperatorShell. The extraction does not relocate the
focused search binding, sheet state, toolbar actions, notification guards,
task identifiers, or cancellation loops. In particular, it does not reorder the
Money navigation and capture synchronization actions relative to their original
modifier chain.

## Verdict and remaining proof

**No source-level behavior or authority defect found in the reviewed blob.** The
change introduces static expression boundaries around retained operations and
does not weaken the failing test, toolchain pin or native gate. Whether those
boundaries are sufficient for the actual compiler, and whether the entire
native suite then passes, still requires the Principal's exact-source native
qualification. This review is not a compile-success or perceptual acceptance
claim; any changed replacement blob requires a corresponding delta review.
