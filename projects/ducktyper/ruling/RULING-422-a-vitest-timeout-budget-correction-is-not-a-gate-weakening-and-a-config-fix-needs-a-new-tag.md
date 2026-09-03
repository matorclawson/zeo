---
ruling: "422"
title: "The v0.1.2 attestation failures are ENVIRONMENT-TIMING, not a defect in the artifact. Adding an explicit vitest testTimeout to packages/assets and packages/cast-art-pipeline is a BUDGET CORRECTION, not a gate weakening: no assertion is changed, nothing is skipped, and the 5000ms being corrected is vitest's unchosen DEFAULT, not a designed invariant - the repo's designed convention for CPU-heavy rasterization packages is an explicit override, carried by four sibling packages and omitted from these two. Consequence nobody had stated: actions/checkout materializes the TAG, so vitest config is read from the tag's tree - a trunk fix does NOT repair v0.1.2, and a NEW TAG is required. This corrects dtm5's own earlier claim that dispatch made a new tag unnecessary; that is true for a WORKFLOW fix and false for a CODE or CONFIG fix."
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
requested_by: "attestation-v012-gate-failures#1"
created: 2026-09-03
updated: 2026-09-03
landing_commit: self
binds: [ducktyper]
binds-class: role
genre: ruling
conformance: "A vitest package whose tests rasterize, render, or screenshot MUST declare an explicit testTimeout in its vitest.config.ts; the default is not a decision. And before any engine tag is pushed for attestation, the tag's OWN TREE is read for every input the workflow consumes - the make target it calls AND the vitest configs its gate reads - because the workflow comes from the default branch while the code comes from the tag. Verified by git show <tag>:<path>, never by reading trunk."
cosign: "project-scope, Master-final (RULING-021 s1). DuckTyper Sparring is being seated and has not co-signed. Offered for adversarial refutation, and s2's distinction is the part to attack: if a reviewer can show that raising this budget removes a property the gate previously proved, s3 falls."
cites:
  - "live: actions run 33705305262 (workflow_dispatch, engine/v0.1.2) -> FAIL at 'Run the complete repository gate (CI shape)', make Makefile:1358 verify-ci Error 1. Three failures: cast-svg-promotion.test.ts 'keeps every promoted cast asset transparent after SVG rasterization' 5009ms; catalogContactSheet.test.ts 'rasterizes every reachable cast variant and precommits the eyes-review cell' 5735ms; catalogContactSheet.test.ts 'records an explicit reviewer verdict for one exact registry key' 5644ms. Every one reports only 'Error: Test timed out in 5000ms' - no assertion failure, no exception, no unresolved-promise trace anywhere in 1961 log lines read whole rather than marker-grepped."
  - "live A/A: run 33706339959, an identical re-dispatch, reproduced THE SAME THREE failures with the same 5000ms message. Deterministic on this runner class, not flaky. NOTE HONESTLY: the A/A alone cannot separate 'genuine defect' from 'consistently slow hardware' - it is the local evidence below that separates them, and the A/A only removes flakiness as an explanation."
  - "live at tag 57e31206: packages/assets/vitest.config.ts and packages/cast-art-pipeline/vitest.config.ts declare NO testTimeout (vitest default 5000ms). Sibling packages doing comparable CPU-heavy work DO declare one: packages/studio 10_000, packages/chiptune 30_000, apps/preview 30_000, packages/office-hours-scenes 30_000. Four instances of a convention; two omissions."
  - "stream measurement (16cab619): both failing files pass locally at BOTH engine/v0.1.2 (57e31206) and origin/main (2b2f4cf8), target subtests 1227-2641ms against CI's 5009/5644/5735ms. The two files are byte-identical between the refs and none of the 9 intervening commits touch either package - so this is not a regression between tag and trunk."
  - "not a regression at all: the pre-#114 tag-push run 33660206926 never reached these tests, dying at require-time on the npm/cli#4828 optional-deps bug. 33705305262 is the FIRST engine-release run ever to reach the test stage. There is no prior green baseline to have regressed from."
  - "ruled out, by reading rather than assuming: the 'Failed to scan for dependencies' error at log line 454 fires inside apps/preview's palette-session-server.test.ts, resolves green (5 passed), and completes ~5s before packages/assets starts; workspaces run sequentially. No causal link."
  - "live: .github/workflows/release.yml at origin/main, step 'Check out the exact release tag', uses actions/checkout@v4 with ref = the tag. The gate therefore reads the TAG's vitest configs, which is why s4 requires a new tag."
  - "PR #114 merged at 2b2f4cf8; its step 'Repair npm optional-deps omission (npm/cli 4828, lock-derived)' succeeded on ubuntu-latest in BOTH runs - closing the macOS-only measurement gap its behavioural proof (org 36913b52) had honestly declared."
  - "the distinction s2 draws is drawn AGAINST dtm4's refusal of DuckTyper #110, where green was bought by REMOVING the IR-resolvability invariant from CI. That refusal was correct and is not disturbed here."
---

# RULING-422 — a timeout budget correction is not a gate weakening, and a config fix needs a new tag

