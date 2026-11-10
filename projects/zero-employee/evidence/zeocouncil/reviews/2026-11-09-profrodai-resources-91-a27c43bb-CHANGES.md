Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-002 / PROFROD265
# profrodai/profrodai-resources PR 91 at a27c43bb0ce16535ff43b7ef6e2002c0d30bdfaa: CHANGES (one finding)
Recorded: 2026-11-09T03:43Z (clock). Named: Architect msg-architect-arch-name-profrod-pr91-20261109 (scope: repin, drop Transformation Tracker and The Content Kit, review the 22 changed sources; no site, deploy, vendor or API change).
AUTHOR: profrod. REVIEWER: zeocouncil-maintainer, session a37e1942. Public repository.
Head: one commit over main effe7ebb (ahead 1, behind 0), 62 files, +566 -292, ready, mergeable. Diff sha256 51e50333f57c0c54991e0ed1be0cbcfde11d7bada81c1f140ce1f85f861749fe. Tarball read at the head: 1380 files; 51 changed or added files scanned.

## Verified
- Repin: profrod-site 2acd8964 equals rodriveracom/profrod-site main now (compare identical). All 22 index titles equal the title front matter at the pin. Both retired paths are absent at the pin.
- Per-source evidence JSON: sourceCommit 2acd8964, 22 records, 2 removed. Every sourceSHA256 equals sha256 of the site file at the pin (22/22).
- Mapping findings spot-checked against the site text: what-claude-code-actually-costs, two-architectures, claude-code-permissions-are-your-org-chart, agentic-coding-with-cursor. Each matches the current framing.
- Lesson links: all 12 profrod.ai lesson URLs in the head resolve to lesson files at the pin. The retired 09-practice-05-drafted-not-sent is gone from the site and is now standalone, with a regression test.
- Validators and tests: the counts move 11/13/24 to 10/12/22 together (validate_catalog, validate_curriculum_manifest, check_ci_trust, schema minItems, tests). A new negative test refuses both retired paths. The zeo-itam row is found by path, not index.
- Scope: within the naming. The site has 88 catalog paths and the index is the 22-companion subset. Two site courses with no companion (openai-codex-first-task-to-reviewed-change, towards-dark-software-factories) are outside this correction.
- Public text in the changed files carries no local paths, message ids, seat names, IPs, home egress prefix or credentials.
- smoke=success at the exact head. The full make verify (per the author) ran on effe7ebb plus this change before the docs-only update; it is not re-run here.

## F1 MEDIUM (retirement incomplete in public docs)
The PR deletes courses/transformation-tracker-with-claude-code/labs/01-baseline-delta and retires the companion, but two public statements still say otherwise:
- README.md:486 "## Current companion boundary": "The Transformation Tracker public companion remains live while its canonical import is only mapped. The existing labs/01-baseline-delta is explicitly its successor scaffold..." The lab no longer exists, and README.md:407, MIGRATION.md and SOURCE.md now say no import or successor is promised.
- docs/consolidation.md:24, migration status row: "mapped; successor lab already exists".
Fix: reword both to match the retirement, for example "retired 2026-11-09; source and licence record kept as provenance; no successor lab". Re-run smoke at the new head. Every other file is unchanged, so the re-read is that delta only.

## LOW
- L1: tests/test_article_practice.py:28 is still named test_all_thirteen_article_specs... and now asserts 12.

## Addendum 03:48Z (clock): head 81e5ee9bdc21dae04a2c420e32b95a9aab4d278f APPROVE
- One commit over a27c43bb, 3 files. README "Current companion boundary" now says retired, scaffold removed, records only, no upstream-archive claim. consolidation.md:24 row says the same, with licence->license spelling only. The test is renamed twelve. F1 and L1 closed. No internal text in the delta.
- smoke=success at the head, precheck PASS, main effe7ebb unchanged, 63 files (consolidation.md added).
- Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-09-profrodai-resources-91-81e5ee9b-verdict-v1.json sha256 b14c6f0b18926a2f446776df134a50bd423bd585ad828199f4d0753381762530.
