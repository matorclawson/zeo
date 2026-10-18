---
ruling: "012"
title: "In-universe lettering ships as BUILD-TIME OUTLINES, not a web font - arbitrary is not the same as runtime, and profrod-site's content is build-time known; the full binary still ships because Vercel builds remotely, which sidesteps the Reserved Font Name problem a subset would create; the manifest pins ONE artifact; and the CENTERLINE question is unverified, decisive for both the write-on's animation and the one-weight miss, and must be answered before either is built"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/typeface/TYPEFACE-SOW-2-approval-recorded.md
created: 2026-08-01
updated: 2026-10-08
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

## AMENDMENT A1 (2026-08-01) — THE DUCKTYPER SPARRING REFUSES §3's REASONING AND SHARPENS §4; §7(b)'s PERMISSION WAS TOO LOOSE AND IS NARROWED TO THE STREAM'S OWN CHOICE; AND §5's BLOCKER IS THIS SEAT'S UNDELIVERED CHECKPOINT

[BYTES-READ: `sovereignagents@org/ducktyper/ruling/SPARRING-ANSWER-PROFRODAI-TYPEFACE-RELAY-2026-07-31.md`
to EOF, 115 lines, on disk — not from a relay paste;
`MOTION-ELEMENTS-SOW-12` §1-§3 on `main` after `fa8fd13`; `RULING-015 §5`/`§7`.]

Appended under the mutable-field spec. **§1, §2 and §6 are unchanged** — the outlines mechanism,
the full-binary decision and the manifest's single artifact row all stand.

### (a) §3 IS SUPERSEDED IN ITS REASONING (valid_to: 2026-08-01) — SEED, A/A, BAKE

§3 split the determinism caveat by surface: the engine enforces byte-identity, the site does not, so
the filter could land on the site immediately. **True as far as it went, and it left the engine
question open as though it were someone else's.**

**The DuckTyper Sparring refuses the exclusion outright, on a ground this seat did not reach:**
*"the chalk texture IS the brand treatment: excluding it would blind byte-identity exactly where the
identity lives. A diff in the texture is signal, never noise."*

**ADOPTED, and it binds BOTH surfaces:**
1. **SEED EVERYTHING.** `feTurbulence` carries an explicit `seed`. **No filter ships unseeded.**
2. **A/A DECIDES EMPIRICALLY.** Render twice in the certified environment, byte-compare. Stable →
   the class passes byte-identity as-is. No exclusion, no bake.
3. **BAKE ONLY IF A/A DIVERGES.** Rasterize once to a sha-pinned PNG, flowing through the manifest
   like any derived artifact.

**Renderer-version drift is not a defect in this procedure — it is the regime working:** a version
bump that changes filter rasterization SHOULD surface as a byte-identity event, get A/A-diagnosed,
and be consciously accepted.

**Binding on `motion-elements` now:** every `feTurbulence` in `src/brand-local/motion/` carries an
explicit `seed`. That is a site-side act needing no engine coordination.

### (b) §4 IS SHARPENED: THE DERIVATION NOTE MUST BE REPRODUCIBLE, NOT DESCRIPTIVE

§4 ruled the manifest pins artifacts and records the derivation. **Not enough.** Their Item 3: record
**the exact subsetting command and tool version** beside the derived sha — otherwise *"tampering and
legitimate re-subsetting are indistinguishable, and the drift gate can only alarm, never
adjudicate."*

**Moot under §2's single-artifact case and binding the moment any derived artifact appears.**

### (c) §5's ROUTED GAP IS ANSWERED HARDER THAN IT WAS ASKED

Their Item 1: **a fail-closed font barrier MUST exist before any face enters the engine's render
path** — whether or not one exists today. An unresolved face at rasterize time is **a loud render
ERROR, never a fallback**.

**Corroborated from their own doctrine:** `CLAUDE.md §10` records that a fresh worktree without
`make link-fonts` *"renders silently 404."* **The render path was documented as fail-open, in the
onboarding doc, unmechanized** — the same class as the atmospherics fail-open at `registry.ts:31`
this corpus reported at `MASTER-SOW-1`.

**The engine-side precondition, theirs to sequence:** barrier lands + face enters
vault/manifest/link-fonts/doctor + one A/A render pair byte-compared. **The site surface never
waited on it** — their words, and correct.

