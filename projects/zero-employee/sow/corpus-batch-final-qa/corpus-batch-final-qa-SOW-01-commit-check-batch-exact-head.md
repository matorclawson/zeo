---
sow: corpus-batch-final-qa
n: 1
schema_rev: 17
project: zero-employee
incarnation: b74ec3ee
created: '2026-09-06'
updated: '2026-09-06'
predecessor: none
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
status: FINDING
lifecycle: RECON
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-corpus-batch-final-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-corpus-batch-final-qa
branch: stream/corpus-batch-final-qa/sow-01
last_host: matormini-01.local
last_head_sow_repo: 1a2afc060a8509d288b2e97e7c30c6dc2d0cbfc0
last_head_work_repo: 4dce56a43e985fb4877583cdf4a614f043d742c8
ledger:
  - claim: commit-check-batch-exact-head-passes-independent-functional-qa
    state: FINDING
    commit: zero-employee@4dce56a43e985fb4877583cdf4a614f043d742c8
    check: "uv run pytest -q tests/test_commit_check_batch.py plus the two focused hook tests -> 13 passed; make verify -> 1135 passed, 1 documented unrelated skip, isolated distribution GREEN, every Go package GREEN"
    gate: "single-path compatibility, batch completeness and order, validation refusal, stable dedupe, one-time indexes, collision separation, and runtime-owned caller batching"
  - claim: independent-three-path-timing-reproduces-material-speedup
    state: FINDING
    commit: zero-employee@4dce56a43e985fb4877583cdf4a614f043d742c8
    check: "three exact org SOWs through PR 79 CLI -> sequential real 24.07s; one batch real 7.96s; 16.11s saved and 66.9 percent lower wall time"
    gate: "same executable, corpus, host, working directory, and three input paths"
  - claim: org-callers-remain-byte-unchanged-and-release-gate-is-real
    state: FINDING
    commit: 21a6719d3d6a104a16f82c9119e543533ed9304f
    check: "all three caller blob IDs equal their parent-commit blobs; published zero-employee 0.12.0 single-path output equals PR 79 output byte-for-byte and published two-path invocation exits 2"
    gate: "conversion remains HELD until a protected integration and published batch-capable release"
---

# Commit-check batch exact-head independent QA — SOW-01 PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict

Runtime PR #79 exact head
`4dce56a43e985fb4877583cdf4a614f043d742c8` receives an independent
**PASS for the bounded multi-path commit-check implementation**. The runtime
and org report commits were verified against live PR heads and remote refs
before review. Both PRs were open, mergeable, and hosted green. No P0 or P1
software defect was found.

This is not Sparring approval, a ruling, release authority, merge authority, or
authorization to convert the org callers. No product file, live service,
account, settings, registry, or merge state was changed.

## 2. One-path compatibility and multi-path behavior

The parser preserves ordinary lint mode's exactly-one-target contract and
allows one-or-more targets only when `--commit-check` is selected. For one real
SOW path, published `zero-employee 0.12.0` and the PR #79 checkout returned the
same exit code and byte-identical stdout and stderr. The existing single-path
surface is therefore behaviorally compatible for the sampled real input.

For multiple paths, target validation completes before lint work. Every unique
resolved target in one canonical corpus is then linted in stable first-input
order. `test_batch_matches_sequential_sow_and_ruling_results` passed for a SOW
and ruling. `test_batch_enumerates_every_failure_in_input_order` proved that
both invalid files and their finding classes survive batching, rather than the
first failure short-circuiting the rest.

## 3. Validation, deduplication, and collision boundary

The focused suite passed these boundaries:

- zero targets refuse with exit 2;
- every missing path is named before refusal;
- mixed canonical roots refuse and name both roots;
- a target without a canonical corpus marker refuses;
- a symlink resolving outside the corpus refuses;
- exact duplicates and resolved aliases execute once in first-occurrence order;
- overlapping file and directory targets retain each target's historical
  semantics.

Batching two individual files does not silently promote `--commit-check` into a
corpus-wide namespace gate. The collision-separation test proved two
same-number ruling files pass as individual batch targets while the separate
`--commit-check-corpus` invocation finds the collision and exits 1. A directory
target still sees directory-level collisions, preserving its old behavior.

## 4. One shared indexing pass

The CLI resolves one canonical corpus root, enumerates unique files once, and
constructs the SOW-number, stream, and stem indexes once outside the per-target
semantic groups. `test_batch_builds_each_corpus_index_once` instrumented all
three builders and observed exactly `{"sow": 1, "stream": 1, "stem": 1}` for a
two-path batch. Per-target checks reuse those shared indexes while retaining
the caller's individual file-versus-directory semantics.

## 5. Runtime-owned callers and frozen org callers

Runtime-owned callers now batch at their source boundary:

- the in-process Python pre-commit runner calls `cli.main` once with every
  existing staged governance path;
- runtime `.githooks/pre-push` builds one quoted shell array and invokes one
  `uv run zeo --commit-check`;
- the source-checkout required CI job uses the same array form.

Focused tests assert both Python and shell/workflow shapes. The deep-governance
job continues to install the published package and intentionally retains its
single-path loop until publication includes this feature.

The org report commit changed only SOW-01 and SOW-02. Blob comparisons against
its parent prove `.githooks/pre-push`, `.github/workflows/zeo.yml`, and
`.github/workflows/zeo-sow-ruling-gate.yml` are each byte-identical. Published
version `0.12.0` accepts the one-path compatibility probe but refuses the same
two-path grammar with exit 2. The org conversion is therefore correctly HELD
until protected runtime integration and a behaviorally proven release.

## 6. Independent timing and full gate

Against the same three real SOW paths, same PR executable, same corpus and same
host, three sequential one-path invocations measured 24.07 seconds real time.
One three-path invocation measured 7.96 seconds. The independent run saved
16.11 seconds, approximately 66.9 percent, closely reproducing SOW-01's 24.32s
versus 8.40s result.

The focused batch and hook selection passed 13 tests. Full `make verify` passed
formatting, lint, release-fragment validation, 1,135 Python tests, one explicit
pre-existing sibling-org digest-hook skip, isolated wheel/sdist installation,
and every Go package.

## 7. Org SOW truthfulness and evidence boundary

Implementation SOW-01 and held SOW-02 at
`21a6719d3d6a104a16f82c9119e543533ed9304f` accurately state the batch grammar,
validation rules, one-time indexes, separate collision gate, runtime-owned
caller changes, measured speedup, full gate, untouched org callers, and release
sequencing. The supplied report commit and org PR #567 are exact and hosted
green.

The historical claim that HTTPS publication was refused and SSH then published
the identical commit is not reconstructible from committed repository state.
Remote equality is independently proven; the transport anecdote is explicitly
outside this software verdict and does not weaken any functional claim.

One diagnostic probe in this QA initially reused zsh's reserved lowercase
`path` array and thereby removed commands from that subprocess's search path.
Its output was declared void and the probe was rerun with `caller_file`; the
second run resolved all commands and proved the three exact blob equalities.
No repository state changed.

## 8. Resume pointer and channel audit

Principal may accept or reject exactly runtime
`4dce56a43e985fb4877583cdf4a614f043d742c8`. Protected integration, publication,
and org caller conversion remain separate later acts. A changed runtime head
requires a fresh review; this PASS does not float with a branch.

All decisions, ruling requests, and findings from this review are filed in this
SOW chain: yes. There is no ruling request.
