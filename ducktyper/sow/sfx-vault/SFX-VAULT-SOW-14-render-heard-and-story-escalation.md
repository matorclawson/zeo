---
sow: sfx-vault
project: ducktyper
rev: 14
n: 14
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: 12
status: HELD
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 8ec843d
last_head_work_repo: 80e577ea
issue_first: true
held_on: "the STORY FIXTURE PLOT (sD) - operator-directed novel in-world episode with a full arc; the plot is a content act this stream is not authorized to invent. Plus the still-open SOW-12 fork (RULING-008 F3's curated-set clause), which Sparring answered as a read and explicitly did not rule."
cites: [RULING-008, RULING-043, RULING-052, RULING-067, RULING-074, RULING-075, RULING-078, RULING-082, RULING-093, RULING-095, RULING-096, RULING-094, "SPARRING-ANSWER-SFX-VOCABULARY-FORK-2026-08-01"]
ledger:
  - claim: DoD-4-HALF-DISCHARGED-twelve-curated-vault-sounds-rendered-and-HEARD-for-the-first-time
    state: SHIPPED
    commit: f2c2a4a6
    check: "none - OPERATOR EAR VERDICT, the only admissible check for an audible claim (s8 checkpoint 1; the charter's DoD-4 says AUDIBLE). Mechanically proven first, so the ear judged a real artifact: fixture 932 compiled rc=0 with ZERO errors and zero warnings; all 12 sfx events carry vault paths in the IR (SFX-ACT3-COMPILE-35, e.g. typewriter -> sfx/library/interface-sounds/tick_001.ogg); all 12 resolve to real bytes through the link-sfx symlink, MISSING: 0, sizes 4497-30002 bytes (SFX-ACT3-PRERENDER-36); preflight 14/14 present; render rc=0, 738 frames, 5.2 MB in 192.1s at $SA_MEDIA_ROOT/renders/episodes/932-fixture-sfx-library/932-fixture-sfx-library_9x16_social.mp4 (SFX-ACT3-RENDER-38). THE OPERATOR THEN LISTENED. Before this the vault had 586 names resolving to real bytes and NOT ONE had been heard in a video."
  - claim: RULING-074-s1-ID-CONTRACT-HOLDS-THROUGH-THE-EAR-the-twin-is-two-voices-not-one
    state: SHIPPED
    commit: f2c2a4a6
    check: "none - operator ear verdict, VERBATIM: 'beats 11 and 12, they are sequential, first female and then male voice'. This was the sharpest failure risk in the seam: voiceover-pack/female_you_win and voiceover-pack/male_you_win differ ONLY by a path segment (Female/you_win.ogg vs Male/you_win.ogg), so an id form that collapsed them would have played one voice twice and every gate would have stayed green. It does not. Path-layer corroboration in the IR at SFX-ACT3-COMPILE-35."
  - claim: TYPEWRITER-IS-A-CURATION-DEFECT-the-name-promises-two-seconds-and-the-bytes-are-twenty-milliseconds
    state: FINDING
    commit: f2c2a4a6
    check: "OPERATOR EAR VERDICT: 'i am not sure that i hear the beat 03'. For a sound named typewriter, UNCERTAINTY IS A FAIL - the name makes a promise the bytes do not keep. MEASURED ground: manifest durationSec for typewriter is 0.02s (SFX-CATALOGUE-RECON-19), mapped to interface-sounds/tick_001.ogg, while the synthesized sound it replaced is documented in packages/voice/src/registries/index.ts as 'vintage typewriter key click loop, rhythmic, warm, 2 seconds seamless loop'. Same class: pop 0.09s, explosion 0.24s. THE SEAM IS CORRECT AND THE CURATION IS WRONG - the plumbing delivered exactly the bytes it was told to. This is the first evidence that the curation act itself needs an ear-check, which bears directly on the SOW-12 fork: if a CURATED anchor can be inaudible, opening 590 names without listening is a way to publish silence at scale."
  - claim: the-2000ms-dispatcher-cap-truncates-real-content-but-marginally-for-this-sound
    state: FINDING
    commit: f2c2a4a6
    check: "I MIS-SPECIFIED THIS TEST and then measured it instead of re-asking. Operator: 'I hear the beat 05, i don't think it cuts, but i am not super sure' - an unanswerable listening task, because the question is mechanical. MEASURED with ffmpeg volumedetect on the SOURCE casino-audio/card-shuffle.ogg (SFX-STORY-RECON-39): the truncated tail 2.0-3.06s reads mean -32.4 dB / max -6.4 dB against the KEPT first 2.0s at mean -32.1 dB / max -1.8 dB. So SfxDispatcher.tsx:34's hardcoded 2000ms one-shot cap IS cutting audible content, at a level close enough to the kept part that the cut is not perceptible in a shuffle's diminishing rustle. NOT A BLOCKER for this sound; a RECORDED CHARACTERISTIC of the library: any curated entry over 2s loses its tail silently, and the manifest's max is 3.06s today."
  - claim: RULING-043-s2s-rider-is-implemented-in-PREFLIGHT-and-my-earlier-reading-of-SafeAudio-was-incomplete
    state: FINDING
    commit: f2c2a4a6
    check: "OBSERVED IN A REAL RENDER, not inferred. The first render attempt (SFX-ACT3-RENDER-37) failed on a missing public/media symlink and printed: 'Missing optional audio assets (2): [music] media/music/library/03 - Definitely Our Town.mp3 ... These are nice-to-have. Render will proceed with silent track.' That IS 043 s2's rider - a missing OPTIONAL asset warns and the render proceeds. I had reported the render half as looking unimplemented from render-remotion/src/SafeAudio.tsx:36 (`if (!src) return null` guards an EMPTY string, not a missing file); that reading was correct about SafeAudio and WRONG about the system, because preflight-audio.mjs handles it upstream. CORRECTED HERE rather than left standing. STILL TRUE AND STILL OWED: the rider has no RED FIXTURE - nothing proves the silent-render path fires when it should, and it is not authorable as a beat (the vocabulary is closed and the generator verifies every curated file exists on disk at generation time), so it needs a symlink-removal run. 'A gate without its red fixture is presence, not behavior' - SPARRING-MEMO-DERIVATION-CONTRACT-BUILD-PREP-01 s76, read this session."
  - claim: the-vault-resolver-had-NO-automated-proof-before-this-fixture-and-still-has-no-red-one
    state: FINDING
    commit: f2c2a4a6
    check: "MEASURED at SFX-ACT3-GROUND-29 before authoring anything: `grep -rln 'resolveSfxFile|SFX_FILES' packages/episode-compiler/tests/` returns NOTHING, and no committed IR fixture carries `\"kind\": \"sfx\"`. So 04-resolve.ts:707 - which throws on an unknown id, cites RULING-067 s3c and RULING-043 s2 in its docstring, and shipped in 7df304ca - had never been executed by any test. Fixture 932 exercised it twelve times, GREEN. The fail-closed half (an unknown id MUST throw) is still unproven: it cannot be authored as a beat, because content-collections rejects an unknown name before the compiler sees it. That is two gates agreeing, which is good design and bad test coverage - the red fixture needs a unit test at the resolver, not an episode."
  - claim: act-2-the-vocabulary-split-remains-verified-in-dry-run-and-unapplied
    state: HELD
    commit: 80e577ea
    check: "Unchanged from SOW-12: patch-sfx-vocab-split-v1.py, sha256 3d16b7c6f37897e4b9a1e02ec675f4a1f72455e44a1bdb90aa7ecfe08a187714, anchors asserted exactly-once, all edits in memory and written only if ALL succeed. --dry-run reported content-collections.ts 1525->1538 and comic-slides/schemas/index.ts 524->532 with no anchor miss and `git status --short` after confirmed NOTHING WRITTEN (SFX-ACT2-DRY-16). Held because the render outranked it (Sparring s2.1 ratified that sequencing 'without reservation') and it is unaffected by either open fork: the deprecated slide/panel format freezes at its four original names under every option."
  - claim: the-compiled-artifacts-are-tracked-per-RULING-082-after-an-operator-correction
    state: SHIPPED
    commit: 80e577ea
    check: "`ls -1 .episode-cache/ | wc -l` = 82 and `git ls-files .episode-cache | wc -l` = 82 - two instruments that can disagree, agreeing (SFX-CACHE-COMMIT-44). Pushed; `git merge-base --is-ancestor HEAD origin/feat/sfx-vault-2` rc=0."
