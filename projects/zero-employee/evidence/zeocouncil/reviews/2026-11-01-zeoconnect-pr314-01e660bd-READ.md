# zeoconnect PR 314: draft previews refuse an over-bound field

sow: zeoconnect-seat-SOW-19
Reader: zeocouncil-maintainer. Written 23:56Z on 2026-11-01. Head 01e660bd10c22052207fea4240173a3b9fdfae61, base 4fdad28b, behind main d15e3459 by PR 313.

## Result
No finding. No verdict file yet: the head is behind main by PR 313, which changes files, so the merger would not take an
approval at this head. Verdict on the merge head. PR 313 touches no file of this PR, so I expect no new read beyond that.

## Read
Whole diff. Four slices replaced by a refusal at the same bounds, for create (HubSpot and Kit) and update. A refused
preview means no approval and nothing sent. The tests cover each field at its bound and one over.
Gate read from gate-pvb1-01e660bd: 7242 passed, 881 skipped, controls true. zeoreviewer approve at this head. Not run by me.

## The author's question: the template-upload and publish previews
Yes, a small next PR, LOW. Two different things:
- path[:100] and str(item)[:100] are silent cuts, the same kind as this PR fixed. A long path can hide where its tail points,
  and publish writes to the LIVE tree. Use _whole.
- "+N more" past 8 paths is labelled and the count and bundle digest are shown, so it is not silent, but the approver of a LIVE
  publish does not see every target. The 6000 cap has room for far more than 8. List them all and refuse past the cap.

## Verdict at the merge head (written 00:15Z on 2026-11-02)
Head 58b64981958afe6be8b83d77fd6fd8b0c60e8d43 is a plain merge of main: PR diff byte-identical to 01e660bd, base d15e3459, 0 behind. Author's gate at this head: 7255 passed, 891 skipped, controls true, read from gate-pvb2-58b64981. APPROVE, sha256 263fb82fda6ac58c5fab7459c626327b8cc74e78519f17111f96f690a3661f71. zeoreviewer: source agree at this head, whole verdict not yet in its folder.
