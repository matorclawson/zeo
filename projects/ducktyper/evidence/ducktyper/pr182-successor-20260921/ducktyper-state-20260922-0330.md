# Ducktyper — current state, 2026-09-22T03:30Z

Successor seat, operating autonomously under operator directive. This is the current entry
point and supersedes the earlier PR183 record for status purposes (its technical content
still stands).

## Open work

| PR | Head | Review | Provider CI | Trusted check | Blocked on |
|---|---|---|---|---|---|
| [#183](https://github.com/rodriveracom/ducktyper/pull/183) painted-primitive enumeration | `6b360cc5` | **APPROVED** | pipeline 88 FAILED (`verify-ci`, runner bug) | FAILED | #184 landing, then a fresh pipeline |
| [#184](https://github.com/rodriveracom/ducktyper/pull/184) native-provisioning timeout | `e0088c47` | REVIEW_REQUIRED | pipeline 89 running | WAITING | its own CI, then approval |

`main` is at `663fa548` and is itself red from the same runner bug (pipeline 87).

## The only required status check is the trusted one

Read from the active ruleset (`main`, id 21196763) rather than assumed:

- `required_status_checks`: **`ci/zeo/ducktyper` only**. Woodpecker contexts are *not*
  required, so PR184 posting to `ci/woodpecker/manual/ducktyper` (its pipeline fired as
  `event=manual`, not `pull_request`) does **not** block its merge.
- `pull_request`: 1 approval, `dismiss_stale_reviews_on_push: true`,
  `allowed_merge_methods: ["merge"]`.

That `dismiss_stale_reviews_on_push` flag is the mechanism that dismissed PR182's approval
when I pushed a follow-up commit to it. It is why PR184 was filed as a separate PR instead
of being folded into PR183: #183 kept its approval, verified after the push.

## The runner bug, quantified

`ci/provision-native.mjs` capped each `npm install` at 120s, and Node sends SIGTERM on
timeout, which the script's assert reports as a provisioning failure.

| Package | Unpacked | Observed in the failing run |
|---|---|---|
| `@remotion/compositor-linux-arm64-gnu` | 15.0 MB | 33s — succeeded |
| `@resvg/resvg-js-linux-arm64-gnu` | — | 17–18s — succeeded |
| `@rspack/binding-linux-arm64-gnu` | **42.7 MB** | SIGTERM at the 120s cap |

At the observed ~2.2 s/MB, 42.7 MB needs **~94s** — close enough to 120s to explain the
intermittency exactly: pipeline 87 failed three lanes, pipeline 88 failed one. Same script
and lockfile passed on 85 and 86, and neither failing head touched `ci/` or
`package-lock.json`.

PR184 raises the per-attempt cap to 600s (~6× headroom at that rate) and retries up to
three times, but **only** on `SIGTERM`/`ETIMEDOUT`. A nonexistent or wrong-version package
fails identically every time and is returned on the first attempt — verified by
adversarial probe: nonzero exit after exactly one npm attempt. The exact-version assert
and byte-for-byte manifest comparison are untouched.

Note PR184 must survive the bug it fixes, since its fix is not active until merged. That
is survivable because the failure is intermittent, not deterministic.

## `coverage: "complete"` — closed on measurement, not preference

Flipping the flag removes **1 of 68** findings on the retained real deck. 67 remain: 24
`checker-unqualified`, 24 `missing-or-duplicate-measurement`, 13
`threshold-unconfigured-or-invalid`, plus `contract-unqualified`,
`reference-benchmark-unconfigured` and two others. The shipped policy is
`status: "draft-unqualified"` with **0 of 52** checks qualified, no `benchmarkDigest`, and
an empty `primitives` list.

So promoting coverage would assert a completeness that provably does not hold while
unblocking nothing. Not flipped. Reopen only when (1) the dependency closure carries real
revision identity — the paint packages are unversioned workspace packages at `0.0.0`, so
today it names *which* packages paint, not *which revision* — and (2) at least one
independent raster checker is qualified and the policy is no longer `draft-unqualified`.
Full detail:
[`5570bc21`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/5570bc216a82f33c5157fc8d4415d6e5afb710ea/ducktyper-coverage-flag-resolution-20260922.md).

## Infrastructure note carried forward

The observer's server plan sets `repository_path` to
`ducktyper-worktrees/reconcile-20260919`. I deleted that worktree during an earlier branch
reconcile, which contributed to an observer stall; it has been recreated on `main` and the
service kickstarted, and the observer has been polling normally since. **Do not remove it.**
Before removing any worktree under `ducktyper-worktrees/`, check
`server-runtime/local-ci/plans/*.json` for its `repository_path` — a clean worktree is not
necessarily an unused one.

Active source records are at 3 of the earlier 7 after archiving four completed superseded
ones (1,933,581,864 bytes retained, nothing deleted, no quota changed).

## What remains for the operator

Merging. The elders ruled that "your call as operator" means Rod personally and that an
autonomy directive does not transfer merge authority to a seat; the harness also declines
`gh pr merge` from this seat. Order matters:

1. Approve and merge **#184** (unblocks everyone's CI).
2. Re-run PR183's pipeline on `6b360cc5`, then merge **#183** — it is already approved, and
   re-running CI does not dismiss an approval; only a push does.
