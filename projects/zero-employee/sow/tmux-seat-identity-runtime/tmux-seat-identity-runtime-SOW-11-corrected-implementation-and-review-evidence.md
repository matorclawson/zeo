---
sow: tmux-seat-identity-runtime
n: 11
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator direction to act on both implementation reviews in issue 602
---

# Corrected implementation and renewed external review

Created 2026-09-07. Continues SOW-10. Full restoration remains HELD.

Correction commit: 176944a835c942499a6d2ecb1769333e4e290152, pushed to origin.
Correction PR: https://github.com/rodriveracom/zero-employee/pull/86.
PR 85 was already merged by the Operator at 2026-09-07T15:10:54Z as 9dfa6ecf;
the new correction therefore has its own PR rather than rewriting a merged PR.

Implemented exact per-command Git/gh grammars, actual-cwd repository identity and
checked descriptor execution, explicit push refs and config policy, bounded gh
read operations bound to origin, local-only activation using fresh coordinator
proof with cheap peer/nonce checks, and runtime-revision checks before challenge.
Linked-worktree config, duplicate-branch registration, minimal tmux environment,
configured filter/program refusal and same-birth fork/exec re-observation also landed.

Full make verify passed with 1156 Python tests and one existing skip, Go vet and
uncached race tests. The final test-only expired-proof assertion was rerun uncached
with race detection after that suite. Release-fragment and whitespace checks passed.
A fixture socket path initially exceeded the macOS Unix limit; the test now uses
a short disposable root and passes. No production socket was altered to fix it.

A clean binary from 176944a passed both Master-profile and Sparring-profile live
canaries. Logs now assert the expected revision against the actual journal and
print binary/tmux digests. Actual commit author and committer readback matches each
profile. Generated wrappers refuse abbreviated options, preserve a rejecting hook
and HEAD, reject gh mutations and implicit pushes, permit a normal subdirectory
commit and reject nested repositories and a real initialized local submodule.
Actual nonce hashes are compared against env-value/argv hashes. Optional Principal
pane-root preservation is logged enabled and unchanged, before/after both runs.
The original coordinator SIGKILL, detach/input, repeat launch and server loss checks
also pass. These remain implementer-run checks, not independent host evidence.

The single-file review v2 and complete finding disposition live under
projects/zero-employee/review-packets/issue-602-aae7fb0-review-response-v2/.
The new packet includes all 65 implementation-changed files, 78 total complete
source files including context/workflows, exact correction diff, both external
reviews and actual logs. Its generator checks every embedded source against Git.
The CI snapshot in the file is tied to PR 86 and the exact head; skipped jobs are
not counted as passes. Publish its immutable download link in issue 602 after
committing and verify the uploaded file bytes.

Review response distinguishes corrected guarantees from partial hardening and
open acceptance: reservation release, external crash matrix, real providers,
transport/netrc/signing, trusted hooks, read-only inventory executable pinning,
file/submodule policy, and remaining circular tests are still open. M3 fork/exec
hardening lacks deterministic delayed-exec fault evidence. M1 ordering is inspected;
a replaced-binary end-to-end experiment is not claimed. Earlier transition prose
is superseded by the dated correction document. No hidden scope deletion.

Next: external re-review of corrected bytes in issue 602, resolve any remaining
increment blockers, then continue SOW-01 restoration once the existing auth and
acceptance prerequisites are satisfied. No Claude auth retry, actual Master or
Sparring restoration, production daemon replacement or bridge retirement occurred.
