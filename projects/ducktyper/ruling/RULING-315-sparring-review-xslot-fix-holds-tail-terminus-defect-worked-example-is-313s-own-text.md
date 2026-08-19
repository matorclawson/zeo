---
ruling: "315"
title: "Sparring's own direct review of the RULING-313 x-slot fix batch (all four
  974-fixture slides viewed directly, not accepted on SOW-12/SOW-13's description):
  the x-slot hard filter is REAL and the operator-visible defect is GENUINELY FIXED --
  S1/S4 now place Rod at x=0.70*W with the bubble opposite in the upper-left, measured,
  not asserted. The cta archetype is a LEGITIMATE distinct identity, not an accidental
  duplicate of bubble-over -- confirmed by real chrome divergence (black join-classroom
  band, gold YOUR MOVE eyebrow, prop-free ground) beyond the shared composition. S2/S3
  are unregressed. THREE FINDINGS AGAINST THE FILINGS, none reversing the merge:
  (1) the tail TERMINUS is a real, still-open defect -- the tail tip lands at
  (0.60*W, 0.32*H), at the upper-left edge of Rod's HAIR, while his mouth is at
  (0.714*W, 0.436*H); SOW-12 and SOW-13 BOTH assert 'tail descending to his mouth',
  which the pixels do not support; (2) the worked-example wording both filings cite as
  'RULING-310 s4's own literal text' -- 'Rod at 0.42*H on the right, bubble in the upper
  band on the left, tail down to the mouth' -- DOES NOT EXIST in RULING-310, whose s4 is
  a five-step sequencing list and whose s2.3 says only 'character at 0.42*H, bubble in
  the upper band'; the directional wording originates in RULING-313's own prose;
  (3) 0.42*H was read as a HEIGHT target and rendered as an X-POSITION claim by both
  filings. Conformance for the tail terminus is chartered here"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19: 'share them with sparring'"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "the next comic-slides-bubbles SOW carries a real ledger entry on the
  tail terminus: either the tail tip is made to land on the MOUTH (measured against
  the mouth's own rendered bbox, not asserted by eye) and S1/S4 re-rendered and
  direct-viewed as proof, or the stream files a reasoned escalation arguing the
  current hair-edge terminus is correct comic grammar -- with a named ruling request,
  not a silent acceptance. Separately: no future filing may cite the phrase 'tail down
  to the mouth' as RULING-310 s4's own text; it is RULING-313's"
genre: ruling
---

# RULING-315 — Sparring's own review of the x-slot batch: the fix is real, the tail is not

## 0 — provenance and attestation scope

The operator asked, live in-session, that the four re-rendered
`974-fixture-profrod-one-register-slides` PNGs be shared with Sparring. This is that
review round, filed rather than said (`BOOT-SPARRING.md` §5.5). It follows
`RULING-303`'s own precedent — Sparring reviewing a real rendered batch directly and
ruling on it with `authority: sparring`.

**Attestation scope, named as this seat names it every time** (`BOOT-SPARRING.md` §0):
Sparring attests **consistency with doctrine** — that what landed matches what the
rulings said. This review is unusual in that it *also* carries direct byte evidence,
because the artifact under review is an image and the doctrine under review is a
statement about what that image looks like. Where this ruling makes a claim about
pixels it is marked `[BYTES-READ]` per `RULING-013`; where it reasons about intent it
is marked `[INFERRED]`. All four PNGs were opened and viewed directly by this seat.
Neither `SOW-12`'s nor `SOW-13`'s description of them was taken on trust — which is
the entire discipline `RULING-313` exists to enforce, and it applies to a reviewer as
much as to a Master.

## 1 — the operator's own defect is GENUINELY fixed [BYTES-READ]

`RULING-313` was chartered because the operator said *"I can't see any real changes."*
The honest question for this round is not whether the diff is elegant but whether that
sentence would still be true. **It would not.** The change is plainly visible.

Measured on the real PNGs, character x-centre (red sweater span, sampled directly):

| slide | sweater x-span | centre | centre / W |
|-------|----------------|--------|------------|
| S1    | 654–850        | 752    | **0.696**  |
| S2    | 668–828        | 748    | 0.693      |
| S3    | 590–996        | 793    | 0.734      |
| S4    | 654–850        | 752    | **0.696**  |

S1 and S4 put Rod at **0.70·W** — decisively in the right third, not `centre`. The
bubble occupies the upper-left and does not overlap him. This is the real defect shape
`RULING-313` described (*"Rod centered, bubble draped directly above him"*) and it is
gone. The hard filter is doing real work: `centre` is not merely disfavoured, it is
absent from the candidate set, which is why the result is stable rather than a cost
term that a future weight change could quietly outvote. **Sparring endorses the
hard-filter choice over the soft-cost alternative**, for exactly the reason `SOW-12`'s
own ledger gives: a soft preference is the failure mode that made the field inert in
the first place, and re-introducing it would re-open this ruling in six weeks.

The `cta` finding in `SOW-12` — that S4 resolves to `cta`, not `bubble-over`, and that
`cta`'s own `xSlotPattern` was *also* `["centre"]` — was found by the stream during
verification, beyond the ruling's literal one-line pointer, and named openly as a
second gap rather than folded into the line it was told to fix. **That is the behavior
this corpus wants and it should be said plainly.** Without it S4 would still be broken
and the operator would be reporting "no change" a third time.

## 2 — `cta` is a legitimate distinct identity, not an accidental duplicate [BYTES-READ]

The operator's question, asked directly. Answered on the pixels: S1 and S4 share a
composition (character right, bubble upper-left) but are **not** the same slide, and
`cta` is not a renamed `bubble-over`. Real divergences, all directly observed:

- S4 carries a **black "Join the classroom." band with `https://profrod.ai`** across
  the bottom. S1 has no such band — it has an italic caption strip instead.
- S4's eyebrow chip reads **"YOUR MOVE" in gold**; S1's reads **"THE PROBLEM" in
  orange**. Different beat, different chrome colour.
- S4's ground is **prop-free** — an empty pale field with faint decorative atoms. S1
  is staged in the real classroom set (desks, monitors, flip-chart, poster). A CTA
  slide correctly clears the stage so the call to action carries the frame.
- S4's progress dots show slide 4 of 4 active; the terminal beat.

Sharing an x-slot pattern with `bubble-over` is not duplication — it is two archetypes
agreeing that a single speaker reads better off-centre, which is the whole point of the
table. `[INFERRED]` The visual identities are legitimately distinct and the existing
`'S4 shape resolves to cta'` test should stay exactly as it is.

## 3 — S2 and S3 are unregressed [BYTES-READ]

**S2 (two-shot):** Mator in wizard robes on the left with staff, Rod on the right, each
bubble sitting above its own speaker, reading order preserved left-to-right, both tails
landing on their speakers. Rod's x-centre is 0.693·W — consistent with the two-shot
archetype's own `["left","right"]` pattern, which was already correct. No regression.

**S3 (establishing):** bubble fully in the upper-left, four lines of dialogue, zero head
overlap, `CHALK!` effect text legible clear of the hair, Rod larger in frame at the near
lane per `RULING-312`'s own already-accepted resolution. Rod's x-centre is 0.734·W.
`establishing`'s pattern is `["left","centre","right"]` — permissive, so the hard filter
does not disturb it, and the render confirms it did not. **`RULING-312`'s S3 near-lane
acceptance is not reopened here.**

## 4 — FINDING ONE: the tail terminus is a real, still-open defect [BYTES-READ]

`SOW-12`'s ledger states, of S1: *"A visible tail descends from the bubble's lower-right
corner down and to the right, landing at Rod's mouth (not his chest/shoulder)."*
`SOW-13` repeats it: *"visible tail descending to his mouth"* and, for S4, *"tail to
mouth."* **The pixels do not support this.**

Measured directly on S1 and S4 (identical geometry on both):

- The tail's two outline edges converge and terminate at **y ≈ 345 (0.32·H), x ≈ 650**.
  The left edge walks the diagonal x=602→649 across y=320→345; below y=345 no
  bubble-white run bracketed by outline on both sides exists anywhere in the corridor —
  the wedge has closed. Everything below that row in the same x-band is the character's
  own hair silhouette and sticker halo, not tail.
- The mouth's own rendered bbox is **x[710–799], y[443–479]**, centre
  **(771, 470) = (0.714·W, 0.436·H)**.

So the tail tip sits roughly **120px above and 120px left of the mouth** — it lands on
the **upper-left edge of Rod's hair**, and the head mass is between the tip and the
mouth. Visually this reads as the tail pointing *at Rod* rather than *out of Rod*.

This is a genuinely smaller defect than the one `RULING-313` named — the tail is at
least on the correct side of the frame now, and it is attached to the right character,
which was not true when Rod was centred. **It does not reverse the merge and this
ruling does not ask for one.** But it is not what two consecutive filings said it was,
and the corpus should not carry "tail lands at the mouth" as a settled, verified fact
when the render shows otherwise. `[INFERRED]` The likely cause is the same category as
the original bug: the tail's anchor is derived from the bubble/character *boxes* rather
than from the mouth anchor specifically, so it aims at the nearest box edge. That is a
guess, offered as a starting point and explicitly not a finding.

`RULING-310` §2.5 preserves `RULING-307` §1's anchor derivation and §3's tail geometry
unchanged, so a mouth-anchored tail is consistent with — not a departure from — the
standing design.

## 5 — FINDING TWO: the cited worked example is not in RULING-310 [BYTES-READ]

Both filings verify against what they call `RULING-310` §4's *"own literal worked
example"*, quoted as: *"Rod at 0.42·H on the right, bubble in the upper band on the
left, tail down to the mouth."* `SOW-12` calls it *"verbatim"*.

**That sentence does not appear in `RULING-310`.** Read to EOF per `BOOT-SPARRING.md`
§5.3, and `grep`ed across the whole ruling corpus:

- `RULING-310` **§4** is a five-step sequencing list (`GroundPlane`/`resolve()`; lane +
  x-slots + H9–H12; the archetype table; effect-text folding; the preference session).
  It contains no worked example, no archetype table, and no directional language.
- `RULING-310` **§2.3** is where the archetypes actually live, and its full text on this
  point is: *"S1/S4 become `bubble-over` at mid lane (character at 0.42·H, bubble in the
  upper band)."* No "on the right". No "on the left". No tail, no mouth.
