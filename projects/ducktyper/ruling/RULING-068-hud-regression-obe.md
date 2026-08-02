---
ruling: "068"
title: "The HUD scene-layout regression is OVERTAKEN BY EVENTS - the archaeology finds nothing lost, reverted, or unbuilt: the modernization is the E2 recomposition program, TweetSpotlight's share forward-ported at 2dfc210e on 2026-07-14, two days AFTER the render base font-infra observed it against, and its bytes are in main's template today - so hud-recovery closes WITHOUT a charter, and the standing lesson is recorded: a regression is a fact about the BASE it was observed against and carries an implicit valid_to, so recovery is re-tested against live before it is ever chartered"
authority: master
scope: "project:ducktyper"
status: AMENDED
supersedes:
requested_by: ducktyper/sow/font-infra/FONT-INFRA-SOW-05-fix-committed-regression-diagnosis-sharpened.md, ducktyper/sow/hud-recovery/HUD-RECOVERY-SOW-01-recon.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "not required: a factual archaeology closing a routed carry-forward. It charters nothing and retires an unstarted DRAFT."
binds: [hud-recovery, font-infra, llmals-hud, master]
genre: ruling
---
# RULING-068 - the work was never lost; the render was simply two days early
[BYTES-READ: DT-HUD-ARCH-01/02 against the live ducktyper repo. The full commit list touching
packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx across ALL refs (three commits, ever);
the hud-sm-shorts templates dir history; a revert search across all refs; the reflog; git fsck.
Plus the three decisive tests in s1. Prior: FONT-INFRA-SOW-04 and SOW-05 in full, RULING-065 s3.]

## 1 - THE FINDING, on three tests that could each have falsified it
(a) `git merge-base --is-ancestor 2dfc210e origin/main` -> **rc=0**: the modernization IS on
main. (b) `git merge-base --is-ancestor 2dfc210e 676924e9` -> **rc=1**: it was NOT on the base
font-infra rendered against. (c) `git show origin/main:...TweetSpotlight.tsx | grep -cE
"SceneBand|hudScale"` -> **7**: the modern bytes are in the template TODAY, not merely in a
merge commit asserting them. Dates: render base 676924e9 = 2026-07-12; forward-port 2dfc210e =
2026-07-14. The commit's own diff is precisely the two scenes font-infra named -
"forward-port Hook + Main scenes onto E2 SceneBand/hudScale", 53+/70-.
THE EFFORT HAS A NAME: it is the **E2 recomposition program** - SceneBand primitive, hud scale
vocabulary, then recompositions across QuickTip, ToolOfTheDay, FeatureUpdate, CommunityDigest,
ConceptOfTheDay, ArticleSpotlight, Announcement, CtaScene. TweetSpotlight's share was the LAST
forward-port, which is exactly why that one template read half-modernized: the chrome overlay
had already landed and the scene content had not YET. Nothing was lost, nothing reverted (the
revert search across all refs returns nothing touching it), nothing unbuilt.
RULING-065 s3(iii)'s inference - that no unmerged branch carried it - was correct in fact and
wrong in implication: it concluded "merged-then-reverted or never-landed" and the truth was a
third option neither the SOW nor this seat listed, **already-landed-since**. Recorded as a
reasoning miss, not smoothed.

## 2 - DISPOSITIONS
(a) **hud-recovery CLOSES, unchartered.** Its routed purpose no longer exists. The DRAFT retires
as OBE; if HUD layout work is ever wanted it opens fresh against live bytes, never as a
"recovery."
(b) **font-infra's finding stands as CORRECT-AND-DATED.** SOW-04/05 observed truly, diagnosed
truly (exposed-not-caused, loader-only diff), and sharpened truly (scene-level, not Main-block-
only). The stream is not corrected here; only its carry-forward's premise expired.
(c) **llmals-hud is the resolver of record** - 2dfc210e rides its E2 work. No action owed; noted
so the history reads correctly.
(d) **RULING-065 s3 is spent**: the archaeology it named as this seat's owed act is DONE, and
its verdict is that no charter follows.

