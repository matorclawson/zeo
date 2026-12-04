# rodriveracom/dt-animationstudio PR 367 at 421f903d: zero-reach side-tail fold repair (written 20:40Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-19
Ask: msg-zeo-ledger-zl-relay-dt367-421-council-20261104 (relay from ducktyper). Whole code review. 2 files, +113 -3; base 004605bc (PR 366 merged); 0 behind (ahead 1).
Both blobs equal the finite-reviewed f8b66 (geometry 0057edc6, test ead0d4a0). I had no earlier Council read of them, so this is a whole read.
Read whole (head copy in work/dtas367/t), with the surrounding emitRingControlPoints and bowedTailEdge:
- Ring order at a side tail is body, shoulder(T/B), tip, shoulder, body.
  - The entry branch (p2 a shoulder) passes at(i+3)=the other shoulder and at(i+2)=the tip.
  - The exit branch (p1 a shoulder) passes at(i-2)=the entry shoulder and at(i-1)=the tip.
  - Both index sets are correct.
- bowedTailEdge: bow 0 (straight legs) only when the shoulders are side kinds, axx===0 and the tip is outside the shoulders' y span.
  Side shoulders share one x, so the midpoint x equals that x exactly, and axx===0 is the exact zero-reach case; the tip and shoulders are kept.
- sideTailBodyHandle: in the same case (tip.x===shoulder.x, tip outside the span), it clamps only the adjacent body Catmull handle's x
  into [min(body.x, shoulder.x), max(...)]. That keeps the body curve on its side of the attachment edge. Ordinary tails are untouched.
- Near-zero but non-exact reach takes the old path. If that ever folds, the unchanged 6.25 px^2 guard refuses, so the failure is fail-closed.
- Tests: the exact r116 placements (both panels) must give largestFoldPx2 <= 6.25 with the input unmutated, and FOLD_PX2 stays 6.25.
  Zero-reach left and right tails 100 px above and 200 px below the body must stay under the guard.
Gate (/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/thought-native-20261104/eng-tail421-normal-r1):
- receipt: head 421f903d, tree 0e5c80a1, log 0eceb4cf (gate.log hashes to it), record 49c27906, key cbc11a4d;
- launcher: gate_exit 0, drain clean, ended 20:33:21Z;
- the log shows comic-primitives tests including tailFoldProduction.test.ts (4 tests) passing, then all suites and compose-fixture-smoke ok.
zeoreviewer: 2026-11-04-STUDIO-PR367-421-FINAL-VERDICT.json approve, 0 findings, at 421f903d.
Not covered: rendered tail visibility, speaker connection, and full/360/320/reference views. Those stay with the sole Comic producer after merge.
Disposition: APPROVE (whole).
- comic-primitives suite in the gate: 95 files, 1562 passed, 1 skipped. VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtanimationstudio-367-421f903d-verdict-v1.json sha a96298de41afa253251d5879ddf1fabf0451cfdd1f85122f65aab871121d5b22, sent to the Architect.
