---
sow: ducktyper-engine-release-hardening
project: ducktyper
n: 3
rev: c
schema_rev: 17
incarnation: 7cc1fa46
created: '2026-09-02'
updated: '2026-09-02'
supersedes: b
requested_by: "operator directive 2026-09-02 to open the PR and lead the frozen-release correction"
status: HELD
lifecycle: HANDOVER
genre: sow
depends_on:
  - "sow: ducktyper-engine-release-hardening-SOW-02-digest-only-operator-challenge-held"
  - "ruling: RULING-384"
  - "ruling: RULING-399"
issue_first: true
restaufwand: 4
done_when: "DuckTyper PR #112 is independently reviewed and merged, engine/v0.1.2 is cut from that merged trunk, its tag-owned verify-ci attestation and GitHub Release are green, a pinned v0.1.2 worktree produces a verified fresh slate, and Operator acceptance uses the digest-only terminal challenge."
standdown_cause: REVIEW-BOUNDARY
standdown_ground: "PR #112 is origin-durable, rebased onto merged PR #111, cold and provisioned gates pass, and protected CI is running; Principal cannot independently review or merge its own head."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-engine-release-hardening-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-pr110-review3-20260902
branch: principal/dtp1/engine-release-hardening-sow-20260902
last_host: matormini-01.local
last_head_sow_repo: 3c3f0eca02826c6a7e9db6c927f97d02ba7efcb7
last_head_work_repo: 64112c94f90af6db35b4af7d0c4856b77ed5e581
next_three_acts:
  - "Sparring independently reviews DuckTyper PR #112 at exact head 64112c94f90af6db35b4af7d0c4856b77ed5e581 by comment; Master waits for protected CI and that verdict, merges #112 only, and closes superseded #110 unmerged."
  - "Master dispatches make release-cut version=v0.1.2 from the merged clean trunk; require annotated origin-durable tag identity, tag-owned verify-ci exit 0, and published GitHub Release before production routing."
  - "Provision engine/v0.1.2, render and verify a fresh acceptance slate, then route only the mobile-perceptual candidates to Operator eyes and the digest-only run-accept boundary."
ledger:
  - claim: v011-is-honestly-unattestable-by-its-own-ci-gate
    state: FINDING
    commit: ducktyper@3f814bf3b54b6419ee2ac5263601a4429caf7238
    check: "Release workflow 33653353301 proves annotated detached identity through step 7, then the frozen v0.1.1 verify-ci reads machine-local SFX state and fails; no GitHub Release exists for v0.1.1."
    gate: "Artifact-owned attestation under RULING-384"
  - claim: source-and-vault-predicates-are-split-without-losing-ci-coverage
    state: HELD
    commit: ducktyper@64112c94f90af6db35b4af7d0c4856b77ed5e581
    check: "With .env absent and SA_MEDIA_ROOT unset, make verify-ci exits 0 after parsing 77 IRs; focused controls prove resolvable source green, unresolvable source red, full-mode missing-root red, and full-mode missing-file red."
    gate: "Independent exact-head review and merge of DuckTyper PR #112"
  - claim: provisioned-machine-half-remains-fail-closed
    state: HELD
    commit: ducktyper@64112c94f90af6db35b4af7d0c4856b77ed5e581
    check: "The pre-push gate using a symlink to the canonical main .env exits 0, including sfx-enum-check against 34 curated IDs and the full workspace gate; source-only never weakens default full-mode asset existence."
    gate: "Independent exact-head review and merge of DuckTyper PR #112"
  - claim: acceptance-memory-corrections-are-on-trunk-and-in-v012-notes
    state: SHIPPED
    commit: ducktyper@2bca7931b7ed5579da4ef57600daf3ef6f860eda
    check: "DuckTyper PR #111 merged after Principal comment review: run-contract 77/77 and CLI 70/70; PR #112 is rebased onto that merge and its v0.1.2 notes name published-run retention plus independent pair-cell comparisons."
    gate: "DuckTyper trunk merge plus PR #112 changelog integration"
---

# DuckTyper engine release hardening SOW-03 — v0.1.2 release-gate successor held

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Lifecycle:** HANDOVER

## Outcome