next_three_acts:
  - "THE STORY FIXTURE, once Master rules the plot (sD). Do NOT invent it: the operator directed 'novel and unique with a full plot arch', and rejected scoring an existing canonical episode. The bible constraints are read and recorded at sD.3. Curating the ~20 sounds the story motivates is RULING-008 F3's OWN sanctioned promotion path ('promoting a sound is a CURATION act - flag its manifest entry curated, run make sfx-enum, commit') and is therefore NOT the fenced direction; the fence is abolishing the curated gate, which is Master's open question from SOW-12. EAR-CHECK EVERY NEWLY CURATED SOUND BEFORE IT SHIPS - the typewriter finding is why."
  - "THE RED FIXTURES, both of them, before this seam is offered for merge. (a) A unit test at packages/episode-compiler that calls resolveSfxFile with an unknown id and asserts it THROWS - the fail-closed half RULING-067 s3c promises and nothing proves. (b) The RULING-043 s2 silent-render proof: remove packages/assets/public/sfx, re-render 932, assert preflight WARNS and the render completes rather than failing, then restore with `make link-sfx`. Neither is authorable as an episode beat; both are the difference between presence and behavior."
  - "THEN act 2 (patch-sfx-vocab-split-v1.py, fingerprint in the ledger): apply, then `npm run typecheck --workspace @sa/comic-slides` - the 7 TS2345s must go to ZERO - then all six consumers, content:gen, and make sfx-enum-check. Commit by explicit pathspec in the same block that writes; `git push -u origin feat/sfx-vault-2`, never bare. THEN offer the branch for Master's merge word, noting the 902 variant-coverage red is FOREIGN (RULING-093 s4)."
