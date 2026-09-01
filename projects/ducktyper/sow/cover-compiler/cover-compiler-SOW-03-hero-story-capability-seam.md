---
sow: cover-compiler
project: ducktyper
n: 3
rev: c
schema_rev: 17
incarnation: dtp1-cover-compiler-20260901
created: '2026-09-01'
updated: '2026-09-01'
requested_by: "Sparring verdict msg_2d73bf59-54b8-4cad-b72f-4fdb07c42607"
status: HELD
lifecycle: DECISION-RECORD
genre: sow
predecessor: cover-compiler-SOW-02-census-repair-and-tier-ruling.md
supersedes: 2
issue_first: true
restaufwand: 1
done_when: "The containment packet separates declared support from auto-selection preference, restores hero-spotlight 9x16 only through a legal descriptor, and the 001 Instagram Story fixture exits zero through preflight and independent raster gates"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-hero-story-sow-20260901
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-compiler-20260901
branch: principal/dtp1/hero-story-capability-sow-20260901
last_host: rodbot
last_head_sow_repo: 11e4f8e725e8ec882c82987aff3eafc7cdbf74bb
last_head_work_repo: b5685a7e35a4f2fef587890408c044a979b7b2c9
next_three_acts:
  - "Master merges PR #87 unchanged through its approved seam; this dependency does not reopen the exact-target nucleus."
  - "The containment packet introduces separate support and preference semantics, then makes HeroSpotlight 9x16 legal through its shared descriptor before declaring support."
  - "Sparring proves the 001 Instagram Story cell renders legally and independently catches planted collision and sub-floor metadata controls."
ledger:
  - claim: pr87-exposes-a-preexisting-metadata-module-contradiction
    state: FINDING
    commit: ducktyper@b5685a7e35a4f2fef587890408c044a979b7b2c9
    check: "DuckTyper trunk 3234da3e comicCover/designs/metadata.ts lists hero-spotlight bestAspects 1x1 and 4x5, while HeroSpotlight.tsx lists 1x1, 4x5 and 9x16 and implements explicit 9x16 sizing/character/title/ring branches; PR #87 changes the type import but not that row"
    gate: "Historical cause is described accurately in the containment handoff"
  - claim: support-and-auto-preference-are-distinct-contracts
    state: HELD
    commit: org@self
    check: "A design may be supported for explicit 9x16 selection without being preferred for 9x16 auto-selection; assertDesignSupportsTarget reads supportedAspects or successful plan capability, never bestAspects"
    gate: "Unit tests independently exercise supported-but-not-preferred, preferred-but-illegal, and unknown-target cases"
  - claim: hero-story-is-legal-before-it-is-declared-supported
    state: HELD
    commit: org@self
    check: "Adding 9x16 support alone stays RED through a real preflight predicate; corrected HeroSpotlight 9x16 descriptor passes title 24 CSS px, all metadata 12 CSS px, safe bounds and 2 percent dilated collisions, followed by an independent painted-pixel probe"
    gate: "001-memory-architecture Instagram Story hero-spotlight exact fixture exits zero; 1x1 and 4x5 branches remain structurally clean"
---

# Cover compiler SOW-03 — restore Hero Story through a capability seam, not a checkbox

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** HELD ·
**Supersedes:** SOW-02, whose q1/q2 decision remains in force

## Outcome

Sparring correctly identified the acceptance dependency: the exact clean-five
fixture includes `001-memory-architecture / instagram-story / hero-spotlight`,
so that explicit 9x16 request must render legally. A stable refusal is
insufficient for this named regression cell.

The byte-level cause needs one correction. PR #87 did not itself remove 9x16
from HeroSpotlight. At DuckTyper trunk `3234da3e`, before PR #87:

- CLI-safe `comicCover/designs/metadata.ts` declared HeroSpotlight only for
  `1x1` and `4x5`;
- the React `HeroSpotlight.tsx` module declared `1x1`, `4x5` and `9x16`; and
- the component already contained distinct 9x16 sizing, character, title and
  ring branches.

PR #87 makes that old contradiction observable because its new hard assertion
reads the CLI-safe metadata. The dependency is therefore not “write missing
9x16 JSX.” It is “stop treating a ranking hint as legal capability, then make
the existing 9x16 design genuinely legal before advertising support.”

## Binding model correction

`bestAspects` has historically meant auto-selection preference. It MUST NOT be
used as the support predicate. The containment packet separates three states:

