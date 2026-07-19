- date: 2026-07-20
  stream: archive-arch
  sow-ref: SOW-01 / RULING-037 s2 (blocks AA-FIX-15, AA-DIAG-17; sows@93c3486)
  kind: gotcha
  genre: learnings
  lesson: >
    An author's self-check that proves PRESENCE passes the letter while the claim
    needs BEHAVIOR - and the gap ships the defect. The fix is a content-addressed
    check in the self-gate, not "be more careful": mechanize the behavior the claim
    actually asserts.
  ground: >
    Paid twice in one session. (1) commit: self cleared my container parse-check
    because it verified the commit FIELD EXISTED, not that it was content-addressed;
    RULING-037 s2 caught the self it let through. (2) I re-exported the corrected file
    and assumed the DOWNLOAD carried it, verifying my container not the artifact the
    operator received - AA-DIAG-17 [4] showed Downloads still read commit: self. Same
    disease, two layers: verify the ground the instrument claims, not the instrument's
    green. Gate added: content-addressed-commit assertion in the parse-verify (AA-FIX-15).