---

# SOW-14 — SFX-VAULT — the library has been heard; the story it belongs in is not mine to write

> **Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** HELD (RESTING per RULING-052 §1), held on the §D plot escalation
> **Supersedes 12, NOT 13** — see §E's chain note. SOW-13 is Master's reclaim directive, renumbered
> into this chain at `b2a627d`; it PRECEDES SOW-12 in time and does not answer it.

## A. The one sentence that matters

**A curated sound from the vault was named by an author, compiled, rendered, and heard.** Twelve of
them. Every hop from a name in markdown to a speaker is now proven: content-collections validates
the name → `04-resolve.ts:707` maps it through `SFX_FILES` fail-closed → the IR carries `audioFile`
→ preflight confirms the bytes → `SfxDispatcher` plays it through `SafeAudio` → `staticFile`
resolves it through the `link-sfx` symlink → mp4.

Before today: 586 names resolving to real bytes, none ever heard. That was the whole remaining job
and half of it is done. The half that remains is not plumbing — it is whether the sounds are
*usable*, and that is §D.

## B. What the operator's ears found that no gate could

Three verdicts, and the two that were not clean PASSES are the valuable ones:

1. **The twin is two voices.** The id contract holds through the ear, not just through the path.
2. **`typewriter` could not reliably be heard.** The seam delivered exactly the bytes it was told
   to; the CURATION told it wrong. A 20ms tick under a name that promises a 2-second loop.
3. **`card_shuffle` sounded uncut** — and I had set an unanswerable task. Measured instead: the cap
   does cut, at −32.4 dB mean, which is why it is imperceptible here and will not be for a sound
   whose tail carries.

**The finding under the finding:** the curation act has no ear-check. Twelve sounds were promoted
to the authoring vocabulary and at least one of them does not deliver what its name promises. That
is a small problem at twelve and the central one at 590 — it is the strongest argument yet that
opening the vocabulary needs the catalogue, not just the flag.

## C. The discipline ledger — three errors, all mine, all caught by a check rather than by me

1. **I asserted `.episode-cache` should not be committed.** An unverified general premise stated as
   fact, in a repo where `check-ignore` had ALREADY returned rc=1 telling me otherwise, and where
   79 of 82 files in that directory were already tracked under **RULING-082** — a ruling that binds
   `all-ducktyper-streams`, that I had never read, and that was in no orders I was given. The
   operator corrected it. Fixed at `80e577ea`.
2. **`rc=$?` through a pipe, twice.** `make ... | tail` reported `compile-rc=0` over a compiler that
   printed `exit code: 1`, and `preflight-rc=0` over a usage error. §2 names this class explicitly
   and I wrote it anyway. Both re-run unpiped; the second reading is what is in this ledger.
