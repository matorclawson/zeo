sow: ZBS-SOW-134 item 9
Re-review of rodriveracom/zeobroadcastingstudio #131 at exact head a66be67da66cfb73c2923610e6a1158b94ea28bb: APPROVE. Four LOW follow-ups below; none blocks.
Provenance:
- Bundle studio-131-r2 d7b01c48 OK; its tip a66be67d = the fork branch.
- The delta over 8e79b236 is one commit, 10 files, +170/-59.
- Live PR open, not a draft, base 28bf3969.
Each finding at a66be67d:
- M1 closed. A paused recording plans `resume`, and the read-back requires recording and not paused (rec-gate.ts:16-17).
- M2 closed. The `have` plan presses through record('start'), which re-reads the button.
- M3 closed. The override applies only on a refusal plan or a failed press or read-back (rec-rules.ts:23, rec-gate.ts:19). The Director clears it when the status changes.
- M4 closed. The gate is server/rec-gate.ts, and its tests cover:
  - a refusal writes nothing;
  - liveAt is stamped after the gate;
  - a second go-live isn't gated;
  - "pressed but still says Record" is refused;
  - the source pin on live.ts.
- L1, L2, L3, L5 and I1 closed. L4 partly closed; see N3.
- The stream change is closed, and it fixes a real defect we missed at 8e79b236. deliveryOf returns `stream` for every episode with startsAt (live-model.ts:112), so the old exemption skipped the gate for the classes. Now only ZBS_REC_REQUIRED=0 turns the gate off. A test pins that, and the mutation that restores the exemption is killed.
Ran (my review agent, isolated):
- `npm test`: 322/332. All 5 new rec-gate tests pass. The 10 failures are the same private-content failures as at 8e79b236, so none is new.
- `astro check`: 0 errors.
- 17 single mutations: 13 killed.
Not run: make verify, a real Ecamm, the UI.
LOW follow-ups (none blocks):
- N1. docs/reference.md:215 still says "a YouTube live stream (`delivery: stream`) is not gated". That is now false, and the line also has "read again..". Fix the docs.
- N2. The override is decided on the cached status (rec-gate.ts:9-13, up to 5 s old). If Ecamm is fixed and then "without" is clicked inside that window, the class goes live without Record being pressed. Fix: when withoutRecording is set, read Ecamm once more before honouring it.
- N3. The Prompter frame and tally are computed from the stale rec (Prompter.tsx:68, 70, 80). They can show rec-on while the text says REC ?.
- N4. These mutations survived:
  - dropping the paused check on the read-back (rec-gate.ts:17);
  - removing the countdown (live.ts:249);
  - the `searching` initial value and controlOff (ecamm.ts:116, 118); both of these fail closed.
INFO: a searching/unreachable flap clears the override button; pressing go-live again brings it back. `streaming` is trusted from the cache. A go-live within 2 s of a manual Record click is refused, which fails closed.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zbs-studio-131-a66be67d-APPROVE.md
