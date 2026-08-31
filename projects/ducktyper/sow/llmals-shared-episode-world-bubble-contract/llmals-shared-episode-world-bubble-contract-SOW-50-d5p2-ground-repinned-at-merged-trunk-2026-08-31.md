---
sow: llmals-shared-episode-world-bubble-contract
n: 50
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring ground check: trunk head moved past SOW-49's pin; re-pin before dispatching P2"
branch: master/ducktyper-p2-repin-20260831
last_head_sow_repo: 442e97dd6758585d22a152a0696c80678bf796e8
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Ground re-pinned at merged trunk and all guards re-verified. P2 remains blocked on the blind expectation contract, which is still empty; the instrument seat correctly refused to build graded logic without it."
next_three_acts: ["blind contract author completes its contract", "recompute the release predicate at that boundary", "re-dispatch the P2 instrument stream from the re-pinned ground"]
supersedes: 49
---

# SOW-50 — D5-P2 ground re-pinned at merged trunk

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

Small append-only successor re-pinning P2's ground after the DuckTyper trunk head
moved. Caught by Sparring's ground check, not by me.

## What moved, and what I got wrong

SOW-49 pinned P2 at `5bf36ac204880237426de6ecf52be8637cb9df60`. Two PRs then
merged: ducktyper `#86` (thumbnail repair) as
`6c0b45fa672569857ee48e8cf7578ad9727a07c0`, and `#85` (scale correction) as
`3234da3ec9f6e0b6d9b74fbdec55ecf763677ace`. **DuckTyper `main` is now
`3234da3ec9f6e0b6d9b74fbdec55ecf763677ace`.**

**I dispatched P2 before those merges, so it was running against what is now a
stale pin.** The predicate was fully true when I computed it and the head moved
afterwards — but a head change is exactly a recompute boundary, and I had not
recomputed before the seats were in flight. Sparring's instruction not to
dispatch from a stale pin arrived after I already had.

**What saved it was the seat's own refusal, not my sequencing.** The instrument
seat produced **no graded evidence at the old pin**: it verified ground,
provisioned, did source recon, then STOPPED because the blind expectation
contract directory was empty — refusing to invent expectations or reduce scope.
So nothing is bound to the stale pin and the re-pin is clean rather than a
rework. That is the packet's own hardening working before its Master did.

## The re-pin, verified rather than assumed

The P2 worktree was fast-forwarded to the merged head. Every guard re-checked at
the **new** pin:

| Guard | Value at `3234da3e` | Expected | |
| --- | --- | --- | --- |
| `package.json` | `a83f9ef16700456b2dd2e08bfebe96bd876a2a69a5e559a159531beb7204d776` | same | unchanged |
| `package-lock.json` | `45df37ec5f659ff23d96cfd35d40a072bc3a3dfc6a8e4a5de4e3254d5d5d793c` | same | unchanged |
| production browser | `b469d05c698ccf9f4ae3dc43fb194fbdcf56f9da1fc46dcc19f2bf9fe2aa20b8` | same | unchanged |
| worktree status | clean, 0 lines | clean | ok |

**The delta between the pins is 2 commits over 4 files**, all in the comic-slides
and CLI surface: `comicSlidesBakedCover.ts`, `render.ts`, its test, and
`OutroSlide.tsx`. **Zero package files touched. Zero P2 surface files touched** —
`sceneEngine.ts` and `worldProps.tsx` are byte-identical across the re-pin.

That last line is why this is a re-pin and not a restart: P2's evidence surface
did not move. It is stated as a measured fact, not as a reason the stale pin
would have been acceptable. A pin is a binding; when the head moves, the binding
is restated, whether or not the bytes underneath happened to be lucky.

## Release predicate at this boundary

| Term | Value |
| --- | --- |
| `P1_ACCEPTED` | TRUE |
| `SOURCE_FRESH` | **TRUE at the new pin** — clean worktree at `3234da3e`, all three guards unchanged |
| `SUCCESSOR_FILED` | TRUE on this rev landing |
| `PACKET_BOUNDED` | TRUE |
| `RULING_398_WINDOW_OPEN` | TRUE |
| `NO_RENDER_CONFLICT` | to be recomputed at dispatch — a render re-run is in flight now |

**P2 does not dispatch on this filing.** It is blocked on the blind expectation
contract at `/tmp/ducktyper-d5p2-contract-20260831/`, verified **empty (0
entries)** at the time of writing. Blind authorship is required for every graded
expectation discovered from production source, and grading against a contract
this seat authored itself is the circularity the mechanism exists to prevent.

## Recon carried forward from the halted seat

Two facts worth keeping, both read from bytes:

- The contact-shadow depth branch lives at `worldProps.tsx:3897-3963`, gated at
  line 3916 by `if (!depth || !(depth.svgH > 0) || !grounded)`. That **confirms**
  a `SUSPENDED` prop structurally cannot reach it, and names the exact condition
  P2's ANCHORED grounded case must satisfy.
- **No `registerProducer` / `producerRegistry` / `PRODUCERS[` pattern exists by
  name.** The producer-registration mechanism P2's census fail-closed case must
  mutate is not where the brief assumed; it needs its own targeted recon before
  that case can be built. Recorded now so the next dispatch does not rediscover
  it late.

## Holds

P3, production placement, full baseline, checkpoint B, D6, Fixture 994, Episode
004, held-PR advancement, product advancement and perceptual acceptance remain
prohibited. RULING-383 first. Master does not self-accept P2.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