3. **A check label that could not distinguish empty from clean.** Investigating 191 apparently-staged
   foreign files, I wrote `--ignore-all-space --numstat | wc -l` labelled *"0 = every change is pure
   whitespace"*. It returned 0 because **there was no diff at all** — the index had moved and the
   shell prompt was stale. Right conclusion, wrong reason, and the label would have misled the next
   reader. The prompt segment lying about state (`+191`, and earlier `⇡5`) is now three sightings.

**And one accusation, answered with bytes rather than memory:** those 191 files were the governance
seat's `project:` backfill at `e47fa3c`, committed and pushed while I was reading. My chain's
SOW-01 gained `project: ducktyper` from it. I ran no mutating command in the org repo beyond one
`git add` of one path and its commit.

## D. THE ESCALATION — the story fixture's plot is a content act, not an engineering call

**The operator's verdict on 932, verbatim in substance:** the fixture places all the sounds, it is
a great first start, *but* for this to be validated the fixture must have a story — the sfx must
feel **in-world**, part of that story, not randomly played. And, directed separately: it must be
**novel and unique with a full plot arc, using as many sfx as possible**, and it must NOT be a
scoring of an existing canonical episode.

**They are right, and 932 cannot be made to satisfy it.** Twelve isolated hold beats prove the
plumbing; they cannot answer "does `bookflip1` read as a page turning" or "does
`confirmation_001` land like a system saying yes." That judgement only exists inside a scene where
something is happening. **It is also exactly the judgement LLMaLS would have to make when selecting
from 590** — so the story fixture is the honest test bed for the SOW-12 catalogue question, not a
nicety on top of it.

**What I am NOT authorized to do:** invent the plot. The series is the operator's content act, the
characters are governed by bibles with `status: canonical | draft | deprecated`, and a fixture that
misreads the world is worse than no fixture. This is the §8 checkpoint-3 case.

**What I read, so Master rules on something specific** (`content/definitions/characters/`,
`_shared/ensemble-rules.md`, all four bibles present at 119–157 lines each):
- **Three-character economy:** Rod is dominant and carries exposition; Mator carries the audience's
  perspective and his questions are the audience's; Quackster gets ONE OR TWO LINES per scene, is
  the comma not the clause, interrupts rather than participates, and never explains a joke or
  carries exposition.
- **Turn-taking:** Mator → Rod → Mator is the canonical teaching exchange.
- **Information flow:** the audience knows what Mator knows (canonical, load-bearing); Rod knows
  everything; Quackster knows surprising things and surfaces them as implications.
- **Mator does:** try things on screen — typing, clicking, running commands. **Never** sarcasm.
- **The library's own scene vocabulary:** impact-sounds 131 (footsteps across carpet/concrete/
  grass), interface-sounds 101, voiceover-pack 92, digital-audio 63, casino-audio 54, ui-audio 52,
  rpg-audio 51 (book open/close/flip, cloth, belt). An office/desk world is what this library is
  richest in, by a wide margin.

**MY PROPOSAL, offered for Master to rule, amend, or replace** — an episode where the SOUND IS THE
EVIDENCE, so every sfx is motivated by an action rather than decorating one:

> **Mator's agent is doing something, and he cannot tell what.** He types (interface clicks); the
> confirm chime fires (`confirmation_001`) but nothing happens. He tries again — the error tone
> (`error_001`). Quackster arrives (footsteps on carpet, `rpg-audio` cloth) and drops one line:
> he has seen this before. Rod opens the runbook (`bookopen`, `bookflip`) and walks three checks —
> each landing on its own confirm — and the third one fires the recovery (`lowthreetone`, then a
> `you_win` voiceover as the agent comes back). Mator repeats back what he heard. Quackster is
> already gone.

That arc uses ~20 sounds, every one motivated, and it sits inside the ensemble rules rather than
against them. **Curating those ~20 is RULING-008 F3's own sanctioned path** — a curation act, not
a vocabulary change — so it does NOT touch the fenced direction of the SOW-12 fork.

**The two decisions requested:**
1. **Does Master bless this plot, amend it, or supply another?** A fixture depicting a novel
   narrative beat is a content act; I will not author canon unruled.
2. **Does the ~20-sound curation for this story proceed under RULING-008 F3 while the SOW-12 fork
   is open?** My reading is yes — promoting sounds is the ruled workflow; abolishing the curated
   gate is the fenced question — but the reading is mine and I would rather have it confirmed than
   assume it.

