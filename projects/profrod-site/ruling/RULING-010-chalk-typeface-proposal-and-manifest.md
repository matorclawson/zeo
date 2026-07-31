---
ruling: "010"
title: "The chalk typeface - the FACE is PROPOSED to the operator (one face at two treatments, Shantell Sans, verified OFL by Sparring not by this seat); the STYLE is ratified as face-plus-filter with the determinism caveat binding only the ENGINE; the MANIFEST pins ARTIFACTS not faces because a subset can never share the vault binary's sha; the Remotion font-load gap routes to the DuckTyper Master BEFORE adoption; and the two governance flags are answered - the identity block is wrong and is corrected, the charter-scope drift was already ruled at RULING-004 A1"
authority: master
scope: program:profrod-site
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-8-the-chalk-typeface-escalation.md
created: 2026-07-31
updated: 2026-07-31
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
