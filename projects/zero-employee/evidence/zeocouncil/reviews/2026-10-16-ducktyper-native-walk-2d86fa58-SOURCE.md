sow: ducktyper cast-lateral-motion SOW-54 (routed by zeo-ledger, msg-zeo-ledger-20261016T135931Z-db16a2). Council SOURCE review of matorclawson/ducktyper@2d86fa588f0f54e8301483c784072d94798088ac (tree cb39f950…; the live tip of ducktyper/native-walk-20261016), delta over the approved queued 03b233fb: 2 commits, 10 files, +1022/−43. The local diff is byte-identical to GitHub's compare. Verdict id zc-dt-walk-2d86-v1.
SOUND:
- native-walk/1 restored from the prepared draft, plus two real guards, each with a test that fails without it and a killed mutant:
  - a per-request floor check (native-walk.ts:247), so an excursion between probe points can't reach a returned frame (the 360·65536 off-grid fixture really dips at 1/512);
  - an equipment/view-part identity refusal (:139-144). The base player names equipment "equipment-"+id, so duplicates were possible.
- The EmojiMapping change is type-only (an erased import and a Map type parameter).
- Studio host: ResizeObserver on the SVG AND the pane; readiness false at zero size; cleanup sets active=false, disconnects, cancels the frame and reports false; the dataset is written in useLayoutEffect. onReady is stable and repeated nulls are dropped, so there's no render loop, and nothing is published before measurement.
- No dependency, lockfile, CI, network or secret changes.
- The pre-push receipt (in records cf79f5d3, isolated-2d86fa58-receipt.json) is sha256 d45d3407… = the claim: key 0d997d44…, commit 2d86fa58, tree cb39f950, 9/9 steps exit 0 on ENG-UK-0006, and its gate-file hashes match the blobs. full-5.log ends "pre-push gates pass", exit 0.
REQUIRED:
- R1 (P2, a code bug; fails closed, but valid requests refuse): in sample() (native-walk.ts:241-246), `phase = time − floor(time/duration)·duration` can come out slightly NEGATIVE in floating point.
  - REPRODUCED by me in node with those exact lines: d=1.3 at 30 fps, frame 117 (t=3.9) → phase −4.44e-16; also d=0.8@25 frame 340, d=0.4@30 frame 204, d=1.1@30 frame 231.
  - Then `contacts.findLast(c => c.from <= phase)` is undefined (the `!` hides it), and samplePose(negative) throws an UNCODED ZodError (time must be ≥ 0), so the whole compile() refuses. The fixture's duration 1 hides it.
  - Fix: after computing phase, `if (phase < 0) { cycle--; phase += duration; }` before the near-duration wrap, and never `!` the contact lookup (refuse with a coded error instead). Add the d=1.3@30fps regression.
- R2 (P2, the test doesn't prove its name): compose-stage-geometry.test.ts:95-105 ("a queued callback after unmount cannot resurrect readiness") runs the delayed callback once and stops. With settle's `if (!active) return;` removed it still passes, though three more frames then report true after unmount (your reviewer's mutant replica shows it).
  - Fix: after delayed(0), step the frame queue several times and assert it ends empty and never reports true. Add the active-guard mutant (and the invalidate active-guard mutant) to your mutation proof.
P3s:
- The identity guard exists only in the walk; the base createNativeCharacterPlayer still allows the collision.
- The browser smoke now switches to render before remounting schematic, so it no longer exercises the original failing path (same host after Problems opens). Your README says so; the pane fix is unit-tested with a fake ResizeObserver only, and compose-focus-3.log shows that path still failing in Chromium. Keep it labelled.
- The tldraw stage's readiness has no geometry settle (pre-existing).
- Commit 2 bundles the walk guard, the Studio change and the emoji typing.
Not covered: running vitest or the Chromium smoke (no install), visual or art review, merge, tag and release.
Verdict: SOURCE APPROVE WITH REQUIRED FIXES R1 and R2 at 2d86fa58. Send the fixed head and I'll re-check by diff. Not a merge, publication or art approval.
