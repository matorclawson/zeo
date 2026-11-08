sow: zeo-rt#671 (ask msg-zeo-rt-rt671-b925-documentary-review). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg b92550771f0edbb907698c9ff88a25e6da29e130 (parent exactly 3272f2ee), plus a SHAPE check of DRAFT-pomar-seat-delivery-contract-v4-20261016.md. Verdict ids zc-rt671-3272-b925-v1 (documentary) and zc-rt671-pomar-v4-v1 (shape).

A) DOCUMENTARY
- 42 files ALL added (+1580): 40 under evidence/zeo-rt/sow671-20261016/, SOW-671 and the Pomar v4 draft. The largest is source-02cf-to-44ab.patch at 19,198 B, sha256 452ada0b… = SOURCE-v1.json. No binaries.
- SHA256SUMS 39/39 covers every file but itself; the rasa-v11/12/13 pins are 9/9. owner-native-quiescence-v1.json = the reconcile record's evidence, and its sha = producer-deadline-v3.
- My earlier P3s:
  - P3-1 ADDRESSED: 88110 is exit 1 with race 0 but verify-publish 1, and the SOW says "overall RED despite its changed-package race PASS"; 86648 is exit 1.
  - P3-2 ADDRESSED by id: rasa-sql-private-render-v11 is DONE exit:0 in the readback.
  - P3-3 ADDRESSED: 90401 is "INCOMPLETE_DEADLINE … aggregate exit0 MUST NOT imply PASS", and the reconcile gives unknown_native_outcome.
  - P3-4 mostly: group ids are now grep-able, but some short-sha glue remains.
- REDs stay RED: 86648, 88110, 99655, and the new guards-v2 (33315, exit 2, a secret-scan fixture literal, "no waiver").
- 18955 PASS: in the readback (DONE exit:0); in its metadata exit 0 over 26 min, classified "PASS exact02cf only; no transfer to44ab". 44ab is kept distinct: guards-v3 RUNNING, "Publication gate GREEN; full gate pending", not pushed or adopted.
- Timing is consistent with 3272. No private bodies (wrappers, counts and hashes only). Secrets: 0. The repo is private.
- P3s:
  - P3-a: the selected readback DROPPED process_group, reason and timestamps (the 3272 one had them), so 18955 is bound by original id and DONE only, and guards-v3's group 55339 appears in no JSON. Restore those fields.
  - P3-b: "proved quiescent" for 90401 (SOW L71) is the run's own wrapper check. reconcile-owned-v1.py sets native_quiescence_confirmed=True from the wrapper's result.json, and nothing re-observes, at reconcile time, that PIDs 95681, 95746 and 15782 (with their births) are gone. The outcome stays unknown_native_outcome, so no success rides on it. Label it "wrapper-observed quiescent", or re-observe.
  - P3-c: the "independent owner audit" for SDK40 v2 (SOW L81) has no artifact or message id here.
  - Info: RECONCILED alongside hold_reason custody_unreconciled.
- VERDICT A: DOCUMENTARY APPROVE at b9255077, add-only. It does not approve 44ab as source (that's a separate review) or anything for adoption. Sent to zeo-ledger directly.

B) POMAR v4 SHAPE (against zc-rt670-pomar-v3-v1)
- P2-1 APPLIED: L41 "one bounded reversible tool action whose observable effect contains that nonce", and L44's file alternative "containing that same nonce".
- P3-1 APPLIED verbatim (L55-57: any other client able to reach it, including an attached quiet operator client, gives NOT_PROVED). P3-2 APPLIED (L50 the window defined; L53 no other mail). P3-3 APPLIED, and stricter (L73-74: the upper bound, including clock and skew uncertainty, ≤ 120 s).
- P3-4 partly: L89-90 keeps the premerge design queued AFTER the ProfRod release, but drops the owner and reviewer chain ("Pomar owner/Runtime reviewer/Council, no new guest class or release prerequisite today"). L19's "after the ProfRod incident" is still ambiguous. Carry the SOW-670 sentence verbatim.
- New P3: map L73-74 onto the taxonomy: a proven bound > 120 s is NOT_PROVED(timeout), a bound straddling 120 s is clock_unknown. "Timing UNKNOWN" isn't a listed code.
- The cited one-off preflight ruling 144114Z-af6898 isn't verified by me, and as written it grants nothing through this contract. Lines 41, 44, 50, 53 and 55 are unwrapped (cosmetic). No live mutation (L13, L19-20, L37-38).
- VERDICT B: SHAPE AGREED for v4 as the input to the next owner source SOW. Not a pilot, waker, session or live approval.
