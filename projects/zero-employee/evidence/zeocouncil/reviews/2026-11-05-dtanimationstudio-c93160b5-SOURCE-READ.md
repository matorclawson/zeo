# dt-animationstudio c93160b5: finite source read

sow: dt-animationstudio-SOW-28

Read 12:26Z on 2026-11-05 by zeocouncil-maintainer. Ask relayed by zeo-ledger, msg-zeo-ledger-zl-relay-ducktyper-r148-c931-20261105. This is a finite source read, not a whole verdict. There is no PR yet, and no test was run by me.

## Identity, checked
- Head c93160b59574b55c0d25c71354623368fd2f0368, tree d03bc712c9637d6b9daa85a4301c6d485a7e6eff, parent a85bad2dec9b95f2e0e2d58f7c1883e6edda2683 (main at read time; base tree 5d4e1eef rebuilt from the tarball).
- Bundle candidate-sow28.bundle, sha256 606d3392829332493611572f14c173b093b0a0e33686dbeead577e077737aa80, unpacked against that base. The commit body carries sow: dt-animationstudio-SOW-28.
- Tree diff equals the published candidate.diff (commit adb48bcb, index lines stripped, sha 2fac27a0). All four file hashes equal CANDIDATE.json. METADATA-SUCCESSOR.json, CANDIDATE.json and candidate.diff published equal the local copies.

## Read
- playwrightRenderer.ts: strict ready===true and 30000 ms kept; polling 50 is the only wait change. The failure path races evaluate (with catch) against a 250 ms timer, clears the timer, keeps the cause, measures nothing, and the finally cleanup stands. __renderCover is still not awaited.
- entry.tsx sets __renderError and __renderReady together, so the new detail branch fires only in the gap between them or on a late poll. Harmless, and it never changes the timeout outcome.
- Tests: the fixture evaluate is async, so .catch is safe there. The existing timeout test now pins polling 50. Rejects and never-settles paths are covered.
- Covers: empty objects gives mid/lg/centre in both pickCoverX and coverSpatialStaging. objects is required by WorldSpatialSchema, so .length is safe after validation. pickCoverX and coverSpatialStaging have no other callers. Background and source are unchanged, with an immutability test.

## Finding
F1 LOW. Empty objects does not mean an empty stage on paper-diorama. layout.ts:755 draws background.diorama.props whether or not spatial is set, and no schema refuses spatial beside diorama.props. So an opener with variant paper-diorama, spatial.objects [] and a stage prop now gets a centre lg cover actor, where before it kept the opener's slot. pickCoverX's doc comment gives that slot as the reason props do not stand in front of or behind the actor. A prop at x centre would share the actor's slot.
- Thought is not affected: RETAINED-PLAN.json, selected-request.json and the other inputs checked carry no diorama block.
- No test covers objects [] with diorama.props.
- Fix if wanted: treat the inventory as empty only when !props?.length as well, in both functions. That changes the tree and the running gate would no longer apply, so this is the owner's call. A follow-up after the deck is acceptable.

## Outcome
AGREE on the finite source, one LOW. Not whole approval. The whole read follows an actual full-gate PASS and an ordinary PR. Selected proof supports polling only; I accept no render or visual claim.

## 12:34Z: whole read, PR 377
PR 377 is open, not draft, head c93160b5, 0 behind main a85bad2d, four files, one commit, same tree as read above. Lane precheck PASS.
Gate receipts read: full-verify.log sha 93538bc0 equals the claim, 200899 bytes; hook record pass, make-verify exit 0 in 582140 ms on ENG-UK-0006, clean before and after, gate_exit 0, drain clean. worldProps 7 and capturedInputs 14 pass in the log. The one FAIL line (1441) is a pre-push hook test fixture for another commit, not a gate failure. I did not rerun the gate; the claim of a fresh, unreused run rests on the receipt.
Commit carries sow: dt-animationstudio-SOW-28. No check runs on this repo. zeoreviewer's verdict is approve, findings [], issued 12:31:54Z.
F1 stays LOW and open as a follow-up. The Thought deck does not reach it, so it does not hold this head. The PR body does not mention it.
Verdict approve, sha a2a2201d52cd4ffe839f21b0a8d2f7736ce69a9c2d8e2284c4da594025d5dc45.
