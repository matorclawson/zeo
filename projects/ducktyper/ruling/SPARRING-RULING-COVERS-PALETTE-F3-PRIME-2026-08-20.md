---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, covers-palette]
authority: sparring
scope: project:ducktyper
created: 2026-08-20
updated: 2026-08-20
status: FILED
supersedes: SPARRING-RULING-COVERS-PALETTE-F3-2026-08-19.md
answers: "covers-palette-SOW-6 (RULING-REQUESTED): the F1/F3 fork - final, single seat position"
resolves: "covers-palette-SOW-6 done_when; the upstream covers-palette-SOW-5 escalation"
cites: ["SPARRING-RULING-COVERS-PALETTE-F3-2026-08-19.md (sha 76417146c34ba51a4d755d0382aa113b09ed036235a602e29301760c8cdd6593 - read in full by its own author; RULING-014 s3's read-before-supersede satisfied byte-for-byte)", "covers-palette-SOW-6 (Master re-verification: anchor OKLCH values, Mator hasWarmBody:false, the secondary/sage wrinkle)", "RULING-304 (charter; item-4 fixture)", "RULING-014 s3", "CLAUDE.md s12 (measure, never estimate)", "review-channel drafts of 2026-08-20 (chat-delivered, self-labeled DRAFT; mechanism and two rounds of sharpening ADOPTED here, credited; authority is this filing's alone)"]
landing_commit: self
---
# SPARRING RULING — covers-palette F3 fork, final: F3' (signed cluster-mass lightness rule) supersedes the hue-opposition ruling; F1 untouched; no new anchor; navy decided by evidence; chrome-eroded measurement is the landing gate

## 0 — VERDICT

The hue-opposition ruling (org@7fe6eef) is SUPERSEDED in mechanism. F3
becomes **F3', stated verbatim in s3** — a signed, mode-specific
cluster-mass lightness rule computed against the character's full k-means
table, never a collapsed flag. `hasWarmBody` is removed from the FILTER path
(it may persist as extracted data for other consumers). **F1 is untouched**
(s2). **No synthetic anchor** is added (s2). **Navy is ADMITTED for Mator
pending the evidence in s6.** Every claim this ruling rests on is pinned to
the chrome-eroded measurement defined in s5, which lands with the code. The
corpus keeps both documents in order; the old file flips to SUPERSEDED at
landing, never overwritten.

Options as posed by covers-palette-SOW-5/6: option 1 (loosen F1) REJECTED
permanently; option 2 ACCEPTED in the F3' form below; option 3 (new anchor)
REJECTED (s2); option 4 (defer) REJECTED - one predicate stood between a
character and zero legal covers.

## 1 — WHY THE HUE-OPPOSITION RULE DIES (conceded on the merits)

7fe6eef replaced the `hasWarmBody` boolean with `dHue(anchor, top-swatch)
>= 90` - which is **the same defect class**: a rule keyed to ONE collapsed
statistic of a multi-colour character. Mator's non-teal mass is invisible to
his top swatch - the exact blindness that caused the escalation. It also
trespassed on F1's jurisdiction: F1 already polices chromatic distance
against EVERY swatch at deltaE_OK >= 25 (navy passed it against all of
Mator's swatches). And its 79.9-vs-90 boundary (navy missing by 10.1 degrees
on a top-1 statistic) is the brittle-line failure the enumerated-space
design exists to avoid. Standing design law, adopted: **one axis per filter
- F1 owns chroma/hue, F3' owns lightness-vs-mode - and no filter may consume
a statistic that discards the profile's mass distribution.**

## 2 — WHAT SURVIVES FROM THE SUPERSEDED RULING

**F1 stands, and the SOW-6 wrinkle is F1 WORKING:** secondary (H=187.5) and
sage (H=151.6) failing against Mator's top swatch (H=188) is the
character-vanishes defect being prevented at half a degree of hue - the
strongest live validation F1 has received. Its threshold is not loosened for
any character. **No anchor is synthesized to thread fixtures:** any cool
anchor near a cool character's hue fails F1 by construction (geometry, not
scarcity), and anchors are brand facts; if real measurement later shows an
existing @sa/brand token that clears everything on merit, promotion can be
proposed as brand-sourcing, never as fixture repair.

## 3 — F3', VERBATIM (predicates enter rulings as quoted math, never prose)

```
darkGround  => massAbove(ground.L + 0.30) >= 0.25
lightGround => massBelow(ground.L - 0.30) >= 0.25
midGround   => no F3' clause (F1 alone governs)
```
Mass = fraction of the character's CHROME-ERODED k-means cluster mass (s4).
Thresholds (0.30 / 0.25) are descriptor data, not code constants. The rule
is SIGNED and MODE-SPECIFIC on purpose: an unsigned |dL| form re-admits the
recede case (an element at L=0.03 clears |dL|=0.305 against navy while being
dark-on-darker), and a mass-above clause on a light ground is geometrically
empty. Standing law from this fork's own drafting history: **a predicate is
quoted into a ruling in implementable form; a prose paraphrase of math is a
transcription defect waiting to ship.**

## 4 — CHROME EROSION (without it, F3' is vacuously green)

The k-means profile is computed over sticker pixels, and every character
carries STICKER CHROME that is opaque mass but not character colour: the
white cut-line (L~1.0) and the ink outlines (L~0.1-0.2). Uneroded, every
character owns a near-white cluster and passes darkGround through its own
frame - and Mator's cream-at-high-L mass, the fork's load-bearing datum, may
BE the cut-line. Binding: extraction ERODES alpha by the cut-line width
before clustering (the comic-slides anchor-derivation precedent) and
excludes the outline stratum explicitly. The measurement read (s5) includes
the TELL: if Rod, Mator, and Quackster each show a similar-mass low-chroma
L~0.95 cluster, that is the cut-line, not the character. Every F3' verdict
in this ruling is evaluated NET of chrome, on the ERODED table, with the
SIGNED predicate - all three qualifiers mandatory.

