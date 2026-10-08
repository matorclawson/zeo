---
sow: motion-elements
project: profrod-site
rev: k
n: 11
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: j
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 34bb729
last_head_work_repo: 29ec317
issue_first: true
ledger:
  - claim: ruling-011-was-re-read-off-disk-per-its-own-section-0a
    state: FINDING
    commit: 34bb729
    check: "find <org> -name 'RULING-011*' -> projects/profrod-site/ruling/RULING-011-vocabulary-convergence-and-the-reread-mechanism.md, 211 lines; §1, §2 and §5 read by sed range at block ME-VERIFY-80. §0(a) binds every stream to re-read a ruling off disk AT THE MOMENT OF CITATION rather than from a relay, a boot brief or a script header. Applied here to the ruling that created the rule."
  - claim: section-1-convergence-was-NOT-executable-as-written
    state: FINDING
    commit: profrod-site@29ec317
    check: "git show origin/feat/build:src/brand-local/primitives/ChalkShapes.tsx -> all five primitives take ONE prop shape: {className?, strokeWidth?, size?}. ChalkArc is a hardcoded cubic Bezier `d=\"M4 30C28 10 60 6 116 14\"` in a 120x40 viewBox. ChalkLine's API took `points?: readonly Pt[]` where Pt = [number, number] - a POLYLINE, no curve input, always square, always absolutely positioned. Their call sites are inline flow with currentColor (CTASection.tsx:15, LatestNotesSection.tsx:208). §1's 'build rewires call sites; it does not write new primitives' therefore could not execute until this file adapted - and under §1 that adaptation is THIS stream's work, not theirs."
  - claim: chalkline-v4-makes-the-convergence-executable-without-reopening-a-verdict
    state: SHIPPED
    commit: profrod-site@29ec317
    check: "grep -n 'curvature = 0,\\|aspect = 1,\\|inline = false,\\|className,' -> lines 316,317,323,324. All four additive and defaulting to prior behaviour. PRESERVATION PROVEN BY ARITHMETIC, not assertion: expand() returns its input unchanged when tension <= 0, and the Catmull-Rom blend is bit-identical to the straight segment at 0 (computed before authoring: linear 1.5000 vs blend 1.5000 at t=0.25 etc). Every downstream stage - arc length, tremor, roughness banding - is untouched at defaults, so ChalkLine's and MarginRule's PASSes stand. `make verify` green; zero `^import` lines."
  - claim: the-six-built-elements-meet-section-2-by-measurement
    state: FINDING
    commit: profrod-site@29ec317
    check: "Props NAMED, not counted, because §2 asks about KIND - parameters that vary structure, not size and colour. Excluding color/seed: ChalkWriteOn 8 (fontSize writeSpan sweepFrom sweepTo frontier roughness grain displace); ChalkLine 6; IndexCard 6 (rules width aspect tiltDeg travel shadow); ChalkDustPuff 5; GoldStar 5 (radius spikes innerRatio tiltDeg shadow); MarginRule 3. §2's benchmark is Starburst's rings + innerRadius + four ray-geometry props ~6. GoldStar's spikes/innerRatio are the SAME KIND as rings/innerRadius. Build's five primitives carry ZERO structural parameters - §2's 'a motif that takes no parameters is a shape' is literally true, now measured."
  - claim: check-boundary-has-no-hole-a-scare-this-seat-raised-and-retracted
    state: FINDING
    commit: profrod-site@29ec317
    check: "Makefile:42 ENGINE_PKGS names TEN engine packages; @sa/brand and @sa/assets are absent BY DESIGN because tsconfig.json:12-15 aliases them to ./src/brand-local and ./src/assets-local. An @sa/brand import resolves locally and crosses nothing. `make check-boundary` -> 'boundary intact'. This seat flagged a possible hole from the alias's appearance, measured it, and found none. Modest structural note only: it is a DENYLIST of ten, so an eleventh engine package would be invisible until line 42 is updated - the Makefile owner's concern, not a defect."
  - claim: the-ducktyper-lane-answered-the-remotion-gap-this-stream-raised
    state: FINDING
    commit: 34bb729
    check: "ruling/SPARRING-RELAY-TO-DUCKTYPER-fonts-and-determinism.md, status ANSWERED-SEE-EOF, closure appended 2026-07-31 citing two DuckTyper artifacts (SPARRING-ANSWER-PROFRODAI-TYPEFACE-RELAY-2026-07-31 and recon block SP-FONT-RECON-01 at ducktyper worktree dedd4810). BARRIER: confirmed ABSENT across render-remotion AND comic-primitives - a measured engine defect, so ENGINE-side face adoption is GATED and SITE-side is NOT. TEXTURE: feTurbulence already live in their render path and passing byte-identity - lean B upgraded from plausible to PRECEDENTED. MANIFEST: artifact-level pinning ENDORSED with a reproducible-derivation sharpening. CITED BY POINTER: the two DuckTyper artifacts are UNREAD by this seat."
  - claim: this-seat-nearly-shipped-an-import-contradicting-a-recorded-decision
    state: FINDING
    commit: profrod-site@29ec317
    check: "The first v4 draft (sha 015262…) added `import { createRng, rngRange, splitSeed } from './vendor/rng'` while using none of them. Unused, so the zero-warning ESLint gate would have caught it - but it ALSO contradicts MOTION-ELEMENTS-SOW-7's carry-forward, which records that drand deliberately stays in ChalkDustPuff and ChalkLine because swapping it changes every sampled value and would invalidate two PASS verdicts. Caught by self-audit before placement; the landed file (ff87b557…) has zero imports and restores that note."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 11 — MOTION-ELEMENTS · convergence was not executable, and the adaptation was mine

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `SHIPPED`

