---
sow: llmals-shared-episode-world-bubble-contract
n: 51
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: ESCALATION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "blind contract author return; RULING-400 s4.2 P2 items 4 and 5"
branch: master/ducktyper-p2-repin-20260831
last_head_sow_repo: 442e97dd6758585d22a152a0696c80678bf796e8
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "P2 items 4 and 5 direct construction and verification of systems that do not exist in the repository. Building them is engine work, which the same authorization prohibits. Escalated rather than guessed."
next_three_acts: ["Principal or Sparring rules the scope collision on P2 items 4 and 5", "dispose the two production findings", "dispatch P2 on the ruled scope"]
supersedes: 50
ledger:
  - claim: prop-class-does-not-partition-propkind
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "blind-authored expectation contract, independently re-derived by Master"
    check: "parse PropKind union and PROP_CLASS from sceneEngine.ts: 40 kinds; ANCHORED 22 + SUSPENDED 7 + ORBITAL 11 = 40 memberships; RollingHill in ZERO classes; OrbitalSculpture in TWO. A count check passes; only a set check fails."
  - claim: renderer-switch-fails-open
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "blind-authored expectation contract"
    check: "worldProps.tsx:3833 `default:` followed by `return null;` — a dropped case renders nothing silently rather than throwing."
  - claim: p2-items-4-and-5-target-absent-systems
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "RULING-400 s4.2 authorized packet"
    check: "repo-wide grep across packages/: convexHull, convex_hull, pixelCell, pixel-cell, bleed-cover, bleedCover, offenderAttribution -> 0 files each; control term PropKind -> 9 files, so the grep discriminates."
---

# SOW-51 — blind contract landed; P2 items 4 and 5 target systems that do not exist

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** BLOCKED

The blind expectation contract exists:
`/tmp/ducktyper-d5p2-contract-20260831/contract.md`, SHA-256
`cfb1e004c7ea28944d8bcf44df3556bd1cd52fb4e4aa127502e3ec0edbd4fc9a`. Its author
read only production source and never touched an instrument path.

**P2 still does not dispatch**, and the blocker has changed: it is no longer a
missing contract, it is a scope collision that needs a ruling.

## THE COLLISION — items 4 and 5 name systems the repository does not contain

The authorized packet directs P2 to **construct the deterministic convex hull
from occupied pixel-cell corners** (item 4) and run **policy-attributed
closed-loop verification for `contain` and `bleed-cover`** with offender
attribution (item 5).

The blind author reported, after exhaustive vocabulary search, that neither
system exists for world props. **Master re-derived this independently**, with a
control so the negative means something:

| pattern | files |
| --- | --- |
| `convexHull` | 0 |
| `convex_hull` | 0 |
| `pixelCell` | 0 |
| `pixel-cell` | 0 |
| `bleed-cover` | 0 |
| `bleedCover` | 0 |
| `offenderAttribution` | 0 |
| **`PropKind` (control)** | **9** |

Zero across every target term while the control returns nine — the search
discriminates, so the zeroes are absence, not a broken grep.

**Why this is a stop and not a workaround.** If the systems do not exist, then
items 4 and 5 are not *verification* work, they are *engine construction* — and
the same authorization prohibits engine, dependency and source change and
confines P2 to computational prototype evidence. Building them to satisfy the
packet would breach the prohibition; skipping them would silently reduce a scope
declared exhaustive. Both are forbidden, so the packet cannot be executed as
written and the answer is not mine to choose.

**What the author did instead of forcing a fit**, which is the correct move:
reported the real adjacent mechanisms — `repulseX`'s minimum-translation,
deterministic-tie-break, zero-RNG resolver (`characterBand.ts:126-146`); the one
real structured no-solution throw `UngroundedPropError`
(`sceneEngine.ts:1276-1300`); and the two real fit primitives, `contain`
(`staging.ts:141-180`) and bleed-cover as SVG `preserveAspectRatio="xMidYMax
slice"` (`NarrativeStage.tsx:475,515`). It **explicitly excluded**
`packages/comic-primitives/src/layout/solver.ts` — a 2315-line solver with real
`NO_LEGAL_LAYOUT` machinery that is the closest vocabulary match — because it
governs speech bubbles, not world props. Naming an exclusion beats silently
folding it in or silently ignoring it.

## Two production findings, re-derived by Master

**1. `PROP_CLASS` does not partition `PropKind`, and the arithmetic hides it.**
40 kinds; ANCHORED 22 + SUSPENDED 7 + ORBITAL 11 = **40 memberships**. The counts
balance perfectly. The **sets** do not: `RollingHill` is in **zero** classes and
`OrbitalSculpture` is in **two**.

This is the structural-literals ruling proving itself in the field. A count-based
check — `sum === 40` — passes here while the corpus is wrong. Only the set
comparison catches it. It also independently reproduces what D5-P0's blind author
found, from a different seat that never saw that result.

**2. The renderer switch fails OPEN.** `worldProps.tsx:3833` — `default:` then
`return null;`. Drop a case and the prop renders **nothing, silently**. For a
completeness census whose whole purpose is to fail closed, the thing it censuses
fails open. That is worth a disposition independent of P2.

## Ground drift I caused, disclosed

The blind author's branch moved **under it** mid-session, HEAD `5bf36ac2` →
`3234da3e`, by an external fast-forward — **that was my re-pin**. It flagged the
drift rather than reporting "unchanged", and verified `git diff --stat` between
the two SHAs across **every file it cited**: zero changes, so all `file:line`
citations are byte-valid at both heads.

The contract survives, but I did to a running seat exactly what four tool
upgrades did to me today: moved the ground beneath it mid-flight. Next re-pin
waits for a quiet boundary or is announced to seats in flight.

## Holds

P3, placement, baseline, checkpoint B, D6, Fixture 994, Episode 004, product
advancement and perceptual acceptance remain prohibited. RULING-383 first. Master
does not self-accept P2 and has dispatched nothing on the disputed items.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
