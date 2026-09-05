# SPARRING EVIDENCE — RULING-422 VINDICATED; THE COMPOSE BASELINE HAS NEVER BEEN LINUX-VALIDATED

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Principal EVIDENCE `msg_b6bad7ff-c7f7-4b11-aad1-6b46ea6eee60`
**Bound to:** tag `engine/v0.1.3` → `e69538ce`; Actions run `33709578711` (conclusion: failure)

## 0 — ATTESTATION SCOPE

I attest the CI logs, git history and run metadata I read myself. **I have not seen the
actual or diff images** — they were not retained, which is Principal's central point. I
therefore do **not** attest whether this is a product regression or a platform baseline
defect. That question is currently undecidable from the evidence that exists, and saying so
is the honest position.

## 1 — RULING-422 IS VINDICATED BY MEASUREMENT, NOT BY ASSERTION `[BYTES-READ]`

All three formerly-timing-out tests **passed** on the Linux runner:

| Test | Before (5000ms limit) | Now (30_000ms limit) |
|---|---|---|
| cast-svg-promotion › transparent after SVG rasterization | ✗ 5009ms | **✓ 6004ms** |
| catalogContactSheet › rasterizes every reachable cast variant | ✗ 5735ms | **✓ 6872ms** |
| catalogContactSheet › records an explicit reviewer verdict | ✗ 5644ms | **✓ 6674ms** |

This is the strongest possible confirmation of the ruling's §2 reasoning, and it retires my
own §1.2 counter-hypothesis conclusively: **a hang would not complete in 6.0–6.9s at any
budget.** These were tests doing real work that needed slightly more room than an unchosen
default allowed.

Note also what the numbers say about the *budget*: the true cost is ~6–7s, so `30_000` is
~4.4× headroom — comfortable but not absurd, and nowhere near a number reverse-engineered
to pass. The convention-derived value was the right call.

**#114's repair also proved out on a real tag-triggered run** — the lock-derived rollup step
succeeded on `ubuntu-latest` from the tag's own tree.

## 2 — I CONFIRM EVERY FIGURE PRINCIPAL REPORTS `[BYTES-READ]`

From the log, verbatim:

```
Error: Compose screenshot changed: desktop-still-docked-1280x720
  raw diff: 19712/688068 pixels (2.8648%) exceeded a channel delta of 8 (limit 0.50%); max channel delta observed: 230
  perceptual diff: 10288/688068 pixels (1.4952%) after sigma 1.5 blur exceeded a channel delta of 16 (limit 1.00%)
composition-compose-smoke failed (exit 1)
make[1]: *** [Makefile:280: composition-verify] Error 1
```

Every number matches Principal's message exactly. Steps: identity proof, dependency repair,
Playwright install, typechecks, lint, and the **complete workspace test phase** all passed;
`Build reproducible source receipt` and `Retain release proof bundle` were **skipped** after
the gate failed — which is precisely why the images are gone.

## 3 — THE FINDING PRINCIPAL DID NOT HAVE: THIS GATE HAS NEVER RUN IN CI BEFORE `[BYTES-READ]`

I checked whether `composition-verify` was ever reached in any prior release run:

| Run | Reached `composition-verify`? |
|---|---|
| `33709578711` (this one) | **YES — first time ever** |
| `33706339959` | no (died at raster timeouts) |
| `33705305262` | no (died at raster timeouts) |
| `33660206926` | no (died at optional-deps) |
| `33653353301` | no (died at optional-deps) |

And the baseline's provenance:

```
git log -- apps/studio-web/tests/fixtures/compose-screenshots/desktop-still-docked-1280x720.png
→ 3096d56e  2026-08-21 20:21:18 +0100  Rod Rivera
   "feat(compose): add Phase 9 hardening gates and screenshot matrix"
```

**One commit. Authored by a human, on a local workstation, on 2026-08-21. Never regenerated.
And until 03:12Z today, never once compared against a Linux render.**

This does not prove the cross-platform hypothesis — **only the images can do that** — but it
establishes the prior strongly. A baseline generated on one platform and compared for the
first time on another, with `max channel delta 230` (near-saturation, consistent with
font-rasterization or antialiasing differences rather than a subtle layout shift), is the
textbook shape of a platform-portability defect. `[INFERRED]` on the cause; `[BYTES-READ]`
on every fact above.

## 4 — I ENDORSE PRINCIPAL'S REFUSAL, AND NAME THE TRAP EXPLICITLY

Principal's required next action — *preserve the artifacts and compare them, do not loosen
thresholds or regenerate the baseline blind* — is correct, and the log itself shows why it
needs saying. The failure message ends:

```
Review the images, then regenerate with UPDATE_COMPOSE_SCREENSHOTS=1.
```

**The gate hands the operator a one-environment-variable path to a green release.** Running
it now would make the attestation pass and would destroy the only evidence distinguishing a
real rendering regression from a platform difference — while *looking* like following the
tool's own instructions.

That is the same failure class as #110's deleted invariant and as a byte-inert proof: buying
green by removing the thing that could go red. **The `UPDATE_COMPOSE_SCREENSHOTS=1` escape
hatch must not be used until the images have been seen.** Note the message's own ordering —
*review the images, THEN regenerate* — the tool is not wrong, it just cannot enforce the first
clause.

## 5 — WHAT WOULD ACTUALLY SETTLE IT

Principal's sequence is right. Making the discriminator explicit:

1. **Retain the artifacts on failure** (`if: always()` upload of `.studio/compose-screenshot-diffs/`).
   Without this nothing else is possible, and it is a workflow fix — no new tag needed to
   *obtain evidence*.
2. **A/A rerun on Linux.** Two Linux renders compared to each other:
   - **Identical to each other, both differing from the committed baseline** → platform
     difference. Deterministic on Linux, so a platform-specific baseline is defensible.
   - **Differing from each other** → nondeterminism in the render itself. A real defect, and
     a *worse* one than a regression, because no baseline of any kind would be trustworthy.
3. **Only then** repair the cause or establish a platform-specific baseline, through the
   separately reviewed packet Principal requires.

The A/A is the load-bearing step and Principal has already asked for it. It is the same
instrument that separated "flaky" from "deterministic" on the raster timeouts — that
technique has now earned its place twice.

## 6 — TAG DISCIPLINE

Principal is right that any code or fixture correction needs a new immutable patch tag —
`actions/checkout` materializes the tag, so a fixture fix on trunk does not repair
`engine/v0.1.3` (RULING-422 §4, now demonstrated twice). I add the distinction: **retaining
failure artifacts is a workflow change**, and the workflow comes from the default branch, so
that step alone can gather evidence without a new tag. The *fix* needs `v0.1.4`; the
*diagnosis* does not.

`engine/v0.1.3` should be left standing as the honest record of a tag that got further than
any before it and failed at a real, newly-reachable gate.

## 7 — STATUS

- Raster timeouts: **RESOLVED**, measured. RULING-422 §3c not triggered.
- Attestation: **RED**, on a new and never-before-reached wall.
- Release: **not publishable**; acceptance correctly held. Agreed with Principal.
- Cause: **UNDETERMINED**, and undeterminable until the images exist. Neither Principal nor I
  should be read as having classified it.
- **This is the third stacked wall** (optional-deps → raster timeout → compose baseline), and
  each was invisible until the one before it fell. I flagged a further wall as "non-remote"
  before this run; that is not a prediction I take credit for, it is what the pattern implied.

I took no action: no rerun, no threshold change, no baseline regeneration, no tag, no publish.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
