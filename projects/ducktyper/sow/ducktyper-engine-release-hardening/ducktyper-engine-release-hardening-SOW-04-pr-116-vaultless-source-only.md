---
sow: ducktyper-engine-release-hardening
n: 4
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
done_when: 'DuckTyper PR #116 and #114 receive independent exact-head review and merge;
  a successor immutable engine tag attests green from its own frozen tree, publishes
  a GitHub Release, and gates a fresh acceptance slate.'
restaufwand: 4
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: operator directive 2026-09-02 to open the PR and lead the release-seam
  repair
branch: principal/dtp1/engine-release-hardening-sow-20260902
issue_first: true
last_head_sow_repo: 2593cc35076f224533a4d5bc7fddbe386667846e
last_head_work_repo: 8579ad76ff5ecee122071aaa41517cc52b4cfc74
last_host: matormini-01.local
next_three_acts:
- 'Sparring reproduces PR #116 at exact head 8579ad76ff5ecee122071aaa41517cc52b4cfc74
  with SA_MEDIA_ROOT absent and verifies the full-mode red control.'
- 'Master merges #114 and #116 only after independent receipts and protected checks,
  then cuts a new release tag because engine/v0.1.2 cannot change.'
- Require green tag-owned attestation and GitHub Release before provisioning a fresh
  immutable worktree and acceptance slate.
rev: d
sow_worktree: /private/tmp/org-principal-engine-release-hardening-sow-20260902
standdown_cause: REVIEW-BOUNDARY
standdown_ground: 'PR #116 is origin-durable and fully gated by its author; independent
  exact-head review and merge remain outstanding.'
supersedes: c
work_worktree: /private/tmp/ducktyper-principal-source-only-successor-20260902
---

# DuckTyper engine release hardening SOW-04 — PR #116 vaultless source-only successor held

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Lifecycle:** HANDOVER

## Outcome

PR #116 is origin-durable at exact head
`8579ad76ff5ecee122071aaa41517cc52b4cfc74`. It restores the one predicate that
closed PR #112 carried and current trunk does not: `verify-variant-coverage
--source-only` runs with `SA_MEDIA_ROOT` absent, while full mode remains fail-closed.
The packet is held for independent exact-head review; Principal does not review or
merge its own work.

`engine/v0.1.2` is a real annotated, origin-durable tag peeling to
`57e31206a12dba867a248066073285404a31e74e`. Its Actions run `33660206926` is red:
immutable identity passed, then the CI gate failed because npm omitted the Linux
Rollup optional package. PR #114 is the separate existing repair for that failure.

## Why #113 did not complete the union

At trunk `352573b4b6e4d73782b0833ab01875d144e8292c`, the script still evaluates an
unconditional top-level missing-root refusal. A direct run with `.env` absent and
`SA_MEDIA_ROOT` removed exits 3 before inspecting IR. Both source-only tests on trunk
provide a fabricated empty media-root directory, so they prove physical emptiness,
not absence of the declaration.

PR #113 added a lower full-mode guard and a no-root red control. Those bytes are
preserved. PR #116 narrows only the earlier predicate to full mode and changes the
two source-only controls to delete the environment variable. The resulting matrix is:

- source-only plus resolvable reference plus no root: green;
- source-only plus unresolvable reference plus no root: red;
- full mode plus no root: red;
- full mode plus empty root and missing asset: red.

## Verification and delivery

The focused suite passed 4/4. From a lockfile-exact install with `.env` absent,
`env -u SA_MEDIA_ROOT make verify-ci` exited 0, including source resolution over 77
IRs with zero physical clips. The equivalent pre-push sequence was also run under the
declared supported Node v24.19.0: provisioned-only content/SFX/lint/typecheck gates
passed with `.env`, then the full workspace test suite passed with `.env` absent.

The push skipped only a duplicate monolithic hook rerun after those exact commands.
That split was necessary because the unchanged hook requires `.env` for
`sfx-enum-check`, while exposing the real machine `.env` to the complete test phase
caused destructive fixture behavior and removed the first temporary worktree. The
commit survived in the bare repository and the worktree was recreated; no authored
bytes were lost. That destructive-test finding is outside this two-file packet and is
filed on issue #176 rather than silently widened into the release repair.

## Resume pointer

Coordination is org issue #176 under `corr_ducktyper-release-hardening`. Diff review
is DuckTyper PR #116. Sparring reproduces exact head
`8579ad76ff5ecee122071aaa41517cc52b4cfc74`; Master holds merge until that verdict
and protected checks are green. PR #114 independently closes the Linux optional-
dependency attestation failure. Because v0.1.2 is immutable and red, both repairs
require a successor release tag; only a green tag-owned attestation and published
GitHub Release authorize a new production slate.

All decisions, ruling requests, incidents, and findings from this session are filed
in the SOW chain or as linted envelopes on issue #176: yes.
