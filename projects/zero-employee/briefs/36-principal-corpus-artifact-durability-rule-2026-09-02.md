---
genre: principal-disposition
project: zero-employee
scope: "org:artifact-durability; projects:all"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Operator directive 2026-09-02, transcribed by Principal zep4: briefs and organizational decisions must be versioned in the private org corpus; temporary paths are never the durable record."
org_ground: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
trigger_pr_head: bb39f43f887939cc269bb2a3bc8cd65bbc77464c
---

# Principal rule — a temporary checkout is never the organizational record

## Outcome

Every Principal brief, decision artifact, review amendment, handover, SOW, and ruling
must be committed to its governed repository and preserved on a trusted remote ref.
When the artifact is organizational corpus consumed by fleet orientation, inbox, board,
or `next`, it is not canonical or fleet-visible until integrated into `org/main`.

Paths under `/tmp`, `/private/tmp`, scratch directories, model deliverable sandboxes, and
untracked local checkouts may be used as isolated working locations. They must never be
cited as the delivered artifact, treated as durable evidence, or used as the only resume
pointer. Loss of such a path must not lose organizational state.

## Required vocabulary

The three delivery conditions are distinct:

- **REMOTE_PRESERVED:** the exact commit is reachable from a trusted remote ref.
- **TARGET_INTEGRATED:** the artifact's bytes are present in the governed target branch.
- **FLEET_VISIBLE:** the fleet's canonical readers can discover those integrated bytes.

`git commit` in a temporary worktree proves none of these by itself. A successful push to
a session branch proves only `REMOTE_PRESERVED`. An open PR is not `TARGET_INTEGRATED`.
For this corpus, `org/main` integration is the ordinary prerequisite for
`FLEET_VISIBLE`.

## Author and handoff requirements

1. Author in an isolated worktree when needed, but write the artifact beneath the
   governed repository tree.
2. Commit with an explicit pathspec and push the exact commit to a trusted remote ref.
3. Open or update the integration request and bind review to its exact head.
4. Do not report corpus work as complete while it exists only on the session branch.
   Report `REMOTE_PRESERVED, INTEGRATION_PENDING` instead.
5. After merge, prove the canonical path and byte digest from `origin/main`; only then
   report `TARGET_INTEGRATED` and `FLEET_VISIBLE`.
6. Final responses and handovers cite the repository-relative canonical path, commit,
   PR, and later merge receipt. A temporary filesystem path may identify the disposable
   checkout for diagnostics, but never serves as the deliverable link.
7. A resuming actor reads the remote or canonical corpus. It is never expected to recover
   state from another actor's `/tmp` directory.

## Current incident accounting

At the trigger head, briefs 33–35 were correctly committed and pushed to PR #346, so
they were remotely preserved. They were not yet on `origin/main`, so describing their
temporary worktree paths as the deliverables obscured their true integration state. The
correct record identities are their repository paths at the PR head; completion remains
pending protected-branch review and integration.

This rule does not waive independent review or protected-branch policy to make bytes
visible faster. It requires honest state names and completion of the existing integration
path; durability urgency is not merge authority.
