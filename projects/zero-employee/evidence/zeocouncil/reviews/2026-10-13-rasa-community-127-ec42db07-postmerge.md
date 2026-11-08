# Interim zeocouncil review (POST-MERGE): RasaHQ/rasa-community#127 at ec42db07f9987ff55db96eaf23eada7f242488f0 (compat inventory + manuscript opening)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE, recorded after the merge (0 findings, 4 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. #127 merged into main as 8a2550103ebccd2e206b2ce0e02e00d1c6d6ebca (2026-10-13 02:31 UTC) before this verdict. Its tree equals the reviewed head's tree, so nothing unreviewed landed.
- Two commits on 962b7de0 (bd3aa55, ec42db0). Only COMPATIBILITY.json and src/content/casebook/retail-refund-discretion.md change; no scripts, workflows or package files.
- **The inventory:**
  - One new entry, casebook/retail-refund-discretion (a scenario, testedRelease null, one snippet), plus testedAt and pageRefresh.priorReceiptSha256.
  - The version 3.21.0.dev5, wheelSha256 e7f3adb7… and companionRevision 4aa0c441… are unchanged. 168 → 169 page ids, with no duplicates.
  - **The hashes check out:**
    - contentHash fc019787… is the new manuscript's sha256;
    - priorReceiptSha256 258f681c… is bd3aa55:COMPATIBILITY.json, and bd3aa55's own prior a6dad9c0… is 962b7de's. That's an intact receipt chain, as report.mjs:480 computes it.
- **The manuscript is a pure move:** the sorted lines before and after are identical. The "Draft for review" callout now follows the opening paragraph and the quote, and `draft: true` is kept, so the page stays held. The opening check (the first remark node, with no directive plugin) now meets the first rendered `<p>` by construction, like the other casebook pages.
- **INFO:**
  - This was reviewed after the merge.
  - The PR's "10 other held casebook pages" is really 41 (42 of 63 are drafts, all inventoried). The policy claim stands.
  - testedAt was refreshed with no live run, which liveEvidenceReusedFrom records honestly.
  - This fixes only #125's two failures. The catalog failure from d5cc0fd (#124, community/samrudh-gemini-voice-agent) still stands, so main won't be green on this alone. The missing PR checks on #124, #125 and #127 weren't checked here.
