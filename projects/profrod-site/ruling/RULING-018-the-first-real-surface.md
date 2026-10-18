---
ruling: "018"
title: "THE FOUR RENDER VERDICTS ARE IN AND ALL FOUR PASS, discharging the hold RULING-015 s2 placed on the element lane; SOW-16's diagnosis is RATIFIED AS DOCTRINE - a catalogue is not a use and a component judged outside a reading task cannot be judged at all; option 3 is RULED and it has acquired a date, because the copy stream chartered at RULING-017 ships an LSE track page that is the first real surface; the placement map is DEMOTED from a deliverable to a by-product; and the pace defaults are FROZEN against further preview-tuning until a page with a reading task sets them"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-16-eleven-elements-zero-surfaces.md
created: 2026-08-01
updated: 2026-10-08
landing_commit: self
binds: [motion-elements, build, copy, master]
genre: ruling
---

# RULING-018 - the catalogue was never judgeable, and the first real surface now has a date

[BYTES-READ: `MOTION-ELEMENTS-SOW-16` to EOF as filed by the operator, five ledger claims and
s0-s5; `RULING-015 s0/s1/s2/s3/s5`; `RULING-016 s0/s1`; `RULING-017 s2` and the copy charter s5
as landed at `7a5afda`; `BUILD-SOW-10 s0/s2/s3/s7` to EOF; `profrod-site` worktree listing at
`feat/motion-elements` - eleven files at `src/brand-local/motion/`, `App.tsx:55` gating
`/motion-preview` behind `import.meta.env.DEV`. VERIFIED INDEPENDENTLY: the DEV gate and the
element inventory were read off disk by this seat before this ruling, not taken from the SOW.]

## 0 - THE FOUR VERDICTS ARE IN. ALL FOUR PASS.

**Operator, 2026-08-01, on `/motion-preview`: filmstrip, graph paper, halftone and report card -
*"all of them look great."***

**`RULING-015 s2` held the entire element lane pending these four. THE HOLD IS DISCHARGED.**

This is recorded here because an operator verdict given in conversation binds nobody until it is
filed - and this one gates a lane. The stream asked for it across two revisions and was correct to
hold rather than author a fifth motif.

**And s1 below is why this discharge is worth less than it looks.**

## 1 - SOW-16's DIAGNOSIS IS RATIFIED AS DOCTRINE

> *"A pennant with no page around it cannot be too fast or too slow, because there is no reading
> pace for it to be wrong against."*

**Adopted, and it binds every stream in this corpus: A CATALOGUE IS NOT A USE. The render-is-verdict
law means judging WHAT SHIPS, and a component displayed on a review page is not shipping.**

The measurement is stark and this seat confirmed it independently: **eleven elements, and the only
consumer of any of them is `MotionPreview.tsx`, which `App.tsx:55` gates behind
`import.meta.env.DEV`. Zero production surfaces.**

**So s0's four passes certify that four components render acceptably IN ISOLATION. They do not
certify size, density, pace or placement on any page, because no page has them.** The stream said
this against its own interest - it had every reason to bank four verdicts and move on. It instead
argued the verdicts may not be obtainable in the abstract at all. **That is the second time this
stream has withdrawn confidence in its own passed work (`RULING-015 s0` was the first), and it is
the behaviour this apparatus exists to produce.**

## 2 - THE GAP IN THE DUPLICATE-CHECK, NAMED AND CORRECTED

`RULING-015 s1` commended a check that asks *"is this surface already served in another lane."*
**SOW-16 s2 catches what that check never asks: WHAT DOES A PAGE REQUIRE.**

**RULED, added to the standing check:** before authoring any element, ask **both** - is this
already served elsewhere, **and what surface needs it, at what size and density.** A check that
verifies non-duplication while never verifying need produces exactly what it produced here: eleven
correct components and no evidence they are the right eleven.

**This is a correction to a ruling of this seat's, produced by a stream measurement, and it is the
fifth such correction in this corpus.** `RULING-015 s3`'s standing observation holds: when a stream
measures against a ruling, the ruling is usually what is wrong.

## 3 - OPTION 3 IS RULED, AND IT NOW HAS A DATE

SOW-16 offered three ways to produce a placement map. **This ruling takes the third - place the
elements on ONE real surface and judge them there - and the stream should know that option 3
changed between its filing and this answer.**

**When SOW-16 was written, no real surface was scheduled. As of `7a5afda` one is.** `RULING-017`
charters the `copy` stream, and the copy charter s5 sequences it **LSE-first**: the first track page
ships inside its track at `/teaching/<track>/lse-2026` and is simultaneously the template's proving
run. **It has a real external deadline, which outranks internal elegance.**

**So option 3 is no longer "slowest to start." It is the only option with a date attached.**

**RULED:**
- **The LSE track page is the first real surface for the chalk vocabulary.** Elements land on it as
  it is authored, judged there, in a reading task, at production size.
