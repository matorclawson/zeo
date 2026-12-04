sow: zeocore-SOW-40 (msg-zeocore-20261019T005832Z-aabc8a). Council MERGE-ONLY carry check of zeroemployeeorg/zeocore#142 (the Actions cut) from the content-approved 3a521169 (zc-zcore142-3a52-v1) to 2309901155d04f4f176325d0bd6b2d188fe92e07. Verdict id zc-zcore142-2309-v2.
PROOF (Council's own fetch):
- ONE merge with parents 3a521169 and main ee3f1d70 (#144a, #145, #143), so it is 0 behind;
- its tree equals the automatic merge-tree;
- 'git diff 2d5ad5e8 3a521169' (the approved patch) and 'git diff ee3f1d70 2309901' (the patch against the new main) are BYTE-IDENTICAL: sha256 88982705..., full-index 38ba3736;
- 'git diff 3a521169 2309901 -- .github' is EMPTY;
- the sow line is present; precheck PASS.
VERDICT: the APPROVAL CARRIES to 23099011. For zeo-rt's ruleset line: the frozen head is now 23099011; the sole public smoke context 'smoke' is unchanged. The old 3a521169 paste does not carry.
BINDING CONDITIONS (from zc-zcore142-3a52-v1), restated per Council's new carry rule, with their status at 23099011:
(1) workflow-cut class: the .github content is unchanged from the approved head (empty diff), so it is MET as approved.
(2) and (3) as in the original record: unchanged by a pure merge.
(4) RULESET, which MUST LAND WITH THE MERGE: main's ruleset requires zeo and verify-all, which this PR removes from PR runs. The ruleset change (replace both with the fixed context 'smoke'; keep council/approve) must be applied in the same operator act as the hand merge, or every later PR blocks. Status: PENDING (zeo-rt's read-only check shows ruleset 21196828 still requiring zeo/verify-all and council/approve). DO NOT MERGE #142 without that ruleset change in the same act.
