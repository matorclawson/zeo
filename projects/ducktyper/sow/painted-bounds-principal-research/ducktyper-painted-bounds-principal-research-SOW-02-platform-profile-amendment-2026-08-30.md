---
sow: ducktyper-painted-bounds-principal-research
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: ESCALATION
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
requested_by: "operator format clarification 2026-08-30"
done_when: "Principal reconciles the five delivery targets, four geometry profiles, platform safe areas, and resolution-independence proof into the architecture answer requested by SOW-01."
restaufwand: 1
issue_first: true
sow_repo: external-consultation-packet
work_repo: zeroemployeeorg/ducktyper
supersedes_format_sections_of: ducktyper-painted-bounds-principal-research-SOW-01-2026-08-30.md
---

# SOW-02 — Platform-profile amendment to the painted-bounds Principal consultation

> **Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** `HELD`
>
> **Distribution:** External DuckTyper Principal. Read this amendment together
> with `ducktyper-painted-bounds-principal-research-SOW-01-2026-08-30.md`.
> SOW-01 remains the complete problem and code-history packet. This successor
> replaces its three-format wording with the operator's exact delivery scope.

## 1. Operator clarification

DuckTyper must support these five delivery targets:

1. YouTube vertical;
2. YouTube horizontal;
3. Instagram Reels;
4. LinkedIn feed video; and
5. a 1:1 square social format.

The operator did not prescribe pixel dimensions. We therefore distinguish
current platform facts from DuckTyper's proposed canonical production masters.
The architecture may not confuse a platform acceptance range with a required
render size.

## 2. Proposed canonical delivery matrix

| Delivery target | Geometry | Canonical DuckTyper master | Status of the choice |
|---|---:|---:|---|
| `youtube-vertical` | 9:16 | 1080×1920 | Product choice for YouTube Shorts/vertical delivery; YouTube accepts vertical and square Shorts and adapts its player to non-16:9 video. |
| `youtube-horizontal` | 16:9 | 1920×1080 | Product choice aligned with YouTube's standard desktop aspect and 1080p upload guidance. |
| `instagram-reels` | 9:16 | 1080×1920 | Product choice aligned with Meta's official 9:16 Reels guidance. |
| `linkedin-feed` | 4:5 | 1080×1350 | Feed-optimized DuckTyper choice. LinkedIn calls 4:5 the recommended vertical ratio; 1080×1350 is its stated maximum at that ratio. It is not a universal LinkedIn requirement. |
| `square-social` | 1:1 | 1080×1080 | Platform-neutral square production master and explicit operator target. |

This is **five delivery profiles but four unique frame geometries**:

```text
vertical-9x16   1080×1920   YouTube vertical + Instagram Reels
landscape-16x9  1920×1080   YouTube horizontal
portrait-4x5    1080×1350   LinkedIn feed
square-1x1      1080×1080   square social
```

The Principal should challenge these canonical dimensions if authoritative
evidence supports a better production master, but must retain all five named
delivery targets unless the operator changes scope.

## 3. Authoritative facts checked on 2026-08-30

### YouTube

- YouTube states that 16:9 is its standard computer aspect ratio and that its
  player automatically adapts to vertical and square uploads.
- Its current recommended upload settings include MP4, H.264, progressive
  scan, native frame rate, AAC-LC/Opus audio, and BT.709 for SDR. Its bitrate
  table explicitly covers 1080p.
- Videos uploaded on or after 2024-10-15 that are square or vertical and no
  longer than three minutes are categorized as Shorts for standard channels.

Sources:

