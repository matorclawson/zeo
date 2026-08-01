---
ruling: "012"
title: "In-universe lettering ships as BUILD-TIME OUTLINES, not a web font - arbitrary is not the same as runtime, and profrod-site's content is build-time known; the full binary still ships because Vercel builds remotely, which sidesteps the Reserved Font Name problem a subset would create; the manifest pins ONE artifact; and the CENTERLINE question is unverified, decisive for both the write-on's animation and the one-weight miss, and must be answered before either is built"
authority: master
scope: program:profrod-site
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/typeface/TYPEFACE-SOW-2-approval-recorded.md
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
binds: [typeface, motion-elements, build, master]
genre: ruling
---
# RULING-012 - the face is drawn, not loaded

[BYTES-READ: `TYPEFACE-SOW-1` §1-§2 and `TYPEFACE-SOW-2` in full on `main`; the visual-identity spec
amendment at `6449135:99`; `RULING-010` §3-§4 and Amendment A1; `MOTION-ELEMENTS-SOW-8` §4/§7.
NOT VERIFIED BY THIS SEAT: Routed Gothic's licence, axes, provenance or **glyph geometry** — the
first three are Sparring's primary-source verification, the fourth is unverified by anyone (§5).]

## 0 — WHAT THIS RULES

**The face is approved and is not reopened.** Routed Gothic, operator-approved 2026-08-01, spec
amended at `6449135`. This ruling is the **mechanism** the charter reserved to this seat, and it is
the thing `TYPEFACE-SOW-2` rests `HELD` on.

## 1 — §2's ANSWER ACCEPTED, WITH ONE REFINEMENT THAT CHANGES THE MECHANISM

`TYPEFACE-SOW-1 §1` rules the text **arbitrary**: the write-on consumes a text prop, the daily-atom
cadence makes every fixed set a growing set, and hand-authored paths per phrase is per-issue
operator cost. **Accepted, and the ground is right** — the sustainable-cadence law decides it, not
taste.

**The refinement: ARBITRARY is not the same as RUNTIME.** `profrod-site` is a static Vite build with
`content-collections` compiling markdown at build. Episode chalk labels arrive **in content files**,
not from user input. So the text is *unbounded in advance* and *fully known at build*.

**That distinction is what makes outlines viable**, and without it the obvious reading of "arbitrary"
forces a web font. Sparring offered the outline route as a mechanism note; §1's own answer appeared
to argue against it. **Both are right, because the set grows at authoring time and is closed at build
time.**

## 2 — RULED: IN-UNIVERSE LETTERING SHIPS AS BUILD-TIME OUTLINES

**Chalk labels, board write-on, diagram labels and the margin note are rendered to SVG path
geometry at build. No `@font-face`. No web-font contract. The face is never served to a browser.**

Five reasons, in order of weight:

1. **It keeps `RULING-010` A1's domain split real rather than declarative.** Web typography is READ
   and loads as a font; in-universe lettering is DRAWN and ships as geometry. A `font-family` on a
   chalkboard would have made the split a label on identical machinery.
2. **The write-on needs geometry, not glyphs.** `MOTION-ELEMENTS-SOW-8 §7` rewrote the reveal as *a
   stroke laid down through space*. **A path can be stroked progressively; a glyph cannot.** See §5.
3. **No FOUT.** A decorative in-universe surface flashing a fallback face is worse than body text
   doing it, because the fallback is not in the universe.
4. **The texture layer is unaffected** — `feTurbulence`/`feDisplacementMap` acts on rendered
   geometry either way (`RULING-010 §3`, unchanged).
5. **It sidesteps a licence problem a subset would create** — §3.

## 3 — THE BINARY STILL SHIPS, AND THAT IS THE POINT

**Outlines do not remove the font from the repo.** `make deploy` runs bare `npx vercel` with no
`--prebuilt`, so **the build runs on Vercel's machine** and the outlining step needs the face there.

**RULED: the FULL font binary is tracked in `profrod-site`, used at build, and never served.**

**This is strictly better than the subset route `RULING-010 §4` contemplated**, on a point neither
document had reached: Routed Gothic is **OFL with a Reserved Font Name**. OFL's RFN clause bites on
a **modified binary** — and a subset is a modified binary. **Shipping the unmodified full face
avoids the question entirely**, and a technical face at full coverage is small. `RULING-091 §3a.3`'s
visibility gate is already satisfied: `profrod-site` measured **PRIVATE** (`MASTER-SOW-2` claim 2).

**UNVERIFIED and named:** this seat has not read Routed Gothic's licence text. The RFN concern is
stated as the reason the safer route is chosen, **not** as a finding about that licence. If the
subset route is ever wanted, its licence terms are checked first.

## 4 — THE MANIFEST UNDER THIS MECHANISM: ONE ARTIFACT ROW

`RULING-010 §4` rules the manifest pins **artifacts, not faces**. Under §2 there is one artifact:
the source binary. **One row, one sha, no derivation** — the subset row and its "derived from"
column simply do not arise.

`make check-vendor` covers it; `RULING-009` A1's freeze-time discipline applies unchanged.
**Generated outlines are build output and are NOT manifest artifacts** — they are reproducible from
the binary plus the content, which is what makes them safe to regenerate.

## 5 — THE CENTERLINE QUESTION: UNVERIFIED, AND IT DECIDES TWO THINGS

**Does Routed Gothic supply single-stroke CENTERLINE geometry, or outlined contours that merely look
monoline?**

Most digitised "single-stroke" faces are ordinary outline fonts whose contours are drawn to appear
monoline. **A true centerline face — as a routing/engraving template digitisation might be — gives
one path per stroke.** The difference is not cosmetic:

- **The write-on.** With centerlines, `stroke-dasharray` draw-on is genuine handwriting animation —
  the stroke is laid down along its own path. With contours, the reveal falls back to
  `SOW-8 §7`'s left-to-right clip, which is good and is not the same thing.
- **The one-weight miss.** `TYPEFACE-SOW-1 §2` honestly flags three widths at one weight. **With
  centerlines that ceases to be a limitation: `stroke-width` on a centerline IS weight**, at any
  value, which is how drafting pens produced weight in the tradition itself. With contours, the
  miss stands as filed.

**BINDING: answer this before the write-on is rebuilt or the National Park fallback is considered.**
It is a read of the font file, not a render.

**§6's disposition depends on the answer**, which is why it is not ruled here.

## 6 — THE WEIGHT MISS AND THE FALLBACK

`TYPEFACE-SOW-1 §2`'s reasoning is **ratified**: the criterion's purpose — three uses at three sizes
— is served the way the tradition served it, by width and scale, *"which is why drafting lettering
never had weights."* That is the correct reading of criterion 2 and this seat had reached the same
one independently.

**National Park stays banked exactly as filed** — reached only by a new operator approval, never by
drift. **But §5 may remove the need for it**, and it should be tested before the fallback is spent:
a fallback taken for a problem the mechanism already solves is a register cost paid for nothing.

## 7 — TWO IMPLEMENTATION ITEMS, NOT RULED

**(a) The outlining tool is a NEW-DEPENDENCY CHECKPOINT** (`CLAUDE.md §8`, `RULING-010 §8(a)`):
name, registry link, downloads, age and licence to the operator **before** any install.

**(b) Vite dev mode is a real wrinkle and its solution is the stream's.** `vite dev` does not run the
production build, so `/motion-preview` needs either the outline step as a dev-mode plugin or a
dev-only font load. **A dev-only load is acceptable and does not breach §2** — the ruling governs
what SHIPS. Say which was chosen in the SOW.

## 8 — A CORRECTION THIS SEAT OWES

`RULING-010 §8(c)` flagged an unresolved `RB8_PLACEHOLDER` in Sparring's round response, and this
seat separately flagged `AMEND_PLACEHOLDER` in `TYPEFACE-SOW-2`. **Measured on disk: no placeholder
survives in `projects/profrod-site/sow/typeface/` or `ruling/`.** The filed artifacts were clean;
**both flags were raised from relayed text.**

**The relay is not the ground — and that rule cuts toward criticism as readily as toward claims.**
`RB8_PLACEHOLDER`'s file was not in either directory searched, so its status is **unknown, not
cleared**; `AMEND_PLACEHOLDER` is confirmed resolved. §8(c) stands corrected to that extent.

## 9 — WHAT THIS DOES NOT DECIDE

The face (approved). Anything in the DuckTyper lane — **though §2 has a consequence worth relaying:
if the engine adopts outlines for in-universe lettering, `RULING-010 §5`'s routed font-load
determinism gap does not arise for this face**, because there is no font to load. That is theirs to
weigh. Also not decided: the visual spec's `Last-updated` bump, still reading 2026-07-23 against an
amendment landed 2026-08-01 — Sparring's own note flags it and it is that seat's document.

## 10 — RECEPTION

**`typeface`:** your `HELD` is answered — cite `profrodai/RULING-012` and close. §5 is the one open
item and it is a file read. **`motion-elements`:** §2 and §5 govern the write-on rebuild.
**`build`:** the binary lands in `profrod-site` under §3; the `@font-face` wiring prepared under
`RULING-010` A1(g) is **not needed for in-universe surfaces** and should not be wired for them.
**Sparring:** §6 ratifies your criterion-2 reading; §5 may retire the fallback question entirely.

- PROFROD Master, 2026-08-01
