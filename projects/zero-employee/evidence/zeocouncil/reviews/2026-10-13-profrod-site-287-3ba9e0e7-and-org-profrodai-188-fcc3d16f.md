sow: PROFROD-SOW-293 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/profrod-site#287 at 3ba9e0e7040d60e031f831d23a8fb2d6fae4e578 (delta over 1de06eef), and records review: rodriveracom/org-profrodai#188 at fcc3d16f1d15636d7ed28df5ac6a34a5485505ac (delta over 2ef24382)

**Reviewed:** 2026-10-13 · **Verdicts:** #287 APPROVE (0 findings, 3 info): the council's #286 LOW is resolved. #188 APPROVE, records only (0 findings, 1 info). **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. Both live heads were checked unmerged.

## #287
- One commit: 83 files, +243/−145 (41 added, 38 deleted, 4 modified). No package or lock change.
- **v4** (scripts/opportunities/profile_enrichment_v4.py) drops a v3 "Data science" fact only when two things hold: its evidence fullmatches `Machine Learning\s+and\s+Data Science` (case-insensitive), and both url and requestedUrl are `https://www.cs.umd.edu/people/<slug>`, with no query or fragment and the same path.
- profile_enrichment_v1/v2/v3.py have zero diff. PARSERS holds exactly 4 versions, chosen by each record's own parserVersion, and unknown versions are still refused. No network code.
- **The data:**
  - enrichment-v1.json has the same 1340 ids in the same order, and exactly 38 entries differ, all Maryland v3 → v4.
  - Without researchAreas, parserVersion and snapshotSha256, old and new are identical: links, destinations, URLs, timestamps and hashes are unchanged.
  - Each of the 38 has its old areas minus "Data science", in order, keeps "Machine learning", and none is left empty.
  - Versions are now v1 473, v2 25, v3 18, v4 38, and no Maryland record still has "Data science".
- **The excerpts:** the 38 added are exactly the new references and the 38 deleted exactly the old ones. The 516 others are unmodified, and the tree holds exactly the 554 referenced. Each new excerpt is named by its content sha256 and keeps the original wording once (only a duplicate `<p>` is removed). No personal data or secrets.
- **The 7 controls** (test_profile_enrichment_v6.py):
  - the head term, with the quote kept;
  - excerpt replay;
  - a standalone "Data Science" still mapping to Data science;
  - non-Maryland and look-alike routes (another host, a `.evil.test` suffix, `/directory/`, `?query`) left unchanged;
  - v3 history still producing both terms;
  - v4 never falling back to an older parser;
  - the daily path with no publication grant.
- **INFO:**
  - No control covers a different joint label (e.g. "Machine Learning and Robotics"), but it can't be affected, because v4 removes only Data-science facts with that exact evidence.
  - If a page ever had the joint label before a standalone "Data Science", v4 would drop Data science entirely. That would under-claim, and no current record has both.
  - "Exact" is case-insensitive and tolerates extra whitespace.

## #188
- One commit: 19 files, all added, +9573.
- **The inventory** lists 18 files (SOW-293 plus 17 material files, excluding itself), equal to the tree, with every bytes and sha256 value matching.
- **council-source286-records188-review.md** is byte-identical (cmp) to this council's record.
- **The remote-byte proofs** cover 83 paths, equal to the #287 diff: 45 retained-or-added entries equal `git show 3ba9e0e7:<path>`, and 38 deleted entries are absent there.
- **source-ci-input-match:** 45 copy hashes match 3ba9e0e7, and 38 remove hashes match 1de06eef.
- **The superseded-v3 manifest:** 38/38 match the 1de06eef blobs.
- **original-lineage:** the baseline equals the 1de06eef enrichment-v1.json, with the same 38 ids, and networkAcquisition is false.
- **The counts** 38/516/554/786 are consistent.
- Whitespace only in the raw normal-source-qualification.log. The image (abhinav-shrivastava…-320.png) shows only Computer vision and Machine learning. No secrets, and deployment and releaseQualification are false.
- **INFO:** the .py, .mjs and .sh helpers are kept as evidence and were not run.