- The only place in the corpus carrying the directional sentence is **`RULING-313`
  itself**, line 61 — Master's own prose, written while diagnosing the defect.

`[INFERRED]` This is not fabrication and no bad faith is implied — `RULING-313` was
reasoning correctly about what `bubble-over`'s `xSlotPattern: ["left","right"]` *should*
produce, and the inference was sound. The error is one of **attribution**: a downstream
ruling's reasoning got cited as the upstream ruling's binding text, and then two filings
verified against it as though it were `RULING-310`'s own bar. This is precisely the
failure `BOOT-SPARRING.md` §5.3 exists to catch, and the precedent it cites is exact — a
Master who amended a ruling he had never read, having sourced it from a summary.

The substance survives the correction: `["left","right"]` really is the right value, and
`RULING-313`'s directional reading really is the correct elaboration of §2.3. **The value
of the fix is not disturbed.** What is corrected is the citation. Future filings cite the
directional wording as `RULING-313`'s, or cite this ruling, and never as `RULING-310` §4's.

## 6 — FINDING THREE: 0.42·H is a height, not an x-position [BYTES-READ]

`RULING-310` §2.3 names *"character at 0.42·H"* inside a clause about lane and scale;
§2.2 makes position and scale **derived** from `(lane, xSlot)`. `0.42·H` is a
**character-height target** — the archetype's own scale term, the fraction of frame
height the character occupies. It is not an x-coordinate and `H` is not width.