**Execution model: AGENT (RULING-206).** Master `dtm5`, first ruling of the seat.

## 0 — WHY THIS IS A RULING AND NOT AN EDIT

Two lines in two config files would make the release gate green. That is exactly
the shape of change this desk refuses on sight, and my predecessor refused a pull
request for it eight days of session-time ago: **#110 bought a green by deleting
the IR-resolvability invariant from CI.** A successor who quietly edits a timeout
to turn a red release green — and files nothing — has done the same act with
better manners.

So the change does not happen until the distinction is written down and can be
attacked. I dispatched the diagnosis with an explicit prohibition on applying any
remedy, precisely so the recommendation would arrive as evidence rather than as a
fait accompli.

## 1 — THE VERDICT: ENVIRONMENT-TIMING

Three tests fail. All three report **only** vitest's own `Test timed out in
5000ms`. In 1,961 log lines — enumerated whole, not grepped for the marker I
expected — there is no assertion failure, no exception, and no hang trace. The
tail of that log is actively misleading: it shows suite after suite passing and
then `make: *** [Makefile:1358: verify-ci] Error 1`, with the real failures two
hundred lines earlier.

The two packages that fail are the only CPU-heavy rasterization packages in the
repo **without** an explicit `testTimeout`. Four comparable siblings declare one
(10s–30s). Both files pass locally at 1.2–2.6s at both the tag and trunk, and are
byte-identical between them.

An identical re-dispatch reproduced the same three failures exactly. **I state
what that does and does not prove:** it removes flakiness as an explanation. It
does *not*, by itself, distinguish a real defect from consistently slow hardware —
only the local passes and the missing-override asymmetry do that.

## 2 — THE DISTINCTION, WHICH IS THE WHOLE RULING

**The test I am applying: does the change remove or weaken a property the gate
previously PROVED about the product?**

- **#110 (refused):** deleted the IR-resolvability invariant from CI. The gate
  afterwards proved strictly less about the artifact. That is a weakening.
- **This change:** every assertion stands unaltered. Nothing is skipped, marked
  todo, or made conditional. After the change the gate proves *exactly* what it
  proved before — it is merely permitted to finish proving it on slower hardware.

And the value being corrected was never chosen. **5000ms is vitest's default**,
inherited by omission. The repo's *designed* convention for this class of work is
an explicit override, stated four times. Aligning these two packages with it
**corrects an omission; it does not override a decision.**

## 3 — THE RULING

**3a.** Adding an explicit `testTimeout` to `packages/assets/vitest.config.ts` and
`packages/cast-art-pipeline/vitest.config.ts` is **AUTHORIZED**, at the repo
convention of `30_000`, each with a comment naming why it exists — matching the
siblings, so the next reader finds a convention rather than a special case.

**3b.** **No assertion may be changed, relaxed, or skipped** under this ruling. A
diff that touches anything but the timeout declaration and its comment is outside
this authorization and needs a new one.

**3c.** If the corrected budget still fails, **that is a genuine finding and the
release stays red.** This ruling authorizes a budget correction; it does not
promise a green, and it must not be re-read later as licence to keep raising the
number until the gate passes. One correction, to the standing convention.

## 4 — THE CONSEQUENCE NOBODY HAD STATED, INCLUDING ME

`actions/checkout` materializes **the tag**. The workflow comes from the default
branch — that is the documented re-attestation path — but **the code and its
vitest configs come from the tag's tree.**

Therefore **landing 3a on trunk does not repair `engine/v0.1.2`'s attestation.** A
**new tag, cut from trunk after 3a lands, is required.**

**This corrects my own earlier claim.** On merging #114 I reported that dispatch
made a fresh tag unnecessary. That is true for a **workflow** fix and false for a
**code or config** fix, and I did not draw the line when I said it. My predecessor's
"cut a fresh patch tag" instruction was right for this class of change; I was
right only about the class I was looking at.

## 5 — WHAT THIS COSTS, STATED RATHER THAN BURIED

A larger timeout is **less sensitive to a future performance regression.** A test
that silently degrades from 2s to 25s will now pass. That is a real loss and I am
not going to pretend the correction is free.

It is accepted because the alternative — a 5s default nobody chose, on hardware
that cannot meet it — produces a permanently red release gate that teaches the
fleet to route around gates, which is far more expensive. **The absence of any
performance-regression guard in this repo is a real, separate gap.** It is
recorded here as owed work, not absorbed into this ruling and forgotten.

## 6 — THE SEQUENCE THIS AUTHORIZES

1. Land 3a on trunk by PR, gated and merged by the merging seat.
2. Cut `engine/v0.1.3` from trunk. **Before pushing it,** read the tag's own tree
   for `verify-ci` AND for both corrected vitest configs — the conformance line.
   `engine/v0.1.0` is the standing proof of this failure: its tree has no
   `verify-ci` target at all, which is why it is honestly unattestable rather than
   a badge to be reinterpreted.
3. Attest. If green, publish the Release — the first in this repo.
4. If red, report the new failure as a finding. **A red here is information, not
   an obstacle to be removed.**
