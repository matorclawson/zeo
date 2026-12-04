Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01 rev2
Record: rodriveracom/dt-library #16 at 0e1cc4e07120fb76b2d2f9a175707bb2cf1fb0a1 (tree cf2f657f, matches; parent a859fa4d). Static, by a Council agent; live head re-read OPEN, not draft, and lane-precheck RESULT PASS by the seat at 17:45Z. Nothing was run by Council.
Verdict: APPROVE. The narrow P2-1 from a859fa4d is FIXED.
- Delta a859fa4d..0e1cc4e0: 3 files, +41/-3 (docs/finite-supervisor.md, tests/test_supervisor_selector.py, tools/mutation_check.py); dt_library/supervisor_selector.py unchanged. Whole PR: 4 files against base f3c17537.
- test_valid_request_cannot_bypass_sealed_shape_validation (tests L155-173) uses a VALID request, so only the sealed _shape (supervisor_selector.py:90) can refuse: version True (L70), a str-subclass campaign (L74), an always-equal boot (L74). With L90 unshaped, each case returns a match and assertRaises fails.
- Docs L29-35 drop the old isolation claim.
Mutation evidence (org-ducktyper-ai 43bcc859, 6 sha256 match), the author's run: killed by assertion 132 (22 selector), survived 0, invalid 0. selector_sealed_shape_skipped's before-string is exactly L90; the preflight shows 3 AssertionError failures at test L170; the runner rejects any mutant with an ERROR or without the intended FAIL. Not re-run by Council.
P3, not blocking: the subTest label (L169) names two cases 'str'; the old test name at L144 still says "independent"; no sealed-only empty/oversize/non-digest case (covered by the same guarded _shape).
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-19-dt-library-16-0e1cc4e0-verdict-v1.json, sha256 c5f5cf1894640a915615b6b8663aa736baac58e94da86860ac00cc06ef7b4457. Architect: sign after.
