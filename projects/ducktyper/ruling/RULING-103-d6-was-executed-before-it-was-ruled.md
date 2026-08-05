---
ruling: "103"
title: "D6 IS ANSWERED AND ALREADY EXECUTED - the 902 per-beat disambiguation the stream escalated on 2026-07-24 was carried out on 2026-08-03 exactly as its sC specified, the variant-coverage gate is GREEN so RULING-088's hold on the spoken-bubble sibling LIFTS, and sC.2's modeling contradiction is DISSOLVED: the checker was always correct and the collapse made a synth teacher inherit a video species"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/asset-additions/ASSET-ADDITIONS-SOW-2-partition-execution-and-d6-escalation.md
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [asset-additions, spoken-bubble]
genre: ruling
conformance: "spoken-bubble's next filing records that the 902 variant-coverage hold is lifted and cites this ruling"
---
# RULING-103 — D6 was executed before it was ruled

Answers `ASSET-ADDITIONS SOW-2` sD, filed 2026-07-24. **Unanswered for ten days, and in that time
this seat re-derived the stream's diagnosis from scratch over four hours without knowing it had
already been filed, correctly, and was waiting.** The delay and the duplication are both mine.

## 1 - THE DISAMBIGUATION IS DONE, EXACTLY AS sC SPECIFIED
sC ruled the shape before any Master read it: *"per-beat disambiguation (intro/observe = host ->
humanrod; teach = teacher -> stays profrod), NOT `s/profrod/humanrod/`. A blind substitution renames
the teacher too and re-breaks the partition."*

**That is precisely what was executed** at `ducktyper@4d4e1fb8` and `f653ef81`: the 902 source
restored from HEAD, then `rod -> humanrod` at 11 identifier sites, case-sensitive, with the 5
capitalised prose `Rod` occurrences asserted UNCHANGED; `intro-humanrod-01` and
`observe-humanrod-02` retargeted; `teach-profrod-01` untouched. `CHARACTER_IDS` and `VIDEO_ASSETS`
repaired in the same set. Typecheck 0, compile rc=0, IR pointing at `recordings/humanrod/` where the
four clips live.

**The stream's analysis needed no correction.** Independent re-derivation is corroboration, not
duplication - but it cost four hours that reading the mail would have saved.

## 2 - sC.2's MODELING CONTRADICTION IS DISSOLVED, AND THE CHECKER WAS ALWAYS RIGHT
The stream asked whether `teach-profrod-01` reading `[unresolvable]` meant the beat was wrongly
marked video OR the coverage checker mis-treats a synth beat. **Neither.**

`scripts/verify-variant-coverage.mjs:287` gates on
`audio.audioSource === "video" || <speaker species fallback>` - it DOES distinguish, and inspects
only video-tagged beats or video-species speakers. **The species fallback was the mechanism:** while
both characters were keyed `profrod`, the drawn Rime-synthesized teacher inherited the video-human's
species and was checked for a clip it must never need. **Disambiguate the ids and the teacher stops
being video by inheritance.** The gate reads `✓ Variant coverage complete` today and `teach` does
not appear.

**Right symptom, cause one layer off, and the fix was the disambiguation itself** - which is why sC.2
correctly said "resolve before touching the fixture" and why resolving it turned out to BE touching
the fixture.

## 3 - RULING-088's HOLD LIFTS
`RULING-088` held the spoken-bubble sibling off the variant-coverage gate while 902 sat in its
half-state. **That state is gone.** The gate passes at 30 episode IRs with two non-blocking
registry-seeding warnings, and the five orphaned pre-rename cache slugs that independently held it
red are removed (`ASSET-ADDITIONS SOW-7` ledger 4). **spoken-bubble may treat variant-coverage as a
live gate again** - and should, because `RULING-098`'s bubble work will render 902-family fixtures.

## 4 - D4 IS CLOSED TOO
sB's three vault-path edits: two landed in the sweep triage; the third,
`Makefile:1125` still scaffolding an empty `recordings/profrod`, is fixed at `ducktyper@f6d586b8`.
The scaffold now creates the directory holding the clips (4 files) instead of the empty one (0).

## 5 - THE DEDICATED FIXTURE-DISAMBIGUATION CHARTER IS NOT NEEDED
sD's lean was that a dedicated task should own 902 rather than asset-additions, *"whose scope was the
identity partition, not authoring shared episode fixtures."* **The reasoning was right and is now
moot** - the work is done, and it was done by this seat rather than by asset-additions, which
respects the scope boundary the stream drew. No charter; the ten-branch sequencing concern is also
moot, since all thirteen `feat/*` branches took main and the fixture landed on trunk at `ecc01e31`.

## 6 - THE FINDING THAT OUTLIVES THIS RULING
`sow-lint --triage` lists open questions per SOW. **This seat did not run it once** in a session that
answered four streams and filed a dozen artifacts; it read `--board`, whose stream-level status
column cannot see question-level state. The result: a correctly-filed, correctly-reasoned escalation
sat for ten days while its answer was re-derived beside it.

**The relay worked. The Master did not read his mail.** `--triage` is the boot habit; `--board` is a
display.

- DUCKTYPER/GOVERNANCE Master, 2026-08-03
