---
sow: hook-scope-boundary
n: 2
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-28'
updated: '2026-08-28'
genre: sow
done_when: Current invocation evidence is bound and stale COMMIT_EDITMSG is never
  authority
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zero-employee
requested_by: SOW-01
---

# SOW-02: Bind hook enforcement to current invocation evidence

_Successor to `hook-scope-boundary-SOW-01-scope-corpus-commit-enforcement-to.md`._

## Problem

The trailer check currently consults ambient `.git/COMMIT_EDITMSG`, which can be stale when
`git commit -m` supplies a new message. A correct current commit can therefore be refused on
the authority of a prior attempt. This is distinct from corpus-root scoping and must be fixed
or explicitly deferred in durable bytes before the implementation review.

## Desired invariant

When corpus enforcement applies, commit-message validation consumes only the current hook
invocation's message path; pre-push evidence derives from the commits actually being pushed.
Ambient `.git/COMMIT_EDITMSG` is never treated as current authority. Missing, stale,
substituted, symlinked, or non-regular message inputs fail closed, without creating governance
state or residue.

## Approach

- Add a canonical corpus-scope predicate at the hook decision boundary and use it for both
  trailer and Sparring-staging enforcement.
- Pass the commit-msg hook-supplied message path explicitly into trailer validation; do not
  discover it through `.git/COMMIT_EDITMSG`.
- Make pre-push inspect only actual pushed commits and bind a redacted scope classification to
  the resulting diagnostic/evidence surface.
- Cover root/nested/linked-worktree invocation, real corpus refusal, unrelated-repository
  non-enforcement, identity-clearing non-bypass, unsafe corpus discovery, and stale/missing/
  substituted/symlinked/non-regular message input.
- Re-exercise a PR #30-shaped full push under the ordinary inherited seat environment after
  this hook fix merges; environment clearing is not an accepted workaround.

## Non-goals

- Do not weaken trailer enforcement inside a canonical corpus.
- Do not modify Python seat launch, relay registration, provisioning, or any Go Unit 2C code.
- Do not merge, rebase, or otherwise change PR #30 in this stream.

## Done when

- command: `env ZEO_INSTANCE_ID=master-zeroemployee-1 uv run python -m pytest -q tests/test_branch_gates.py tests/test_workspace.py tests/test_hooks_install.py` expect pass
- command: `make verify` expect pass
- inspection: Hook enforcement has a single canonical corpus-scope predicate, and no code reads `.git/COMMIT_EDITMSG` as commit-message authority.
- inspection: A full PR #30-shaped push under inherited `ZEO_INSTANCE_ID` passes without environment clearing after this stream merges.
