# Six-output ProductionRun packet design

**Created:** 2026-08-26 · **Last-updated:** 2026-08-26 · **Status:** FINDING

## One lifecycle, three adapters

```
semantic source + effective inputs
              │
              ▼
      immutable RunSpec (hash)
              │
              ▼
 episode / comic / HUD adapter ──► run-identity directory
              │                          │
              ▼                          ▼
  mechanical evidence             append-only RunRecord
              │                          │
              └──── promote review package ┘
                                         │
                          operator accepted / rejected
                                         │
                         accepted only → distribution enabled
```

The adapters keep their native artifact types. The lifecycle does not: every
candidate starts with a repository-relative RunSpec, emits an immutable artifact
set, and ends in one durable operator event. Generated assets never count
without that event.

## Evidence mapping

| Concern | Episode / HUD evidence | Comic evidence |
| --- | --- | --- |
| Artifact completeness | MP4 hash, duration, cover proof | ordered slide hashes, thumbnail, manifest |
| Temporal/render review | full-duration contact sheet, sampled transition frames | full ordered-deck montage |
| Audio | narration, music, SFX and duck/fade report | `not-applicable`, explicitly recorded |
| Perceptual review | story/composition/cast/motion/type/safe frame rubric | story/composition/type/safe frame/deck continuity rubric |
| Acceptance | append-only operator event | append-only operator event |

## Counting rule

The six-output proof is a set of six source-distinct accepted RunRecord hashes:
two non-fixture episode sources, two non-fixture protocol sources, and two
distinct HUD identity tuples `(brand, date, contentId)`. A rerender of a source
can improve evidence, but it replaces neither a rejected run nor the missing
second source.

## Non-goals of this design

This design does not select content, approve quality, render media, or decide
the orphan dispositions. It also does not permit an episode-specific layout
escape from RULING-381.
