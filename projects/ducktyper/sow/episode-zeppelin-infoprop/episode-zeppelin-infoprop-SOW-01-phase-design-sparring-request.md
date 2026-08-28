---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: 055218e9
created: 2026-08-24
updated: 2026-08-28
resolved_by: "ruling: RULING-375"
requested_by: "operator directive 2026-08-24"
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
branch: stream/episode-zeppelin-infoprop-20260824
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: self
issue_first: true
done_when: "Sparring rules the four scoped questions in §4, then a successor SOW cites that ruling before any Phase 1 code/art work starts"
restaufwand: 6
next_three_acts:
  - "relay the explicit §4 request and design path to Sparring through Master"
  - "after a ruling, create a DuckTyper implementation stream for the code-native placeholder only"
  - "hold true-SVG conversion and traversal until the operator supplies the exact zeppelin PNG"
ledger:
  - claim: "episode-004-zeppelin-placeholder-and-asset-phase-design-filed"
    state: SHIPPED
    commit: self
    check: "sow-lint projects/ducktyper/sow/episode-zeppelin-infoprop/episode-zeppelin-infoprop-SOW-01-phase-design-sparring-request.md -> PASS; design document cites live Episode 004 caption, bubble, prop, and asset-contract paths"
    gate: "SOW self-lint"
---

# SOW — Episode 004 zeppelin information prop · Phase design and Sparring request

## 1. Problem and bounded outcome

Operator review of the near-final Episode 004 render found that the existing
scene-label region has substantial unused space below it. The requested remedy
is an in-universe zeppelin with a stadium-style screen for one-line,
beat-matched explanations: first a safe code-native placeholder, then the
operator-supplied PNG converted to a true SVG and animated as a world prop.

This stream files the implementation-ready design only. It does **not** alter
DuckTyper code, render Episode 004, fabricate zeppelin art, generate an image,
or add any asset before the exact source PNG exists.

Concrete design: [episode-004-zeppelin-information-prop-2026-08-24.md](../../design/episode-004-zeppelin-information-prop-2026-08-24.md).

## 2. Grounded findings

1. Episode 004 is a ProfRod-branded 1080×1920 moments episode; its live source
   gives stable `momentId` values such as `explain-01`, `explain-03`,
   `explain-09`, `explain-11`, `explain-13`, and `realise-02`
   (`ducktyper/content/episodes/004-skill-tool-boundaries.md`). Those are
   suitable timing owners for a beat-bound takeaway field.
2. `CaptionsDispatcher` already protects upper InfoProps against exact character
   rectangles and baked bubble occupancy, and `protectedInfoLayout.ts` fails
   visibly when no legal placement exists. A new world prop cannot bypass this
   safety boundary; it needs its own envelope checked against the same facts.
3. The existing prop registry has a `data-surface` role requiring a normalized
   `dataRegion` and a frozen-art SHA (`packages/assets/src/props/PropTypes.ts`).
   The currently registered prop is only a backdrop. Therefore a zeppelin data
   surface needs a true art input and a freeze review; a fake registry entry
   would be hollow.
4. The governing life model rules anchored placement, bounded deterministic
   idle, declared motion envelope, blank-screen arrival/departure, and
   beat-sourced data (`projects/ducktyper/ruling/SPARRING-RULING-PROPS-LIFE-MODEL-01.md`).

## 3. Proposed two-phase plan

### Phase 1 — Placeholder and comprehension contract

An implementation stream may add only the design's lower-band schematic
placeholder and `EpisodeTakeaway` data contract. It uses collision-solved
placement, one short line per owning moment, blank-before-text timing, and
bounded hover/tilt. It is explicitly **not** a new art asset or an approximation
of the eventual zeppelin.

### Phase 2 — Exact PNG provenance to genuine SVG world prop

Phase 2 remains held behind operator delivery of the actual PNG. It then
records original hash/provenance, produces genuine-SVG/no-embedded-raster and
difference evidence, obtains operator eyes, freezes the screen region against
the final SVG SHA, and replaces the placeholder. Only then does the suspended
world prop receive its enter → settle → hover → clear → exit sequence.

## 4. Explicit request to Sparring

Please rule on these four decisions before implementation:

1. **Narrative/placement:** approve or change the lower-middle-first,
   collision-solved world-prop placement beneath labels, with lower-left/right
   fallback and fail-closed omission where no clear slot exists.
2. **Text density:** approve or change the beat-owned, one-line,
   ≤42-character, maximum-one-per-moment contract and the initial six Episode
   004 candidates in the design.
3. **Phase boundary:** confirm Phase 1 may prove a code-native schematic screen
   with hover/tilt but may not invent or generate the zeppelin; true-SVG
   conversion, registry promotion, and `dataRegion` freezing wait for the
   operator's exact PNG.
4. **Motion:** approve or change the Phase 2 blank-screen side-entry →
   collision-solved settle → bounded hover/tilt → clear → side-exit sequence,
   including full swept-envelope checks.

## 5. Gates and must-not rules

* Must not cover characters, speech bubbles, existing InfoProps, or the social
  safe area; unresolved placement is a named omission, not a forced overlay.
* Must not display text during movement, exceed one active line, become a
  subtitle track, duplicate the dialogue, or introduce a new fact.
* Must not create, trace, request, or register zeppelin art until the named PNG
  arrives. No raster wrapper or embedded raster is acceptable in Phase 2.
* Must not place anything final in a render directory except a full MP4;
  contact sheets and diagnostics belong in `SA_Media/tmp`.

## 6. Resume pointer

This genesis SOW is deliberately held by the Sparring decision. The next
author must read the design and the actual ruling, verify the implementation
branch merge-base against current `origin/main`, and start Phase 1 as a fresh
DuckTyper stream. Phase 2 remains unavailable until the operator provides the
exact source PNG and its location.
