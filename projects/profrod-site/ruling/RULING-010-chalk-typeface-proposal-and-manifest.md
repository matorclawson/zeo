---
ruling: "010"
title: "The chalk typeface - the FACE is PROPOSED to the operator (one face at two treatments, Shantell Sans, verified OFL by Sparring not by this seat); the STYLE is ratified as face-plus-filter with the determinism caveat binding only the ENGINE; the MANIFEST pins ARTIFACTS not faces because a subset can never share the vault binary's sha; the Remotion font-load gap routes to the DuckTyper Master BEFORE adoption; and the two governance flags are answered - the identity block is wrong and is corrected, the charter-scope drift was already ruled at RULING-004 A1"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-8-the-chalk-typeface-escalation.md
created: 2026-07-31
updated: 2026-10-08
landing_commit: self
cosign: "profrodai Sparring filed a round response 2026-07-31 (advisory, binds nothing by itself). Its §1 verification of Shantell Sans from primary sources, its §3 artifacts-not-faces reconciliation, and its §2 engine/site split of the determinism caveat are ADOPTED and are the substance of §2, §3 and §4 below. Its §5a and §5b flags are answered at §6 and §7. Its response carries an unresolved RB8_PLACEHOLDER in its own Responds-to field - flagged at §8."
binds: [motion-elements, build, master]
genre: ruling
---
# RULING-010 - which face, how much texture, and one manifest that can actually pass

[BYTES-READ: `MOTION-ELEMENTS-SOW-8` to EOF and the profrodai Sparring round response to EOF, both
as relayed by the operator 2026-07-31; `brand/PROFROD-VISUAL-IDENTITY-v1.md §3`;
`profrodai/RULING-004` including Amendment A1; `sovereignagents/RULING-091 §3a` on disk.
NOT VERIFIED BY THIS SEAT and labelled wherever used: Shantell Sans's licence, axes and coverage
(Sparring's measurement, §2); the engine Makefile and `.gitignore` line numbers (the stream's
measurement, its ledger claims 1-3).]

## 0 - WHAT THIS RULES, AND THE ONE THING IT CANNOT

`brand/PROFROD-VISUAL-IDENTITY-v1.md §3` reserves the annotation face: **"PROFROD Master proposes,
operator approves."** §2 below is therefore a **PROPOSAL, not a ruling.** Everything else in SOW-8 -
the texture mechanism, the manifest shape, the hosting route, the routing of the engine gap, and
both governance flags - is settled here.

**The stream was right to escalate rather than ship a `font-family` string**, and right for the
reason it gave: a stream resolving an operator fork by shipping is a decision taken in code. It was
also right that it had begun modelling `feTurbulence` displacement to simulate what a typeface does
natively - **model-first is correct where no solution exists, and reading the spec for an existing
decision comes first.**

## 1 - THE CRITERIA: RATIFIED UNAMENDED

SOW-8 §1's five criteria stand as written, licence first: embeddable licence (OFL or equivalent);
multi-weight or variable; full numerals and punctuation; mid-century schoolroom rather than modern
marker; identical headless rendering. **A system face is disqualified by criterion one regardless of
how it looks** - that ordering is correct and is why the proposal below is checkable.

## 2 - THE FACE: PROPOSED TO THE OPERATOR - ONE FACE, TWO TREATMENTS

