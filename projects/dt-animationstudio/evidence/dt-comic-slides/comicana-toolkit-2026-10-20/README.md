# Comicana: visual storytelling toolkit

**230 reusable SVG drawings and variants**, including **24 new situation drawings** and an original wordless comic. Based on the visual vocabulary explored in Mort Walker’s *The Lexicon of Comicana*.

## A way out

A brush paints itself into a corner, notices the newspaper already beside it, and uses it to reach the exit. These are actual comic-renderer pages, with no dialogue or explanatory captions in the story.

| 1 · Begin painting | 2 · Keep going |
| --- | --- |
| ![A brush begins painting; a newspaper is already visible beside the exit.](assets/story/page-1.png) | ![The brush paints more of the floor.](assets/story/page-2.png) |
| **3 · Trapped** | **4 · An idea** |
| ![The brush is stranded behind wet paint.](assets/story/page-3.png) | ![The brush notices the newspaper.](assets/story/page-4.png) |
| **5 · Make a path** | **6 · A way out** |
| ![The newspaper forms a path across the wet paint.](assets/story/page-5.png) | ![The brush reaches the exit using the newspaper.](assets/story/page-6.png) |

[Cover](assets/story/page-0.png) · [Fixture outro](assets/story/page-7.png)

## New: recurring situations

18 reusable settings and props, plus six composed story beats. The same brush, room, newspaper and exit persist across the sequence.

![24 new setting, prop and story drawings](assets/atlas/situations.png)

## Explore the whole toolkit

[**All 230 downloadable SVGs and component recipes**](CATALOG.md) · [**Book-to-engine coverage map**](BOOK_MAP.md)

| Drawing family | Preview |
| --- | --- |
| Recurring situations and story beats | [Open the visual sheet](families/situations.md) |
| Reactions and symbolic marks | [Open the visual sheet](families/indicia.md) |
| Motion trajectories | [Open the visual sheet](families/motion.md) |
| Vertical motion and actual-subject echoes | [Open the visual sheet](families/vertical.md) |
| Object shorthand, paperwork and water | [Open the visual sheet](families/objects.md) |
| Pen and print textures | [Open the visual sheet](families/textures.md) |
| Panel borders | [Open the visual sheet](families/borders.md) |
| Picture and speech balloons | [Open the visual sheet](families/fumetti.md) |
| Expressive lettering | [Open the visual sheet](families/lettering.md) |
| Measured labels and signs | [Open the visual sheet](families/tagatons.md) |
| Eyes and expressions | [Open the visual sheet](families/teteology.md) |
| Mouths and tongues | [Open the visual sheet](families/oralology.md) |
| Character construction volumes | [Open the visual sheet](families/morf.md) |
| Boom balloon volume | [Open the visual sheet](families/volume.md) |
| Actual-cast silhouettes | [Open the visual sheet](families/cast.md) |
| Drawing details | [Open the visual sheet](families/drawing.md) |
| Object actions, perspective and passage | [Open the visual sheet](families/licence.md) |

## Use a drawing in a comic panel

```yaml
characters: []
comicana:
  cues:
    - kind: corner-trap
      subject: scene
      presentation: illustration
```

```tsx
<ComicanaMark kind="message-bottle" />
<ComicanaMark kind="corner-bridge" />
```

The components are exported by `@sa/comic-primitives`. The catalog provides the component and props for each standalone SVG.

## Status and provenance

Original vector artwork, not scans or copied drawings from the supplied book. Construction studies and generic cartoon objects do not replace approved named-cast masters.

This is a reviewable development artifact, not an approved production story. The inspected comic and atlas render successfully; 125 focused Comicana tests pass. The complete normal gate remains red with the same 83 failure cases as the recorded base and no additional cases. Source review and integration remain separate.

Source snapshot: exact base `e787160d51319acc2d605f28946e406fe52b9e4e` plus full patch SHA256 `6a4fdce2f91a68e2673980e29e0457c6359df4a641a16ef06688817028255ad0`. The source is staged, uncommitted and unpushed. Publication of this visual record does not grant source, art or release approval.

sow: dt-comic-slides-SOW-01
