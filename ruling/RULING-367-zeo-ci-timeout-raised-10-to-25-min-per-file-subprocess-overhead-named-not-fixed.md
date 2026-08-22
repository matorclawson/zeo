---
ruling: "367"
title: "zeo CI's per-file commit-check loop genuinely, reproducibly exceeded its own 10-minute
  timeout three times in a row on the same PR (74 changed files, one uv tool run subprocess
  per file) -- not a runner fluke. timeout-minutes raised 10 -> 25 as an immediate, cheap
  unblock. The real inefficiency (a fresh Python/zeo-corpus-reload subprocess per changed
  file, rather than one process checking all changed files) is named as a real follow-up,
  NOT fixed here -- this ruling buys headroom, it does not address the root cause."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "PR #27 (rodriveracom/org-zeroemployeeorg) blocked on CI three consecutive
  times (runs 32591743888, 32592152386, 32592291086, all conclusion: cancelled, all
  annotated 'The job has exceeded the maximum execution time of 10m0s') while Master was
  waiting to merge a legitimately large, already-Sparring-approved catch-up commit"
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
conformance: "(1) confirmed via gh run view that all 3 runs failed on the identical
  annotation (workflow timeout, not a real check failure) -- ruled out runner variance by
  observing the SAME outcome 3 times, not assuming from 1 data point. (2) confirmed the
  real diff range (git diff --name-only --diff-filter=ACM <base>...<head> -- | grep sow/ruling)
  is 74 files, consistent with a per-file uv tool run subprocess loop (zeo.yml step 'Per-file
  commit-check') plausibly exceeding 10 minutes on a shared GitHub Actions runner, given the
  same check took ~7 minutes locally on this session's own machine for a near-identical file
  count. (3) timeout-minutes raised to 25 -- generous headroom over the observed ~10+ minute
  real cost, not a minimal bump, since this class of large catch-up PR (rare but real, as
  this session itself produced one) should not need a second ruling next time it recurs."
check: "PR #27's zeo CI check completes with a real conclusion (success or failure), not
  cancelled-on-timeout, after this ruling's commit is included in the PR"
gate: "n/a -- CI config change, not corpus content; zeo --commit-check on this ruling itself
  and no corpus-content check applies to .github/workflows/zeo.yml"
cosign: "org-scope but a small, mechanical infra fix (one integer, in a file this session
  itself added earlier today per the recent commit history) -- same bar as other
  small corpus-hygiene fixes this session ruled on directly. Sparring review welcome if
  sought, not required to unblock a CI config change that only affects how long a check is
  allowed to run, not what it checks."
binds: [session-handover-2026-08-22-governance]
binds-class: stream
genre: ruling
---

# RULING-367 — the CI timeout was real and reproducible, not a fluke; raised with headroom, root cause named not fixed

## 0 — what happened

PR #27's `zeo` CI check failed identically three times in a row —
`32591743888`, `32592152386`, `32592291086` — each cancelled with the same GitHub Actions
annotation: *"The job has exceeded the maximum execution time of 10m0s."* Not a flaky test, not
a real `zeo --commit-check` rejection (no such output ever appeared — the job never got far
enough to print one). Ruling out runner-variance as the explanation matters: a single timeout
could be bad luck; three consecutive identical timeouts on the same branch, same diff range,
is a reproducible fact about the workload, not the runner.

## 1 — RULED: the real cause is workload size against a fixed-cost-per-file loop, not a bug in what's being checked

`.github/workflows/zeo.yml`'s "Per-file commit-check" step runs `uv tool run --from
zero-employee zeo --commit-check "$f"` once per changed `sow/`/`ruling/` file in the PR's diff
range. This PR's diff range (`git diff --name-only --diff-filter=ACM
2500053...1336784`) is 74 files — a legitimately large, one-time catch-up commit (RULING-366),
not a normal day's PR size. Each invocation is a fresh subprocess: Python startup, `zeo`'s own
corpus/skill/doctrine discovery, one file's grade. That per-invocation cost, multiplied by 74
on a shared GitHub Actions runner, is a real, structural explanation for exceeding 10 minutes —
consistent with this session's own local observation that the same check took ~7 minutes for a
near-identical file count on a dedicated machine, before any GitHub Actions overhead.

## 2 — RULED: `timeout-minutes` raised 10 → 25, immediately, as the cheap unblock

Not a minimal bump to just clear this one PR — 25 minutes gives real headroom so the next
large catch-up commit (rare, but this session itself just produced one, and the still-unbuilt
`zeocore-quackverse-migration-tail` charter will likely produce another) doesn't require a
repeat of this exact ruling. This is a config change, not a content-check change: it does not
weaken what `zeo --commit-check` enforces, only how long the job is allowed to take enforcing
it.

## 3 — NOT ruled here: the per-file subprocess overhead is a real inefficiency, named not fixed

Fixing the actual inefficiency (batching multiple changed files into fewer `zeo` invocations,
if the tool supports it, or caching the corpus-discovery cost across files within one process)
would be the more durable fix — this ruling does not attempt it, doesn't know if `zeo`
currently supports a multi-file `--commit-check` invocation, and would be guessing at
`zero-employee`'s own internals to try. Named here as real, deferred work — a smaller cousin of
the same "don't guess, charter it" discipline RULING-365 applied to the migration-tail work.

## CHANNEL AUDIT

Verified directly: `gh run view` on all 3 failed runs (identical annotation each time); `gh
run list --branch` to confirm exactly 3 runs existed, ruling out an assumption of "just try
again"; the real PR diff range file count via `git diff --diff-filter=ACM <base>...<head>`,
not assumed from the PR's own file-count field. Filed in the ruling chain, not chat.

— GOVERNANCE Master, 2026-08-22