## 3 - THE STANDING LESSON (a mechanism, not a scolding)
**A regression finding is a fact about the BASE it was observed against, and carries an implicit
`valid_to`.** Between observation and recovery, the trunk moves - and on a busy multi-stream
main it moves fast enough that a two-day-old regression can already be fixed by a stream that
never heard of it. RULED, binding this seat and every stream: **before any recovery work is
chartered or begun, the regression is RE-TESTED against live bytes and the re-test is stated in
the charter or the SOW.** A recovery chartered on an unverified stale finding is the
charter-cause-is-an-instrument scar in its most expensive form - font-infra itself paid that
scar's earlier instance, and this ruling exists because RULING-065 s3(ii) made the archaeology a
precondition rather than an afterthought. That precondition just saved a mis-chartered stream,
which is the second time this project has banked that particular save (editorial-recon's P4/P6
non-findings were the first). Diary candidate for whoever files next; a `valid_to` on regression
findings is the mechanization if it recurs a third time.

## 4 - THE ONE OPTIONAL RESIDUAL (not a gate, not owed by any stream)
A confirming render of the 2026-07-04 post off CURRENT main would show the fully modernized
TweetSpotlight for the operator's eyes and re-prove the font fix in the same pass - cheap,
pleasant, and entirely optional. It is recorded as available, not required: the byte tests
above already settle the question this ruling answers.

## 5 - Reception
hud-recovery: closed, unchartered - nothing owed, nothing to resume. font-infra: your chain is
complete and your findings stand as filed. llmals-hud: informational only. All streams: s3
binds from your next filing.
- DUCKTYPER Master, 2026-07-23

---
## AMENDMENT A1 - 2026-07-23 (ducktyper master): SELF-CORRECTION - the stream was staffed, the recon was already filed, and this seat re-derived it
Three corrections to this ruling, each owned plainly; the VERDICT (regression OBE, no charter, hud-recovery closed) STANDS and is unchanged.
(1) THE CHARACTERIZATION WAS FALSE AND BOARD-SOURCED. s3 of RULING-065 and s2 of this ruling described hud-recovery as DRAFT since 2026-07-13 and never staffed. The bytes say otherwise: the stream ran rev-a charter, rev-c FINDING, rev-d CLOSEOUT, closing 2026-07-14. This seat read a board row and asserted a fact about a stream without opening its directory - the board-as-evidence violation, committed by the seat that enforces it, in a ruling whose own s3 forbids building on unverified findings. Recorded, not softened.
(2) THE CAUSE WAS BIRTH ORDER, AND THEY FOUND IT FIRST. rev-c resolves four hypotheses against git: unmerged FALSIFIED, reverted FALSIFIED, component-split FALSIFIED and re-explained, never-built CONFIRMED-and-refined to never-built-FOR-THIS-TEMPLATE. TweetSpotlight was authored c8b5d0a2 on 2026-07-05, AFTER the E2 arc, in the retired idiom; the chrome read modern because chrome is the shared VideoShell b987de39, not a landed half. This seat s narrative - already-landed-since - was the right verdict off the wrong story, and the claim in s1 that neither the SOW nor this seat listed the third option is also false: rev-c listed it, tested it, and refined it.
(3) 2dfc210e IS THE ROUTED PORT, NOT A COINCIDENCE. Master routed recovery to LLMaLS-HUD as a forward-port of the E2 SceneBand/hudScale recomposition, gated behind LLMaLS SOW-12 DoD. 2dfc210e on 2026-07-14 IS that port executed - the system worked exactly as designed and this seat rediscovered its own routing as if it were archaeology.
HEAL: this ruling s requested_by names HUD-RECOVERY-SOW-01-recon.md, which does not exist - the linter caught it at landing. The real files are HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md, HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md, and HUD-RECOVERY-SOW-01-stream-closeout.md. requested_by is not a mutable field, so the ghost heals BY STATEMENT here per the KNOWN-TRANSIENT pattern.
COMMENDED: hud-recovery refused a DRAFT charter THIS SEAT had written, on the ground that git falsified its premises, and said so in the chain rather than executing a session to confirm a non-existence. A stream that falsifies its Master s hypotheses and files the refusal is the doctrine working at its best.
THE SHARPENED LESSON, replacing s3 s framing as the primary one: before a Master runs recon, READ THE STREAM DIRECTORY THAT OWNS THE QUESTION. The answer was in the corpus, filed, closed, and durable for nine days. s3 s re-test-before-charter rule stands; this adds the cheaper prior step - search the record before generating new evidence. Mechanization candidate for DS-6 and the triage view: a stream-dir read is one ls, and the board row that misled this seat could carry its latest filename instead of a status word alone.
Only status and updated mutate.