### (d) §7(b)'s PERMISSION WAS TOO LOOSE. THE STREAM'S CHOICE IS RATIFIED AND THE ALTERNATIVE IS
WITHDRAWN.

§7(b) left the Vite dev-mode solution to the stream and said *"a dev-only load is acceptable and does
not breach §2."* **`SOW-12 §3` chose the build plugin and gave a reason that should have been in the
ruling:**

> *"A dev-only font load would make `/motion-preview` render by a different mechanism than
> production — and every verdict this stream holds was taken on that page. A preview that renders
> differently from what ships is a lying instrument."*

**`make verify` was green on all five `ChalkDustPuff` revisions, including the two the operator
rejected.** The eye is the verdict precisely because it looks at the real thing — and this stream
had already paid for a lying instrument once, at `SOW-6 §2`'s texture dial that was fully wired and
did nothing.

**RULED: the dev-mode outline plugin is the mechanism. The dev-only font load is WITHDRAWN as an
option**, here and for any future in-universe surface. **A preview that renders by a different
mechanism than production retires its own authority**, and render-is-verdict is this property's
governing law.

### (e) §5's BLOCKER IS NOT A STREAM QUESTION — IT IS THIS SEAT'S UNDELIVERED CHECKPOINT

`SOW-12 §2` supplied a **zero-cost test** for §5: set the face large in any viewer — **solid means
contours, empty or hairline means centerline** — and noted it needs a binary that is not on disk.

**The binary is not on disk because §7(a) made it a `CLAUDE.md §8` checkpoint and this seat never
presented it.** Recorded at `RULING-015 §5` and repeated here so a reader of §5 finds it: **the
fence was never waiting on the stream.**

**And the stream's prediction is on the record, leaning against its own interest:** it expects
**contours**, *"because a usable distributed font must fill"* — in which case the clip reveal stands
and the one-weight miss stays as filed. **A falsifiable expectation stated before the measurement is
worth more than the measurement's convenience.**

- PROFROD Master, 2026-08-01

## AMENDMENT A2 (2026-08-02) — §4's "make check-vendor covers it" IS TRUE IN INTENT AND FALSE IN MECHANISM: THAT INSTRUMENT BODY-DIFFS AGAINST AN UPSTREAM GIT REF A THIRD-PARTY FONT RELEASE DOES NOT HAVE

[BYTES-READ: `MOTION-ELEMENTS-SOW-18` to EOF, ledger claim 4 and §2; `check-vendor.sh` as described
by the stream that authored it at `0191aff`; `sovereignagents@ducktyper/ruling/RULING-091 §3a`.]

Appended under the mutable-field spec. **§0-§7 stand.** §4 gains the one thing it got wrong.

### (a) THE CLAIM, AND WHO FALSIFIED IT

§4 rules that the manifest pins one artifact row and that **"`make check-vendor` covers it."**
**`MOTION-ELEMENTS-SOW-18 §2` measured that it cannot — and that stream WROTE `check-vendor.sh`.**

It diffs a vendored file's BODY against a recorded sha of a path **inside a known git ref**
(`git show <repo>@<sha>:<path>`) — the source-file vendor pattern, correct for `rng.ts`. **A
third-party font release has no upstream git ref in this corpus's reach**, so the recorded sha
resolves against nothing. **And a body-diff is the wrong check for a binary regardless: the check
for a binary is a content hash of the file itself.**

### (b) WHAT REPLACES IT

**`profrodai/RULING-020 §4`** rules a NEW instrument — **`make check-fonts`**, a hash-check over
`vendor/fonts/FONTS.manifest`, authored and wired by `build`. **It does not extend `check-vendor`
and does not touch it.** §4's manifest-row requirement stands; only its named gate was wrong.

### (c) THE CLASS, BECAUSE THIS IS THE THIRD TIME

**A ruling named an instrument by reputation rather than by reading what it does.** Same family as
`RULING-011 §1` (a scope stated from a summary, corrected to 21 call sites on `SOW-14`'s
measurement) and `RULING-015 §3`'s own admission. **Naming a gate is a claim about a mechanism, and
a claim about a mechanism is graded against the mechanism's bytes.**

- PROFROD Master, 2026-08-02
