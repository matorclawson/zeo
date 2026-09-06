---
sow: corpus-tooling-exact-review
n: 5
schema_rev: 17
project: org
status: HELD
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
abweichung: DISCOVERED-WORK
branch: stream/corpus-tooling-exact-review/sow-01
incarnation: 4897d74d
last_head_sow_repo: 8de1372eab84f5628367517f5cbbac4a41f5daff
last_head_work_repo: d1fa4d806758293582f785db1e9227e1cc1afada
sow_worktree: /private/tmp/org-corpus-tooling-exact-review-filing
supersedes: 4
work_worktree: /private/tmp/runtime-pr75-head-qa-p2fNZp
ledger:
  - claim: explicit-project-traversal-creates-directories-outside-corpus-on-refusal
    state: FINDING
    commit: zero-employee@d1fa4d806758293582f785db1e9227e1cc1afada
    check: "throwaway initialized corpus and target; write_ist_aufnahme_sow with project ../../escape-marker -> ok False while a new escape-marker/sow/cold-start tree exists outside sows_root"
    gate: "P0 Must-NOT: cold-start writes only beneath the nominated SOWS root, including refusal paths"
  - claim: accepted-cold-start-blobs-are-byte-identical-at-merged-head
    state: FINDING
    commit: zero-employee@d1fa4d806758293582f785db1e9227e1cc1afada
    check: "git rev-parse accepted and current blobs -> identical object IDs for cold_start.py 14985ba8, cli.py cb7c5a1a, packaged skill bf6eeda0, and test_cold_start.py fd0b9d76"
    gate: "exact first-parent delta review"
  - claim: carried-forward-adversarial-controls-and-full-gate-pass
    state: FINDING
    commit: zero-employee@d1fa4d806758293582f785db1e9227e1cc1afada
    check: "uv run --python 3.12 python -m pytest -q tests/test_cold_start.py -> 59 passed; make verify -> 1123 passed, 1 documented sibling-org skip, isolated distribution green, and every Go package green"
    gate: "positive controls pass but do not discharge the corpus write-boundary finding"
  - claim: hosted-pr-head-and-required-checks-are-current
    state: FINDING
    commit: zero-employee@d1fa4d806758293582f785db1e9227e1cc1afada
    check: "gh pr view 75 --repo rodriveracom/zero-employee -> OPEN, headRefOid d1fa4d806758293582f785db1e9227e1cc1afada, MERGEABLE, Python Go macOS and zeo SUCCESS, zeo-deep-governance explicitly SKIPPED"
    gate: "hosted exact-head freshness"
---

# Corpus tooling exact-head review — SOW-05

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Verdict

**FAIL / HELD.** Runtime PR `rodriveracom/zero-employee#75` at exact hosted head
`d1fa4d806758293582f785db1e9227e1cc1afada` must not be accepted or merged yet.
This is an independent finding, not an implementation act, approval, merge,
ruling, or production effect.

The current head preserves every behavior-bearing cold-start blob from the prior
accepted head `6e0856c45b219279c6793fb47878f901e9cc259c` byte-for-byte. Its merge-parent
delta consists of the already-landed lifecycle-admission work from `main`; no
cold-start merge resolution occurred. The required regression controls and full
project gate remain green. An additional adversarial write-boundary probe,
however, falsifies the instrument's load-bearing claim that its only output lands
beneath the nominated SOWS root.

## 2. P0 — explicit project identity escapes the corpus write root

`_cmd_cold_start()` assigns `--project` input directly to `project` without the
normal `_slugify_project()` canonicalization (`src/zero_employee/cli.py:1748-1772`).
`write_ist_aufnahme_sow()` then interpolates that value into `chain_dir` and calls
`mkdir(parents=True)` before candidate validation
(`src/zero_employee/cold_start.py:1236-1249`). The later linter refusal does not
undo those directory writes.

An independent disposable reproduction initialized a real corpus and a committed
Git target, ran the write path with project `../../escape-marker`, and recorded:

- result `ok: False`, because the eventual filename/stream identity check refused;
- a newly created `escape-marker/sow/cold-start` directory tree outside
  `sows_root`; and
- no need for target-owned command execution, provider access, or production state.

This is a fail-closed defect, not merely malformed output: rejected input causes a
filesystem effect outside the authorized corpus. An absolute project value can
also replace the composed root under normal `pathlib` joining. The repair must
validate or canonicalize the explicit project before any path composition or
`mkdir`, and it must prove that traversal, separator-bearing, dot-segment, and
absolute values return nonzero with zero filesystem changes outside and inside the
intended output path.

## 3. Required controls remain green at the exact merged head

The focused suite passed all 59 tests. It re-proved append beyond a legacy SOW-01
with predecessor ordinal/path/SHA-256 while preserving predecessor bytes; full-tail
and compatibility idempotent no-ops; duplicate and concurrent ordinal refusal;
credential-safe remote evidence; zero dispatch of target-configured transport
helpers including `ext::`; absence of rejected custom transport payloads from the
survey dictionary; truthful `EXECUTED`, `DISCOVERED, NOT EXECUTED`, and `DISCOVERY
MECHANISM` labels; and distinct born/no-origin versus provably unborn semantics.

`make verify` passed format, lint, release-fragment, 1,123 Python tests with one
documented sibling-org digest-hook skip, isolated wheel/sdist installation, and
every configured Go package. Hosted PR state is OPEN and MERGEABLE at the exact
assigned SHA; Python, Go, macOS, and ZEO checks are SUCCESS, with deep governance
explicitly SKIPPED rather than represented as executed.

Those green controls establish that the merge did not regress the previously
accepted contract. They cannot discharge a newly measured violation of the same
instrument's write-boundary Must-NOT.

## 4. Repair and re-review boundary

Repair only the project-identity admission boundary and add direct CLI/write-path
regressions for relative traversal and absolute paths. Do not weaken append-only
collision behavior or the accepted transport, credential, evidence-label, and
born-repository controls. Freeze the repaired descendant head and route it back to
an independent exact-head review; rerun all 59 carried-forward tests, the new
write-boundary regressions, and full `make verify`.

## 5. Channel audit

All decisions, ruling requests, and findings from this review session are filed in
this SOW chain: yes. There is no ruling request. No implementation branch was
modified, no provider or production effect occurred, and no merge was performed.
