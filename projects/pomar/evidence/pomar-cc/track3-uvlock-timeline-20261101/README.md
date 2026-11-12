# track3-preflight.sh uv-lock timing: instrumented local reproduction

sow: pomar-SOW-87 rev45 / POMAR-CC-SOW-37.

Requested by pomar after a CI run (`main069`, gate.log:131-253) showed
`TestTrack3PreflightSurvivesTheMarkerBeingUnlinkedAfterTheDescriptorIsAlreadyOpen`
taking 38.4s (want well under 30s) followed by the `tools` package timing
out after 600s inside the next test. This is a bounded local reproduction
of the first test only, in an isolated detached worktree at `origin/main`
(`afdae21fa990f2cc54db4de4e0e3a960eca5a123`), not a rerun of any live gate.

## Method

A standalone harness (not the Go test binary) replicates the test's exact
fixture: the same fake `mktemp`/`uv` scripts, `TRACK3_UV_TIMEOUT=2`, and a
real git repository fixture shaped like `zeocoreFixture` in
`tools/track3_preflight_test.go`. `tools/track3-preflight.sh` was run
directly via `bash -x` (trace to its inherited stderr, in
`xtrace-stderr.log`), with its own stdout captured separately
(`stdout.log`). A concurrent sampler polled `ps -eo
pid,ppid,pgid,stat,etimes,command` every 0.1s for the run's duration,
filtered to processes mentioning this run's distinguishing paths
(`ps-timeline.log`); each line is prefixed with the sampler's own
`date +%s.%N` timestamp.

## What the artifacts show

- The fake `uv` leader is born, survives until just under its 2s budget,
  and is gone by the next 0.1s sample -- the watchdog's TERM fired on
  schedule and the cooperative trap exited the leader almost immediately.
  This run's total elapsed was 21.0s (rc=1, as expected): most of the gap
  is after the leader is already gone, inside kill-watchdog/wait-watchdog,
  the unconditional post-reap group sweep, and the remaining (cheap)
  report fields.
- `ps-timeline.log` also independently caught pomar's own, separately
  running full-gate job
  (`/Users/rodbot/zeo/seat-gates/pomar/p4/rf3553428/source/tools/track3-preflight.sh`,
  running `TestTrack3PreflightScratchAncestryDotDotThroughExistingSymlinkIs...`
  and `TestTrack3PreflightPandocFactsArePinnedToSourceHeadNotMutableHEAD`)
  actively forking on this same host at the same moments -- directly
  observed process overlap, not an inferred load figure.
- A separate, minimal 3-line kill-then-wait probe on a bare watchdog
  subshell (not included here, not part of this script's own logic)
  returned in ~0.4s with and without an inherited TERM trap, ruling out
  "kill doesn't interrupt the watchdog's sleep" as the mechanism.
- No hang was reproduced in any local run (slowest observed: 21.0s).

## Files

- `ps-timeline.log` (92489 bytes, sha256
  `2b421b74e812f517fe796c918f29b5470c4349ec111545fa75bac49d9ee7d22c`):
  the process-tree timeline described above.
- `xtrace-stderr.log` (70948 bytes, sha256
  `792e64c119cf75f2595e6b3c789e198e07cb87e4abf8ed81d8212b8d75c87602`):
  full `bash -x` trace of the script run, on its inherited stderr.
- `stdout.log` (2551 bytes, sha256
  `4dfae14835637052a9219e9422b45e85efb34a1fe05539dd689f100ceafdd981`):
  the script's own preflight report for this run.

## Limitations

This does not establish a root cause for the CI run's 600s package
timeout, and is not claimed to. It shows variable, load-sensitive latency
in the uv-lock bounded_run call, and directly observed host contention
during reproduction; it does not show a hang, and no bounded_run code
defect was found. PR #173 (widening 7 git-plumbing call sites' budgets
5s to 15s) remains held pending further evidence, since it would increase
worst-case cascading delay under contention rather than reduce fast-path
cost.
