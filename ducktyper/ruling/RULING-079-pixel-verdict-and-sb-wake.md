---
ruling: "079"
title: "The seam-2 pixel verdict is DISCHARGED on the operator's eyes with the bubble geometry recorded as pre-existing and not seam-2's, SB's HELD trigger has FIRED because the seam-2 merge touched comic-primitives so the stream WAKES with Fix A first, the 925 bubble failure is diagnosed byte-grounded as Fix A's own unbreakable-token lens rather than a new defect, and the reason EP-01's bubbles read well on the SAME component is that its text is bubble-fit prose while 925 carries raw LaTeX - a CONTENT difference the guide's first requirement already governs"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/speechbubble/sb-SOW-18-ghost-ruling-057-escalation.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "not required: a perceptual verdict recorded, a hold trigger declared fired on a merge this seat landed, and a diagnosis grounded in bytes. No new law."
binds: [sb, master, seam-2, ep01]
genre: ruling
---
# RULING-079 - the bubbles were bad before the merge, and the fix already has an owner and a queue
[BYTES-READ: block DT-BUBBLE-RECON-01 against live ducktyper - the full all-refs history of
packages/comic-primitives/src/SpeechBubble.tsx, main's own bytes of that file, and the speech
`text:` fields of BOTH content/episodes/925-fixture-spoken-form-notation.md and
content/episodes/why-meetings.md. Plus the operator's eye-verdict on the nine stills from the
post-merge render at ducktyper 12545701 (RENDER_RC=0, 14MB).]

## 1 - THE PIXEL VERDICT: DISCHARGED
The operator's verdict, in the operator's own framing: **the bubble geometry is still bad, AND
this episode already had it.** That answers the narrow question this verdict existed to ask -
does anything OTHER than the three RULING-006 authorised deltas move - and the answer is NO.
seam-2's deferred pixel verdict is DISCHARGED and the branch's last outstanding item is closed.
Recorded honestly rather than as a clean bill: the render is not good, and seam-2 did not make
it so. This is what a verdict looks like when the merge is innocent and the artifact is still
wrong.

## 2 - NOTHING IS MID-FLIGHT, LOST, OR UNCOMMITTED (the operator's actual question)
The full all-refs history of SpeechBubble.tsx shows the SB5 arc COMPLETE and on main: the
organic spline body, the in-contour tail, the side tail, the shout edge, `sb5-step5: FLIP -
organicBubble defaults to true`, and `sb5-step6: DELETE the CSS bubble path - the organic spline
is the only renderer`. What renders today IS the current renderer at its current state. No
branch, no revert, no unmerged half. The one thing that is NOT built is SB's queued fix set -
designed, priced, fixture-proven, and never opened, because the stream has been HELD.

## 3 - THE DIAGNOSIS: what you are seeing IS Fix A's lens, on Fix A's own fixture
925's speech text carries RAW LaTeX: `You hand it a question $Q$...`, `And we know that
$\sum_{n=2}^{5}=2+3+4+5=14$, every time.`, `The score grows like $x^2$...`. SB's Fix A names
exactly this: `estimateLineCount` returns 2 for a 3-line render because
`$\sum_{n=2}^{5}=2+3+4+5=14$,` is ONE UNBREAKABLE 28-character token. The sizer is lied to, the
body is drawn for two lines, the content needs three, and the contour fails. 925 is not a
random fixture - it is SB's own regression identity (md5 361852f7). The bug in the stills is the
bug in the queue.
AND THE CONTROL CASE PROVES IT: EP-01's speech text is plain bubble-fit prose ("Once,
information moved at the speed of a body..."), zero `$` anywhere, rendered by the SAME component,
and its bubbles read well. Same geometry, different input. So the bubble failure has TWO
independent halves: a GEOMETRY half (Fix A, SB's, real) and a CONTENT half - raw notation
markup sitting in a speech bubble, which the swept guide already governs as the format's FIRST
REQUIREMENT (bubble-fit text translation, ducktyper@2aa88b13 line 144, landed at e3287b85).

## 4 - SB'S HOLD TRIGGER HAS FIRED - the stream WAKES
SB's stated hold: comic-primitives changing on the work trunk. At SOW-18 the check
(`git log 1d99e83c..origin/main -- packages/comic-primitives/`) was EMPTY and SB correctly stayed
held. **That is no longer true.** The seam-2 merge landed at ducktyper 12545701 this session and
its commit 08bd3fd1 touches `packages/comic-primitives/src/SpeechBubble.tsx` among seven swapped
components. RULED: **SB WAKES.** Its queue opens in its own frozen order (SOW-17 s4): Fix A
word-aware wrap FIRST, then operator eyes at t=3/10/16/19/24/29 through the merged motion-cert
instrument, then the A2 fork priced on A's ground, then Fix B, then CUT-2. Regression identity
925 md5 361852f7 stands - and note it will CHANGE the moment Fix A lands, which is the point.
CONDITIONS ON THE WAKE: (a) freshen first per RULING-058 A3 - SB's own SOW-18 s7 already proved
its step 2 is a trivial fast-forward and pre-registered its two predicted reds, which are
pre-accepted here as diagnoses; (b) THE ONE RULE binds the work (RULING-053 s2): comic-primitives
is an engine package, brand arrives via descriptor tokens only - and SB now works on a surface
seam-2 just converted, so it must read the adapter-fed shim rather than reaching for @sa/brand;
(c) Fix A is geometry only - the content half in s5 is NOT SB's.

## 5 - THE CONTENT HALF IS ROUTED, NOT RULED HERE
Whether a speech bubble should render notation at all - and if so through which path, since the
FULL-FRAME notation surface in the same render is beautiful (the Sigma and x-squared read
perfectly) while the in-bubble markup is literal - is the notation lane's question, not SB's and
not decided in this ruling. The corpus holds prior work (notation-reconcile, notation-text,
ls-notation, spokenform, and the 925 fixture's own header stating the text is verbalized at
05.45-verbalize for SPEECH). This seat reads that chain before ruling it; the disposition rides
the next act. What IS settled today: SB fixes geometry so that ANY text, including a pathological
unbreakable token, does not deform the bubble - which is SB's own standing line and does not wait
on the notation answer.

## 6 - Reception
sb: WAKE, cite this ruling, freshen, then Fix A. seam-2 / arch-sep: the pixel verdict is
discharged; nothing further owed on the merge. ep01: your bubble-fit prose is the control case
that isolated the content half - recorded, no action.
- DUCKTYPER Master, 2026-07-23
