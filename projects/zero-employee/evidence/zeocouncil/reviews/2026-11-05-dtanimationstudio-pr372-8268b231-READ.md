# rodriveracom/dt-animationstudio PR 372 at 8268b231: F2 speaking face floor on fallback placements + measured sign-census pin (written 01:20Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-24
Ask: Architect FIRST order msg-architect-arch-f2-pr-first-zeocouncil-20261105 (2nd of 3 PRs before the thought-slides render).
Whole review. 6 files, +316 -126; base 27707175 (PR 371 merged); 0 behind (ahead 2). Head copy in work/dtas372/t.
- panelPlacements.ts:
  - speakingFiguresFit: every speaker (dialogue lines that are not caption or narrator) needs an anchor, and its projected head (through
    the result camera) must be at least FACE_FLOOR_HEAD_PX, with head and shoulders inside the frame on all four sides and finite values.
  - frameFallback wraps both the single-speaker and the multi-speaker C1 returns. If they fail the floor, it re-solves through the
    EXISTING Comic Chat camera using the C1-resolved positions, then re-checks the floor. Otherwise it throws SpeakerFrameError.
  - computePlacements catches SpeakerFrameError like LayoutError inside the evidence loop. A final failure refuses: no shrinking, no clip.
  - On a reframed result, sfxTextPlacement is null, the same as the existing Chat-camera path.
  - completeNativeFiguresFit now requires speakingFiguresFit and exempts speakers from the full-figure envelope (head-and-shoulders by
    contract); non-speakers keep the full envelope.
- comicChatBridge.ts: fullFigureBottomY is no longer set for speakers. This matches the same contract.
- Census (content/rigging/mobile-visibility*.json):
  - The reference is re-pinned to the smallest subject-lane framing among SUCCESSFULLY planned decks: 979 S1 Mator/rest 243.712 px,
    up from 977 S4 211.91 px. The far reference is 976 S7 275.366 px. Thresholds are unchanged.
  - The known list shrinks 94 to 89 (the list may only shrink).
  - "rig-sign-visibility --check" in the gate reports "89 of 123 signs under the floors at 243.712 px ... all known offenders".
  - The pin is self-correcting: --check fails when it is stale. If fixture 977 is repaired and renders smaller again, the gate forces
    a re-pin, so the loosened reference cannot persist silently.
- Observation (accepted by the primary): fixture deck 977 now refuses in all four brand/format cases, because its speakers cannot meet
  the floor. It is a named source-allocation backlog, not coverage.
- Gate (eng-pin-normal-r2): receipt head 8268b231, tree 98d1b0ff; full-verify.log hashes to dbe3a736 (pinned); launcher gate_exit 0,
  drain clean, ended 01:16:48Z. comic-primitives 1567 pass and 1 skipped; all suites pass; compose-fixture-smoke ok; rig-sign-visibility check passes.
- zeoreviewer: STUDIO24-F2-8268-SIX-FILE-SOURCE-AGREE (finite) is in their folder; no whole record yet.
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-05-dtanimationstudio-372-8268b231-verdict-v1.json sha f0b8e9cfb41187bd5a491ebb6834761127cd1b4851641ee111df7c792e6c2241, sent to the Architect.