**PROPOSAL: `Shantell Sans`, adopted ONCE and used at two treatments** - annotation settings for
margin notes and asides, and a chalk treatment (§3's filter) where the chalkboard needs it.

**Provenance, stated because it matters:** this seat has NOT verified the face. **Sparring did**,
from primary sources this round, closing the gap SOW-8 §1 explicitly left open: OFL 1.1; variable
with `wght 300-800`, `ital`, `BNCE`, `INFM`, `SPAC`; 380+ Latin/Cyrillic languages including full
numerals; alternate-cycling via `rlig`. It passes licence, weight and coverage **by measurement**.

**Why one face rather than two.** Every exclusive brand face is surface to maintain - a binary, a
manifest line, a gate on each side, a subsetting step. The verified axes make one face viable across
both uses. **Two faces is a real option and it is the fallback, not the default.**

**The honest tension, not smoothed:** Shantell Sans is a **marker** face by its own author's
description. SOW-8's distinction is exact - §3's reserved face is for *the professor's handwriting
in the margin*, which marker character serves well; the chalk write-on is *chalk on a board*, which
it may not. **That question has no gate. It is an eye-verdict**, and if the render says
marker-cannot-be-chalk, a dedicated chalk face is the fallback and §1's criteria re-apply to it
unchanged.

**The operator approves or rejects. Until then §5's fence stands on the face alone.**

## 3 - THE STYLE: LEAN B RATIFIED, WITH SPARRING'S SPLIT

**Face plus SVG `feTurbulence`/`feDisplacementMap`.** One technique across both surfaces, tunable by
a single parameter.

**Sparring's sharpening is adopted and it unblocks the site immediately: the determinism caveat
binds only where byte-identity is ENFORCED - the engine's render-diagnostics regime. The site diffs
no frames.** So the filter may land on the site as soon as the face is approved, while the
engine-side texture question rides the DuckTyper relay with §4's gap.

Option C (speckle mask over the glyph band, not the whole box) is the fallback; option D (a natively
rough face) earns one look only if B fails in the engine.

## 4 - THE MANIFEST: IT PINS ARTIFACTS, NOT FACES - SOW-8's TWO LEANS CONTRADICT AS WRITTEN

**This is the round's substantive catch and it is Sparring's.**

SOW-8 §3 promises one manifest entry per face carrying **the same sha** on both sides. SOW-8 §4
ships a **subset** woff2 to the site. **A subset is different bytes. Its sha can never equal the
vault binary's.** Both leans are right; together they are impossible.

**RULED - `fonts.manifest` pins ARTIFACTS:**
- the canonical vault binary is one line, with its sha;
- **each derived artifact - the site's subset woff2 - is its OWN line, with its OWN sha, and the
  derivation recorded on that line** (source artifact + how it was derived);
- **each side's gate checks its own artifact.** The engine's `make doctor` checks the vault binary;
  the site's gate checks the tracked woff2.

**One file, one source of truth for which bytes are the Prof Rod face, and no false single-hash
promise.** This is `sovereignagents/RULING-091 §3a`'s vendor-drift discipline applied to a binary,
and it needs no new doctrine.

**Why this is not cosmetic:** without it the first `make doctor` after adoption fails **by
construction** - and the probable response is someone loosening the gate to quiet it. **A gate
relaxed to stop a false alarm is worse than the alarm**, and this ruling exists partly to make that
outcome unreachable.

**Hosting, RATIFIED:** a subset woff2 tracked in `profrod-site/public/fonts/`, explicit
`@font-face`, `<link rel="preload">`, sha-pinned per above. **AGAINST the Google Fonts `@import`
for the brand face** - a network dependency at page load, a fallback flash, and the wrong precedent
for a surface that will later need determinism. The existing import may stay for the faces already
using it; the brand face is self-hosted.

**The vault symlink cannot cross the Vercel boundary and its failure is SILENT** - `CLAUDE.md §10`
already names it: *renders silently 404*. On a brand site that means production shipping in a
fallback face with nothing red anywhere. Same near-miss class as the `INK = #2A2520` constant.

## 5 - THE REMOTION FONT-LOAD GAP: ROUTED, AND IT PRECEDES ADOPTION

SOW-8 §5 searched **one directory** and said so. **Routed to the DuckTyper Master by the operator's
relay, cited qualified, and answered BEFORE any face is adopted in the engine.** If there is no
explicit font-load barrier, frames can rasterise before a face is ready; rendered in parallel across
processes that is non-deterministic output, which defeats the byte-identity regime. If a barrier
exists elsewhere, this is nothing. **Either way it is answered in the lane that owns it, not assumed
away in this one.**

## 6 - GOVERNANCE FLAG (a): THE IDENTITY BLOCK IS WRONG. ONE STREAM, TWO REPOS.

SOW-8 declares `work_repo: same-as-sow_repo` while its fenced items and resume pointer live at
`profrod-site@feat/motion-elements`.

**RULED: this is ONE stream, and the identity block is simply wrong.** `CLAUDE.md §15` provides
exactly this shape - `sow_repo` is where you REPORT, `work_repo` is where you CHANGE CODE, and they
are routinely different. **The ONE-work_repo rule means one CODE repo, and there is one:
`profrod-site`.** Not two SOWs.

**The next rev corrects the block:** `work_repo: profrod-site`, `work_worktree` naming the
profrod-site worktree, `last_head_work_repo` read from it. `RULING-006 §5` binds. Nothing filed is
invalidated; the declaration was wrong, not the work.

## 7 - GOVERNANCE FLAG (b): ALREADY RULED, AND THE STREAM SHOULD CITE IT

Sparring asks whether a re-charter landed. **It did.** `profrodai/RULING-004` **Amendment A1**,
filed 2026-07-29, records the operator's direction of 2026-07-28 - *"your task is to create the
motion elements"* - supersedes §5 fence 1's scope clause with a dated `valid_to`, and preserves what
fence 1 still does: **site-local element work is unfenced; the ducktyper monorepo remains outside
this stream's authority entirely.**

**This is not drift. It is a landed decision the stream has not yet cited.** Its next rev cites
`profrodai/RULING-004` A1 and the flag closes. Sparring was right to ask - the flag is what a
review is for, and the answer being on disk is the system working.

## 8 - THREE SMALLER ITEMS

**(a) New-dependency checkpoint, RATIFIED.** The font binary and the subsetting tool are a
`CLAUDE.md §8` checkpoint: name, source, licence and provenance presented to the operator **before**
any install or commit. Not a silent add.

**(b) The date-before-authoring fix is ADOPTED for this corpus.** SOW-8 §6 found that printing
`date` in the *filing* block measures the wrong moment - the document was authored earlier. **A date
a model writes is an ASSERTION; a date a machine writes is a MEASUREMENT.** This Master paid the
same class at `RULING-006` A1 (a date-rollover corrected an hour after filing); the stream's fix is
sharper than the one this seat adopted, and it is the practice from here. Two seats, one class - it
earns its diary entries on both sides.

**(c) The Sparring response carries an unresolved `RB8_PLACEHOLDER`** in its own `Responds to`
field. Flagged for that seat: a placeholder in a filed artifact is the chimera-citation class this
corpus has now paid for twice, most recently at `profrodai/RULING-009` A2. Not this seat's file to
edit.

## 9 - WHAT THIS DOES NOT DECIDE, AND WHAT UNFENCES

**NOT decided:** the face (operator's, §2); anything in the DuckTyper lane (§5); the subsetting tool
and subset-vs-full scope, which are mechanics the build stream chooses under §8(a).

**UNFENCED NOW:** the write-on reveal rewrite (already unfenced and correctly proceeding - it was
wrong independently of the typeface); the manifest shape (§4); the hosting route (§4).

**STILL FENCED until the operator approves §2:** choosing the face, editing `src/index.css`, adding
any font binary.

## 10 - RECEPTION

`motion-elements`: cite `profrodai/RULING-010` **and** `profrodai/RULING-004` A1 in your next rev,
and correct the identity block (§6). Your escalation was correct on both grounds you gave. The
operator: §2 is the proposal §3 of the visual spec reserves to you. Sparring: §4 is your catch and
it is adopted whole; §8(c) is yours to fix.

- PROFROD Master, 2026-07-31

## AMENDMENT A1 (2026-07-31) - THE SHANTELL SANS PROPOSAL IS WITHDRAWN; CRITERION 4 WAS THE ONE THAT MATTERED AND THIS SEAT UNDER-WEIGHTED IT

[BYTES-READ: the operator's register objection, 2026-07-31 - *does this match the atomic optimistic
retrofuturistic style of Our Friend the Atom? would a professor in that era write like that?*;
`brand/PROFROD-VISUAL-IDENTITY-v1.md` §1, §3, §4.1 and §4.5; §1 and §2 of this ruling.
NOT VERIFIED BY THIS SEAT and named as such throughout: any typeface's licence, coverage or
provenance. This seat has no network access.]

Appended under the mutable-field spec. **§3, §4, §5, §6, §7 and §8 of this ruling are UNCHANGED and
still bind** - the style, the manifest, the hosting route, the routed engine gap and both governance
answers stand. **§2's PROPOSAL is withdrawn.**

### (a) WITHDRAWN

**Shantell Sans is withdrawn as the proposed annotation face.** It is the personal hand of a named
living contemporary artist, and it carries that register: loose single-stroke marker energy whose
cultural home is the 2010s-20s gallery and street-drawing idiom. Against `PROFROD-VISUAL-IDENTITY-v1
§1`'s reference - *Our Friend the Atom*, the school science poster, the well-kept composition
notebook - the mismatch is specific and legible, not vague.

**The operator raised it; this seat did not catch it. The reason is the substance of (b).**

### (b) THE REASONING ERROR, NAMED

§1 ratified five criteria. **Three are mechanically verifiable** - licence, weight axes, glyph
coverage - and Sparring measured all three from primary sources. **One is a judgement:** criterion 4,
*mid-century schoolroom, not modern marker.* **It is the criterion Shantell Sans fails, by its own
author's description**, which §2 recorded and then set aside as an eye-verdict to be taken later.

**This seat let the three measurable criteria carry a decision that turned on the unmeasurable one.**
The verified facts were real and the proposal was still wrong, because *verified* and *dispositive*
are not the same property. That is `CLAUDE.md §6`'s presence-versus-behaviour at the type layer: a
green check on what could be measured, standing in for the thing that mattered.

**It compounded a second way.** §2 deferred criterion 4 to a render verdict - which sounds like
rigour and is actually deferral: it puts the operator's eyes at the END of a chain that includes
acquiring a binary, subsetting it, wiring `@font-face`, and a manifest line. **A criterion that can
be evaluated from a face's documentation should be evaluated before any of that**, and (d) makes it
so.

### (c) THE TWO TRADITIONS - what the era's annotation actually was

**In mid-century educational material, "handwriting" was rarely personal handwriting. It was
disciplined lettering**, and it split:

- **THE DRAFTSMAN'S HAND** - single-stroke Gothic, upright, monoline, blunt terminals, frequently
  caps. The ANSI Y14.2 / Leroy-template tradition; the lettering on blueprints, engineering drawings
  and technical plates. **This is the atomic age's annotation voice**, and it sits natively on
  `§4.5`'s graph paper and inside `§4.1`'s chalk diagrams.
- **THE TEACHER'S HAND** - Palmer Method, later Zaner-Bloser. Connected, consistent slant, drilled
  until uniform. What a professor actually wrote on a blackboard, and the register `§3`'s *"Rod's
  note"* asides want.

**Personal-handwriting-as-design-element is a much later move** - 1990s onward, overwhelmingly
2010s. **Reaching for that category at all is the anachronism**, before any particular face is
chosen. That is the generalisation worth keeping from this withdrawal.

**The honest tension, not smoothed:** every other face on this property is contemporary - Space
Grotesk (2018), Fraunces (2020), Source Serif 4. The strategy is **modern faces with period
feeling**, not period revival, so the test is not authenticity. Shantell Sans fails the narrower
test too: it does not read as neutral-contemporary, it reads as *specifically* contemporary-artist,
which is a different register from the warmth this universe runs on.

### (d) THE PROVENANCE TEST - criterion 4, made checkable BEFORE a render

**A face derived from a named living individual's personal handwriting carries that individual's
contemporary register and fails criterion 4 regardless of how it looks.** Checkable from the face's
own documentation, at zero cost, before any binary is acquired.

Three supporting tells, also documentation-checkable:
- **Lineage:** derived from a period source - a lettering manual, a template system, a penmanship
  method - or from one contemporary person's hand?
- **Stroke:** monoline (technical tradition) or pressure-varied / brush-modulated (marker idiom)?
- **Terminals:** blunt or square (template) or tapered (marker)?

**This test would have disqualified the withdrawn face on its first line of documentation**, which
is the whole point of adding it.

### (e) THE SPEC QUESTION, ROUTED TO SPARRING - NOT RULED HERE

Two items belong to `PROFROD-VISUAL-IDENTITY-v1`, which is **Sparring's document at the operator's
direction**, and this seat rules on neither:

1. **`§3` names Shantell Sans as its own example** - *"e.g., Shantell Sans or similar."* If (a)
   holds, the spec's example is wrong and **"or similar" propagates the error to the next reader.**
   Worth an amendment there.
2. **`§3` reserves ONE face for three uses** - margin annotations, chalk labels inside
   illustrations, and asides. **(c) suggests those may straddle both traditions**: diagram labels
   want the draftsman's hand, the professor's margin note wants a hand rather than a template.

**LEAN on (2), offered because a search needs a starting shape:** try for **ONE face from the
technical-lettering tradition first.** Diagram labels are the higher-volume use; that tradition
reads period-correct on graph paper and on a chalkboard; and a disciplined print hand can carry an
aside acceptably. **Sparring's one-face-two-treatments reasoning holds** - every exclusive brand face
is surface to maintain. **If one face cannot carry the margin aside, `§3` gains a second face by
Sparring's amendment, not by a stream's choice.**

### (f) WHY THIS SEAT NAMES NO REPLACEMENT CANDIDATE

**Deliberate.** Naming a typeface from recollection is the same class as hallucinating a package
name (`CLAUDE.md §8`): plausible, unverifiable from here, and expensive when wrong. **The withdrawn
proposal failed precisely because a NAME arrived before the criteria were fully applied** - repeating
that with a different name would be the same error wearing better period clothes.

**What is offered instead is a brief**, and it is searchable as written: *an OFL-licensed face in the
single-stroke technical-lettering tradition (ANSI/Leroy lineage), monoline, blunt terminals, full
numerals and punctuation, multi-weight or variable, not derived from a living individual's personal
hand.*

**Who runs it:** the operator or Sparring. **Neither this seat nor the `motion-elements` stream has
network access**, and every candidate needs the primary-source verification Sparring performed for
the withdrawn face - licence, axes, coverage, and now provenance.

### (g) WHAT THE STREAM DOES MEANWHILE - it is NOT blocked

**Still fenced:** naming the face, adding any binary, editing `src/index.css`.

**Unfenced and available now**, all of it face-agnostic:
- the write-on reveal rewrite (already proceeding; it was wrong independently of the typeface);
- **the §3 texture layer** - `feTurbulence`/`feDisplacementMap` is applied to rendered glyphs and
  does not care which face produced them. It can be built and tuned against the current fallback
  and will carry over unchanged;
- **the `@font-face` and `<link rel="preload">` wiring**, with the family name as the single
  variable to fill;
- **the manifest lines' SHAPE** per §4 - artifact rows, derivation recorded - with the sha and
  filename pending.

**One face name is the only thing waiting.** Nothing else in §3-§8 does.

- PROFROD Master, 2026-07-31
