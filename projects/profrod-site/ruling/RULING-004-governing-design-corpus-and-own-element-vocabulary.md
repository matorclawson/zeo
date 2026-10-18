---
ruling: "004"
title: "The governing design corpus for profrod.ai - the LANDED profrodai brand documents govern; Prof Rod Guide v0.5 (full) and Site Specification v1.1 are LEGACY for site shape, palette, typography and sequencing; and Prof Rod authors its OWN element vocabulary instead of reusing Sovereign Agents motifs"
authority: operator
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-3-lineage-ruled-and-page-disposition.md
created: 2026-07-27
updated: 2026-10-08
landing_commit: self
binds: [all-profrod-site-streams, master]
genre: ruling
---
# RULING-004 - which documents govern the look of profrod.ai, and whose props it uses

[BYTES-READ: `brand/PROFROD-VISUAL-IDENTITY-v1.md` and `brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md`
to EOF; `ruling/SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md` and
`ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` to EOF; Prof Rod Guide v0.5 (full)
and profrod.ai Site Specification v1.1 as relayed by the operator, to EOF; the motif surface
measured in `sovereignagents/sa-site` at `7ba13a1` (49 JSX sites / 30 files / per-shape counts,
block PM-READ-04). INFERRED and labelled as such where marked.]

## 0 - WHY THIS IS A RULING AND NOT A LINE IN A SOW

The decision below was taken by the operator on 2026-07-27 and first recorded as a `FINDING` in
`BUILD-SOW-3` ledger claim 1. A SOW RECORDS work-state and binds nothing; this decision BINDS
every stream that touches design, copy or site shape, including streams not yet seated. It
therefore owes a ruling. `RULING-003 §5`'s interim - keep org-scope acts minimal, file
project-scope where the decision honestly is project-scope - directs exactly this filing;
project-scope rulings are Master-final and carry no cosign. The delay in filing was the Master's
misreading of that clause, recorded here rather than tidied away.

## 1 - THE FORK AS POSED

Two document sets both presented as current Prof Rod design authority, and they disagree on the
things a build must decide first:

| | **A** - Prof Rod Guide v0.5 (full) + Site Specification v1.1 | **B** - the landed profrodai corpus |
|---|---|---|
| Site map | `/comics` `/why-agents-fail` `/explainers` `/ledger` `/characters` `/about` | the same, **plus** `/episodes/<slug>` and `/teaching/<track>` |
| Primary accent | **Atomic Orange** CTAs, Retro Teal secondary | **Sweater Red `#C8402F`** primary, **Chalkboard Green `#2F4A43`** structural; Atomic Orange and Retro Teal DEMOTED to cross-brand blocks only |
| Display type | Space Grotesk + Source Serif 4 | the same, **plus Fraunces**, exclusive to teaching surfaces |
| Room metaphor | "blends both worlds" - atomic-age and JRPG-alchemy | **the CLASSROOM** - its own room in the shared universe |
| Sequencing | none | **LSE-first** |

A build cannot proceed under both. Palette, typography and route set are the first three things
authored, and they are the three the sets contradict.

## 2 - THE RULING

**THE LANDED profrodai CORPUS GOVERNS.** For site shape, palette, typography, motifs, register
and sequencing, the design authority is, in this order:

1. `brand/PROFROD-VISUAL-IDENTITY-v1.md` - palette, type, the nine motifs, the register map
2. `brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md` - the written layer, the teaching library, the
   machinery decision (static pages, ESP, Ghost and Supabase rejected), LSE-first
3. `ruling/SPARRING-DIRECTIVE-PROFROD-EDITORIAL-FLYWHEEL.md` - the editorial constitution
4. `sovereignagents/brand/ROD.md` - the voice and register canon, per flywheel §7

**Prof Rod Guide v0.5 (full) and profrod.ai Site Specification v1.1 are LEGACY.** No stream takes
site map, palette, typography or sequencing from them. **No stream may cite them as authority for
a prohibition either** - see §4.

## 3 - WHY (so this is not re-litigated)

Three grounds, in descending strength:

**(a) A dated supersession, read in the bytes.** `PROFROD-VISUAL-IDENTITY-v1.md` states that it
supersedes v0.4 §12's "blends both worlds" visual note with a dated `valid-to` of 2026-07-23.
Site Specification v1.1 §6 still recites that retired clause as current doctrine. **A document
reciting a clause that a later dated act retired is the earlier document**, whatever its version
number says. This is the append-don't-revert discipline used as an instrument: the supersession
marker dates the corpus.