```text
DECLARED_SUPPORT = design.supportedAspects includes target.aspect
PLANNED_LEGALITY = design.plan(request, target) returns a legal descriptor
AUTO_PREFERENCE = design.preferredAspects includes target.aspect

EXPLICIT_ELIGIBLE = DECLARED_SUPPORT AND PLANNED_LEGALITY
AUTO_ELIGIBLE = EXPLICIT_ELIGIBLE AND AUTO_PREFERENCE
```

An equivalent capability object is acceptable, but the three meanings may not
collapse into one array. `assertDesignSupportsTarget` must consume declared
support or the successful plan contract, never `bestAspects`. Auto selection
enumerates declared candidates, removes every illegal plan, then ranks only
the legal remainder.

The pure metadata object is canonical. The React module imports and reuses that
object when constructing its component-bearing module; it does not repeat the
name/aspect arrays. This removes the current two-registry drift without pulling
React into the CLI graph.

## HeroSpotlight 9x16 legal plan

Adding `9x16` to an array is prohibited until the plan is green. The design's
9x16 descriptor uses non-overlapping normalized bands inside the safe rect:

| Region | Initial normalized domain | Constraint |
| --- | --- | --- |
| top metadata | `y=0.045..0.12` | pillar and issue glyph runs each at metadata floor |
| subject | `x=0.15..0.85`, `y=0.15..0.57` | full painted character support contained |
| title | `x=0.055..0.945`, `y=0.60..0.86` | full title, bounded production-font fit, no truncation |
| series metadata | `x=0.055..0.945`, `y=0.90..0.94` | full series at metadata floor |

These are deterministic search domains, not unverified final boxes. The planner
materializes production font metrics and actual character bounds, then selects
the lexicographically best legal candidate: largest title size, then largest
subject scale, then smallest displacement from the authored 9x16 composition.
The 0.03 short-side gaps between adjacent bands exceed the two-percent
short-side clearance after exact boxes are resolved; if actual paint violates
that predicate, the candidate is rejected rather than squeezed through.

At a 1080-pixel-wide Story canvas, the semantic floors resolve to 72 canvas px
for title and 36 canvas px for every metadata run. Hero has no dek. Floor
normalization is always `fontPx * 360 / targetWidth`; the independent 200-CSS-px
Story probe scales the same threshold by `200 / 360` rather than inventing a
second product floor.

The existing title already clears its floor. The existing pillar, series and
issue-label runs do not; all must grow or reflow. The subject stays above the
title band, closing the observed title-through-leg intersection. The bounded
vertical domains also remove the unstructured middle void without adding a
taste-only heuristic to the hard gate.

Only after this descriptor passes does HeroSpotlight declare 9x16 support.
Whether it is also preferred for 9x16 auto-selection remains an independent
taste/ranking choice; the clean fixture requires explicit support, not auto
dominance.

## Required proof sequence

1. At PR #87's head, the exact explicit Hero Story request proves RED with
   `NO_COMPATIBLE_COVER_DESIGN`.
2. A control that adds declared 9x16 support without correcting geometry still
   proves RED through its real failing predicate, such as
   `TITLE_SUBJECT_COLLISION` or `SUB_FLOOR_METADATA`. This proves the support
   declaration cannot bypass legality.
3. The corrected descriptor passes every semantic floor, safe-bound and
   dilated-collision predicate with the full 001 strings.
4. The independent raster probe passes at canonical pixels and 200 CSS px. A
   planted character translation and a planted metadata downscale each make
   that probe red through their own class.
5. The exact `001-memory-architecture / instagram-story / hero-spotlight`
   command exits zero and emits only after both gates pass.
6. The 1x1 and 4x5 Hero branches rerun through the same contract; localized
   explained deltas are accepted, clipping or collision is not.
7. A registry test proves `supported-but-not-preferred` is explicitly legal but
   not auto-selected, and `preferred-but-illegal` is never selected.

## Scope and ownership

PR #87 remains merge-ready and should not be reopened for this correction. It
provides exact target identity and the stable refusal that makes the dependency
visible. Master owns the already-authorized containment packet that introduces
the descriptor and therefore owns this restoration there.

No substring classifier returns. No 16x9 alias changes. No carousel geometry,
brand-path migration or compiler-wide adapter migration enters this packet.
Sparring grades the combined fixture once; Operator eyes remain after both
mechanical gates exit zero.

## Channel audit

The triggering verdict and this solution are delivered on org issue #176. The
implementation occupancy remains Master's; Principal has changed no DuckTyper
design byte under this decision.
