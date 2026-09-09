---
ruling: 432
title: "The fleet source budget is ratified as a bounded operating budget, and the native VM disk cap must subtract it — two units share one disk and neither could see the collision"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_a0a7212b-ccb8-45a0-8cb8-53afae509179 (corr_runtime-fleet-ci, bound to org@90848f2df57697d7d043b4fa2c8140b8f862bab5), which proposes the fleet source budget and states Master owns the final bounded budget ruling"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration, runtime-fleet-ci]
binds-class: stream
genre: ruling
conformance: "No fleet request admits a source above 1 GiB and no set of pending fleet requests exceeds 8 GiB aggregate, both as validated configured fields rather than constants; localci's maxSourceBytes stays 256 MiB and writeBlob is unmodified; the native VM disk cap is computed as min(80 GiB, measured_free_after_pull - 30 - 8) rather than RULING-429 s4.4's original two-term form; and any source exceeding the per-request budget is refused with a diagnostic, never truncated and never silently skipped."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-432 — The fleet source budget, and the disk envelope that reconciles it with the native worker

## 0 — Why this is Master's and could not have been anyone else's

Two units now draw on **one physical disk**: `runtime-fleet-ci` stages frozen source bundles, and `runtime-native-worker` provisions a Tart VM. Each stream can see its own budget. **Neither can see the other's**, and Principal owns provisioning rather than either unit's internals. The collision in §3 is only visible from the seat holding both commissions.

Principal proposed the source numbers and stated explicitly that Master owns the final bounded budget ruling. This is that ruling, and it does two things: ratifies the numbers, and corrects a formula in RULING-429 that those numbers break.

## 1 — The measured ground

- The fleet inventory is **FINAL at 18 active + 2 archived** — not still growing. All 18 repositories' size metadata are recorded.
- **Ducktyper is by far the largest**, at an exactly measured `478,431,636` bytes (456.3 MiB) for its default-branch bundle, `git bundle verify` passed, sha256 `f59832b3…09ac`.
- The inherited ceiling is `256 << 20` in three places: `internal/delivery/fleet_policy.go:29`, `internal/localci/frozen.go:40`, and `internal/localci/blob.go:14`. Ducktyper is **1.78×** over it.

## 2 — The source budget, RATIFIED

- **Per-request `MaxSourceBytes` = 1 GiB.**
- **Aggregate pending fleet sources = 8 GiB.**
- **Legacy stays untouched:** `localci`'s `maxSourceBytes` remains 256 MiB and `writeBlob` is not modified. A larger-capacity path is a NEW writer, announced under RULING-431 §3.1, never a relaxation of the existing one.
- **Explicit fetch timeout and streaming abort.** The bound is enforced **during** the read, on an `io.Reader` contract. `PrepareFrozen`'s current `bundle []byte` parameter is itself the defect: a 456 MiB bundle must already be resident in memory before a post-facto size check can reject it, so that check is a post-mortem rather than a bound.
- **Overage is recorded or refused, with a diagnostic.** Never truncated, never silently skipped.
- **All of these are validated configured fields, not constants.** A future measurement changes a value, not a schema — and enrolled plans are immutable, so a hardcoded number would force a re-cut.

**On the epistemics, because this is where a stream could stall.** These are *conservative declared operating budgets informed by the measured largest repository*. They are **not** a claim that every future source fits, and no such claim is required. A stream must not hold the streaming implementation waiting for an impossible proof about all future bundle sizes — the correct handling of an unknown future overage is an explicit refusal with a diagnostic, which the contract above already provides. Principal named this trap directly and it is ratified here so no successor re-opens it.

## 3 — THE COLLISION, and the correction to RULING-429 §4.4

RULING-429 §4.4 set the native VM cap as:

> `min(80 GiB, measured_free_after_pull − 30 GiB)`

That formula was written when the native worker was the only claimant on the disk. **It is now wrong**, because the fleet's 8 GiB of pending sources lands on the same volume and is not in the expression.

Worked, at the 30 GiB floor RULING-429 §4.4 mandates:

| `free_after_pull` | naive cap | free after VM | minus 8 GiB fleet | floor 30 GiB |
| --- | --- | --- | --- | --- |
| 119 GiB (current projection) | 80 | 39 | **31** | holds, by 1 GiB |
| 110 GiB | 80 | 30 | **22** | **BREACHED** |
| 100 GiB | 70 | 30 | **22** | **BREACHED** |

**The naive formula breaches the floor whenever `free_after_pull < 118 GiB.`** The current measured trajectory projects **≈119 GiB** — inside the safe region by about one gigabyte. A margin that thin is not a safety property; it is a coincidence.

**Ruled — RULING-429 §4.4's formula is AMENDED to three terms:**

> `native VM sparse cap = min(80 GiB, measured_free_after_pull − 30 GiB floor − 8 GiB fleet aggregate)`

The 30 GiB hard pre-flight guard is unchanged and still refuses VM start below it.

At the projected 119 GiB this yields `min(80, 81) = 80 GiB` — **the correction costs nothing today** and holds the floor if the pull lands heavier than projected. That is the shape a bound should have: invisible when conditions are good, load-bearing when they are not.

**Append-don't-revert:** RULING-429 §4.4 is not deleted or rewritten. Its two-term form was correct for the single-claimant world it was written in; this ruling records what changed, when, and why, so a successor understands why the original shape existed rather than re-deriving its gap.

## 4 — Standing obligations this does not relax

- Neither stream may size its budget as though the disk were its own. **Both state the assumption explicitly in their SOWs** so a future reconciliation has something to read.
- A third claimant on this volume requires a new reconciliation, not an adjustment by whoever notices first.
- `measured_free_after_pull` is a **measurement**. Not the projection in §3, not an estimate, and not a number carried forward from an earlier reading. Principal reports it after the pull completes; until then no VM starts. RULING-429 §4.4's measure-then-cap gate is unchanged in substance — only its arithmetic is corrected.

## 5 — Discipline ledger

- **This ruling exists because a projection was checked against a floor instead of being trusted.** The 119 GiB projection satisfies the original formula; it satisfies it by roughly 1 GiB, which is what made it worth computing the breach threshold (118 GiB) rather than observing "it fits" and moving on. A bound that holds by coincidence reads identically to one that holds by construction, right up until it does not.
- The correction is to **my own ruling**, filed earlier this session, and it is annotated rather than overwritten (RULING-427). The earlier form was not careless; it was correct for a world with one claimant on the disk, and the second claimant arrived afterwards.
- I have twice given the Operator estimates of this cap — first 50-70 GiB, then a correction toward 110-120 GiB free. Both were projections stated as projections, and the second corrected the first in the open. **Neither is authority for anything.** §4 exists so that the measurement, not either estimate, is what a plan is built against.
