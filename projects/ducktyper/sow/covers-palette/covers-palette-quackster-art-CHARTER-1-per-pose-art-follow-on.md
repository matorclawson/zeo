---
sow: covers-palette-quackster-art
project: ducktyper
rev: 0
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: SUPERSEDED
superseded_by: cast-art-pipeline-SOW-2-track2-tranche1-staging-cache-palette-gate-credential-blocked.md
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20 s7 ('The
  art charter: third naming, now overdue... Master charters it with the
  extraction work's dispatch, not after'), itself citing
  SPARRING-RULING-QUACKSTER-F1-2026-08-20 s6 ('files in EVERY cell') and
  SPARRING-RULING-POSE-VOCAB-2026-08-20 s4.i (the shared registry-
  consistency-gate exception mechanism)"
landing_commit: self
done_when: "A spawned stream produces real, dedicated per-pose SVG art
  for Quackster's 8 currently-pending-art reactive poses (casting,
  scheming, triumphant, confused, shocked, smug, tired, thinking --
  QUACKSTER_PENDING_ART's own current members, packages/covers/src/
  coverFrame/characterRotation.test.ts:153), each pose's art re-extracted
  through the now-corrected characterColorExtraction.ts pipeline
  (covers-palette-extraction-fix), the QUACKSTER_PENDING_ART exception
  set (and its own PENDING_ART_REASON string) is EMPTIED (not just
  shrunk) with the registry-consistency gate (SPARRING-RULING-POSE-VOCAB-
  2026-08-20 s4.i, packages/covers/src/coverFrame/characterRotation.test.ts)
  passing on real dedicated art for every one of his 9 QUACKSTER_REACTIVE
  entries, and the Quackster anchor/threshold fork (frozen by
  SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20 s5) is explicitly
  reopened against the fresh, real per-pose tables this charter's own
  art work produces -- not before."
restaufwand: |
  Full scope, unstarted. Real art production (illustration/generation +
  integration) for 8 poses, re-extraction, registry-gate closure, and the
  anchor/threshold fork's own reopening are ALL open. This charter's own
  act is naming and scoping the work, not doing it -- per
  SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20 s7's own instruction
  ("filing the charter itself is the deliverable here").
---

# CHARTER — covers-palette-quackster-art (assigns; awaiting spawn)

**Created:** 2026-08-20 · **Status:** DRAFT (chartered, unspawned) · **Lifecycle:**
DESIGN-MEMO · **Authority:** Stream-filed per explicit ruling instruction (see
`requested_by`), Master's own act to spawn or hold. A CHARTER assigns work; it binds
nothing (the four-genre table).

## The problem, named three times now, finally chartered

Quackster has **zero dedicated per-pose art**. All 9 of his `QUACKSTER_REACTIVE`
registry entries (`casting`, `scheming`, `triumphant`, `confused`, `shocked`, `smug`,
`tired`, `thinking`, `default`) resolve to the same file,
`packages/assets/src/assets/quackster/default.svg` — confirmed directly, both by
`covers-palette-quackster-f1-SOW-2`'s own filesystem finding and by this session's own
re-verification (`scripts/derive-anchors.ts`'s own `QUACKSTER_SVG` table, every non-
`default` key literally maps to `"quackster/default.svg"`). This has been named as a
real gap **three consecutive times** without being chartered:

1. `SPARRING-RULING-QUACKSTER-F1-2026-08-20` s6 — "Master charters the Quackster art
   follow-on regardless of cell... nine named reactive poses, zero dedicated art."
2. `SPARRING-RULING-POSE-VOCAB-2026-08-20` s4.i — the registry-consistency gate's own
   `QUACKSTER_PENDING_ART` exception, landed as a real, dated, reasoned exception
   artifact (not a fix) in `covers-pose-vocab-build-SOW-37`.
3. `SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20` s7 — "It has now been named in
   three consecutive filings without being chartered... now overdue."

This charter is that filing.

## What this charter does NOT do