Principal now owns the production-critical successor at DuckTyper PR #112, exact head
`64112c94f90af6db35b4af7d0c4856b77ed5e581`. It targets `main`, contains every commit
from superseded PR #110, is rebased onto trunk after PR #111, and adds the final bounded
correction: `verify-variant-coverage --source-only` genuinely requires neither `.env` nor
`SA_MEDIA_ROOT`. The PR is ready for independent review. PR #110 must not also merge.

No release tag was cut and no waiting production run was accepted or mutated.

## Three walls measured in order

The v0.1.1 tag's immutable identity is sound. Its attestation exposed three successive
walls only after each predecessor was removed:

1. checkout peeled the annotated tag; PR #103 repaired the identity proof;
2. the frozen v0.1.0 tree did not contain `verify-ci`, which correctly made v0.1.0
   unattestable by its own artifact;
3. v0.1.1 contains `verify-ci`, but that target still read machine-local SFX and video
   assets.

The third wall had two independent consumers. `sfx-enum-check` reads the vault manifest;
its source-only counterpart `sfx-catalog-structure-check` already existed. The later
`verify-variant-coverage` failure proved its predicate was mixed: IR resolvability is a
source fact CI can and must enforce, while physical recording existence is a provisioned
machine fact. Moving the whole command local made the cold gate green by deleting a real
CI invariant. PR #112 instead splits the predicate.

## Adversarial proof

At exact head `64112c94f90af6db35b4af7d0c4856b77ed5e581`, a fresh checkout with `.env` absent and
`SA_MEDIA_ROOT` removed from the process environment completed all of `make verify-ci` at
exit zero. The run covered hygiene, committed SFX structure, capability census, help,
dependency direction, media-root lint, strict lint, all workspace typechecks and tests,
Compose browser screenshots, source-only variant coverage across 77 compiled IRs, and all
visual-discovery audits.

Four focused controls prevent the split from becoming a bypass:

- a resolvable convention reference passes source-only with no media configuration;
- a default reference for an unknown character fails source-only as unresolvable;
- full mode without `SA_MEDIA_ROOT` fails configuration;
- full mode with an empty root fails on the missing physical asset.

The same committed tree then passed the provisioned pre-push gate after this worktree linked
the canonical main `.env` without reading or printing it. That run independently exercised
the machine-local SFX manifest and retained default full-mode behavior.

## Acceptance memory and v0.1.2 contents

PR #111 merged to trunk at `2bca7931b7ed5579da4ef57600daf3ef6f860eda`. Published accepted
runs remain in cooldown and golden memory only when their validated `acceptedAt` exists,
and both runs in a HUD pair now compare against their own cells. PR #112 was rebased onto
that merge and the v0.1.2 changelog explicitly records both corrections. A release cut
before either code or notes reached the same tree would recreate the declaration-versus-
behavior split this program is closing.

## Discipline ledger

- Principal's first full workspace typecheck of PR #111 failed because content collections
  had not yet been generated. The affected-package typechecks and tests passed, and the
  protected PR gate was green; the generated prerequisite was not misreported as a diff
  regression.
- GitHub advanced PR #110 while Principal submitted a review, attaching a predecessor-named
  body to the successor head. The mismatch was disclosed immediately and the successor was
  read before the verdict continued.
- Formal GitHub review state was dismissed after the shared-subject hazard was noticed.
  Principal verdicts live as exact-head PR comments plus issue #176 envelopes; a seat does
  not impersonate independent review through a shared account.
- The first push of Principal's branch was refused because the fresh worktree lacked `.env`.
  Per Operator instruction, the canonical main `.env` was symlinked without reading it; the
  provisioned gate passed and the push became reachable.

## Resume pointer

Coordination is org issue #176 under `corr_ducktyper-release-freeze`. Diff review is
DuckTyper PR #112. Sparring independently reviews exact head
`64112c94f90af6db35b4af7d0c4856b77ed5e581`; Master merges only after that comment verdict
and protected CI are green, closes #110 unmerged, cuts `engine/v0.1.2`, requires the
tag-owned attestation and GitHub Release, provisions the immutable worktree, and only then
routes a fresh slate to Operator eyes and digest-only acceptance.
