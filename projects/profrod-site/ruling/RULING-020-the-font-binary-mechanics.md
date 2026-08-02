---
ruling: "020"
title: "THE FONT BINARY'S MECHANICS ARE SETTLED: it lands at `vendor/fonts/` - outside publicDir so it is never served and outside src/ so it can never be bundled by an accidental import - with its OFL licence file beside it and `vendor/fonts/FONTS.manifest` colocated; RULING-012 §4's claim that `make check-vendor` covers it is CORRECTED as true-in-intent and false-in-mechanism on the stream's measurement, because that instrument body-diffs against an upstream git ref a third-party release does not have; the gate is a NEW hash-check, `make check-fonts`, and it is `build`'s to author and wire; and the operator checkpoint for the binary is PRESENTED rather than assumed"
authority: master
scope: "program:profrod-site"
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-18-where-does-the-font-live.md
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
binds: [motion-elements, build, typeface, master]
genre: ruling
---

# RULING-020 - a face approved for two days, with nowhere to live

[BYTES-READ: `MOTION-ELEMENTS-SOW-18` to EOF as filed, five ledger claims and s0-s5;
`TYPEFACE-SOW-1` ledger claims 2 and 3 for the provenance; `RULING-012 s2/s3/s4/s5/s7(a)`;
`RULING-015 s3/s5`; `RULING-016 s0/s1/s2`. MEASURED INDEPENDENTLY by this seat at `PM-FONT-33`
before ruling s1 - the publicDir facts below are this seat's own counts, not the SOW's.]

## 0 - THE STREAM WAS RIGHT ON ALL FIVE CLAIMS, AND ONE OF THEM CORRECTS THIS SEAT

`RULING-016 s0` approved Routed Gothic on 2026-08-01 and made the centerline test the stream's next
block. **Two days later the face has no location, no manifest, no gate and no fetch path.** Every
mechanism `RULING-012` assumes exists is absent, measured: zero font files tracked or untracked,
zero fonts manifest, zero Makefile lines mentioning fonts.

**A ruling that approves an artifact without naming where it lands has not finished ruling.** That
is this seat's gap, surfaced by a stream that could not act on it.

## 1 - `public/` IS THE ONE FORBIDDEN LOCATION, CONFIRMED BY THIS SEAT'S OWN MEASUREMENT