**(b) Landing.** B is committed to disk in this repo (`brand/` at `929177a`; the flywheel
directive at `560afaf`). A is not, under its own names - see §4's finding. A decision that exists
only in a relayed document is the failure `HANDOVER-SOW-1 §1` records one layer up.

**(c) The operator's judgement, which is final regardless of (a) and (b):** the B site map is
right, the colours are differentiated, the type is right, and LSE is in it.

## 4 - A DEFECT IN THE RECORD, FOUND WHILE RULING (this is why A is hard to cite safely)

`sovereignagents/brand/prof-rod-guide-v0.4.md` **does not contain v0.4.** `grep -c "Version 0.4"`
returns `0`; its line 28 is *"a stale-based July guide is WITHDRAWN"*, which is v0.5 §0 change
#10. **The filename says v0.4; the bytes are v0.5.** `git log --follow` on that path returns one
commit (`91ad00f`).

Consequences, all recorded as findings and none ruled here: the **June v0.4 is not on disk** under
that name; `profrod-site-spec-v1.0.md` may be misnamed the same way (UNVERIFIED); and the document
circulating as "v0.4 July 2026" is the file v0.5 §0 change #10 explicitly **withdraws**, carrying
dead canon that would put a link to another brand's paid checkout onto a Rasa-cross-promoted
surface. **No stream cites a Prof Rod guide by filename. Open it and read its own version line.**

## 5 - THE ELEMENT VOCABULARY: Prof Rod authors its own

**profrod.ai does not reuse Sovereign Agents' brand elements.** It develops its own in-brand
props. Visual similarity between the two properties is unavoidable and accepted - both live in the
atomic-optimistic mid-century-modern universe - but the two sites must read as **distinct while
legibly same-universe**.

**What makes them kin is CONSTRUCTION, and construction is shared and untouched:** the foundation
palette (Warm Cream `#F6EFE1`, Soft Charcoal `#2E2A26`, Chalk White `#FFFDF7`, Golden Brass
`#C9963B`), flat 2D vector sticker-cutouts with white outlines, Space Grotesk at the masthead,
Source Serif 4 in the body. **What makes them distinct is PROPS AND REGISTER.** The furniture
changes; the architecture does not. [INFERRED: this framing is the Master's, derived from
visual-identity §1-§3; the operator ruled the outcome, not this articulation of it.]

**Substitution is by ROLE, not shape-for-shape.** Measured surface: 49 JSX usage sites across 30
files (Starburst 33, Boomerang 8, AtomicOrbital 7, AtomicDecoration 1).

| SA shape in its layout role | Prof Rod replacement | spec |
|---|---|---|
| ornament behind headings | chalk underline / squiggle | §4.1 |
| section divider | filmstrip strip or ruled ledger line | §4.3, §4.7 |
| badge / marker | index-card tab or pennant | §4.4, §4.8 |
| background field | faint graph paper | §4.5 |
| hero ornament | chalkboard field with chalk diagram | §4.1 |
| **`AtomicOrbital`** | **REMOVED, not replaced** | §4 - SA's badge; permitted only in cross-brand pointer blocks |

**Gold stars are excluded from that table by design.** Spec §4.6: earned marks only - completions,
credentials, milestones. A gold star spent as decoration spends its meaning.

**Three fences, binding:**
- **This is SITE work, not ENGINE work.** A local primitives module in the site repo importing no
  engine code is not element creation: it needs no ratchet and is not the `motion-elements`
  stream's job. That stream produces a GAP MAP and nothing else
  (`SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md §5`).
  Engine-tinkering-as-content-avoidance is the named failure mode; this fence is where it would
  enter.
- **The reference is the ERA's public visual idiom** - 1950s-60s educational filmstrips, school
  science posters, composition notebooks. Period idiom only; never traced assets, characters or
  frames from any specific production. The same discipline as the harness-engineering fence:
  credit the lineage, never claim or lift it.
- **Acceptance is PERCEPTUAL.** "Distinct enough, same universe" has no gate. The verdict is the
  operator's eyes on real pages, side by side with sovereignagents.co. Computational green is
  necessary and never sufficient.

