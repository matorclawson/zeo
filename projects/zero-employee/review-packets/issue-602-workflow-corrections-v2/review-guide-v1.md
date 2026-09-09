# Issue 602 — completed workflow corrections after PR95

Created 2026-09-08. Current implementation: 0a26c7d3157b40c1057306ccb0f82026bed3fa70.
Base: a8e772213519b003a9c618257992c402e130e074, merged PR95 (same source tree as
reviewed 75135463). This is a complete single-file review deliverable, superseding
the earlier restoration packet for implementation review. Implementation and final
verification precede publication; no production replacement or independent acceptance
is claimed. Follow-up PR96: https://github.com/rodriveracom/zero-employee/pull/96
The final PR receipt below identifies the exact CI head. The canonical macOS Make
target now passes its checkout SHA into the attributed service test; its exact
command is exercised locally as well as by CI. An earlier CI failure exposed this
missing connection and was corrected before this publication.

## Changes and disposition of both reviews

The first elder's two required corrections are implemented. Rebase cannot inherit
updateRefs/autosquash/autostash settings at new execution; both local and worktree
rebase/sequence configuration are refused. Continuation separately refuses saved
update-refs/autostash files and non-pick/drop sequencer instructions, even after the
configuration is removed. The normal, conflict/continue, abort, and unsafe-preexisting
cases run against actual Git in both config scopes, comparing every ref except the
assigned branch before and after. Unsafe continuation is refused without rewriting
its evidence; the assigned abort path remains usable after the config is repaired.

Body verification now returns the checked committed bytes. Preparation replaces the
body pathname with stdin for all proposal/comment commands and for REST review's
body=@-. An owned private descriptor is unlinked before writing, then duplicated onto
stdin immediately before exec. The transport cannot reread the caller's mutable
pathname. Tests replace that pathname between verification and submission for all
five body-bearing operations; only committed A reaches the consumer, never B. A real
exec test also verifies the exact descriptor handoff, empty and large bodies, and a
closed original stdin. The cooperative same-UID boundary remains explicit.

R-1: PR review/merge pins require an actual local commit object exactly equal to
refs/zeo/pulls/NUMBER/head. Guarded git fetch origin refs/pull/NUMBER/head generates
only that cache ref, with an empty refmap, no tags or recursion. Tests exercise real
local fetch and reject missing, unfetched, stale-ancestor and blob targets. Equality
is stronger than ancestry for fetched-head agreement. This establishes possession,
not cognitive inspection or independent approval. No local acceptance journal is
claimed; GitHub's configured protection and --match-head-commit remain applicable.
R-2: addressed by the rebase corrections and complete ref comparisons above.
R-3: provider authentication is OBSERVED_UNSPECIFIED_LOGIN, with Launch UNVERIFIED
and Authority NONE. No account identity is inferred from a shared macOS login.
R-4: runbook revision 3 uses the actual Makefile product via an explicitly captured
absolute ZEO_RUNTIME_BIN path. Ordinary Python zeo is preserved. Native zeo-runtime
is documented as a provider-console alias. Prior runbooks have header supersession.
R-5: same-UID stop reachability, including physical pane cleanup, is explicitly
recorded as the current cooperative boundary; per-seat OS isolation is not invented.
R-6: a live PID with altered birth now directly exercises REPLACED.
R-7: both worktree commit identities are read back; doctrine path/resolved path/digest
are observed and checked; logs print observed identity/retirement values. Full-gate
and launchd logs contain exact clean source attribution. launchd's binary source and
digest are checked, and restart observes changed PID/birth. Restoration preflight is
accurately described as revision-string comparison, not executable attestation.
R-8: a target path without .git and without a receipt reports allocation_target_partial;
repeat tests preserve partial evidence. Mid-command worktree creation can still need
manual recovery. No cleanup or automatic reconstruction of ambiguous state is added.
N-H: a root surviving cleanup keeps STOP_REQUESTED and reservations until original
absence is established; the runbook states the manual recovery boundary.
Compatibility: reports reader requirements; it does not rewrite journals or create
an independent launch authorization gate. Preserve journals and matching binaries.

## Source and proof coverage

The complete current cmd, internal and contracts trees follow, including all support
packages, test fixtures and the real behavioral tests. Build metadata, all restoration
runbook revisions, current release fragment, changed baseline sources, complete diff,
raw full/live/service logs, exact CI receipt, both elder reviews and SOW chain evidence
are embedded. Historical claims remain explicitly labeled by their older source/SOW;
the current statements in this guide supersede them.

The source manifest embeds real Git commit/tree objects and binds every source blob
to its stated revision. The included standalone verifier needs only Python's standard
library, no repository or network: save its block and run python3 -I verify.py FILE.md.
The corruption driver exercises altered source, attribution, coverage and Git objects.
The validation runner records command, source/tree, clean status, exit and optional
binary digest before/after execution. These are supplied execution observations, not
independent reviewer execution or cryptographic host attestation.

## Remaining execution evidence

Both live seat-profile canaries use a deterministic compiled provider probe. Actual
Claude account authentication/model execution, authorized remote SSH/HTTPS write and
review attribution, final credential context and controlled production admission are
still separate execution proofs. No failed auth is blindly retried, no unauthorized
remote canary is selected, no production Principal is replaced, and no bridge is
retired. The actual macOS launchd test proves its observed service lifecycle; it does
not prove Claude credential access. These limits do not excuse implementation defects.

Primary interface references used for the fixes:
https://git-scm.com/docs/git-rebase
https://cli.github.com/manual/gh_api
https://cli.github.com/manual/gh_pr_create
