---
ruling: 003
title: "F2 Class-A disposition - audit falsified the static-and-silent premise on the live path"
authority: master
scope: program:motion-grammar
status: ACTIVE
supersedes:
requested_by: ruling/Sparring-to-Master-Directive-1-Motion-Grammar-Coordination.md
created: 2026-07-14
updated: 2026-07-14  # amended same day - Sparring sharpenings
landing_commit: 572e304
binds: [all-streams]
---

# RULING-003 — F2: the Class-A audit result and disposition

**The audit (D1 §4.1, run as Master blocks MASTER-CLASSA-18/20/21 against the platform repo).**
- Protocol format (the corpus the guide's cinematic prescriptions target): **2 files total**, both
  using camera/bgm/sfx. The format is corpus-dead (matches the comic-slides husk finding); the
  fields were not ignored — the format moved out from under the guide.
- Moments format (the live path), 31 episode files: camera field in 30/31; camera VALUES:
  209 hold / 12 push-in / 9 pull-back / 3 pan-right / 1 static. The holds are overwhelmingly the
  9xx coverage FIXTURES (which hold cameras by design); the real authored corpus is TWO episodes
  (001, 002), both using camera moves. bgm authored: 0/31. sfx authored: 1/31.
- Engine side: packages/episode-materializer/src/materialize.ts runs an AUTOMATIC episode-level
  music-bed stage first in the chain (pickTrack from the @sa/music manifest; per-moment music:/sfx:
  overrides supported in the compiler's source-lines). The engine-default answer for audio is
  ALREADY SHIPPED. Caveat: the music-bed machinery was recently relocated (MS-09; a .bak
  orchestrator still references the old home) and no check proves a rendered MP4 carries an
  audible track — presence verified, behavior not.

**Disposition.** The Class-A premise ("scripts default static-and-silent; decide engine-defaults
vs authoring-discipline") is FALSIFIED on the live path: audio defaults exist engine-side, and
camera adoption shows no failure at the only corpus size that exists (n=2 real episodes, both
using moves). Neither an engine build nor an authoring campaign is warranted. Three actions
replace it:
1. **Mechanize R-MG1 as a render-OUTPUT lint** (small charter): the produced video file must
   carry a non-silent audio track — a behavior probe on the MP4, not a field grep. Covers ALL
   render paths including HUD, where the synthesis's never-silent gap actually sits (its
   "video variants likely silent" VERIFY row is HUD-side, not episodes).
2. **One behavior check routed to EDITORIAL-RECON** (inside their existing charter, presence ≠
   behavior): render one episode; confirm the music bed is audible and ducking behaves — closing
   the MS-09-relocation regression risk that a green field-census cannot see.
3. **The guide sweep (D1 §6) re-targets its cinematic-defaults section** from the dead protocol
   format to moments-format reality; the per-slide-type camera-default prescription retires with
   its format (dated valid_to, not deletion).

**Re-audit trigger:** when the real (non-fixture) episode corpus reaches ~20, re-run the census —
two data points can neither convict nor acquit authoring behavior; ruling otherwise would be
doctrine written against an unverified cause (the Rev 4→5 scar this program's own Fold 1 names).

**Routing.** Per D1 §7 this table + read goes to Sparring. Sparring's F2 lean (engine defaults)
is CONFIRMED in substance — the engine already made that choice for audio — and the residual work
is verification and lint, not construction.

---
**AMENDMENT 2026-07-14 (Sparring confirmed, three sharpenings adopted; Master recorded):**
1. AUDIBLE, not present: the render-output probe asserts an audio stream exists AND carries signal above an RMS/peak threshold for a minimum duration. A technically-valid all-zero track must FAIL - presence-vs-behavior applied to the probe itself.
2. SEQUENCING GUARD (the one law protected from our own lint): the probe GATES episode renders immediately; it WARNS-ONLY on the HUD path until the music-bed port to HUD lands, then flips to gating. The flip condition is the ported bed landing on main - date it in the probe charter when written. Tier-1 HUDs were silent by original design; a day-one hard gate would block every changelog HUD and violate the one law by mechanism.
3. RE-AUDIT METHODOLOGY ENCODED: the ~20-episode re-run excludes coverage fixtures by design-marker (9xx ids / fixture naming) as METHOD, not as a fresh interpretive step - the future auditor inherits the fixture exclusion instead of re-deriving it or convicting phantom authors.
Diary-seed note (Sparring): fund the census before funding either side of a fork - twice today (S1 worldprops, F2 Class-A) a feared state was Rev-era truth that one byte-check block deleted.


---

AMENDMENT — 2026-07-16 (Master) · GUIDE-SWEEP Rev A Forks A and B ruled; the comic-slides audio hole recorded as a two-stream convergence.
Appended per RULING-004; nothing above is rewritten.

**FORK A RULED — action 3 executes as RETIRE, not REPLACE, on the comic-slides guide.**
Action 3's "re-target to moments-format reality" was written before D2a froze slide-yaml to
bugfix-only and forbade schema drift while the convergence fork is open. The guide IS the frozen
slide-yaml schema; importing moments syntax into it would document one engine inside another's
manual and author the exact drift Case D forbids. Ruled: retire the cinematic PRESCRIPTIONS with
dated valid_to markers citing this ruling's audit; the valid_to notes point at D2a Case D's open
fork; the schema tables stay, accurately documenting the live frozen lane. NO moments schema, NO
`hold`, enters this guide before Case D is priced. The stream's lean is adopted as written —
escalating a ruling-narrowing instead of self-authorizing it was correct.

**FORK B RULED — R-MG1 folds PATH-INVERTED.** The never-silent rule is one rule with two
instructions because the two lanes have different engines `[BYTES-READ at the stream:
episode-materializer imports and invokes pickTrack; comic-slides has one optional bgm field and
no bed]`. Episodes path: the engine satisfies R-MG1 — per-moment music/sfx are overrides, do not
fight the bed. Comic-slides path: NO automatic bed exists — bgm is schema-optional but
EFFECTIVELY REQUIRED for any video render, and the render-output lint will fail a silent MP4.
The guide states both, lane-labeled. Executing item 3 as originally written would have had the
guide author the violation its rule prevents.

**RECORDED — action 1's charter does not name the comic-slides path.** The render-output lint
was chartered for "ALL render paths"; its gate-flip sequencing names HUD only, and comic-slides
— no bed, optional field, live lane — is the highest silent-render risk on the board. TWO
streams convicted this hole independently this session: GUIDE-SWEEP (no pickTrack in the
package) and ARCH-SEP rev-r (the render path has no audio stage; nothing generates the
master-manifest its SafeAudio wiring reads). Recurrence bar cleared. The lint's slides coverage
and any audio-stage build are ONE charter, sequenced behind the comic-slides format ruling
(ARCH-SEP rev-r §A, routed to Sparring and the operator) — no point wiring audio into a lane
whose editorial job is being priced.

**CLEARED:** GUIDE-SWEEP executes its §D sweep table on both forks as ruled; item 4 was
correctly identified as settled, not a fork. Closeout files with the §D greps as the SHIPPED
checks and the explicit note that make verify does not verify guide content (its F2 finding —
accepted; the gate rationale in the charter was mine and it was wrong).