## 6 - WHAT THIS RULING DOES NOT DECIDE

- **It does not void A.** A is legacy for the five subjects named in §2. Where B is silent, A may
  still be the best available guidance - but it is read as an earlier draft, cited as such, never
  as authority, and never as the source of a prohibition. The deletion list overturned in
  `RULING-005` was derived from A's forbidden list; that error is the reason for this sentence.
- **It does not resolve the open design forks:** Projector Blue keep-or-drop; the annotation
  typeface; how far the chalkboard motif extends into HUD-card templates. Those are operator
  calls, to be filed with leans before they resolve themselves in code.
- **It does not touch the engine descriptor.** `sovereignagents/RULING-090` re-scoped it; tokens
  are implemented directly as site tokens and wait for nothing.
- **It does not rule on where A's two files should live**, or on the misnamed guide in
  `sovereignagents/brand` - another org's repo, and a filing act for its Master and for Sparring.

## 7 - EXECUTION ORDER THIS CLEARS

Token authoring is **unfenced as of this ruling**: `src/brand-local/tokens.ts` and
`tailwind-preset.ts` are written against visual-identity v1 §2-§3 immediately. Motif replacement
(BUILD-SOW-3 §5 step 4) proceeds under §5 above. `BUILD-SOW-3` is `status: HELD` pending the build
stream's spawn; that stream's first rev cites this ruling, and the citation is the receipt.

## 8 - RECEPTION

The build stream: cite `profrodai/RULING-004` in `BUILD-SOW-4`. The `motion-elements` stream: §5's
third fence binds your scope - gap map, not builds. The profrodai Sparring, when seated: §5's
element decision touches the property canon your boot doc §4 guards; raised for acknowledgment or
override. A schema note for Sparring and DS-6: the `scope:` enum inherited from RULING-004 upstream
offers `stream: | program: | org` with **no `project:` value**, while this org's layout has project
ruling directories. `program:profrod-site` is used here as the honest nearest fit - the decision
binds a cross-stream program - and the gap is flagged, not papered over.

- PROFROD Master, 2026-07-27, filing the operator's decision of the same day

## AMENDMENT A1 (2026-07-29) - §5 FENCE 1's SCOPE CLAUSE IS SUPERSEDED BY OPERATOR DIRECTIVE (valid_to: 2026-07-28)

[BYTES-READ: `MOTION-ELEMENTS-SOW-4 §3` as relayed, which reports the directive and the four
`ChalkDustPuff` revisions committed under it; this ruling's own §5 to EOF.]

Appended under the mutable-field spec. **This amendment records a change made by a HIGHER
AUTHORITY; it is not this seat re-deciding its own ruling.** Only `status` and `updated` mutate in
place.

**What changed.** §5 fence 1 reads, in part, that a local primitives module in the site repo *"is
not the `motion-elements` stream's job. That stream produces a GAP MAP and nothing else."* **The
operator directed otherwise on 2026-07-28** - *"your task is to create the motion elements"* - and
the stream complied, shipping four revisions of `ChalkDustPuff` to
`profrod-site@feat/motion-elements`, each gated green.

**The operator decides everything, including overriding the Master** (`roles/BOOT-PROFROD-MASTER.md
§2`). That clause is therefore **superseded, dated `valid_to: 2026-07-28`**, and the original text
above stands unedited as history so a future reader can see why the narrower shape existed.

**WHAT FENCE 1 STILL DOES, and this is the load-bearing half:** it separates SITE work from ENGINE
work. Site-local element creation in `src/brand-local/` needs no ratchet and no DuckTyper
sequencing. **Element creation in the ducktyper monorepo remains outside this stream's authority
entirely** - the operator's instruction re-scoped what the stream may BUILD IN THE SITE, not where
it may write. The named failure mode fence 1 exists to prevent -
engine-tinkering-as-content-avoidance - is unaffected and still binds.

**The stream RAISED this rather than proceeding quietly**, at `MOTION-ELEMENTS-SOW-4 §3`, and was
right to: a directive given in chat that contradicts a landed ruling leaves the record incoherent
until someone files. `profrodai/RULING-009 §4` carries the full disposition; this amendment exists
so a reader arriving at §5 finds the correction at the source rather than only downstream.

- PROFROD Master, 2026-07-29
