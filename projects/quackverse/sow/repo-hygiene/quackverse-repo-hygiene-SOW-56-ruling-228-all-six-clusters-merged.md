---
sow: quackverse-repo-hygiene
project: quackverse
rev: 55
n: 56
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 55
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
author: MASTER (quackverse)
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 5b7bc71e
requested_by: "RULING-228"
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git merge-base --is-ancestor 5b7bc71e main && \
  git log --oneline -1 origin/main | grep -q 5b7bc71e && \
  cd quack-core && PYTHONPATH="$(pwd)/src:$(pwd)/tests:" <a-built-venv>/bin/python -m pytest \
    tests --collect-only -q 2>&1 | grep -q "^1216 tests collected" && \
  echo "DONE_WHEN: PASS (all six RULING-228 clusters merged to main, pushed,
    full-suite collection went from 19 errors (SOW-55's baseline of 1127/19) to
    ZERO errors, 1216 tests collected)"
  # status PROGRESS not SHIPPED: collection is now fully clean but the separate
  # lint/mypy backlog (Cluster F) is EXPLICITLY multi-round per RULING-228 s4 -
  # this rev's claim is collection-clean + six clusters landed, not "the repo
  # is done." make verify's lint stage remains red (2457 full-repo ruff errors,
  # down from 2632 at session start, Cluster F round 1 accounts for the delta).
