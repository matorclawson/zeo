# The Lexicon of Comicana: book-to-engine map

Source: the operator-supplied Mort Walker PDF,96 PDF pages, SHA256 `381a29db2ca57607715a02b7c1df175753f0b972e2521a806f4eb0f0a427eaba`.
References below are **PDF page numbers** (the printed page is usually one higher).
Definitions and drawings are our own. No book drawings, licensed comic characters,
scans or extracts are distributed with the assets.

The implementation separates drawable vocabulary, composition machinery and
writing guidance. A book chapter being accounted for does not mean that its
satirical advice becomes an automatic product rule.

| Book section                                               | Concrete implementation                                                                                                                                              | How it is used                                                                                                                                                                                                                                               |
| ---------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Introduction and contents,1–12                             | This inventory and the exported semantic capability catalog                                                                                                          | Names the drawing families; introductory prose is not an SVG                                                                                                                                                                                                 |
| Teteology,13–16                                            | `ComicanaEyes`, `ComicanaMouth`, `ComicanaFaceStudy`;14 eye and11 mouth variants                                                                                     | Independent construction features for asset authors; the existing cast still uses its approved expression heads                                                                                                                                              |
| Oculama,13                                                 | Neutral, happy, sad, angry, goofy, fed-up, swacked, sophisticated, surprised, proud, amused, asleep, unconscious and crottled studies                                | Eyes carry expression, not a text emoji font                                                                                                                                                                                                                 |
| Oralology and protusilation,14–15                          | Smile, frown, smirk, sneer, slerm, open, flat, tongue, taste, exhausted and absent-mouth studies                                                                     | Mouth and tongue can be composed separately from the eyes; existing speech-conflict rules govern actual cast faces                                                                                                                                           |
| Face props,16                                              | Existing registered face/head signs plus `ComicanaMark` reaction symbols                                                                                             | Existing master, sign-layer and mobile-visibility mechanisms remain authoritative                                                                                                                                                                            |
| Morfs and silhouettes,17–18                                | `ComicanaMorf` balloon/bean/box; `ComicanaSilhouette`; actual Prof Rod/Mator/Quackster silhouette pairs in the atlas                                                 | Silhouettes mask the real subject alpha; no stand-in icon. The cast examples use checked masters and approved resting heads                                                                                                                                  |
| Types, costume, role signs and politotypes,19–24           | Original hat/cap/mortarboard illustrations; `ComicanaTag` door, desk and hand signs; hourglass allegory                                                              | Composable costume and role cues. A face, body shape, gender or costume does not automatically assign intelligence or morality. Named copyrighted characters and dated group caricatures are not copied                                                      |
| Emanata, plewds, squeans, spurl, crottles and thrush,27–28 | Named marks and independently composable eye studies                                                                                                                 | Authored subject and intensity; dazed signs do not infer intoxication or a medical condition                                                                                                                                                                 |
| Object emanations and lapsebeams,28                        | Waftarom, indotherm, solrads, lapsebeams and neoflect                                                                                                                | Meaning attaches to the actual subject or an explicit scene annotation                                                                                                                                                                                       |
| Hites/vites/dites/briffits,29–30                           | Four distinct marks                                                                                                                                                  | Horizontal and vertical motion strokes, surface shine, reflected glass and departure dust remain different devices                                                                                                                                           |
| Sphericasia,31–32                                          | Swalloop with an open whitope gap; agitrons and direct-a-tron; throwatron, sailatron, staggeratron, swishatron, balumpatron and turnatron                            | The gap and arrow show direction; trails cannot reverse direction merely to fit                                                                                                                                                                              |
| Pen strokes and print textures,33–34                       | `ComicanaShade`: hatch, crosshatch, stipple, halftone, wash, doubletone, craftint, ross-board, dry-brush, splatter, daub, inkblot, screen, Ben-Day, coquille, tusche | Original digital texture equivalents, masked to the supplied subject. Not imitations of the named artists' personal strokes or exact commercial board materials                                                                                              |
| Lucaflect,35                                               | Reflected-window mark, plus vites/dites                                                                                                                              | An actual selected reflective-surface cue, not an automatic material claim                                                                                                                                                                                   |
| Blurgits,36                                                | `ComicanaEcho`; authored `comicana.echoes`                                                                                                                           | Repeats actual cast positions in all four directions; pre-freeze and paint share the full swept allocation                                                                                                                                                   |
| Fumetti,37–40                                              | `ComicanaBalloon`, `ComicanaTextBalloon`, shared `ComicanaBalloonFrame`; thought, electronic, cold, speech, whisper, boom, scroll, ribbon                            | Picture and measured text forms. Electronics means a transmitted signal. Text SVGs embed the registered measured font in atlas exports                                                                                                                       |
| Borders,41–43                                              | Plain, memory, dream, meanwhile, impact, open, oval, irregular, wandering, vignette, mourning                                                                        | Shared panel authoring and painter. Oval frames refuse masking an authored subject or lettering                                                                                                                                                              |
| Morality play,44                                           | Existing character canon and explicit authoring; no appearance-to-morality selector                                                                                  | A writing convention to examine, not an inference engine or a replacement cast                                                                                                                                                                               |
| Onomatopoeia,45–46                                         | Existing `sfxText` plus `ComicanaLettering` plain/impact/quiet/tremble/rise/fall/echo                                                                                | Measured lettering, no squeezing a long word. Scene sound still needs its visible source                                                                                                                                                                     |
| Symbolia,47                                                | Idea, sleep Zs/log, pillow, crossed bandage, paint can, folded rug, sparse bricks and distant birds                                                                  | Direct SVGs, pictorial thoughts, annotations or standalone illustrations                                                                                                                                                                                     |
| Symbolia,48                                                | Patch, price tag, banknote, labeled bag, sparse-window skyline, ghost, bone, coded bottle, bindle                                                                    | Original object shorthand; bag contents and role labels require author input                                                                                                                                                                                 |
| Symbolia,49                                                | Footprints, worn shoe, linked sausages, moon, imaginary bomb, black eye, extinguished bulb, toothache, symbolic ball-and-chain                                       | Pictorial conventions; no inference of real harm, health, currency or a real product                                                                                                                                                                         |
| Paperwork and waterworks,50                                | Typed letter, handwritten note, newspaper, paper stack; ripple, splash, spout, swimmer, dive, wake, waterfall, ocean; cake, hospital bed and progress chart          | Different drawings for different meanings; not the same rectangle with another name                                                                                                                                                                          |
| Maladicta,51–52                                            | Jarns, quimps, nittles, grawlix                                                                                                                                      | Symbolic frustration, no profanity generator or censored text required                                                                                                                                                                                       |
| Licentia,55–56                                             | Asset-author construction APIs and explicit typed scene intent                                                                                                       | The satirical licence itself is not a product permission mechanism                                                                                                                                                                                           |
| Muscloma,57                                                | Balloon/bean/box construction; existing approved drawing-substitution rigs                                                                                           | New muscles/limbs on a named cast member remain actual master/rig work; a stock volume never replaces its body                                                                                                                                               |
| Mortality,58                                               | Authored sequence/time continuity; existing timeline and character canon                                                                                             | Age progression is a story decision. No random aging is added to rendering                                                                                                                                                                                   |
| Mayhemia and physiocomica,59–61                            | `ComicanaObjectAction`, `planComicanaObjectAction`, `ComicanaPassage`; rest/squash/stretch/flatten/hover/recover                                                     | Actual-object transforms and a real contour-shaped hole. Fixture983 explicitly returns the parcel to its intact shape. No cast joint range is widened                                                                                                        |
| Telecomications,62                                         | Text/picture balloons accept actual authored content; object illustrations and existing speaking cast                                                                | Talking objects are available to asset/scene authors. Ordinary dialogue still uses the existing bound-speaker kernel; this library does not silently turn a background object into a cast speaker                                                            |
| Digitons,63                                                | `ComicanaDigitons`3/4/5-finger construction studies and existing rig hand families                                                                                   | Count includes the thumb; approved cast hand counts and grips are unchanged                                                                                                                                                                                  |
| Tagatons,64                                                | `ComicanaTag`, four measured label carriers; existing instructional carriers/captions                                                                                | Labels are authored explicitly, refuse overflow and supplement the drawing                                                                                                                                                                                   |
| Bulbonics and recurring gags,66–72                         | `SITUATION_DEVICES`:18 setting/prop drawings plus6 painted-corner phases; existing costume, balloon and action primitives                                            | Reusable island, bottle, ladder, paint, crystal-ball, cookie-jar, cake/file, snowman, saucer, lighthouse, tunnel and other drawings. Six original wordless beats preserve the room, brush and newspaper; descriptive API names are not invented Walker terms |
| Drawing techniques,74–81                                   | Morf and feature construction; `ComicanaDetail` hair, ear, foot, shoe, ground shadow, button, wrinkles, cloud; `ComicanaPerspective`                                 | Neutral drawing studies and existing approved cast construction. No tracing of the book's examples                                                                                                                                                           |
| Common mistakes,82                                         | Existing lettering fit, speaker/tail binding, cast proportions, environment checks; new cue/echo/oval admission                                                      | Inspect the actual render and visible cause of each effect. Tests cannot certify a compelling story                                                                                                                                                          |
| Art-speak,84–86                                            | Visual review of the actual artifacts                                                                                                                                | Satirical criticism is not a new drawing primitive or an automatic approval test                                                                                                                                                                             |
| Universal-symbol appendix,87                               | Semantic catalog with separate meanings, actual vector drawings and source-bound authoring                                                                           | A shared visual vocabulary, not a claim that every culture reads every symbol identically                                                                                                                                                                    |
| Cartoon-motion appendix,88                                 | Hover, object squash/stretch/recovery, actual motion echoes, subject-shaped passage, existing poses and authored sequence                                            | These are comic conventions. They do not change physical mechanism facts in a technical lesson                                                                                                                                                               |
| Summary,89; back matter,90–96                              | This map and reproducible artifact inventory                                                                                                                         | Summary, publisher and museum information add no primitive and are not application data                                                                                                                                                                      |

