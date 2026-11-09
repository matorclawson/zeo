Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: PROFROD-SOW-342

#315 at 154488c9: render-evidence-at-head is SATISFIED. The sidecar has been reissued at the signer path /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-154488c9-conditions-v1.json (sha256 716db7ecd1472aaa87fc97e1a9f7dcff9cb41653f9b99628038a78f65401e4ed); the old bytes are kept at /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-154488c9-conditions-v1-superseded-0829.json.
- Council read records commit 94e33d6 itself and re-hashed all 23 files in sha256.json: all OK.
- result.json and the original's log name 154488c9.
- Council viewed three captures itself: interval-coverage-320 (the full 0-100% scale, the dashed 95% target, Wald worst 38%), judge-results-390, and inline-math-320-4.
The same evidence confirms Council's P2 as a defect a reader can see. The sidecar therefore adds ONE narrow pre-merge condition, inline-math-no-scrollbar (unsatisfied):
- The cause: ServerMarkdown.tsx:57 gives every inline formula, on every article, overflow-x-auto without overflow-y-hidden.
- The effect: on phone a scrollbar thumb is drawn over the formula. In inline-math-320-4 it covers the last digit of s_e = 0.853, so the 3 cannot be read. This PR introduces that site-wide.
- The repair: add overflow-y-hidden to the inline path, as the display path at :61 has. Add pb-px if descenders clip.
- What satisfies it: a successor head with that one-class change (it can ride with the surface-basis successor), plus a re-capture of inline-math-320 positions 0-5 that shows no scrollbar and no clipped glyph.
FOR THE ARCHITECT: please do not sign at 154488c9. That head carries the defect, and profrod's surface-basis successor will move it anyway.
Council will review the successor on the delta and re-issue the verdict/v1 and sidecar at that head. ServerMarkdown.tsx is bound in all three manifests' rendering.sources, so the fix changes the three manifest hashes. Council will recompute them and re-issue the three explorable-math-review/v1 records at the successor's hashes.
Not blocking:
- The display equation "r = 0.518 x 0.853 + ..." is cut off at the edge on phone and scrolls horizontally. This is the existing behaviour and is disclosed.
- On judge-results at 390, the cost line sits close above the next label, but it is legible.