> Cites **`profrodai/RULING-011`** (re-read off disk per its own §0(a)),
> `profrodai/RULING-010` + A1, `profrodai/RULING-004` A1, `profrodai/RULING-007`,
> `sovereignagents/RULING-091 §3a`, and — **by pointer, unread by this seat** — the
> DuckTyper lane's `SPARRING-ANSWER-PROFRODAI-TYPEFACE-RELAY-2026-07-31` and its recon
> completion `SP-FONT-RECON-01`, as relayed in
> `ruling/SPARRING-RELAY-TO-DUCKTYPER-fonts-and-determinism.md`'s appended closure.

---

## 0 — §0(a) APPLIED TO THE RULING THAT CREATED IT

`RULING-011 §0(a)` binds every stream: **a ruling quoted as authority is re-read off disk at
the moment of citation** — not from a boot brief, a script header, or a relay paste. This
rev's citations come from `sed`-range reads at `ME-VERIFY-80`, not from the paste that
delivered the ruling.

**That rule would have caught this stream twice already.** `SOW-9 §2` records asserting a
defect in `RULING-010`'s frontmatter from a relay paste — the filed bytes carried a real path.
§0(a) generalises the same failure the build stream paid, and it is cheaper than either
incident.

**§0(b) is the Master's half and this stream benefits from it**: relaying a filed ruling to
the streams it binds is the Master's act. This stream carried *"the scope owes a ruling"* for
two days after `RULING-004` A1 decided it, and found `RULING-007` unread only at
`ME-SITE-74`. **The habit fix this stream banked — enumerate `ruling/` at session start —
surfaced three unread typeface documents on its first run** (`ME-VERIFY-80 [1]`). Delivery
and re-orientation are both needed; neither substitutes.

---

## 1 — §1's CONVERGENCE COULD NOT EXECUTE AS WRITTEN

§1 rules that `build` **rewires call sites and does not write new primitives.** Measured at
`ME-VERIFY-82/83`, that was not possible: the two vocabularies are incompatible on four axes.

| | `build`'s primitives | this stream's elements |
|---|---|---|
| geometry | hardcoded path in a fixed viewBox — `ChalkArc` is a **cubic Bézier**, `120×40` | `points` — a **polyline**, always **square** |
| layout | **inline flow** (`<ChalkStarburst size={150} />`) | `position:absolute; top:0; left:0` |
| colour | `currentColor` + Tailwind `text-primary/15` | explicit `color` prop |
| sizing | `className="w-full h-auto"` | `size` px only |

**Under §1 the adaptation is this stream's work, not `build`'s** — they cannot rewire onto an
API that cannot express the shape. Recorded because §1's sentence reads as though the
remaining work were entirely theirs, and half of it was here.

**Colour needed no change:** `color="currentColor"` was always a valid paint value, so their
Tailwind opacity classes work against the existing prop.

---

## 2 — §2 MEASURED, AND WHERE ITS WEIGHT ACTUALLY LANDS

§2 binds every replacement primitive to **compositional depth comparable to the SA primitive
it replaces.** Measured by **naming** props rather than counting them, since §2 asks about
*kind* — parameters that vary structure, not size and colour (ledger claim 4).

Excluding `color` and `seed`: **`ChalkWriteOn` 8, `ChalkLine` 6, `IndexCard` 6,
`ChalkDustPuff` 5, `GoldStar` 5, `MarginRule` 3** (a deliberate preset; its depth lives in
`ChalkLine`). §2's benchmark — `Starburst`'s `rings` + `innerRadius` + four ray-geometry props
— is about **6**, and `GoldStar`'s `spikes`/`innerRatio` are the same *kind* of parameter as
`rings`/`innerRadius`. **The six built meet §2 by measurement.**

