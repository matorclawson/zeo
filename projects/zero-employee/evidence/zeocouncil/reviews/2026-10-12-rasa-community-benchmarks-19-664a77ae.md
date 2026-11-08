# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#19 at 664a77aeec7bc08a0b15d565db23821a8c753832 (post-merge)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 3 info) · **POST-MERGE:** the operator merged it as d4fa448a at 17:22Z, before this review
**Request:** msg-rasa-bench-rasa-bench-cache-docs-pr19-records62-review-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run. A fresh fetch confirmed the merge.

## Facts
- The delta is 77c7e08f..664a77ae (#18, with this council's approved ff8ebebd, is in main): one commit, 24 files, +500/−60. `diff --check` is clean.
- Untouched: the Makefile, `data/benchmarks/**`, `scripts/benchmarks/**` (the paid entry points), budget, registrations and lockfiles.
- **The numerical reports are byte-identical** at ff8ebebd, 77c7e08f and 664a77ae: cache-interventions-v1 dde14769… and cost-cache-v1 3cdb78a2…, both as named in the new verification.json.
- release-receipt.json is metadata only: the PyPI JSON for rasa-pro 3.20.3 with wheel sha256 a1115850…. Nothing is installed.
- The generator changes are prose, legend text and font size. No logic changed.
- **Every new claim matches the frozen data:**
  - LiveKit with sorted tools and key: 4 of 4 rounds lower, with cached_input_tokens 0. Output tokens fell (923 vs 998) while input rose.
  - Cross-cohort reuse: Deep Agents 69.5% and 79.3%, Rasa 13.0% and 18.8%.
  - Rasa per passed task: ≈10.9¢ and 12.4¢.
  - 9 October: 54 attempts, 6 per application.
  - The cost chart's "total across six attempts" is right for a lane total, and the policy labels match POLICY_NAMES with 8 admitted per arm.

## Findings
1. **LOW:** the new fixed claims are hard-coded in the generators' `render()` and not asserted against the report data. These are the LiveKit "only… every round / output tokens / zero reuse" sentence and the 69.5/79.3/13.0/18.8 figures. `validate_narrative` covers only `scripts/reports/current.py`. Add assertions, as #16 did.
2. **INFO:** merged before the exact-head review, so this approval is retrospective.
3. **INFO:** verify.log adds 17 absolute AIPEMedia1 paths, the same pattern as #18's LOW.
4. **INFO:** cache-interventions.md's readability falls from 98 to 92 (P1 0→1). The 12-page language pass and `make verify` are the author's claims, not re-run.