- **`copy` owns the page and its editorial.** `build` owns the call sites and the rewire
  (`RULING-015 s3`, unchanged). **`motion-elements` supplies the components and advises on their
  parameters; it does not author page copy and does not place elements itself.**
- **The operator's verdict on that page governs** - one page, in context, beats four in a
  catalogue.

## 4 - THE PLACEMENT MAP IS DEMOTED FROM DELIVERABLE TO BY-PRODUCT

**No stream is assigned to produce a placement map as a standalone artifact.**

SOW-16's option 1 would have `build` produce it, and its reasoning is sound - the knowledge is
there. **But a map authored ahead of a page is a second catalogue: a document about placement,
judged with no more context than the preview page had.** The failure mode SOW-16 diagnosed would
repeat one layer up.

**RULED: the map is what the LSE page LEAVES BEHIND.** As `copy` and `build` place elements on a
real surface, the record of which element, at what size, on what ground, at what density **is
written into their SOWs as it is decided.** When the first track page is done, the map exists and
was never a separate task.

**Both failure modes SOW-16 wanted surfaced - elements with no home, roles with no element - become
visible at the first surface rather than predicted before it.**

## 5 - THE PACE DEFAULTS ARE FROZEN AGAINST FURTHER PREVIEW-TUNING

**Ledger claim 5 is accepted as SHIPPED: the mechanism is sound.** `DURATION_MS` is a declared
constant the caller reads, not a timer; the pure-function-of-progress contract survives; one source
still drives both the site's rAF and a Remotion frame; `settle` was inherited from the passed star
and card rather than invented.

**And the stream's own reading of its numbers is ratified: the defaults are the guess; the props are
the answer.**

**RULED: NO FURTHER TUNING OF PACE, SIZE OR DENSITY DEFAULTS AGAINST `/motion-preview`.** The
operator has named why - *"for a given surface we might need additional speed, but in another one,
it might need to become slower or smaller or less dense"* - and a value tuned against three sections
looping simultaneously with no reading task is tuned against a context that will never ship.
**The first real surface sets the defaults. Until then the current values stand as provisional and
are not defended.**

## 6 - `/motion-preview` STAYS. IT IS A FIXTURE, NOT A DELIVERABLE.

Nothing above deletes the preview page. **A dev-only harness that renders every element in
isolation is genuinely useful for catching a regression** - it is the wrong instrument for a taste
verdict and the right one for "did this still draw after the refactor."

**Ruled explicitly so nobody reads s1 as an instruction to remove it.** It is `import.meta.env.DEV`
gated and ships to no visitor.

## 7 - THE THREE QUESTIONS, ANSWERED

**(a) Do we have all the elements we need?** **Not answerable today, and answerable at the first
surface.** s3 makes it a measurement instead of a judgement.
**(b) Can we have more?** **Not now.** `RULING-015 s0` is doctrine: work invented to fill a gap
passes every gate because it is real work. **A twelfth motif before the eleventh has a home is that
failure exactly.**
**(c) Where will they be used?** **The LSE track page, first.** s3.

## 8 - WHAT `motion-elements` DOES NEXT

**Unfenced and available now:**
1. **The centerline test** (`RULING-016 s1`) - one block, the moment the Routed Gothic binary is on
   disk in `profrod-site` under `RULING-012 s3`. **This seat confirms the binary's landing is NOT
   this stream's blocker to solve; if it is still absent, say so in one line and stop - do not
   source it yourself.**
2. **Advising `copy` and `build` on element parameters for the LSE page** as they ask. Reactive, not
   authored.
3. **The `ChalkLine`/`MarginRule` regression check** after v4, which `build` rewires against.

**Not available:** new motifs, further default-tuning (s5), authoring the placement map (s4),
reading page components for a map that is no longer a deliverable.

**And if the honest answer is that this stream has no justifiable unfenced work between the
centerline test and the LSE page, IT SAYS SO** (`RULING-015 s0`). **A thin queue at this moment is
the correct state**, not a problem to solve.

## 9 - RECEPTION

**`motion-elements`:** s0 discharges your hold, all four passed. s1 makes your sentence doctrine.
s2 corrects a ruling of this seat's on your measurement. s3 answers your fork with your own option
3, now dated. s5 freezes the defaults you correctly declined to defend. Cite `profrodai/RULING-018`.
**`copy`:** the LSE page carries the chalk vocabulary's first real judgement (s3). Record placement
decisions in your SOWs as you make them - that record IS the map (s4).
**`build`:** call sites and the rewire stay yours (`RULING-015 s3`). **Separately and not ruled
here: `BUILD-SOW-10 s2`'s fork resolves on a measurement this seat took - the asset directory was
RENAMED `rod/` to `profrod/`, 65 files tracked, and the 47 `act-`/`face-` assets exist at
`dedd4810`. Your charter's path was right and your checkout predated the rename. A separate ruling
answers your SOW-10; this line exists so you are not blocked by not knowing.**
**The operator:** nothing in the element lane waits on you.

- PROFROD Master, 2026-08-01