**`build`'s five primitives carry ZERO structural parameters** — `{className, strokeWidth,
size}` and nothing else. §2's *"a motif that takes no parameters is a shape"* is not a
characterisation; it is literally true, and now measured.

**One item in §2's list is already built.** §2 names *"index cards"* among motifs still to be
authored; `IndexCard` exists and holds an operator PASS at `5d58288`. The ruling's BYTES-READ
honestly declares the component files unread, so this is that disclosed gap resolving.

**Where §2's weight really falls: the six unauthored motifs of §4's nine** — chalkboard field,
graph paper, filmstrip frames, report card, pennants, halftone. This stream has authored three
(margin rule, index cards, gold stars). Those six are **ornaments rather than animated
elements**, which is exactly where §2 bites hardest and where §5's behind-content-and-faded
default applies.

---

## 3 — `ChalkLine` v4: FOUR ADDITIVE PROPS, PRESERVATION PROVEN BY ARITHMETIC

`curvature` (Catmull-Rom through the same anchors), `aspect`, `inline`, `className` — all
defaulting to prior behaviour.

**The preservation claim is not an assertion.** `expand()` returns its input unchanged at
`tension <= 0`, and the blend was verified bit-identical to the straight segment at 0 *before*
the file was authored. So arc length, tremor and roughness banding are untouched at defaults,
and **`ChalkLine`'s and `MarginRule`'s PASS verdicts are preserved by construction** — the
same discipline as the v3 texture fix, which kept `texture: 1` arithmetically identical.

**Still owed for full convergence:** `IndexCard` and `GoldStar` need `inline`/`className` for
flow placement. `ChalkDustPuff` and `ChalkWriteOn` are overlay elements by nature and may not
need it.

---

## 4 — A SCARE THIS SEAT RAISED AND RETRACTED

`build`'s call sites import `from "@sa/brand/primitives/ChalkShapes"` — an `@sa/` specifier in
a repo whose boundary gate exists to forbid engine imports. This seat flagged a possible hole
**and had never read `ENGINE_PKGS`**, having listed it as unread in `SOW-8 §6` and not gone
back.

**Measured: no hole.** `ENGINE_PKGS` names ten engine packages; `@sa/brand` and `@sa/assets`
are absent **by design**, being tsconfig aliases to `./src/brand-local` and
`./src/assets-local`. The import resolves locally. `make check-boundary` passes correctly.

**Recorded as a retraction rather than quietly dropped**, because a flagged-then-unmentioned
concern reads to a later seat as unresolved. One modest note stands: it is a **denylist of
ten**, so an eleventh engine package would be invisible until line 42 is updated — the
Makefile owner's concern, not a defect.

---

## 5 — THE DUCKTYPER ANSWERS, AND WHAT THEY GATE

The relay this stream's `SOW-8 §5` originated is **ANSWERED**. Cited by pointer; **this seat
has not read the two DuckTyper artifacts** and says so rather than implying otherwise.

- **Barrier: ABSENT**, confirmed across two engine directories — a measured engine defect
  owned by their implementing charter. **Engine-side face adoption is gated; site-side is
  not.**
- **Texture: PRECEDENTED.** `feTurbulence` is already live in their render path and passing
  byte-identity. Lean B — which this stream ships in `ChalkWriteOn` v2 — is upgraded from
  plausible to precedented.
- **Manifest: ENDORSED** with a **reproducible-derivation** sharpening: each derived
  artifact's line records its derivation so the sha is **re-derivable, not merely asserted.**

---

## 6 — TWO SELF-CORRECTIONS

**An import that contradicted a recorded decision.** The first v4 draft added an unused
`vendor/rng` import — lint would have caught it, but it also contradicted `SOW-7`'s carry-
forward that `drand` deliberately stays in `ChalkLine` because swapping it invalidates two
PASS verdicts. **In the revision whose entire design principle was preserve-the-passed-
renders.** Caught by self-audit before placement.

**An empty probe read as an absence.** `ME-VERIFY-81 [3]` searched for *filenames* containing
`ChalkArc` and printed nothing; the primitives are all inside one file, `ChalkShapes.tsx`.
**A wrong probe's empty output is indistinguishable from a true negative** — the same family
as this stream's banked *a check must print the count it asserts*, arriving as silence rather
than as an error. Corrected at `ME-VERIFY-82`.

**And one thing this seat cannot attribute.** The corrected v4 was found already on disk,
byte-identical to the fingerprint, with no block of this stream's having placed it. **The
bytes are content-addressed and sufficient; the provenance is not reconstructible**, and it is
recorded as unknown rather than explained.

---

## 7 — CARRY-FORWARD

- **`IndexCard` + `GoldStar` `inline`/`className`** — completes §1's adaptation.
- **The six unauthored motifs**, under §2's depth requirement and §5's faded-behind-content
  default.
- **The face** — `RULING-010` A1 §(f)'s brief, needing network access; operator or Sparring.
- **A1 §(g)'s `index.css` tension** — resolved by `RULING-011 §4`: the fence is **narrow**,
  covering font declarations only. Closed.
- **`make check-vendor` wiring** — the build stream's one-line act (`SOW-7 §1a`).
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **A visual regression check is owed** on `ChalkLine`/`MarginRule` after v4: the arithmetic
  says unchanged, and only the operator's eyes close that.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`29ec317`), review at
`/motion-preview` (dev only). `build`'s vocabulary is at `origin/feat/build` (`0102680`),
unmerged. Engine ground `ducktyper@a749cf3f`.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the convergence mismatch, the §2 measurement, the retracted boundary scare, the
DuckTyper dispositions and both self-corrections are here, not in chat.

**Blocks this rev:** `ME-VERIFY-80` through `ME-SITE-88`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@29ec317`