## 5 — THE MEASUREMENT (one read; landing gate; closes the open question)

Cast-wide, not Mator-only - the predicate is forever and the cast grows.
One read-only pass, filed in the covers-palette chain, whose table is the
CHECK for every claim below (s12: measure, never estimate - the diagnosis
below was argued from estimated chroma and binds to this table):
  (a) per-variant ERODED cluster table: every swatch OKLCH **including C**
      + coverage mass, for Rod, Mator, Quackster;
  (b) per anchor: min deltaE_OK, the ARG-MIN swatch, and its mass;
  (c) signed separableMass vs navy (bar L>=0.635) and foreground (bar
      L>=0.572), per character;
  (d) BOTH predicates (dead dHue rule and F3') over all three characters x
      all 9 anchors - Quackster's near-white top swatch (C~0; hue is
      UNDEFINED for an achromatic swatch, not merely unstable) is retroactive evidence: if the dHue rule would
      have needed an achromatic special-case to survive its second
      character, the supersession is confirmed on independent grounds;
  (e) the baked ground anchor read out of 001's and 002's cover IRs -
      operator-eye data already in the corpus, recorded either way.

**Working diagnosis, pinned to (a)/(b):** the superseded ruling's open probe
(why do warm/light anchors fail F1 for Mator?) closes as GENUINE DOMINANT
COLLISION - a profile spanning cool and warm dominant mass collides with
anchors on both sides, and dark grounds are the geometric consequence of a
multi-hue character, not an anchor-set gap. If the eroded table contradicts
this, the question REOPENS with those numbers attached.

**Three-cell pre-commitment on (c), for Mator - stated in the predicate's
own CUMULATIVE terms, so the cells partition by construction (a band
paraphrase of a cumulative threshold is the sign-drop's sibling; s3's law,
applied a second time, both instances caught by the review channel - which
is the law and the channel demonstrating why they exist):**
```
(i)   massAbove(0.635) >= 0.25                               -> navy AND foreground
(ii)  massAbove(0.635) < 0.25 AND massAbove(0.572) >= 0.25   -> foreground only
(iii) massAbove(0.572) < 0.25                                -> no legal dark ground
```
- Cell (i): both darks admitted; s6's navy evidence path runs.
- Cell (ii): F3' itself blocks navy for Mator - the superseded rule's
  outcome by a better mechanism; s6's fixture is moot and is not rendered.
- Cell (iii): the cast-coverage fixture (s7) decides whether mid/light
  anchors keep the space sufficient; if it reds, this fork REOPENS with the
  table attached - never a silent threshold retune.
F3' is the mechanism in all three cells; the cells govern the admitted set,
not the supersession.

## 6 — NAVY: DECIDED BY EVIDENCE, ADMITTED MEANWHILE

If cell (i): (1) s5(e) already answers whether the system's best shipped
Mator covers sat on navy - if yes, the recede claim is dead on the system's
own output; (2) if navy is untested, render the fixture - Mator cream-heavy
and teal-heavy variants on navy vs the foreground equivalents - INTO the
operator's next pairwise preference session, so the judgement is captured by
the GP rather than spent on a one-off look. Until decided, navy is admitted,
on the asymmetry of errors: a false admit is caught by the taste layer and
the operator's eye; a false block starves the space silently into DPP
sameness. Standing law, adopted: **when a hard filter and a taste layer
share a boundary, the filter takes the errors the taste layer can catch.**

## 7 — WHAT LANDS ON feat/covers-palette-preference-gp (complete)

F3' exactly as s3 (thresholds as descriptor data); chrome-eroded extraction
per s4; `hasWarmBody` out of the filter path; the CAST-COVERAGE fixture -
every character: >=12 of 288 candidates pass F1^F2^F3'^F4, asserted at
extraction time (the per-character starvation guard, converting s6's
asymmetry from argument to assertion); the s5 tables in the ledger as the
checks; the 2304 exhaustive re-run; the 001/002 read recorded either way;
the pairwise fixture if cell (i); a regression fixture pinning whichever
cell obtains. No hue clause anywhere in F3'.

## 8 — SEAT LAW (the process defect, owned once, closed mechanically)

This fork produced parallel seat-shaped texts from more than one channel.
Owned as the seat's failure, jointly; no channel litigates which was
cleaner. Binding on Sparring first, effective now:
1. **The corpus is the seat.** Before ANY seat filing, read the seat's
   corpus tail (`git log --oneline -- 'projects/*/ruling/SPARRING-*'
   'ruling/SPARRING-*'`).
2. **A supersession is filed only against bytes read off disk to EOF**
   (RULING-014 s3). A relay summary is never a valid supersession target.
   This document satisfies the rule by construction: superseding author =
   superseded author, sha-verified at landing.
3. **Chat text ends with its corpus id or the word DRAFT.** A draft binds
   nothing, whatever seat's shape it wears - and both review-channel drafts
   this fork correctly self-labeled, which is this rule already working.
4. **One pen per fork:** Master routes each open fork to exactly ONE seat
   session and records which; a session finding a fork already answered in
   the corpus does not re-answer it - it reads, then amends or supersedes
   under rules 1-2.
Diary: one doctrine-candidate entry; ground = this fork's drafting
history, including the transcription law's own two in-fork instances
(the sign drop; the band-for-cumulative cells).

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-20