ledger:
  - claim: all-six-ruling-228-clusters-merged-independently-gated
    state: SHIPPED
    commit: 5b7bc71e
    gate: "pytest quack-core/tests --collect-only, before/after each of six merges;
      ruff check on each branch's touched files against pre-merge main; full
      relevant test-suite run with pre-existing-failure attribution via
      git-stash-equivalent (same suite run on pre-merge main) for clusters B and F"
    check: "Six branches, six merges, in landing order: quackverse-cli-legacy-retire/fix
      (4693d40c, Cluster A, 10 files DELETE), quackverse-contracts-media-fix/fix
      (ba0b7416, Cluster D, 1 file REWORK-by-deletion), quackverse-paths-resolver-fix/fix
      (821096ab, Cluster C, 1 src file REWORK), quackverse-errors-http-registry-fix/fix
      (a8a3e53a, Cluster E, 3 independent findings), quackverse-lint-mypy-backlog/round-1
      (2866a049, Cluster F round 1, 5 mechanical sites), quackverse-fs-internals-fix/fix
      (5b7bc71e, Cluster B, 3 files REWORK). Every merge independently re-verified by
      Master before merging (src-side symbol-absence/presence greps, not just cited
      from each stream's own report) and re-gated on main after merging (collect-only
      delta matched exactly what each cluster claimed, zero collateral each time)."
  - claim: full-suite-collection-fully-clean-first-time-this-session
    state: FINDING
    commit: 5b7bc71e
    gate: "pytest quack-core/tests --collect-only -q, reproduced independently by
      Master after the sixth and final merge"
    check: "1216 tests collected, 0 errors. Progression this session: SOW-51's
      baseline 1119/22 -> SOW-55's 1127/19 (RULING-226/227) -> this rev's 1216/0
      (RULING-228's six clusters). Net across the whole session: +97 tests
      reachable, -22 collection-aborting files, zero regressions at any step."
restaufwand: |
  - `make verify`'s lint stage remains red: `ruff check .` full-repo shows 2457
    errors (down from 2632 at session start via Cluster F round 1's 5-site fix
    and Cluster A/D/E's deletions removing their own pre-existing findings along
    with them). Cluster F (`quackverse-lint-mypy-backlog`) is explicitly
    chartered as multi-round per RULING-228 s4 -- this is round 1 of an
    open-ended backlog, not a completed body of work. mypy backlog (2021
    errors/315 files per Cluster F's own baseline measurement) is untouched
    beyond recon.
  - Cluster F's own SOW-01 flagged a real root-cause lead worth a dedicated
    future round: no `py.typed` marker exists anywhere in `quack_core`, which
    Cluster F traced as the root of 893 of mypy's 2021 findings (44%,
    `import-untyped`). Not acted on this session (Cluster F judged it too risky
    to fix blind inside a small mechanical increment) -- named here so it isn't
    lost before a dedicated round picks it up.
  - Cluster F also flagged a STALE, UNMERGED worktree,
    `.claude/worktrees/repo-hygiene-ann-plan` (branch
    `repo-hygiene/ann-family-plan`, tip `c7afde26`, well behind current main),
    whose apparent charter (ANN-family lint fixes) now overlaps
    `quackverse-lint-mypy-backlog`'s own scope per RULING-228. Not reconciled
    this session -- confirmed still present, untouched, at close. Whoever picks
    up Cluster F's next round should check this worktree's actual content before
    duplicating any ANN-family work, and Master should decide whether to route
    it into Cluster F formally or retire it if superseded.
  - Five of the six new streams (`cli-legacy-retire`, `fs-internals-fix`,
    `paths-resolver-fix`, `contracts-media-fix`, `errors-http-registry-fix`)
    resolved their full charter in a single round and are, per each one's own
    SOW, at rest -- no further action expected unless new drift surfaces in
    their subsystems. `lint-mypy-backlog` is the one deliberately left open,
    per its own charter.
  - Two streams' SOWs (`errors-http-registry-fix`, `lint-mypy-backlog`) reported
    a live git-commit race in the shared `org` corpus repo during concurrent
    filing (two seats writing near-simultaneously). Both self-corrected without
    any destructive operation and re-verified their final state against origin
    before reporting done; independently re-confirmed by Master (`git log
    --oneline` on `org` main shows clean, correctly-attributed history, no
    orphaned or misattributed commits from either race). Named as a pattern to
    watch if concurrency increases further, not an incident requiring cleanup.
  - Worktrees for all six merged branches were removed cleanly post-merge
    (`git worktree remove`, no force needed in any case).
---

# SOW — Repo Hygiene — Rev 55 (n:56) — Master merges all six RULING-228 clusters; full-suite collection reaches zero errors

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** PROGRESS — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 54 (n:55, `quackverse-repo-hygiene-SOW-55-ruling-226-227-merged.md`)

> The operator objected to `repo-hygiene`'s 55-SOW catch-all shape mid-session; Master
> ruled RULING-228, splitting the then-live 19 collection errors into five root-cause
> clusters plus a sixth dedicated lint/mypy-backlog stream, and spawned all six as fresh,
> independent stream seats. This rev is Master merging all six results — each
> independently re-verified against the actual repo state, not taken on any stream's own
> word — culminating in `quack-core/tests` collecting cleanly for the first time this
> session.

## A. The six merges, in landing order

1. **Cluster A** (`quackverse-cli-legacy-retire`, `4693d40c`) — ten `test_cli/*.py` files
   plus `mocks.py` deleted. `quack_core.interfaces.cli.*` confirmed deleted wholesale at
   `175956c8` (the same commit RULING-118 already found deleted `prompt.registry` under),
   zero rename, zero current consumer anywhere in `src/`.
2. **Cluster D** (`quackverse-contracts-media-fix`, `ba0b7416`) — `SlicedClipData` and
   siblings confirmed NEVER built (not retired — commented-out scaffolding, zero commit
   ever added the module). Three speculative test classes deleted, one real class kept.
3. **Cluster C** (`quackverse-paths-resolver-fix`, `821096ab`) — `PathResolver`
   re-exported from `quack_core.core.paths`; the class was never deleted, just stopped
   being re-exported after a 2025-04 refactor. Two-line fix.
4. **Cluster E** (`quackverse-errors-http-registry-fix`, `a8a3e53a`) — three independent,
   unrelated single-symbol breaks, each verified and resolved on its own evidence
   (`global_error_handler`, `new_id`/`stable_hash`, `PluginLoaderProtocol` + a 338-line
   dead discovery subsystem).
5. **Cluster F round 1** (`quackverse-lint-mypy-backlog`, `2866a049`) — full ruff/mypy
   backlog measured and broken down by rule code and subsystem for the first time; one
   safe 5-site mechanical increment shipped (E741/N806/UP031/UP032/C416/E712).
6. **Cluster B** (`quackverse-fs-internals-fix`, `5b7bc71e`) — three `test_fs/*.py` files
   reworked against the current `_ops`/`_internal`/`normalize.py` shape. Two small,
   genuinely-lost behaviors (a debug log call, one raise-vs-fallback branch) found and
   judged non-load-bearing rather than escalated or silently dropped.

## B. What Master verified independently at each step (not merely cited)

For every merge: rebased the branch onto current `main` first (each was cut from an
earlier point mid-session; rebasing surfaced zero real conflicts — every branch was
genuinely file-disjoint from the others, confirming RULING-228's cluster split was
correctly drawn). Re-ran each stream's core src-side claim by hand (`grep`/`find` for the
symbol/module in question) rather than trusting the report. Re-ran `--collect-only` on
the rebased branch to confirm the claimed error-count delta before merging, then again on
`main` after merging to confirm zero collateral against the other five clusters. For
Clusters B and F, where full test-suite runs showed pre-existing failures unrelated to the
charter, independently re-ran the SAME suite against pre-merge `main` to confirm the
failure counts were identical before/after — not merely accepting each stream's own
"pre-existing" claim.

## C. Result

`quack-core/tests --collect-only`: **1216 tests collected, 0 errors** — first time this
session, and (per this chain's own multi-week history) plausibly the first time in a long
while. Progression across this session alone: SOW-51 (1119/22) → SOW-55 (1127/19,
RULING-226/227) → this rev (1216/0, RULING-228's six clusters).

## D. What remains, honestly stated

`make verify`'s lint stage is still red (2457 ruff errors full-repo) and mypy is untouched
beyond Cluster F's recon (2021 errors/315 files). This rev does not claim the repo is
"done" — collection-clean is a real, large milestone, not the finish line. Cluster F
continues as an open, multi-round stream per its own charter (RULING-228 §4). The other
five clusters are at rest, each having fully resolved its own scope in one round.

## Self-lint

Ruling number (228) and all six branch/SOW references independently re-derived and
re-confirmed against actual `git log`/`git diff` output before writing this closeout, not
copied from any stream's self-report verbatim.

## Channel audit

Every claim in this filing (merge scope, gate results, collection-count progression, the
two named follow-on items in `restaufwand`) is filed here, independently re-verified by
Master. Nothing stranded in chat.

— MASTER (quackverse), 2026-08-15
