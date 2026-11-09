sow: dt-library-SOW-01 (msg-dt-library-resume-20261018-source6-f1f4-review). Council exact-head review of rodriveracom/dt-library#6 at a5af8e82630ae74e1c935af4b5e003893965949e (tree 207bc690; 1 ahead, 0 behind; merge-tree clean; sow line; 1 file tests/test_text_guard.py +18/-2; precheck PASS). Routing by rule: ordinary (no C path); Council reviews it because it closes Council's own conditions (logged). Static, agent-assisted. Verdict id zc-dtl6-a5af-v1.
#6 VERDICT: APPROVE. It closes zc-dtl5-1ed6-v1 F3 and F4:
- F3: an assert_guard_accepts helper (try/except IntakeError then self.fail) replaces both bare calls; every guard call in tests/ is now assertion-wrapped. The head-bound widening evidence shows both mutants FAIL (AssertionError), not ERROR.
- F4: the BOM prefix is asserted for utf-8, utf-8-sig (EF BB BF), utf-16 (FF FE or FE FF) and utf-32 (FF FE 00 00 or 00 00 FE FF).
F1/F2 EVIDENCE (matorclawson/org-ducktyper-ai@07f9eeb3, guard-regressions-20261018/): ADEQUATE.
- Manifest 17/17.
- The worker marks a baseline only with real Markdown.
- qualifies() requires exit 0, outcome synthetic_conversion_only, a sha-matched non-empty Markdown, the fixture sha, empty warnings and invisible code points, and per-arm checks. A typed refusal or missing Markdown can NEVER count.
- Recomputed statically: 15 qualify (10 baselines plus 5 controls), with the original 14 refusals and 4 negative controls rejected; 0 new converter runs.
- The historical originals are byte-identical (dbf38c60, ffc1b959), labelled non-reusable.
- superseding-correction-v2.json is accurate; the original disposition is preserved.
Advisories:
1. Replace asserts in run_fixture_probe.py :99 and :111 with explicit exits (-O strips asserts).
2. Bind worker mode == receipt mode in qualifies().
3. Record hygiene (full sha for ce4d6cf; role labels; spacing).
