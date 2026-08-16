---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 19
n: 23
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 22
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 234"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: TBD-at-spawn — provision per CLAUDE.md s11/s15, base origin/main
branch: TBD-at-spawn
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 98f50ed5
done_when: |
  cd <work_worktree, provisioned at spawn> && make typecheck 2>&1 | tail -3 | grep -qx
    "Success: no issues found in 413 source files" &&
  make lint 2>&1 | grep -q "All checks passed!" &&
  make test-fast 2>&1 | grep -q "1209 passed, 4 skipped" &&
  echo "DONE_WHEN: PASS (mypy strict clean repo-wide, lint and test-fast unregressed)"
  # File count (413) is this session's live measurement — re-derive fresh at spawn,
  # do not trust this SOW's snapshot; a sibling stream landing between now and spawn
  # can change it.
restaufwand: |
  842 mypy strict errors across 141 files, measured live this session
  (/Users/rodbot/code/zeroemployeeorg/quackverse @ 98f50ed5, `make typecheck` run to
  completion — RULING-111's Option D config fix means this is now a real run, not an
  abort). UNCLUSTERED at seed time — the executing round's first act is to re-measure
  fresh and cluster by root-cause pattern (same discipline RULING-228 s1 used for the
  collection-error clusters), not to grind file-by-file. Sample this session found:
  a cluster of `union-attr` errors on `ConfigProviderProtocol | None`-typed test
  doubles in test_integrations/llms/service/ (~30+ hits in two files alone),
  `var-annotated` hints missing on several `success_result`/`llm_config` locals, and
  `attr-defined` on mock `.assert_called*` calls — consistent with the backlog's
  established shape (strict-mypy against loosely-typed test fixtures), but this is an
  UNVERIFIED lean from one grep pass, not a ruled cluster breakdown.
genre: sow
---

# SOW — lint-mypy-backlog — Rev 19 (n:23) — round 10 SEED: mypy strict backlog (842 errors), assigned by RULING-234

**Created:** 2026-08-16 — **Status:** DRAFT — **Lifecycle:** DESIGN-MEMO — **Supersedes:** Rev 18 (n:22, `quackverse-lint-mypy-backlog-SOW-22-round9-mechanical-classes-shipped.md`)

## Summary for a fresh Claude with zero memory of this session

RULING-234 (filed 2026-08-16) converted intake
`2026-08-16-close-the-remaining-repository-wide-validation-failures-after` and, among
other findings, ruled that the intake's premise — "`make typecheck` aborts, needs a
repo restructure" — is **stale**. Live measurement that session showed `make typecheck`
already runs to completion on `main` (RULING-111 s1's Option D config fix, landed
earlier, restored full three-target mypy scope without any directory rename). What
remains is **842 ordinary mypy strict errors across 141 files** — ruled to be this
stream's next round, the same shape as every prior round in this chain (ruff clusters →
now mypy clusters).

**This SOW is a SEED, not a shipped round.** It exists so the chain has a citable
next-`n` pointing at RULING-234 before execution starts; the executing session
re-measures the 842 fresh (it will have drifted — sibling streams land on `main`
continuously) and clusters before touching any file.

## Scope

Same charter shape as every prior round (RULING-228 s4: increment-sized, report
progress, long-running stream, not a single-SOW-worth of work):

1. **Fresh recon:** `make typecheck` on a freshly provisioned worktree off current
   `origin/main` (NOT this SOW's snapshot base) — full error list, `--statistics`-style
   grouping by error code (`union-attr`, `var-annotated`, `attr-defined`,
   `no-untyped-def`, etc.) and by directory/subsystem.
2. **Cluster by root cause**, same discipline as RULING-228's collection-error split —
   don't grind file-by-file if fifty errors share one construction pattern.
3. **Fix, one cluster per commit**, each with its own before/after mypy set-diff (same
   method every prior round used for ruff) and `make test-fast` byte-identical
   confirmation (no regression).
4. **Do not touch** `quack-core`'s directory name, package declarations, or import
   paths — RULING-111/RULING-232's boundary binds this round exactly as it bound N999.
5. **Do not** add blanket `# type: ignore` sweeps to make the count drop without fixing
   the underlying type defect — CLAUDE.md's "do not weaken gates" applies to mypy
   exactly as it applies to ruff; a scoped, reasoned, per-site ignore is legitimate only
   where a prior ruling (like RULING-111's own interim Option A, now superseded) or a
   fresh ruling-request authorizes it for a genuinely structural reason, not as a
   default move.

## What this SOW does not do

- Does not cluster the 842 (deferred to the executing round's own fresh recon).
- Does not touch the coverage gate — that is `quackverse-coverage-90`'s charter, filed
  the same session, same ruling.
- Does not authorize `repo-restructure` — RULING-234 s1-s2 is explicit that this
  remains named, unspawned debt.
- Does not merge to `main` — rebase/gate/merge/push remain Master's acts.

## Resume pointer

Next act on pickup: provision a fresh worktree off `origin/main` (verify base hash
first, CLAUDE.md s1), re-run `make typecheck`, diff the live count against this SOW's
842 snapshot and report the delta before clustering — the delta itself is informative
(sibling-stream churn vs. genuinely stable backlog).

— MASTER (quackverse), 2026-08-16, seeding this round per RULING-234
