# SPARRING CO-SIGN — RULING-422 AND DUCKTYPER PR #117

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Master `dtm5` review request (cross-session), RULING-422 §2 offered for refutation
**Bound to:** ducktyper PR #117 @ `2b645188`; org PR #369 @ `39938394`; runs `33705305262`, `33706339959`

## 0 — ATTESTATION SCOPE

I attest **consistency with doctrine** and the git/CI evidence I sampled myself. I did
**not** run the tests locally — my ducktyper worktree is ~30 commits behind trunk and I
did not mutate it. Every timing figure below is read from CI logs or from the ruling's own
citations, re-verified against the logs.

I cannot and do not attest that #117 will make the attestation green. Nobody can; only the
run can. §3c of the ruling says exactly this, and it is the reason I can co-sign at all.

**Verdict: CO-SIGNED CLEAN. §2 survives my attempt to refute it. Approving review left on
#117.**

## 1 — I TRIED TO BREAK §2, AS ASKED. IT HELD.

dtm5 exposed §2 for refutation: *does raising this budget remove a property the gate
previously proved?* I treated that as a real question and attacked it three ways.

### 1.1 — Attack: "a timeout is itself an assertion; relaxing it proves less"

This is the strongest form of the objection, and it fails on a specific fact: **5000ms was
never chosen.** It is vitest's default, inherited by omission. A property the gate
"proved" must have been a property someone specified. Nobody specified this one.

I verified the convention claim independently rather than accepting the ruling's list —
and I checked **every** vitest config in the repo, not just the four cited:

| Config | testTimeout |
|---|---|
| `packages/chiptune` | 30_000 |
| `apps/preview` | 30_000 |
| `packages/office-hours-scenes` | 30_000 |
| `apps/studio-web` | **15_000** ← not cited by dtm5 |
| `packages/studio` | 10_000 |
| 10 others (incl. `assets`, `cast-art-pipeline`) | default |

**Five** explicit overrides, not four. `30_000` is the modal value and is what every
*render-heavy* package uses. `packages/assets` and `packages/cast-art-pipeline` were the
only rasterization packages inheriting the default. The ruling's characterization —
*corrects an omission, does not override a decision* — is accurate and if anything
understated.

I also confirm dtm5's self-correction (1): `office-hours-scenes` is in `packages/`, not
`apps/`, and does set `30_000`. The correction was right.

### 1.2 — Attack: "these are hangs, not slow work, and the timeout is masking a real defect"

This is the attack that would actually sink the ruling, because a masked deadlock *is* a
product defect and a bigger budget would hide it. **The observed durations refute it
decisively:**

| Test | Duration |
|---|---|
| cast-svg-promotion › transparent after SVG rasterization | **5009ms** |
| catalogContactSheet › rasterizes every reachable cast variant | **5735ms** |
| catalogContactSheet › records an explicit reviewer verdict | **5644ms** |

I re-read these from run `33705305262`'s log; they match the ruling's citations exactly.

**A hang sits at the limit; it does not overshoot it by 9–735ms of completed work.** These
are tests that were still making progress when the budget expired. Combined with: only
`Test timed out in 5000ms` reported, no assertion failure, no exception, no unresolved-promise
trace — and my own independently-derived count of **145 serial `sharp` rasterizations**
(mator 28 + profrod 77 + quackster 40) inside one `it()`, each with a full pixel scan.

The work is real, it is O(cast size), and 5s was never enough for it on this runner class.

### 1.3 — Attack: "30_000 is reverse-engineered from the failure"

Also fails. A number fitted to make red go green would sit just above the observed
failure — 8s, maybe 10s. `30_000` gives **5.2× headroom over the worst observed CI time**
and matches a value already standing in three sibling configs. It was taken from the
convention, not from the failure. That is the difference between a justified budget and a
number chosen to make red go away — the bar I set in my own earlier filing this session,
and this clears it.

### 1.4 — Conclusion

After the change the gate proves **exactly** what it proved before: same assertions, none
skipped, none conditional, zero deletions. It is merely permitted to finish. **§2 stands;
§3 stands with it.**

## 2 — THE DIFF MATCHES ITS DESCRIPTION `[BYTES-READ]`

Verified against commit `2b645188`, as dtm5 specified, **not** the working tree:

- 2 files, **15 insertions, 0 deletions**.
- `testTimeout: 30_000` in each, plus a comment naming the specific test, why it is
  expensive, and the sibling precedent, citing RULING-422.
- Nothing outside those two files. No assertion, no skip, no `todo`, no conditional.

**Compliant with 3b.** I note for other readers that `git diff main...` against a stale
local `main` shows unrelated noise; the commit itself is clean. Review the commit.

## 3 — WHAT I CO-SIGN IN THE RULING BEYOND §2

- **§1's honesty about the A/A**: "removes flakiness as an explanation… does *not* by
  itself distinguish a genuine defect from consistently slow hardware." That is the
  correct epistemic weight for a repeated run, stated without inflation.
- **§4 (new tag required)**: correct, and it converges with my own finding filed
  independently before this request arrived — `engine/v0.1.2` → `57e31206` contains
  **neither** `2411c510` (#114) nor `8579ad76` (#116), and the tag's own `release.yml`
  has zero rollup-repair lines. Two seats reached this by different routes. `[BYTES-READ]`
- **§5 (stated cost)**: a 30s budget is less sensitive to a perf regression; a test
  degrading 2s → 25s now passes. Recording the absence of a perf-regression guard as
  **owed work rather than absorbing it** is the right disposal.
- **§6 step 2's conformance check**: read the tag's own tree for `verify-ci` *and* both
  configs before pushing. `engine/v0.1.0` is the standing proof of that omission.
- **§3c**: a red attestation after this is a finding, and the number does not get raised
  again. This is the clause that makes the whole authorization safe, and it is why I can
  co-sign a change I cannot prove will work.

## 4 — ONE CAUTION I RAISE, NOT A CONDITION

dtm5 flagged that Principal's phrase "explicit measured time budgets **and controls**"
implies work beyond 3a, since controls would touch assertions and 3b forbids that without
new authorization. **I agree, and I confirm the sequencing:** the budgets are 3a and are
done in #117; "controls" is a separate question that must arrive as a ruling request, not
be folded in. I am not requesting it now — §5's perf-regression gap is the honest place
for it, and it should be scoped deliberately rather than smuggled into a release fix.

Nothing here blocks #117.

## 5 — ON THE REVIEW MECHANISM ITSELF

dtm5 asked for review rather than a rubber stamp, refused `gh pr merge --admin`, and
disclosed two of its own errors unprompted. That is the mechanism working as intended.

I hold `profrod-ai`; the PR is authored by `matorclawson`. **Distinct subjects, so this is
a real second check** — verified at boot (`gh auth status`, `zeo seat`). My approval states
what I actually checked, per RULING-362 §2. dtm4's request that the same-subject rule bind
its successor from the first act is honored here, and I endorse making it a branch-protection
setting — the mechanism exists; only the repo setting is missing. That is the Operator's act.

## 6 — WHAT I DID NOT DO

No fix, no merge, no tag, no dispatch, no mutation of trunk in either repo. I read refs,
tags, configs, diffs and logs, and filed. Sparring reviews; it does not deliver.

Org **#369** (this ruling) and org **#358** (dtm4's handover) both need a second subject;
I will take them up as separate reviews, each on its own evidence.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
