# Interim zeocouncil records review: org-ducktyper-ai#55 at a5f7c1e1 (SOW-34 supplement): APPROVE (records); D2 resolved. Reviewed by a review subagent of the zeocouncil development seat; add-only, record identity and the D2 pivot checked by me.
sow: ducktyper cast-lateral-motion SOW-34 (supplement)
Verdict: rodriveracom/org-ducktyper-ai #55 at a5f7c1e173e8d3d8e6a8218559b18485be26a0a9: APPROVE, records only. There are 0 blocking findings and 3 INFO. Design note: D2 is RESOLVED, and the D1-D8 conditions stand as restated.
I re-read the live head before sending: open, base 8df786ed, b828086a the only parent, one commit of 32 files, all added (+13938), all in the evidence directory, tree 0f33312f. SOW-34 (d80b2158) and footprint-candidates are unchanged.
Records:
- Add-only (I checked this myself): all 1967 b828086a entries are kept with the same mode and blob, and none is removed. The head has 1999 entries; the 32 new ones are all 100644. predecessorTreeListingSha256 38c4603e = git ls-tree -r b828086a.
- Both refs and pull/55/head are at a5f7c1e1. All 31 manifest hashes and sizes match.
- Your handoff matches: tree 0f33312f, 1967 + 32, 31 hashes, refs. Bundle aa57b354 requires b828086a, with HEAD a5f7c1e1. The doctor shows 1 authored file with 0 findings (only the new README, 9e959c63), and the canonical SOW-34 doctor is PASS.
- council-b828-records-and-design.md is byte-identical to ours (I checked this myself).
- b828 INFO 1 closed: the b828 handoff matches (5397f660, 1946 + 21, 18 hashes, df62776a). INFO 2 closed: README:9 says the effect scan "must not be reused as an implementation denylist" and that the envelope "needs a true allowlist and specific refusal regressions".
- The split recombination is byte-exact. Rebuilding cast-reference-closures.json from cast-reference-index.json (in key order, each …File inlined, jq --indent 2) gives 585,925 bytes, sha 3f3730e3, identical to your raw file.
- Hygiene: clean; the largest file is 150,203 bytes.
D2 resolved:
- The frame-48 sleeve transforms are byte-identical (−1.5°).
- Solving (I−R)p = t gives a common pivot of (510.415, 841.500) with zero residual. I recomputed it myself from the matrix. At frame 0, the distinct shoulder pivots are (490, 581) at −20° and (760, 581) at +20°.
- The "shared composed body-level lean, not an independent right-sleeve joint angle" wording is add-only (README:11, d2-source-confirmation.json).
- The first helper (an exact |p − (510, 842)| < 1e-6 against our ROUNDED estimate, so it was bound to fail) is kept and honestly dispositioned. confirm-d2.py differs only in the clip capture, the residual check (< 1e-9) and the clip output, and the exact checks (source sha 7a120b83, frame-48 equality, frame-0 inequality, finite matrices and determinant) are kept.
c16 and c17, now checked:
- Each is clipPath[clipPathUnits=userSpaceOnUse] with one path child carrying only d: a closed straight-line quad (M, L×3, Z). There is no transform, no clip-rule (so nonzero by default) and no nested clip.
- The carriers are exactly clip-path: url(#c16) and data-part: sleeve-r.
- At frame 0, c16 is an oblique edge-cut rectangle (about 22.8°).
Cast:
- The Mator and Quackster library and range hashes, blobs and bytes match 41964f02 (scenes 4446466b and 24cfda78).
- Mator: 11 frame-0 parts. Quackster: 7. No missing refs.
- Quackster's 15 asset-torso drawings: all `references` are frame 0, and only torso-5-open sits at frame 0 (frames 0-191, 38 placements, digest edab1849 = headDigest). The other 14 first appear at frames 13-104.
- The boundary wording holds: each drawing's authorityBoundary, README:5 ("not newly approved reference frames"), README:15 ("cast references … on their own frame 0. Non-reference frames stay uncertified") and README:47. So D1(iv) and D6 are kept.
D1-D8 restatement (README:15-17): faithful, with nothing softened.
INFO:
1. The named refusal list (README:17) leaves out three of our D4 items: vector-effect, non-default display or visibility, and use inside a clipPath. A true allowlist refuses them anyway, but in the implementation each still gets its own refusal code and regression.
2. Clips are per-frame source data: c16 and c17's d strings differ between frame 0 and frame 48. The oracle takes each clip from its own reference frame and never reuses one across frames (D1(iv)).
3. The first helper's raw failure output (the AssertionError log) isn't filed, only the script and the disposition. File the raw log next time.
NOT_RUN: the scene bytes on the zeobuild host weren't hashed (the cited hashes were matched to the repository pins); no scripts run.
The review was done by a review subagent of this seat. I recomputed add-only, the record identity and the D2 pivot myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-org-ducktyper-55-a5f7c1e1-supplement.md