- [YouTube recommended upload encoding settings](https://support.google.com/youtube/answer/1722171?hl=en-GB)
- [Understand three-minute YouTube Shorts](https://support.google.com/youtube/answer/15424877?hl=en)

### Instagram Reels

- Meta's current Reels guidance explicitly calls for vertical 9:16 creative,
  audio, and key messages inside the Reels safe zone.
- The cited Meta page establishes the ratio and safe-zone requirement, but it
  does not establish a unique mandatory pixel resolution. Therefore
  1080×1920 is recorded here as DuckTyper's canonical 1080-wide product master,
  not as a falsely attributed mandatory Meta dimension.

Source:

- [Meta for Business: Instagram and Facebook Reels ads](https://www.facebook.com/business/ads/facebook-instagram-reels-ads)

### LinkedIn

- LinkedIn organic video currently accepts resolution from 256×144 through
  4096×2304 and aspect ratios from 1:2.4 through 2.4:1. It separately warns
  that platform UI can cover edges and asks authors to keep key elements,
  text, and logos within safe zones.
- LinkedIn's current feed-video advertising table marks 4:5 as its recommended
  vertical ratio, recommends 720×900, and permits up to 1080×1350. It also
  specifies 16:9, 1:1, and 9:16 ranges.

Sources:

- [LinkedIn video sharing requirements and safe zones](https://www.linkedin.com/help/linkedin/answer/a548372)
- [LinkedIn video ads specifications](https://www.linkedin.com/help/linkedin/answer/a424737)

## 4. Required architecture separation

The returned recommendation must not implement the five rows as five unrelated
sets of magic coordinates. It must separate at least these concepts:

```text
DeliveryProfile
  platform identity, encoding rules, duration/metadata rules, UI safe-area policy

GeometryProfile
  width, height, aspect ratio, pixel density and coordinate transform

SceneLayoutPolicy
  responsive placement, scale, collision, containment and intentional bleed

EvidenceProfile
  deterministic tests, raster/paint oracle, contact sheets and operator review
```

`youtube-vertical` and `instagram-reels` may share the same 1080×1920 geometry,
but they are not the same delivery profile: their UI overlays, safe areas,
duration rules and publishing metadata can differ. Conversely, a single scene
and prop system must be able to lay out against all four geometries without
episode, seed, prop-kind, or platform-specific coordinate patches.

## 5. Three different boundaries must remain distinct

1. **Physical viewport:** the actual encoded frame. A `contain` prop's required
   painted pixels may not escape it.
2. **Platform UI safe area:** a delivery-profile inset protecting titles,
   logos, faces, captions and calls to action from platform controls. This is
   versioned platform data, not a graphics-algorithm constant.
3. **Editorial safe area:** DuckTyper's own composition margin, which may be
   stricter than the platform overlay boundary.

An explicit `bleed` policy may allow backgrounds or atmospheric decoration to
cross the physical viewport. It may not legalize an indoor clock leaving the
frame, and it may not be used to hide unknown painted bounds.

## 6. Resolution-independence acceptance contract

Passing only the five canonical dimensions is insufficient. The Principal must
recommend a proof that the system responds to geometry rather than memorized
1080-based values. At minimum, the eventual ruling should require:

- all four aspect-ratio classes at their canonical dimensions;
- at least one second resolution per aspect ratio, scaled proportionally;
- a metamorphic assertion that normalized painted bounds and correction
  decisions remain equivalent within an explicitly justified raster tolerance;
- odd dimensions or fractional scale in at least one adversarial case so
  integer rounding cannot masquerade as generality;
- separate tests for physical containment and platform/editorial safe areas;
- deterministic behavior under repeated and reversed case order;
- browser/render evidence for effects whose painted bounds cannot be proven by
  the analytic layer; and
- final operator eyes/ears acceptance on real outputs.

The test matrix must include 4:5. SOW-01's statement that 4:5 was an obsolete
assumption is superseded by this operator clarification: 4:5 is now justified
by the distinct LinkedIn delivery target, not as a substitute for 16:9 or 1:1.

## 7. Questions added to the Principal's assignment

1. Is 1080×1350 the right canonical LinkedIn feed master, or should DuckTyper
   use LinkedIn's recommended 720×900 while retaining a high-resolution master
   elsewhere? Explain quality and transcoding consequences.
2. Can YouTube vertical and Instagram Reels share one visual render while
   applying delivery-specific metadata, or do their current UI safe zones
   require distinct layouts/renders?
3. What authoritative, versioned source should define platform safe-area
   insets? Where a platform publishes only a template/checker rather than
   numeric values, how should those data be captured and regression-tested?
4. Should `square-social` be platform-neutral, or should it have named
   LinkedIn/Instagram delivery derivatives with separate overlay policies?
5. What scale-invariance and raster-tolerance tests are strong enough to prove
   the containment algorithm is format-free?
6. Which encoding constraints belong in render profiles versus publishing
   adapters, so graphics geometry is not coupled to a platform API?

## 8. Effect on the pending ruling

The later Sparring ruling must reconcile SOW-01, this SOW-02 amendment, the
Principal's cited research, and live DuckTyper bytes. It must explicitly decide:

- the five delivery profiles and four geometry profiles;
- canonical dimensions and alternate-resolution proof points;
- the separation of physical containment, platform safe areas, editorial safe
  areas, and intentional bleed;
- whether the two 9:16 targets reuse one render or require variants;
- the measurement oracle and fate of the handwritten A4 evaluator; and
- how platform specifications are versioned and revalidated without embedding
  transient website guidance in core scene logic.

No source implementation, manifest generation, checkpoint B, render acceptance,
or held PR work is authorized by this amendment.
