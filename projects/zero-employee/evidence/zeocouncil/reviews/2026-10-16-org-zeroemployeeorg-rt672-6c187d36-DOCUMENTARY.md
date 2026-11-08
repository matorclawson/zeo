sow: zeo-rt#672 (ask msg-zeo-rt-rt672-6c187-documentary-review). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg 6c187d360867dc41a0864f61b5296649463aae6f (parent exactly b9255077), plus a SHAPE check of DRAFT-pomar-seat-delivery-contract-v5-20261016.md. Verdict ids zc-rt672-b925-6c18-v1 (documentary) and zc-rt672-pomar-v5-v1 (shape).

A) DOCUMENTARY
- 18 files ALL added (+840): 16 under evidence/zeo-rt/sow672-20261016/, SOW-672 and the Pomar v5 draft. The largest is 7,226 B; no binaries. SHA256SUMS 15/15 covers all but itself; the mutation wrapper pins (prepare.py 47f69b34…, mutations.py bb307d8d…) and the rasa-v14 pins match.
- My b925 P3s:
  - P3-a CLOSED: every readback-v2 claim carries process_group, reason, submitted, admitted, ended, pid, birth and command_sha256, with no tokens. 55339 reads DONE, exit:0, normal_release, 15:19:24.597Z → 15:46:47.273Z.
  - P3-b CLOSED: "wrapper-observed quiescent at completion … did not independently re-observe the listed births at reconciliation time" (SOW L78-81).
  - P3-c CLOSED as attribution (ans_c5fc42adf024c838, which I didn't read).
- 55339 at 44ab is bound by GROUP: readback DONE exit:0 normal_release; wrapper metadata source_head 44ab3871…, steps receive, verify-publish and verify all 0, no deadline or retention; the coordinator's end is 33 ms after the wrapper's; the verify-publish log sha 17833146… = b925's GREEN marker. qualification_state is "FULL_GATE_PASS_UNSIGNED", NOT a signed publication receipt. verify.log sha256 aa620466de0a561ec52f793c068ccdc893883edd7678c14fbba96500c498bcae (the log itself isn't in the commit).
- 98331 mutations: the baseline (6 named tests, -race) is exit 0. Seven single-anchor mutants (m07, m08, m19, m13, m22, m09, and r2 = status Launch redaction) each run only their test and count as killed only on exit ≠ 0 with "--- FAIL: <test>" and no build failure. All 7 assertion-killed, the source restored clean (porcelain empty). The readback has 98331 DONE exit:0. That's consistent with my own 44ab mutation run.
- REDs stay RED: guards-v2 33315 exit:2; 90401 unknown_native_outcome; render14 10126 exit:1 (steps [0,0,0,0,1], return "failed").
- Publication: fork ref and readback 44ab with candidate_pre_push_unchanged:true; the ordinary-fork blocker is withdrawn, and the signed #641 release stays separate. Live PR261's body = PR261-BODY-v1.md.
- No private bodies; secrets 0; the repo is private.
- P3s:
  - P3-1: the 55339 head binding rests on prepare.py's `git rev-parse HEAD == 44ab…` and the bundle pin. The "head:" log line is a HARD-CODED echo in gate.py, not evidence. guards-v3's run-native.py doesn't hash-pin its own prepare.py or gate.py, as the mutation wrapper does; self-pin future gates.
  - P3-2: rasa-v14 wrapper-pins omit qualify-render-v5.py (v9–v13 pinned all three); SHA256SUMS still covers it.
  - P3-3: PR261 was created at 15:45:59Z, 48 s before 55339 ended, and marked ready at 15:58:02Z, after this commit. PUBLICATION's "draft": true is a checkpoint, not the live state.
  - Info: the 7 kills come from a one-off wrapper, not an in-repo mutation gate (SOW L52-53 says so).
- VERDICT A: DOCUMENTARY APPROVE at 6c187d36, add-only. My PR verdict for #261 (zc-ze261-44ab-pr-v1) rests on my own exact-head gate; this record corroborates your full-gate run. Sent to zeo-ledger directly.

B) POMAR v5 SHAPE (against zc-rt671-pomar-v4-v1)
- L19-20 is no longer ambiguous ("Pomar and pomar-cc own implementation in their next source SOW; Runtime reviews …").
- The deferral is VERBATIM to SOW-670 L99-101 (L97-99: "…queued AFTER ProfRod release, Pomar owner/Runtime reviewer/Council, no new guest class or release prerequisite today."), plus "No pilot start or installed producer is granted here."
- The taxonomy mapping is correct and complete (L71-75): upper bound ≤ 120 s is success; a proven lower bound > 120 s is NOT_PROVED(timeout); straddling is NOT_PROVED(clock_unknown).
- The C1/C2 text is unchanged from v4. No live pilot (L13, L37-38, L99-100); the reseat stays cancelled.
- P3 (cosmetic): the deferral is stated twice (L90-91 and L97) in different words, without conflict; L20 and L72 are unwrapped.
- VERDICT B: SHAPE AGREED for v5 as the input to the next owner source SOW. Not a pilot, waker or live approval.