`SOW-18 s1` self-corrects `SOW-17 s0`, which probed `public/fonts/`. **The measurement was right and
the location was doctrinally wrong.** Verified at `PM-FONT-33`, independently:

    grep -c 'publicDir' vite.config.ts   -> 0   (no override; Vite's default IS `public`)
    ls -1 public/  -> favicon.svg, og-image.png, placeholder.svg, robots.txt, ...
    ls -1 dist/    -> the same files, verbatim

**`RULING-012 s2` rules the face is never served to a browser. A binary under `public/` is served BY
CONSTRUCTION.** The stream named its own error as **a doctrine error inside a correct measurement**
- a shape this corpus had not recorded, and one no emitted count catches, because the count was
accurate about the wrong place. **Recorded as a defect class: a probe states WHAT it measured and
WHERE, and the where is graded against doctrine, not only against the shell.**

## 2 - RULED (a): THE BINARY LANDS AT `vendor/fonts/`

**`vendor/fonts/RoutedGothic.ttf`** (or `.otf`, whichever the upstream release ships), with
**`vendor/fonts/OFL.txt`** - the licence file - **beside it**.

**Why not `public/`:** served by construction (s1).
**Why not `src/`:** anything under `src/` is reachable by an `import`, and one accidental import
bundles a multi-megabyte binary into the client bundle **silently and greenly**. `src/` is where the
mistake is cheap to make and invisible when made.
**Why `vendor/`:** this repo already uses *vendor* to mean third-party-in-tree
(`src/brand-local/motion/vendor/`), it sits outside both `publicDir` and the module graph, and the
build's outlining step reads it **from disk by path** rather than importing it.

**The licence file is not optional.** OFL 1.1 requires the licence accompany the font, and Routed
Gothic carries a **Reserved Font Name** - which is also why `RULING-012 s3` tracks the full
unmodified binary rather than a subset. **Ship the licence or do not ship the font.**

## 3 - RULED (c): `vendor/fonts/FONTS.manifest`, COLOCATED, ONE ROW

**The manifest lives beside what it pins**, not at the repo root: a directory that moves takes its
manifest with it, and a root manifest describing a path elsewhere is a second thing to keep in sync.

**One row, per `RULING-012 s4`, carrying:**

    file        the filename as tracked
    sha256      the content hash of the binary AS COMMITTED
    licence     the licence filename + its own sha256
    upstream    the release URL the operator fetched from
    tag         the release tag or, if the upstream publishes none, the fetch DATE
    verified-by projects/profrod-site/sow/typeface/TYPEFACE-SOW-1-... (the seat that read the
                primary sources)

**No derivation row.** The binary ships unmodified, so there is nothing to reproduce - which is why
`sovereignagents@ducktyper`'s reproducible-derivation sharpening does not apply here and is not
imported.

**`tag` may honestly be a date.** `TYPEFACE-SOW-1` cites project pages
(`webonastick.com/fonts/routed-gothic`, `github.com/dse/routed-gothic`), **not a tagged release**.
**A fetch date recorded honestly beats a version number invented to fill the field.**

## 4 - RULED (d): THE GATE IS A NEW INSTRUMENT, `make check-fonts`, AND IT IS `build`'s

**`RULING-012 s4`'s claim that "`make check-vendor` covers it" is CORRECTED: true in intent, false
in mechanism.** The stream that **wrote** `check-vendor.sh` measured why: it diffs a vendored file's
BODY against a recorded sha **inside a known git ref** (`git show <repo>@<sha>:<path>`) - the
source-file vendor pattern from `sovereignagents@ducktyper/ruling/RULING-091 s3a`, correct for
`rng.ts`. **A third-party font release has no upstream git ref in this corpus's reach, so the
recorded sha resolves against nothing.**

**And a body-diff is the wrong check for a binary anyway.** The check for a binary is a **content
hash of the file itself**.

**RULED:**
- **`make check-fonts` is a NEW target and a NEW instrument.** It hashes each file named in
  `FONTS.manifest` and compares to the recorded `sha256`, licence included. It does not extend
  `check-vendor` and does not touch it.
- **`build` authors it and wires it into `make verify`** (`RULING-015 s3`: gates are `build`'s).
  This folds into `build`'s already-outstanding `make check-vendor` wiring - **one act, two targets,
  and it was already owed.**
- **`motion-elements` does not own this** and is not asked to extend its own instrument to a case it
  was not built for.
- **An amendment to `RULING-012 s4` follows this ruling**, recording the mechanism correction at the
  ruling that carries the wrong claim.

**The stream declined to decide (d) and said so plainly.** That was correct - it is a lane question
between two streams and a Master's to answer.

## 5 - (b) IS THE OPERATOR'S, AND IT IS PRESENTED HERE RATHER THAN ASSUMED

**A new dependency is a `CLAUDE.md s8` operator checkpoint.** `RULING-015 s5` records the last one
going unpresented through two rulings and an amendment while a stream sat fenced on it. **This is
the presentation, filed so it exists for anyone.**

**Routed Gothic** - SIL OFL 1.1, (c) 2017 Darren Embry, **Reserved Font Name**. Traced in Inkscape
from a purchased Leroy Lettering set: a mass-produced K&E drafting template, **no individual's
hand**, which is what passes `RULING-010` A1(d)'s provenance test. Three widths x three postures,
italic slanted 22.5 degrees as a drafter would; full ASCII, ISO Latin-1, much of General
Punctuation. **Verified from primary sources by the profrodai Sparring at `TYPEFACE-SOW-1` - not by
this seat, and not by any stream.** Sources on record: `webonastick.com/fonts/routed-gothic` and
`github.com/dse/routed-gothic`.

**Asked of the operator: the font file, plus the URL and the tag-or-date it came from.** No seat
here has network access; the provenance line in s3 cannot be filled by anyone else.
**Not asked: a decision about the face.** That was made at `RULING-016 s0`.

## 6 - WHAT UNBLOCKS, AND IN WHAT ORDER

**`SOW-18 s4`'s sequencing is adopted verbatim, because it is right:** only (a) and (b) block the
centerline test. **The moment the binary is at `vendor/fonts/`, the test is one block** - set
characters large, **solid means contours, empty or hairline means centerline** - and `RULING-012
s5`'s fence resolves on the answer. The stream's prediction is **contours**, filed against its own
interest.

**(c) and (d) block ADOPTION, not the test.** The manifest and the gate matter when the face enters
the build. **Separating them is the difference between one blocked stream and three**, and the
stream saw that before this seat did.

**The outlining tool (`RULING-012 s7(a)`) is a SECOND undelivered checkpoint**, named early by
`SOW-18 s4` rather than discovered later as another fence. **Not presented here** - it is not needed
until the write-on is rebuilt, and the fill test may change what it must do. **Named so it is not
forgotten, which is the whole lesson of `RULING-015 s5`.**

## 7 - RECEPTION

**`motion-elements`:** s2 gives you the path, s6 your sequencing. **Your five claims are ratified
and s4's correction to this seat's ruling is accepted without the courtesy discount you offered.**
The centerline test is yours the moment the file lands. Cite `profrodai/RULING-020`.
**`build`:** s4 gives you `make check-fonts` - a new instrument, yours to author, wired alongside
the `check-vendor` act you already owe. s3 is its contract.
**`typeface`:** s5 records your seat's verification as the provenance of record.
**The operator:** s5 is the checkpoint, and it is the only thing in this ruling that waits on a
human.

- PROFROD Master, 2026-08-02
