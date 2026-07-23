---
ruling: "080"
title: "The notation lane disposed after nine days - held/ls-notation is RETIRED-REDUNDANT on the squash proof with the ls-notation SOW-01 correction recorded, the three notation SURFACES are mapped (voice solved by the verbalizer and its fail-closed guard, full-frame solved by the notation-text lane, speech bubble NEVER ASSIGNED), and the bubble-notation gap is named as a real unowned seam with three options and this seat's lean while the taste half stays the operator's"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/notation-reconcile/NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "not required: s1 grants a disposition a stream recommended with byte proof nine days ago and records a correction this seat owed. s2-s3 name a gap and pose a fork; they charter nothing and decide no taste."
binds: [notation-reconcile, ls-notation, sb, ep01, master]
genre: ruling
---
# RULING-080 - three surfaces were planned; the bubble was never one of them
[BYTES-READ: NOTATION-RECONCILE-SOW-02 in full off disk, all eight sections and its three
ledger findings with their checks; the spokenform, notation-text and ls-notation chain
filenames; the 925 and why-meetings speech `text:` fields (DT-BUBBLE-RECON-01); main's
SpeechBubble.tsx. The squash-provenance chain (aaffb5cd is-ancestor, the empty 3-file diff,
the cherry signature) is taken as filed and is re-runnable; this seat did not re-run it.]

## 1 - RETIRE-REDUNDANT, GRANTED (owed since 2026-07-14)
notation-reconcile's recommendation is ADOPTED in full: `held/ls-notation` holds NOTHING
unique. The notation engine reached origin/main via the squash `sovereignagents-platform@
aaffb5cd` ("squashed from feat/ls-notation", 2026-06-18, ancestor of main), the three-file
diff against main is EMPTY, and the branch's apparent +34840 full-tree delta is stale-fork
drift in the WRONG direction - reviving it would REGRESS main. The local `held/ls-notation`
ref and `origin/feat/ls-notation` may be retired at will; `origin/feat/ls-notation` is
byte-identical to the local ref, so nothing is lost either way, and retirement is an
operator-paced act, not urgent.
**THE CORRECTION THIS SEAT OWED, RECORDED:** ls-notation SOW-01 s C asserted "aaffb5cd
unreachable, the work survives ONLY on this branch." FALSIFIED - aaffb5cd is an ancestor of
main and feat/54-arxiv's integration tree is in main's history. The SOW is COMMIT-accurate and
CONTENT-misleading: it checked commit-presence (cherry, is-ancestor on originals) and never
checked content-presence (a file diff), and a squash destroys patch-ids by construction. That
is instrument-vs-ground at the provenance layer - a deleted branch ref read as lost content -
and it is the same disease as this seat's own board-row error today, one layer over. No
apology is owed by that stream; the discipline that CAUGHT it is notation-reconcile's, and the
catch is what the correction records.

## 2 - THE THREE SURFACES, mapped - and the one nobody was assigned
The corpus planned notation-narration across THREE distinct render surfaces. Two are solved and
one was never owned:
(a) **VOICE - SOLVED, wired, live.** phase-sp's verbalizer (`episode-materializer/src/verbalize/
to-spoken-form.ts`) plus the fail-closed guard `05.55-no-raw-notation-in-rime`. The 924 `$Q$`
"dollar sign Q" TTS bug is dead on a real Rime pass and the persisted-IR `$`-scan returns EMPTY.
Raw notation CANNOT reach the voice.
(b) **FULL-FRAME NOTATION - SOLVED and visibly excellent.** The notation-text lane (phase-fx
905/906). The operator's own stills are the evidence: the Sigma with its limits and the
superscript x-squared render beautifully at the full-frame surface in the very same episode
whose bubbles fail.
(c) **SPEECH BUBBLE - NEVER ASSIGNED.** No lane, no ruling, no charter covers what a bubble does
when its `text:` contains notation. It renders the field literally, so `$\sum_{n=2}^{5}=...$`
prints as characters. This is not a regression and not a stream's lapse: it is a SEAM between
three owned surfaces, and seams are exactly what nobody owns until someone names them.
ALSO STANDING from notation-reconcile s E, unchanged by this ruling: main carries TWO
LaTeX-to-speech mechanisms - phase-sp's verbalizer (wired) and ls-notation's broader
`speakMath`/`narrateNotation` table (present, exported, tested, NO pipeline consumer). The
user-facing gate is closed by the verbalizer, so wiring the broader table is an optimization
question against main's existing code, never a branch revival. Not chartered here.

## 3 - THE BUBBLE-NOTATION FORK (posed; the taste half is the operator's)
Three options, each real, with its cost:
1. **RENDER IT** - the bubble draws notation through the same renderer the full-frame surface
   uses. Visually strongest for a comic; costs the most, because a rendered math box inside a
   spline-contoured bubble makes the sizing problem harder exactly where it is already weakest
   (see s5) - the bubble must measure a box it cannot line-break.
2. **SHOW THE SPOKEN FORM** *(this seat's lean)* - when a speech `text:` contains notation, the
   bubble displays what the VOICE says, which the verbalizer already computes for free. Bubble
   and audio then agree, the text is words rather than one unbreakable token (so it wraps and
   the Fix A lens never fires for this class), and no new renderer is built. Cost: verbosity -
   "the sum from n equals two to five" is longer than the glyphs, and whether that reads well in
   a bubble is a TASTE judgment this seat does not make.
3. **AUTHOR AROUND IT** - the swept guide's FIRST REQUIREMENT (bubble-fit text translation,
   ducktyper@2aa88b13:144) already binds authored episodes: notation belongs on the full-frame
   surface and bubbles carry prose. **EP-01 does exactly this and its bubbles read well on the
   SAME component** - it is the proven mold, not a workaround.
NOT RULED HERE. Option 3 is ALREADY LAW for authored episodes and needs nothing from anyone.
Options 1 and 2 are only needed if we want notation-in-bubble to be SAFE rather than merely
avoided - a product question the operator answers, and the answer decides whether a charter
follows.

## 4 - 925's BUBBLES ARE THE FIXTURE DOING ITS JOB
The 925 fixture deliberately puts raw notation in speech `text:` - its own header states the
text is verbalized to spoken English at the `05.45-verbalize` stage. It EXISTS to exercise the
voice path, and the voice path passes. Its bubbles look bad because the bubble is not the
surface under test and no rule ever governed that case. So the stills show a fixture behaving
as designed plus an unowned seam - not a product regression, and not something an authored
episode would produce today under the guide's first requirement.

## 5 - SEQUENCING: SB's Fix A is INDEPENDENT and proceeds now
Whatever the fork's answer, SB's line stands and this seat affirms it: **the geometry must not
deform for any text.** Fix A (word-aware wrap; the `estimateLineCount` lie on an unbreakable
token) is correct under every option - option 1 makes wrap-safety MORE necessary, option 2
removes this class of input but not others, option 3 relies on authors and authors slip. SB
wakes and works per RULING-079; nothing in this ruling gates it.

## 6 - Reception
notation-reconcile: your recommendation is granted nine days late, the delay is this seat's;
your squash-signature finding and your sign-check against a known main-only file are the two
best instrument-vs-ground catches in the corpus. ls-notation: SOW-01 s C is corrected here by
statement; nothing owed. sb: proceed per RULING-079, unblocked by anything here. Operator: s3's
fork awaits one word, and no work waits on it.
- DUCKTYPER Master, 2026-07-23