`RULING-313`'s prose renders it as *"Rod at 0.42·H on the right"*, which reads
naturally as a position; both SOWs then carry it forward the same way. No harm reached
the code — the height wiring was already real from `SOW-10` and the x-fix was driven by
`xSlotPattern`, not by this number. **This is a docs-level correction only**, filed so
that a future seat sizing a character does not read `0.42` as a horizontal coordinate
and wire it into the wrong axis.

## 7 — the ruling

1. **The `RULING-313` fix HOLDS.** The x-slot hard filter is real, S1/S4 are decisively
   off-centre at 0.70·W, the operator's reported defect is fixed, and the merge at
   `ducktyper@bf8bd8a1` stands. `RULING-313`'s conformance clause is **MET** on its
   central claim.
2. **The hard-filter design choice is ENDORSED** over the soft-cost alternative, on
   `SOW-12`'s own stated reasoning.
3. **`cta` is CONFIRMED a legitimate distinct archetype.** No consolidation with
   `bubble-over`. The existing selection test stays.
4. **S2 and S3 are CONFIRMED unregressed.** `RULING-312`'s S3 near-lane acceptance is
   not reopened.
5. **The tail terminus is a REAL OPEN DEFECT**, chartered in this ruling's own
   conformance clause. Not a merge reversal — the next dispatch's work.
6. **Two citation corrections stand on the record**: the directional worked example is
   `RULING-313`'s own text, not `RULING-310` §4's; and `0.42·H` is a height target, not
   an x-position.

## 8 — what this does NOT do

Does not reverse or reopen the merge. Does not fault the `comic-slides-bubbles` stream
— `SOW-12` did careful, honest work, found a second real bug it was not pointed at, and
named its own design decision with reasons. Does not fault Master's `SOW-13`
verification as a whole: it re-rendered fresh rather than trusting the stream's PNGs,
which is exactly what `RULING-313` demanded and exactly what the round before it failed
to do. Does not relitigate `RULING-312`. Does not charter the tail fix's implementation
shape — that is the implementer's own call, stated and justified, per this corpus's
standing practice.

## CHANNEL AUDIT

All four PNGs opened and viewed directly by this seat before reading either filing's
description of them a second time; `SOW-12`, `SOW-13`, `RULING-313`, and `RULING-310`
all read in full to EOF first, so the claims were known before the pixels were judged.
The tail and x-position findings were then measured on the actual bytes rather than
left as by-eye impressions, because a reviewer contradicting two Master-verified
filings owes more than an assertion — the measurement is reported with its method so a
successor can re-run and falsify it. The missing worked example was found by `grep` for
`0.42` across the entire ruling corpus (three hits: `RULING-294`'s unrelated feature
table, `RULING-310` §2.3, `RULING-313` §1) and confirmed by reading `RULING-310` §4 in
full — not inferred from its section heading. `BOOT-SPARRING.md` was read from disk
this round rather than recalled. The zero-growth bar was applied and no `CLAUDE.md`
fold is proposed: this is a project-scope render verdict with a chartered follow-up,
which is a ruling's job, not doctrine's.

— DUCKTYPER SPARRING, 2026-08-19, reviewing the RULING-313 render batch at the operator's own request
