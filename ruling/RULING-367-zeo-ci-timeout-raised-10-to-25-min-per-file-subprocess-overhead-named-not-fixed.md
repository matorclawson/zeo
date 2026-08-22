---
ruling: "367"
title: "zeo CI's per-file commit-check loop genuinely, reproducibly exceeded its own 10-minute
  timeout THREE times on the same PR (74 changed files, one uv tool run subprocess per file)
  -- not a runner fluke. [TWICE-AMENDED 2026-08-22: the first amendment (on Sparring's own
  catch) wrongly reduced this to 'two genuine timeouts' -- both Sparring's first review and
  Master's own follow-up check had read only the LATEST ATTEMPT of run 32592291086 via plain
  `gh run view` (no --attempt flag), which silently hides earlier attempts. `gh run view
  32592291086 --attempt 1` (independently confirmed by Sparring's second review, then by
  Master via the raw GitHub API) shows a genuine 10m15s timeout under that same run ID --
  Master's later `gh run rerun` created Attempt #2 of the SAME run, which is the 13s
  manually-cancelled run both reviews saw and mistook for the whole story. Real count: 3
  genuine timeouts (10m11s / 10m17s / 10m15s, three distinct head SHAs) plus one
  manually-cancelled RETRY ATTEMPT of the third run, not a fourth independent run. See s0.]
  timeout-minutes raised 10 -> 25 as an immediate, cheap unblock -- stronger, not weaker, on
  the true 3-timeout count. The real inefficiency (a fresh Python/zeo-corpus-reload subprocess
  per changed file, rather than one process checking all changed files) is named as a real
  follow-up, NOT fixed here -- this ruling buys headroom, it does not address the root cause."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "PR #27 (rodriveracom/org-zeroemployeeorg) blocked on CI: 3 genuine timeouts
  (runs 32591743888 at 10m11s, 32592152386 at 10m17s, and 32592291086 ATTEMPT 1 at 10m15s --
  all three annotated 'The job has exceeded the maximum execution time of 10m0s'), the third
  of which Master then manually re-ran (creating Attempt 2 of the SAME run, 13s, cancelled by
  Master) and misread -- via plain `gh run view` with no --attempt flag -- as the whole story
  for that run ID, in two separate drafts of this ruling before the real Attempt 1 timeout was
  found. While Master was waiting to merge a legitimately large, already-Sparring-approved
  catch-up commit."
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
conformance: "(1) confirmed via gh run view --attempt 1/2 and the raw GitHub API
  (repos/.../actions/runs/32592291086/attempts/{1,2}) that all 3 runs genuinely timed out:
  32591743888 (10m11s), 32592152386 (10m17s), and 32592291086's Attempt 1 (10m15s) -- all
  three carrying the identical 'exceeded the maximum execution time of 10m0s' annotation.
  [TWICE-AMENDED 2026-08-22: an intermediate draft of this clause wrongly said only 2 of 3
  timed out, because both Sparring's first review and Master's own follow-up check read
  32592291086 via plain `gh run view` (no --attempt flag) -- which shows only the LATEST
  attempt -- and so both independently saw only Attempt 2 (Master's own 13s manual-cancel
  rerun) and mistook it for that run's entire history. Sparring's SECOND review caught this
  by checking --attempt explicitly; Master independently re-verified via the raw API (attempt
  1: cancelled/completed at 18:57:46Z-ish per job timing, attempt 2: cancelled/completed
  starting 19:10:35Z) before writing this second correction -- not taken on Sparring's word
  alone, same discipline as the first correction, which is exactly what caught that the FIRST
  correction was itself wrong.] 3 genuine timeouts, plus the ~7-minute local observation in
  (2), is strong, honest evidence the workload genuinely and repeatedly exceeds 10 minutes.
  (2) confirmed the real diff range (git diff --name-only --diff-filter=ACM <base>...<head>
  -- | grep sow/ruling) is 74 files, consistent with a per-file uv tool run subprocess loop
  (zeo.yml step 'Per-file commit-check') plausibly exceeding 10 minutes on a shared GitHub
  Actions runner, given the same check took ~7 minutes locally on this session's own machine
  for a near-identical file count. (3) timeout-minutes raised to 25 -- generous headroom over
  the observed ~10+ minute real cost, not a minimal bump, since this class of large catch-up
  PR (rare but real, as this session itself produced one) should not need a second ruling
  next time it recurs."
