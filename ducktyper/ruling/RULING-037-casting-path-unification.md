---
ruling: "037"
title: "The casting path unified on Option B - the voice.yaml registry becomes the wired source of truth the code already declares, TTSRequest gains the model, RIME_CASTING shrinks to the HUD-format table closing 036 s3's fork as DELETE, a bounded lane grant covers the E305 stub, increment 1's commits stand as correct-and-now-reachable, and the honest-hollow filing enters the diary as the class caught by a listen"
authority: master
scope: "stream:voice-cast"
status: AMENDED
supersedes:
requested_by: ducktyper/sow/voice-cast/VOICE-CAST-SOW-01-recon-and-forks.md
created: 2026-07-21
updated: 2026-07-21
landing_commit: self
cosign: "not required: stream-scope with one bounded shared-contract change, Master-final per RULING-021 s1; the TTSRequest change is cleared here explicitly as the s8 checkpoint the stream correctly refused to self-authorize."
binds: [voice-cast, master]
genre: ruling
---
# RULING-037 - rev-c and rev-d ruled together: finish the wiring the code already claims
[BYTES-READ: VOICE-CAST-SOW-01 rev-d in full off disk (DT-MASTER-READ... block
DT-MASTER-VERIFY-25 [3] - disk matched the relay byte-for-byte); rev-b/rev-c substance
via their landing commits 8bbf408/f085953 by path; registries/index.ts:110-121 (the v3
design comment declaring voice.yaml + voice-loader as the character path);
voice-loader.ts:94/170/180 (loadVoiceRegistry and its call-before-synthesis guard);
rime-voices.ts:32 (the HUD-format rows). The behavioral ground: the operator's own
audition run produced sirius where egbert was cast - the listen convicted three green
gates, and no citation outranks it.]

## 0 - What this rules, and the fact that decides it
Rev-d's fork C (casting-path unification + TTSRequest) and rev-c's E305 escalation,
together - the stream is right that they share one root: the restructure left the voice
path half-wired. The deciding fact is on the bytes: registries/index.ts:117-119 ALREADY
DECLARES Option B as the design ("format voices stay here. Character voices live in
content/definitions/characters/<id>/voice.yaml and resolve through voice-loader.ts"),
and voice-loader ships a guard demanding loadVoiceRegistry() before any synthesis. The
migration wrote the design and never finished the wiring. Option B is therefore
FINISH-FORWARD, not new architecture; Option A would revert to a shape the code's own
comments deprecate. B is ruled.

## 1 - THE RULING: Option B, with four precisions
(a) **The contract change is CLEARED**: TTSRequest gains the model (and whatever minimal
fields the resolved voice needs to travel - the stream proposes the exact shape in its
build SOW; additive and optional-with-fallback so the narrator/HUD paths cannot break
mid-migration). This is the s8 shared-contract checkpoint, satisfied by this ruling.
(b) **Resolution order in the adapter**: request-carried voice facts when present;
RIME_CASTING lookup ONLY as the surviving path for the HUD-format ids (and any id the
registry does not know) - fail-closed on a character id that resolves nowhere, never a
silent narrator fallback. The silent fallback at the current resolver is the mechanism
that hid this for months; it does not survive the rewire in any form.
(c) **RULING-036 s3(a) CLOSES AS DELETE**: once no consumer resolves characters through
RIME_CASTING, its character rows are deleted; the table remains the HUD-format table
exactly as 036 s3(b) scoped it, and the v3 comment becomes true. The narrator resolves
from narrator-palette.yaml through the registry path (RULING-011 R3: the palette is
canonical), not from a const.
(d) **Coda flows by construction**: the registry carries modelId per voice; the 1a/1b
work stops being dead code the moment (a) lands.

## 2 - THE VERIFICATION BAR (the gate that makes this hollow-proof)
A SHIPPED claim on the rewire runs BEHAVIOR: (i) a resolution assertion - for each cast
character, the adapter-resolved speaker equals the voice.yaml speaker, as a committed
test, plus fail-closed proven on an unknown id; (ii) the audition re-run produces the
CAST voices, operator listen as the final verdict (R2's court, unchanged); (iii) 002
compiles rc=0 (the E305 gate, section 3); (iv) narrator/HUD outputs byte-identical where
nothing was recast; (v) verify-full to completion, twice. YAML-parses is never again the
check behind an audio claim - that gap is the whole lesson of increment 1.

## 3 - THE E305 LANE GRANT (bounded, from rev-c)
voice-cast is GRANTED a bounded extension into episode-compiler for exactly the
wrong-path existsSync stub rev-c convicted: fix the check to consult the real palette
state (or the registry once section 1 lands), behavioral proof = 002-loops-forever
compiles rc=0. Anything the fix touches beyond that single check escalates before
editing - the grant is the stub, not the compiler.

## 4 - INCREMENT 1 DISPOSITION, AND THE DIARY ENTRY
The three commits STAND - correct-as-written, durable, and reachable once section 1
lands; nothing reverts. The stream's honest-hollow filing (SHIPPED claims annotated
hollow in their own checks, the recast explicitly not carried as done) is ratified as
the required shape and COMMENDED into the record. Diary entry, voice-cast to file: the
presence-vs-behavior class where three green gates proved a YAML parses while the listen
proved no sound changed - the SEAM failure one layer down, caught because the operator's
ears ran before anything shipped. The in-lane cleanups (vault-path fix for audition
outputs; the three stray mp3s) are ratified as filed in rev-d section D.

## 5 - FILING CONFORMANCE, THE AMBIGUITY OWNED BY MASTER
SOW-01 has been revised in place across revs b-d. RULING-036 s8's wording ("files under
the prescribed SOW-01 name") licensed that reading and the ambiguity is Master's, not
the stream's - recorded here, not worn by voice-cast. Forward rule: each new rev is a
NEW FILE with a fresh n (VOICE-CAST-SOW-02-<slug>.md next), per s5 append-don't-revert;
the existing in-place chain is history and is not rewritten.

## 6 - Reception
voice-cast's next SOW - filed as SOW-02 - cites RULING-037 and carries the build plan
for section 1 with the section 2 bar as its DoD. The operator's listen remains the final
verdict on every voice; the sitting (RULING-011 R2) re-runs against real cast audio once
the rewire lands. No episode re-render expects new voices before then - rev-d section E
ratified.
- DUCKTYPER Master, 2026-07-21

---
## AMENDMENT A1 - 2026-07-21 (ducktyper master): COLLISION RECORD per RULING-035 s4
Collides with governance-layer RULING-037 (sow01-byte-review), landed earlier per the RULING-039 s5 map. This file is CONSUMED (the voice-cast chain and RULING-038 cite it), so the RULING-035 s4 consumed-clause governs: bytes and number kept; cite PROJECT-QUALIFIED as ducktyper/RULING-037. Symmetric governance-side amendment requested in the M2M answer landed with this commit. Only status and updated mutate.
