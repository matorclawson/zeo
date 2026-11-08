# Comicana in the Prof Rod world

The same visual vocabulary, adapted to the existing **2D cardboard cutout world**: shared cream stock, cut edges, visible core depth and lighting; actual brand colors and registered typefaces. These are original drawings, not book scans.

## Current implementation and page examples — 23 October 2026

[Latest full comic pages in both brands](wordless-pages-2026-10-23-doorway-headings/README.md) · [Updated book coverage map](COMICANA_BOOK_MAP.md) · [Measured Symbolia labels](symbolia-labels-2026-10-22/README.md)

The latest page revision corrects the doorway/brush silhouette and replaces repeated role badges with THE TRAP, THE IDEA and THE WAY OUT. It uses the normal DuckTyper engine and existing native machinery. These are review previews: latest doorway/heading receiving is pending; phone-scale scene size and fixture outro attribution remain open. Full source qualification/integration and StoryA production acceptance remain unfinished. The daily-format reference is not published here.

## Prof Rod: a native scene

Six wordless diagnostic beats in the existing lab set, using the approved Prof Rod rig and staged server. This demonstrates the new primitives in their world; it is not an approved production story.

| A signal | An idea |
| --- | --- |
| ![Prof Rod reacts to a failed server with cutout emanata.](story/page-1.png) | ![Prof Rod thinks of an idea in a native cardboard thought balloon.](story/page-2.png) |
| **Electronic signal** | **A noisy snag** |
| ![An electronic picture balloon in the lab.](story/page-3.png) | ![A symbolic boom balloon in the lab.](story/page-4.png) |
| **A cold response** | **A working server** |
| ![A cold picture balloon, using the spline contour extension.](story/page-5.png) | ![The restored server and Prof Rod, with a native reflection mark.](story/page-6.png) |

[Rendered cover](story/page-0.png) · [Fixture outro](story/page-7.png)

## Balloons extend the existing spline system

Thought, speech, whisper, boom, electronic, cold, scroll and ribbon all use the existing `boxOrganicPath` kernel. Optional contour treatments extend that kernel. There is no separate hand-drawn balloon enclosure library.

Text and pictures use the same content rectangle. Contour bounds reserve the rim, depth and tails; lettering retains its authored size and refuses overflow. A compound picture balloon or labelled object is one physical cardboard sheet.

| Prof Rod | zeroemployeeorg |
| --- | --- |
| ![Prof Rod spline balloon family.](profrod/sheets/fumetti.png) | ![zeroemployeeorg spline balloon family.](zero-employee/sheets/fumetti.png) |
| ![Prof Rod registered sound lettering.](profrod/sheets/lettering.png) | ![zeroemployeeorg registered sound lettering.](zero-employee/sheets/lettering.png) |

## Explore the native components

Each world has 230 rendered examples across 17 visual families. The same components resolve each world's actual committed brand descriptor. Construction sheets are authoring studies; approved cast masters remain unchanged.

[Prof Rod SVG recipes](profrod/CATALOG.md) · [zeroemployeeorg SVG recipes](zero-employee/CATALOG.md) · [Book coverage map](COMICANA_BOOK_MAP.md) · [Implementation guide](COMICANA.md#native-world-rendering)

| Family | Prof Rod | zeroemployeeorg |
| --- | --- | --- |
| Spline picture and voice balloons | [Open](profrod/families/fumetti.md) | [Open](zero-employee/families/fumetti.md) |
| Reactions and symbolic marks | [Open](profrod/families/indicia.md) | [Open](zero-employee/families/indicia.md) |
| Object shorthand | [Open](profrod/families/objects.md) | [Open](zero-employee/families/objects.md) |
| Sound lettering | [Open](profrod/families/lettering.md) | [Open](zero-employee/families/lettering.md) |
| Labels and signs | [Open](profrod/families/tagatons.md) | [Open](zero-employee/families/tagatons.md) |
| Recurring situations | [Open](profrod/families/situations.md) | [Open](zero-employee/families/situations.md) |
| Motion trajectories | [Open](profrod/families/motion.md) | [Open](zero-employee/families/motion.md) |
| Vertical motion and echoes | [Open](profrod/families/vertical.md) | [Open](zero-employee/families/vertical.md) |
| Print textures | [Open](profrod/families/textures.md) | [Open](zero-employee/families/textures.md) |
| Panel borders | [Open](profrod/families/borders.md) | [Open](zero-employee/families/borders.md) |
| Eye construction studies | [Open](profrod/families/teteology.md) | [Open](zero-employee/families/teteology.md) |
| Mouth construction studies | [Open](profrod/families/oralology.md) | [Open](zero-employee/families/oralology.md) |
| Construction volumes | [Open](profrod/families/morf.md) | [Open](zero-employee/families/morf.md) |
| Boom volume | [Open](profrod/families/volume.md) | [Open](zero-employee/families/volume.md) |
| Existing approved cast | [Open](profrod/families/cast.md) | [Open](zero-employee/families/cast.md) |
| Drawing details | [Open](profrod/families/drawing.md) | [Open](zero-employee/families/drawing.md) |
| Object actions and perspective | [Open](profrod/families/licence.md) | [Open](zero-employee/families/licence.md) |

## Existing machinery extended

- `CardboardArtwork` sends composed React ink through the existing native set/rig material compiler. Alpha, holes and per-subject IDs are preserved.
- `ComicanaWorld` binds real descriptor palette roles and registered bubble, effect and label typefaces. Measurement and paint use the same face and weight.
- The organic bubble kernel gains optional edge treatment, authored spike reach and same-pass contour bounds. Default geometry and seed behavior remain unchanged.
- The common comic panel binds the world and reserves the full picture-balloon footprint before painting.

[Validation and source status](VALIDATION.md). This preview supersedes the earlier generic art direction. It does not imply source integration, creative approval or release approval. Oversized unchanged Quackster SVG outputs are represented by their cast PNG sheet, with the existing rig renderer retained as their source.

sow: dt-comic-slides-SOW-01