## Using the primitives

All components are exported from `@sa/comic-primitives`. A standalone object-led
comic uses the normal protocol/carousel path:

```yaml
characters: []
# ...slides/panels...
comicana:
  cues:
    - kind: parcel
      subject: scene
      presentation: illustration
      action: squash
```

The compiler chooses the illustration's room and avoids other authored content.
Actions require a scene illustration: they cannot be used to deform a named cast
member. A cast-free comic is admitted only when every panel actually contains an
explicit standalone illustration. Empty decks do not become valid. The automatic cover retains the opening
illustration, without copying reaction annotations or inventing a cover character.

Asset builders can compose textures, labels, voice balloons, perspective and
construction parts directly. `ComicanaTextBalloon` and `ComicanaTag` measure the
chosen text size and refuse overflow; they do not shrink letters or invent copy.
Their scene caller owns speaker binding, frame allocation and final phone size.
The ordinary dialogue kernel is still the canonical spoken-story path.

```tsx
<ComicanaTextBalloon balloon="electronic" text="Can you hear me?"
  width={400} height={260} fontSize={24} />
<ComicanaShade kind="dry-brush" width={180} height={145}>
  {actualSvgSubject}
</ComicanaShade>
<ComicanaPassage width={180} height={145}>{actualSvgSubject}</ComicanaPassage>
```

