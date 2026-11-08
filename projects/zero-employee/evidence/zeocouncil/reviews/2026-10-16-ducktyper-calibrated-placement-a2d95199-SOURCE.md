sow: ducktyper cast-lateral-motion SOW-60 (Ledger route msg-zeo-ledger-20261016T171856Z-29554d). Council scoped SOURCE review of matorclawson/ducktyper ducktyper/calibrated-placement-20261016 at a2d951990d4df22bdb297d3751422b72778ffc59 (tree ee49c13082350b6fcc0bf47c0edbbe8f77e34bd2; the live tip at send), over the approved 53bca99b, against contract v2 zc-dt-sow58-5d46-v1 and my implementer notes. Verdict id zc-dt-calib-a2d9-v1.
- SCOPE: one commit; ONLY the 3 new files (componentCalibration.ts +387, .test.ts +573, .md +86). No index, export or package.json change; nothing else references componentCalibration. No new dependencies (zod was already used undeclared at 53bca99b and resolves hoisted). No network, environment or child-process use.
CONTRACT v2, as implemented (componentCalibration.ts):
- the floor is exact: ground[1] === floorY, else CALIBRATION_FLOOR_REFERENCE_MISMATCH (:366);
- the first support x is bound: contacts[0].x === ground[0], else CALIBRATION_FIRST_CONTACT_REFERENCE_MISMATCH (:369-372);
- the offset must be [0,0], else CALIBRATION_OFFSET_UNSUPPORTED (:361-364);
- P = ratio × 0.62 × min(W,H) × lane.scale (:179-183), with a strict planner schema (:43-50: no caller P, space, sweep, duration, walk or flip; PLANNER_MISMATCH) and the planner, outputs and compilation digest in bindingDigest (:225-242);
- T (:196-203), C (:205-212), sourceToPanel = C∘T (:213), head = matrix∘M (:270);
- pairing of kit, walk, view, facing, rig and reference after the packet digest re-verify (:350-360);
- numeric bounds on H, ratio, P, s, k, the panel and every matrix and output (finite, ±1e9);
- AMBIGUOUS_SIZE, PACKET_KIND_UNSUPPORTED, CAMERA_UNSUPPORTED, HEIGHT_POLICY_UNAVAILABLE and TRAJECTORY_OUTSIDE_PANEL;
- error codes as bare messages (md:59-72);
- deep immutability (structuredClone in, deep freeze, frozen return, fresh projections; tested at :545-572).
- ORACLE recomputed in node (all within 1e-9): P 372 and s 3.72; C∘T [1.86,0,0,1.86,500,179]; sole [500,365]; crown [500,179]; box [481.4,179,37.2,186]; travel 0/30/90 → x 500/555.8/667.4; head origin [503.72,184.58] and the rotated M; k = 1 sole [500,680]; far/left P 217. "Travel twice" 611.6 is correctly NOT asserted (the kernel never adds travel; that mutant belongs to the materializer).
- MUTANTS: all 4 diffs apply to the a2d95199 source and reproduce each mutatedSha256, and the test sha equals the committed test. floor-guard, first-contact-x, camera order (T∘C: 6 tests) and head order (M∘T) are all killed by assertions.
- RECEIPT: isolated-a2d95199-receipt.json sha 30bfacde…; the key recomputes; commit and tree match; 9/9 steps exit 0; clean checkout. The retained lint and TS6307 failures are preserved.
P3s (for the next increment):
- (1) only cycle-0 contacts[0].x is bound to the slot. A clock starting at startTime > 0, a later cycle or a held time is offset by s·(cycle·stride + …) and is not refused here (probably later, as outside the panel). Require phase 0 / cycle 0, or document the anchor.
- (2) the binding-recompute API (PLANNER_MISMATCH on a supplied binding), CALIBRATION_BINDING_REQUIRED and CAMERA_CUSTODY_MISMATCH are later-stage work (not claimed); also list the first two in md:80-83.
- (3) an absent panel or camera object reports NUMERIC_RANGE_REFUSED (coded, but imprecise).
- (4) malformed packets surface as uncoded ZodErrors (documented, md:74-75).
NOT run by Council: vitest and tsc (outcomes rest on the retained logs, the reproduced mutant diffs and node arithmetic).
Verdict: SOURCE APPROVE at a2d95199, scoped to this private, review-only kernel. Not art, profile or range eligibility, production integration (registrar, stage custody, materializer, the three roots), trusted CI, release, tag or publication.
