# Next scope — renderer-owned painted-primitive enumeration

Prepared: 2026-09-21 · Successor seat, while PR182 awaits re-approval.
Status: **design only. No code written.** Implementation starts from a fresh `origin/main`
after PR182 merges, per the handover and the elders' next-scope direction.

## Why request-only coverage is not enough

PR182 derives one inventory entry per captured render request
(`render-request:<index>`). That is a faithful record of what was *asked for*. It is not a
record of what was *painted*, and the gap is not incidental — it is structural.

`packages/image/src/renderer/entry.tsx` `buildElement()` decides what to paint from
conditions computed inside the renderer, which no request record carries:

```tsx
const showCtaLockup =
  isLast && (slide?.type === "cta" || Boolean(cta?.text)) && Boolean(cta?.text);
const showTitlePlate = Boolean(coverSlide?.isCover);
```

A request says "render slide 2 at 1080×1080". It cannot say "and a `CtaLockup` was
composited over it". Both `TitlePlate` and `CtaLockup` are absolutely-positioned overlays
layered on top of `ComicSlideCore` (RULING-341 §4), decided at render time.

## The actual paint tree to enumerate

Established by reading the render path, deepest last:

| Layer | Owner | Conditional? |
|---|---|---|
| `TitlePlate` | `entry.tsx` overlay | yes — `coverSlide.isCover` |
| `CtaLockup` | `entry.tsx` overlay | yes — `isLast && cta.text` |
| `ComicFrame` + top/bottom chrome | `ComicSlideCore` | no — always, `CHROME_TOP=48`, `CHROME_BOT=40` |
| `PanelLayout` → `PanelCore` per panel | `ComicSlideCore` | per layout |
| `NarrativeStage` (background) | `PanelCore` | per panel |
| `CharacterAdapter` | `PanelCore` | per character |
| `BubbleAdapter` (dialogue) | `PanelCore` | per bubble |
| `SfxNode` | `PanelCore` | per SFX |
| `OutroSlide` | `entry.tsx` | for `comic-outro` requests |

None of these appear in a request record. All of them paint pixels a checker would need to
measure — this is exactly the "browser-added chrome, title/CTA overlays, background
internals, outro defaults, fonts and assets" the PR182 docs list as unenumerated.

## Design constraint the elders already fixed

The collector must be **renderer-owned and receipt-bound**. Packet authors cannot choose
omissions — that boundary is what PR182 established and must not regress. Concretely:

- Enumeration happens inside the render pass, where `buildElement` already knows what it
  composited, and is written into the receipt the verifier hashes.
- The evaluator keeps reading the inventory from the trusted binding only. No new path
  may let a packet supply or amend its own entries.
- Coverage is promoted to `complete` **only** by a collector that enumerates this whole
  tree plus its dependency closure (fonts, assets, versions). Until then it stays
  `render-requests-only` and holds. Never relabel without the enumeration.

## Suggested shape

1. Have the render pass emit a painted-node record per composited element: stable id,
   kind, source pointer, definition digest, frame/slide indices — the same entry shape
   `TrustedPrimitiveInventory` already defines, so the evaluator needs no new contract.
2. Capture it in `writeComicSlideReceipt` alongside the existing inputs, so it is covered
   by `inputsDigest`/verifier identity and cannot be edited post hoc.
3. Extend dependency provenance: font faces actually used, resolved asset paths, and
   installed package versions that affect paint.
4. Only then consider `coverage: "complete"`, gated on the dependency closure also being
   enumerated.

## Explicitly out of scope here

Aggregation/attribution semantics, per-defect seeded minima, independent raster checkers,
safe-zone profiles. Those are separate retained obligations and none of them are unblocked
by enumeration alone — enumeration is the prerequisite that makes them expressible.

## Sequencing note

This work must **not** start on the PR182 branch. It begins from a fresh `origin/main`
after PR182 merges, as one coherent PR. Starting it now would stack a second PR on an
unmerged base — the exact pattern the handover warns against, and the same sequencing
error that cost PR182 its approval when the follow-up commit was pushed to it.