It does not build the art. Per the ruling's own s7 instruction ("Master charters it
with the extraction work's dispatch, not after... You are not necessarily building the
art charter's own full scope in this same dispatch — filing the charter itself is the
deliverable"), this document scopes and assigns the work; a future stream (or Master
directly) picks it up and spawns against it.

It does not reopen the Quackster anchor/threshold fork. That fork stays FROZEN per
`SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20` s5 until this charter's own real
per-pose art lands and is re-extracted through the corrected pipeline — the ruling's own
sequencing (extraction fix → cast-wide re-measure → only then does the anchor question
reopen) applies here too, one more link down the chain: pending-art → real art → fresh
extraction → THEN the anchor question, if it still needs asking, reopens against real
data.

## Why now, concretely — what changed since the last naming

`covers-palette-extraction-fix` (this same session, landed immediately before this
charter) fixed the extraction pipeline itself — `CHROMA_FLOOR` and the F3-PRIME L-band
exclusions are gone, replaced by topology-only pixel filters and cluster-level noise
rejection. This means Quackster's **current** `default.svg` art, re-extracted through
the corrected pipeline, now produces a profile that genuinely matches what the render
shows (near-white body, slate robe, gold accents — the two landing-gate checks in that
SOW's own ledger confirm this). The extraction is no longer the thing hiding his real
design. **What remains broken is upstream of extraction: there is no real per-pose art
to extract from.** Nine wired poses resolving to one fallback file is a real,
structural content gap — the extraction fix cannot and does not touch it, named
honestly in that SOW's own s8 ("What did NOT happen").

## Scope

1. **Real per-pose art** for Quackster's 8 non-default `QUACKSTER_REACTIVE` poses
   (`casting`, `scheming`, `triumphant`, `confused`, `shocked`, `smug`, `tired`,
   `thinking`) — a dedicated SVG per pose, matching the production method and quality
   bar the existing ProfRod/Mator per-pose art sets (both already fully real, per the
   registry-consistency gate's own passing state for those two characters). The
   spawned stream's own RECON should determine the real production path (illustration
   commission, generation pipeline, or whatever mechanism produced the existing
   ProfRod/Mator sets — not assumed here, since this charter does not investigate that
   mechanism itself).
2. **Expression assignment per pose** — each pose's own facial expression should
   genuinely differ (the whole point of a *reactive* pose set is that it reacts;
   nine identical faces on nine different bodies would be a shallower fix than the
   registry gate alone can catch). `SPARRING-RULING-POSE-VOCAB-2026-08-20` s3's own
   "Expression is the second half of wiring" discipline — a contact sheet with
   assignments to operator eyes before landing — is the precedent to follow here,
   scaled to a full character rather than a 4-pose tranche.
3. **Re-extraction through the corrected pipeline** — once real art exists,
   `scripts/generate-character-colors.ts` regenerates `content/definitions/characters/
   quackster/colors.json` for all 9 real variants (no longer sharing one profile), and
   the two `SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20` s4 landing checks
   (NOISE VALIDITY, FAITHFULNESS) are re-run against the NEW real art, not
   `default.svg` alone — a real possibility this charter names honestly: different
   poses may have different colour-family balances (a "scheming" close-up crop might
   show more face/less robe than "casting"), and the faithfulness check's own target
   band may need re-deriving per pose rather than assumed identical to `default`'s.
4. **Registry-consistency gate closure** — `QUACKSTER_PENDING_ART` (currently 8
   members, `packages/covers/src/coverFrame/characterRotation.test.ts:153`) empties to
   the empty set as each pose's real art lands; the gate itself
   (`SPARRING-RULING-POSE-VOCAB-2026-08-20` s4.i, same test file) should pass on real
   dedicated art rather than the exception mechanism, for every one of Quackster's 9
   variants, at closeout.
5. **The anchor/threshold fork reopens, LAST** — only after 1-4 land, against the
   fresh real tables, per the frozen fork's own sequencing (`SPARRING-RULING-
   QUACKSTER-EXTRACTION-2026-08-20` s5).

## The registry-consistency gate's own exception-artifact requirement (verified real, cited precisely)

Per `SPARRING-RULING-POSE-VOCAB-2026-08-20` s4.i, quoted exactly: *"every `*_REACTIVE`
entry resolves to a real, dedicated SVG on disk, OR carries an explicit, dated
`pending-art` exception with a reopen condition. Quackster's 9 fail today and receive
that exception — the SAME mechanism SPARRING-RULING-QUACKSTER-F1 cell (ii) provides;
one mechanism serves both rulings regardless of which cell his identity check lands
in."* This exception artifact is REAL and ALREADY LANDED (`covers-pose-vocab-build-
SOW-37`, `QUACKSTER_PENDING_ART` in `characterRotation.test.ts`), and its own reopen
condition currently reads: *"dated 2026-08-20 — SPARRING-RULING-QUACKSTER-F1-2026-08-20
§5 cell (ii)/(iii)... reopens when real art lands and is extracted (§6 art follow-on)."*

**This reopen-condition wording is now stale and should be corrected when this
charter's own work lands**: the actual answer, per `covers-palette-quackster-f1-SOW-3`
and `SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20`, was neither cell (ii)
(placeholder art) nor cell (iii) (gold is real) — it was the fourth cell, extraction
blindness. The art itself was never a placeholder; the extraction pipeline could not
see it. This charter's own spawned stream should update `PENDING_ART_REASON`'s own
text to reflect the real history accurately when it lands real art, rather than leave
a citation to a superseded diagnosis in place.

## Sequencing

Not urgent-path relative to any currently-active fork. Spawns at Master's discretion.
No blocking dependency on the (still-open, separately-escalated) ProfRod-starvation
finding named in `covers-palette-extraction-fix-SOW-1` — that is a palette-filter
question (F1/anchor jurisdiction), this is a content-production question (real art);
the two do not share an implementation path even though both surfaced from the same
session's extraction-fix work.

## What a spawned stream's own first act should be

RECON, per this corpus's own standing discipline: confirm the real production
mechanism for the existing ProfRod (20 poses) and Mator (8 poses) art sets before
assuming a path for Quackster's 8 — do not invent a new pipeline if an existing one
already does this job. Read `covers-palette-quackster-f1-SOW-2`'s own filesystem
finding first (it already did the "is this really all default.svg" verification once;
do not re-derive what is already on record).

— covers-palette-extraction-fix stream, 2026-08-20, filing the charter alongside the
extraction fix per SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20 s7's own instruction

## SUPERSESSION NOTE (append-only, 2026-08-20, cast-art-pipeline stream)

`SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` s2.6 rules this charter SUBSUMED into
track-2 tranche 1 of the cast-art-pipeline stream: "When the build charter files, Master
marks it `SUPERSEDED-BY` with the pointer (append-don't-revert) — its problem statement
was correct and is honored by absorption, not deletion." This charter's own problem
statement (Quackster's zero-dedicated-per-pose-art gap) is REAL and UNCHANGED — nothing
here was wrong. `cast-art-pipeline-SOW-2` corrects this charter's own scope framing
Sparring's own re-read caught (`SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` s3: the
"8 pending-art poses, 1 default" framing understates the real gap — the 4 real files are
ONE body pose with three mouth-shape states, so the true distinct-pose count feeding
Quackster's 9 `QUACKSTER_REACTIVE` entries is ONE, not the charter's own implied count)
and supplies the actual generation architecture (staging store, content-addressed cache,
mechanical palette pre-filter, per-run cap, credential checkpoint) this charter's own
`restaufwand` correctly named as fully open. This file is NOT deleted — its RECON
pointer (§"What a spawned stream's own first act should be" — confirm the real ProfRod/
Mator production mechanism before assuming a path) and its registry-consistency-gate
closure requirements (§ "Registry-consistency gate closure") remain live, real
obligations on `cast-art-pipeline`'s own eventual Quackster-art landing, not discarded
by the supersession.