Render the full book-family atlas with the existing dependencies and local font
vault. It emits standalone SVGs, family PNGs, HTML, PDF, exact asset hashes and
cast silhouette input identities:

```sh
node --import tsx --import dotenv/config packages/comic-primitives/scripts/render-comicana-book.tsx /absolute/output/atlas
```

Render `983-fixture-comicana-object-action` through `dt comic-slides-render` to
inspect actual large illustrations and temporary cartoon deformation in the
normal PNG/PDF product. The earlier981 fact-preserving and982 character-motion
diagnostics remain useful. No fixture is production or story acceptance.

## Recurring situations: visible setup and payoff

The recurring-gag section (PDF67–72) now has standalone vector settings and props,
not only writing guidance. `SITUATION_DEVICES` lists their meanings and page
references. These descriptive names are our authoring identifiers, not additional
lexicon terms attributed to Walker. All24 new drawings are also ordinary
`ComicanaMark` kinds and work through the same protocol cue schema and allocator.

The six `corner-*` kinds are original scene compositions: setup, paint, trap,
idea, bridge and escape. The brush, room, exit and newspaper persist between
beats. The newspaper is visible from the setup; the solution visibly moves it
across the wet floor. The brush's face changes at the trap. No spoken explanation
or paragraph is necessary to establish the action.

```yaml
characters: []
# within a single panel
comicana:
  cues:
    - kind: corner-trap
      subject: scene
      presentation: illustration
```

`984-fixture-comicana-painted-corner` renders this six-beat sequence through the
normal PNG/PDF product. A scene builder can instead use
`<ComicanaPaintedCorner phase="bridge" />` inside its SVG with the normal Comicana
paper/accent CSS variables. These generic cartoon objects do not change an
approved named cast master. The atlas provides standalone SVGs and typed recipes
for every setting, prop and beat.
