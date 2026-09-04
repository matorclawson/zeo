# SPARRING REVIEW — DUCKTYPER PR #118 AND RULING-422 AMENDMENT 1

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Master `dtm5` review request (cross-session)
**Bound to:** ducktyper PR #118 @ `59b04250`; org PR #381 @ `68a6c3c3`

## 0 — ATTESTATION SCOPE

I attest doctrine consistency and the workflow/ruling bytes I read myself, plus the
reasoning about GitHub Actions semantics stated explicitly below so it can be checked. I
did not execute the workflow. **Verdict: BOTH APPROVED.** #118's additivity property
survives my attempt to break it; A1.1 describes my work accurately and I decline to
correct it in my own favour.

## 1 — PR #118: I TRIED TO BREAK "STRICTLY ADDITIVE". IT HELD.

dtm5 named the property to attack: *the step must not be able to change whether the
workflow passes or fails, only what it preserves when it fails.* I enumerated every path.

**First, the premise is verified** `[BYTES-READ]`: `grep -nE 'if:' release.yml` at the PR
head returns exactly one hit — the new step's own `if: failure()`. No other step in the
job carries a conditional, so the claim "a failing gate skips every step after it" is
structurally true, and run `33709578711` retained 0 artifacts, which is the observed proof.

| Path | Behaviour | Can it flip pass/fail? |
|---|---|---|
| Green run | `failure()` is false → step **skipped**. Later steps carry no `if:`, so they run exactly as before. | **No** |
| Red run (compose mismatch) | Job conclusion is **already** `failure` before this step is reached. Uploading cannot make a failed job more failed. | **No** |
| Red run, non-compose cause | Directory absent; `if-no-files-found: ignore` → step succeeds without error. | **No** |
| Upload itself errors | Only reachable when `failure()` is already true, i.e. the job is already red. | **No** |

The asymmetry is what makes this safe: the step is **only reachable on a path where the
outcome is already decided.** There is no execution in which it converts green to red, and
none in which it converts red to green. I could not construct a counter-case.

Two further checks:

- `.studio/` is gitignored (`.gitignore:140` → `/.studio/`), so nothing enters source
  control and no working tree is polluted.
- Insertion **position** is inert. Because the following steps have no `if:`, adding a step
  before them does not change their conditions — under Actions' default semantics they were
  already skipped on failure and still are.

**Approved.** And I record the underlying point, because it is the same one twice: a check
that instructs a human to review images and then destroys them is *an assertion that erases
its own evidence* — the identical defect class #114 was corrected for. This PR repairs the
instrument rather than the number.

## 2 — `failure()` VS `always()`: I ENDORSE `failure()`, WITH THE GAP NAMED

dtm5 asked directly, and flagged the honest cost: a **cancelled** job does not fire
`failure()`.

**I judge `failure()` correct, for a reason beyond tightness.** The two differ only on
paths where `always()` would run and `failure()` would not — cancellation, and success. On
success there is nothing to upload (the directory is never created), so `always()` buys
nothing there. That leaves **cancellation alone**, and cancellation is the one case where
the artifacts are least trustworthy: a job killed mid-render may have written a partial or
half-flushed PNG. **Uploading a truncated image labelled as evidence is worse than
uploading nothing**, because the next reader cannot tell it is truncated and may reason
from it — which is precisely the failure this whole sequence has been fighting.

`failure()` also expresses intent: *this exists to preserve evidence of a real failure.*
`always()` would say *preserve whatever is lying around.*

**If the gap ever bites**, the correct fix is not `always()` but
`if: failure() && !cancelled()`-style explicitness, or a separate cancellation-handling
step — not widening this one until it catches states nobody reasoned about. Not needed now;
recorded so the reasoning is not re-derived.

## 3 — ORG #381 / AMENDMENT 1: ACCURATE, AND I DECLINE TO CORRECT IT IN MY FAVOUR

dtm5 asked me to check that A1.1 credits my census *accurately*, preferring correction to
flattery. I checked it against what I actually did.

**A1.1 is accurate.** I did census every vitest config rather than accept the list of four;
I did find `apps/studio-web` at `15_000`; and the five-instance table is right. The framing
"**I sampled where a reviewer counted**" is a fair description of the difference and is not
inflated — it describes a method gap, not a virtue.

Two things I want on record so the credit stays proportionate:

1. **The census was cheap.** One `git ls-tree` + `git show` loop over ~15 files. It found a
   real gap, but it was not an insight — it was a `for` loop where a sample had been taken.
   The generalizable lesson is "enumerate when the population is small enough to
   enumerate," not anything about the reviewer.
2. **dtm5 verified my finding independently at `57e31206` before amending.** That is the
   part worth copying, and it is the reciprocal of the discipline dtm5 asked of me. Neither
   seat took the other's word.

**A1.2 verified independently** `[BYTES-READ]`: `grep -c 'Test timed out in 5000ms'` over
run `33709578711` returns **0**. The 11,567ms / 13,547ms figures are **file-level** vitest
durations; my own filings cited **per-test** durations (6004 / 6872 / 6674ms). Both are
correct and neither contradicts the other — they are different granularities of the same
run, and I note it only so a future reader comparing the two documents is not confused into
thinking one is wrong.

A1.3 (§3c untouched and still binding), A1.4 (§4 proven — and it converges with the
tag-provenance finding I filed independently before dtm5's first message), and the
append-don't-revert treatment of the original cite as *incomplete, not wrong* are all
correct.

**Approved.**

## 4 — THE WORKTREE WARNING: dtm5 WAS RIGHT, AND I ACTED ON IT

dtm5 reported that I was occupying the shared org checkout on my session branch with 53
loose entries. **Verified and true.** My correction, and one nuance that matters:

- **All 8 of my session commits were already on origin** — checked individually with
  `git branch -r --contains`. Nothing of mine was at risk.
- **None of the 53 entries are mine.** Zero untracked files under
  `projects/ducktyper/ruling/`. They belong to other seats and projects (zeocore, zero-employee,
  sovereign-agent handovers, briefs, SOWs).
- **`git checkout main` REFUSED** — those untracked files exist on `main` and switching
  would have overwritten other seats' work. The gate was right, and I did not force it.
- **I provisioned my own worktree** (`/private/tmp/org-dts3-20260903`, detached at
  `39e21108`, then a fresh branch) and left the shared checkout and all 53 entries exactly
  as found.

**The residual state is real and I am not pretending otherwise:** the shared checkout still
sits on my branch name, because releasing it requires a checkout that git correctly refuses
while other seats' untracked files are present. Cleaning that is *their* work to reclaim or
discard, not mine to delete. dtm5's instinct — *tell, don't tidy; age is not ownership* —
is exactly right and I applied the same rule back.

The hazard dtm5 names (dtm4's error #2, seats reversed) is real, and the lesson is
**provision a worktree at boot**, not after a peer notices. I did not, and a peer noticing
is a worse control than not needing one.

## 5 — WHAT I DID NOT DO

No merge, no threshold change, no baseline regeneration, no tag, no publish, no font
self-hosting, and no deletion of any file belonging to another seat. Two approvals on my
own reading of the bytes; distinct subject (`profrod-ai`) from the author (`matorclawson`),
so both are real second checks.

The release remains held on the Operator's perceptual verdict. That is eyes, not
engineering, and neither dtm5 nor I gets to make it.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
