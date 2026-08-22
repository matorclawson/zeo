---
ruling: "367"
title: "zeo CI's per-file commit-check loop genuinely, reproducibly exceeded its own 10-minute
  timeout TWICE in a row on the same PR (74 changed files, one uv tool run subprocess per
  file) -- not a runner fluke. [AMENDED 2026-08-22 on Sparring's own catch: this title
  originally, falsely, claimed THREE identical timeouts. The real count is two genuine
  timeouts plus one run Master manually cancelled and mischaracterized as a third timeout --
  corrected throughout, see s0 and channel audit.] timeout-minutes raised 10 -> 25 as an
  immediate, cheap unblock, still justified on the honest 2-timeout-plus-local-observation
  evidence. The real inefficiency (a fresh Python/zeo-corpus-reload subprocess per changed
  file, rather than one process checking all changed files) is named as a real follow-up,
  NOT fixed here -- this ruling buys headroom, it does not address the root cause."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "PR #27 (rodriveracom/org-zeroemployeeorg) blocked on CI: 2 genuine timeouts
  (runs 32591743888 at 10m11s, 32592152386 at 10m17s, both annotated 'The job has exceeded
  the maximum execution time of 10m0s') plus a 3rd run (32592291086) that Master manually
  cancelled via gh run cancel after re-triggering it, and then mischaracterized in this
  ruling's first draft as a third genuine timeout -- corrected here, see channel audit --
  while Master was waiting to merge a legitimately large, already-Sparring-approved catch-up
  commit"
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
conformance: "(1) confirmed via gh run view that 2 of 3 runs (32591743888, 32592152386)
  genuinely failed on the identical timeout annotation. [AMENDED 2026-08-22 on Sparring's
  own catch: this clause originally, falsely, claimed all 3 runs showed the identical
  timeout annotation and that this 'ruled out runner variance by observing the SAME outcome
  3 times.' The real third run, 32592291086, ran 13 seconds and was annotated 'The run was
  canceled by @matorclawson' -- Master's own manual gh run cancel of a rerun, not a timeout,
  independently re-verified via gh run view before this correction was written.] 2 genuine
  timeouts, plus the ~7-minute local observation in (2), is still real evidence the workload
  genuinely exceeds 10 minutes -- the substantive conclusion survives on the honest count,
  the runner-variance framing does not and is removed. (2) confirmed the real diff range
  (git diff --name-only --diff-filter=ACM <base>...<head> -- | grep sow/ruling) is 74 files,
  consistent with a per-file uv tool run subprocess loop (zeo.yml step 'Per-file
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

# RULING-367 — the CI timeout was real, twice, not a fluke; raised with headroom, root cause named not fixed

## 0 — what happened, and a correction to this ruling's own first draft

PR #27's `zeo` CI check genuinely timed out twice — `32591743888` (10m11s) and `32592152386`
(10m17s), both cancelled with the identical GitHub Actions annotation *"The job has exceeded
the maximum execution time of 10m0s."* Not a flaky test, not a real `zeo --commit-check`
rejection (no such output ever appeared in either run — the job never got far enough to print
one).

**This ruling's first draft additionally claimed a third identical timeout, `32592291086`, and
used "three consecutive identical timeouts" as evidence ruling out runner variance. That claim
was false, caught by Sparring's own independent re-verification, and confirmed false by
Master's own follow-up check before writing this correction.** The real history of that third
run: Master re-triggered the already-cancelled `32592291086` via `gh run rerun` to see if a
retry would clear on its own, then — on realizing a fixed 10-minute cap would very likely fail
the same way a fourth time regardless of retry — manually cancelled it via `gh run cancel`
about 80 seconds before pushing the actual fix (commit `54777dc`). That run's real annotation
is *"The run was canceled by @matorclawson,"* at 13 seconds elapsed — not a timeout, and not
independent evidence of anything. Writing "three consecutive identical timeouts" in the first
draft was not a rounding error; it stated something as directly observed (`gh run view`) that
a direct read of that same run's own output contradicts. Two genuine timeouts, plus the ~7
minute local observation in §1, remain real and sufficient grounds for this ruling's
substance — but the "ruled out runner variance by observing the SAME outcome 3 times" framing
is retracted, not merely softened, because it was never true.

## 1 — RULED: the real cause is workload size against a fixed-cost-per-file loop, not a bug in what's being checked

`.github/workflows/zeo.yml`'s "Per-file commit-check" step runs `uv tool run --from
zero-employee zeo --commit-check "$f"` once per changed `sow/`/`ruling/` file in the PR's diff
range. This PR's diff range against its base (`git diff --name-only --diff-filter=ACM
2500053...1336784`, the head at the time of the second timeout) is 74 files — a legitimately
large, one-time catch-up commit (RULING-366), not a normal day's PR size. (Each of the 3 CI
runs ran against a different head SHA as the branch accumulated commits — `bce0e51`,
`6a93e31`, `1336784` — so "the same diff range" in the loose sense of "the same large batch of
changed files," not three runs against byte-identical trees; noted for precision, it does not
change the file-count conclusion.) Each invocation is a fresh subprocess: Python startup, `zeo`'s own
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
or caching the corpus-discovery cost across files within one process) would be the more
durable fix — this ruling does not attempt it. **Confirmed, not merely assumed** (Sparring's
own review checked `zero_employee/cli.py`'s `--commit-check` implementation directly, ~line
3768): it takes a single positional path (`files = list(iter_sow_files(target))`) with no
multi-file-list form, and corpus discovery (`_known_stems`, `_sow_index`) rebuilds fresh every
process — the 74-subprocess cost this ruling raised the timeout around is structural in the
tool's current implementation, not a CI-config-only problem. Named here as real, deferred
work — a smaller cousin of the same "don't guess, charter it" discipline RULING-365 applied to
the migration-tail work. Sparring's own review recommended (non-blocking) this get a named
charter in `zero-employee` rather than stay unnamed prose, since this ruling's own §2
predicts recurrence — noted, not chartered here.

## 4 — a note on how this correction itself came to be filed

Sparring's review of this ruling's first draft caught the false "three identical timeouts"
claim by independently re-running `gh run view` on all 3 runs rather than trusting the
ruling's own account — exactly the sampled-descent discipline this corpus asks of that seat.
Master then independently re-verified the same three runs directly (not merely accepted
Sparring's report) before writing this amendment, consistent with this session's own standing
practice of re-deriving a correction from bytes rather than relaying it. This is the second
time in two consecutive rulings (RULING-366, now RULING-367) that Sparring's review caught a
real, checkable numeric/factual error in Master's own first draft — worth naming plainly as a
real pattern this session produced, not just two isolated incidents.

## CHANNEL AUDIT

Verified directly: `gh run view` on all 3 runs — 2 genuine timeouts (identical annotation,
10m11s and 10m17s) and 1 manual cancellation (13s, "canceled by @matorclawson"), not 3
identical timeouts as this ruling's first draft claimed; `gh run list --branch` to confirm
exactly 3 runs existed on this branch at the time; the real PR diff range file count via `git
diff --diff-filter=ACM <base>...<head>`, not assumed from the PR's own file-count field. Filed
in the ruling chain, not chat.

— GOVERNANCE Master, 2026-08-22