check: "PR #27's zeo CI check completes with a real conclusion (success or failure), not
  cancelled-on-timeout, after this ruling's commit is included in the PR; `gh run view <id>
  --attempt <n>` (not the bare, latest-attempt-only form) is the correct verification command
  for any future reader checking a run that may have been re-triggered"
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

# RULING-367 — the CI timeout was real, three times, not a fluke; raised with headroom, root cause named not fixed

## 0 — what happened, including two rounds of this ruling's own self-correction, both real, both worth reading

PR #27's `zeo` CI check genuinely timed out three times: `32591743888` (10m11s),
`32592152386` (10m17s), and `32592291086`'s own **Attempt 1** (10m15s) — all three cancelled
with the identical GitHub Actions annotation *"The job has exceeded the maximum execution time
of 10m0s."* Not a flaky test, not a real `zeo --commit-check` rejection (no such output ever
appeared in any of the three — the job never got far enough to print one).

**This ruling went through two rounds of correction, and both are worth reading in full,
because the second correction is not "back to the original claim" — it identifies the actual
mechanism that fooled two independent reviewers the same way.**

*Round 1:* the first draft correctly identified `32592291086` as a timeout, but Master had, in
the course of investigating, also manually run `gh run rerun` on that already-cancelled run
(to see whether a retry would clear on its own) and then `gh run cancel` on the resulting retry
(on realizing a fixed 10-minute cap would very likely fail the same way again regardless).
Sparring's first review checked `32592291086` via a plain `gh run view <id>` — which, with no
`--attempt` flag, shows **only the most recent attempt** — and correctly found that the most
recent attempt was Master's own 13-second manual cancellation, not a timeout. Sparring reported
this as a real defect; Master independently re-ran the same plain `gh run view <id>` command,
saw the identical output, and — without realizing a *second* attempt existed under that same
run ID — agreed the "third timeout" claim was false and rewrote the ruling to say 2 genuine
timeouts. **This first correction was itself wrong**, in a way neither seat caught, because
both used the same tool invocation that hides earlier attempts.

*Round 2:* Sparring's second review (re-checking the corrected ruling) used `gh run view <id>
--attempt 1` explicitly, and found the real Attempt 1 of `32592291086` — a genuine 10m15s
timeout, distinct from the Attempt 2 (the manual cancel) both prior checks had seen. Master
independently re-verified this via the raw GitHub API
(`repos/.../actions/runs/32592291086/attempts/1` and `/attempts/2`) before writing this second
correction, confirming both attempts' real conclusions directly rather than trusting Sparring's
report alone — the same discipline applied to the first correction, which is exactly what
surfaced that the first correction needed a correction.

**The real, load-bearing lesson, stated plainly rather than buried in the count**: `gh run
view <run-id>` alone is not sufficient to establish a run's outcome once that run has been
re-triggered — it silently shows only the latest attempt. Any future check of a GitHub Actions
run that might have been rerun should use `--attempt <n>` (or the raw API) to see every
attempt, not just the most recent. Two independent reviewers, using the corpus's own two-account
mechanism specifically to catch each other's errors, both made this exact same tool-usage
mistake on the same run — worth naming as a real gap in this session's own verification habits,
not just in the CI numbers.

Three genuine timeouts, plus the ~7-minute local observation in §1, is strong, honest evidence
the workload genuinely and repeatedly exceeds 10 minutes — stronger than either corrected draft
in between.

## 1 — RULED: the real cause is workload size against a fixed-cost-per-file loop, not a bug in what's being checked

`.github/workflows/zeo.yml`'s "Per-file commit-check" step runs `uv tool run --from
zero-employee zeo --commit-check "$f"` once per changed `sow/`/`ruling/` file in the PR's diff
range. This PR's diff range against its base (`git diff --name-only --diff-filter=ACM
2500053...1336784`, the head at the time of the third timeout) is 74 files — a legitimately
large, one-time catch-up commit (RULING-366), not a normal day's PR size. (The 3 timeouts ran
against 3 different head SHAs as the branch accumulated commits — `bce0e51`, `6a93e31`,
`1336784` — so "the same diff range" in the loose sense of "the same large batch of changed
files," not three runs against byte-identical trees; noted for precision, it does not change
the file-count conclusion.) Each invocation is a fresh subprocess: Python startup, `zeo`'s own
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

## 4 — a note on how BOTH corrections to this ruling came to be filed, and what actually went wrong

Sparring's first review caught a real problem (Master's first draft treated a manual
cancellation as a third timeout) using a tool invocation that itself only showed part of the
truth. Master's own follow-up used the identical invocation and reached the identical
incomplete conclusion — an independent check that happened to share the same blind spot is not
really independent verification of the specific fact it missed, even though the re-derivation
discipline (not simply trusting a prior report) was followed correctly in form. Sparring's
**second** review is what actually closed the gap, by using `--attempt` explicitly rather than
re-running the same bare command a second time. Master's own final re-verification used the raw
API directly (bypassing `gh run view` entirely) specifically because the CLI's own default
behavior had now demonstrably misled two independent checks.

This is worth stating plainly rather than filing away as "Sparring caught another error,"
because the more precise lesson is different: **the same verification command, run twice by
two different seats, produced the same wrong answer both times** — proof that "re-verify
independently" is not automatically sufficient if both checks use the same blind tool. The
fix that actually worked was a different, more thorough command (`--attempt`, then the raw
API), not simply a second pair of eyes on the same output. This is the third time in three
consecutive rulings (RULING-365, RULING-366, now RULING-367 across two of its own rounds) that
this session's real-time review process caught a real, checkable error before merge — and this
one is a sharper example than the others, because it shows verification itself can fail
identically twice before the actual gap is found.

## CHANNEL AUDIT

Verified directly: `gh run view <id> --attempt 1` and `--attempt 2` on `32592291086`, plus the
raw GitHub API (`repos/rodriveracom/org-zeroemployeeorg/actions/runs/32592291086/attempts/1`
and `/attempts/2`) — Attempt 1: genuine timeout, 10m15s, identical annotation to the other two
runs; Attempt 2: Master's manual cancellation, 13s. `gh run view` (no `--attempt` flag) on
`32591743888` and `32592152386` — both genuine timeouts, unambiguous, single-attempt runs, no
correction needed on those two. `gh run list --branch` to confirm exactly 3 run IDs existed on
this branch. The real PR diff range file count via `git diff --diff-filter=ACM
<base>...<head>`, not assumed from the PR's own file-count field. Filed in the ruling chain,
not chat.

— GOVERNANCE Master, 2026-08-22