**Still open and unchanged:** the SOW-12 fork itself. Sparring answered the sub-question —
*"the invariant was never a closed TS enum… membership is the contract"* — and stated explicitly
that it was offering a read, not a ruling, and that both decisions are Master's.

## E. Chain, mail, and state

**CHAIN ORDER DISTORTION, recorded not fixed.** `b2a627d` renumbered Master's reclaim directive
from `n: 11` to `n: 13` to resolve the collision I reported in SOW-12 §E. The renumber gave it
`rev: 13, supersedes: 12` — but that document is Master's directive of 2026-08-01, authored
*before* my SOW-12, with `last_head_work_repo: 12545701` from before the reclaim landed. **It does
not supersede my escalation; it precedes it.** This SOW therefore supersedes **12**. Not renamed or
re-edited by me: a rename breaks every citation pointing at it (RULING-016 §5), and it is another
layer's artifact.

**MAIL, computed by hand because the mechanism is ruled but not built.** RULING-078's inbox folds
into DS-6 queue item 2; `sow-lint 0.11.0` printed no INBOX block during my self-lint, which under
§2's print-nothing-when-empty is **indistinguishable from the feature not existing**. Fleet rulings
landed since my last filing (`f0bd6fb`), each with the one-line absorption RULING-095 A1 asks for:
- **RULING-095** (+A1) — *acknowledged* is the universal floor and an absent `conformance:` defaults
  to it. FOR THIS STREAM: my citations are now receipts that must carry a sentence of absorption,
  which is what this list is.
- **RULING-096** — the currency header tracks a Rev and is blind to field-level folds. FOR THIS
  STREAM: `sow-lint`'s *"7/7 current at Rev 16"*, which I watched print during my own self-lint, is
  measured in §1 as exactly that blind green. Second sighting of this instrument under-reporting;
  the first was `1 passed` naming no file (SFX-LINT-AA-21).
- **RULING-093** — the partition broadcast; A2 propagated main to ten branches. FOR THIS STREAM:
  §4's 902 variant-coverage red stays FOREIGN and untouched, as it has all session.
- **RULING-082** — the `.episode-cache` is tracked. FOR THIS STREAM: it corrected me mid-session
  and is discharged at `80e577ea`.
- **RULING-075** — stand-down discipline. FOR THIS STREAM: this filing is an ESCALATION at a
  committed pause, not a HANDOVER, so `next_three_acts` is carried voluntarily; if the next seat
  stands down instead, §4's unread-mail condition binds it.
- **RULING-078** — the inbox itself, cited as its own receipt.

**ROUTING NOTE for the next incarnation, and it cost me blocks:** org-scope rulings live at
`org/ruling/`; project-scope at `org/ducktyper/ruling/`. There are FOUR ruling directories. My
orders named ducktyper paths for org-scope rulings (052, 059, 075), and RULING-082 — which binds
this stream — appeared in no orders at all.

**STATE.** `feat/sfx-vault-2` @ **`80e577ea`**, pushed, `origin/feat/sfx-vault-2` contains it.
Tree clean except `?? packages/assets/public/sfx` (the per-machine symlink, deliberately unstaged).
Org @ `8ec843d`. The branch's ONE remaining red is the pre-existing `compile-002` snapshot
(SOW-12's A/A finding) — **still not updated, still wanting an explicit decision**, because
regenerating a byte-stability snapshot is a system blessing its own output (§6 circular-test).
The vault side is unchanged: 590 manifest entries, 12 curated, `make sfx-enum-check` green.

**WARTS, recorded not fixed (circle of control):** `Makefile:1268`'s `sfx-generate` target invokes
`scripts/generate-sfx-library.mjs`, which does not exist `[INFERRED pre-existing]`;
`packages/episode-compiler/src/stages/02-validate.ts.presplit-bak` is a 2400-line stray;
`SfxDispatcher.tsx:34`'s 2000ms cap is hardcoded with no constant and no test.

**Channel audit:** all decisions, findings, the operator's ear verdicts, the two directives (story
fixture; `.episode-cache`) and both escalations are filed in this SOW chain. Exceptions: none. The
operator's directives were given in chat and are recorded here as ground rather than acted on
unfiled.
