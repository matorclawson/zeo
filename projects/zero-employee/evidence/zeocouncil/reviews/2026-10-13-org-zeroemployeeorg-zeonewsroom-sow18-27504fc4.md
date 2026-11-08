sow: ZEONEWSROOM-SOW-18 (reply under the requester's SOW)
# Interim zeocouncil records review: matorclawson/org-zeroemployeeorg zeonewsroom/records-sow18-20261013 at 27504fc4a5c897725205f8530b8de7644fc12e88 (delta over 5cfd6d9f)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE, records only (2 LOW, 2 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The branch was re-read before sending.
- One commit over approved 5cfd6d9f: 5 files, all added under projects/zeonewsroom, with `--check` clean and no SOW-17 file changed.
- SHA256SUMS is 2/2 (make-verify 04258513…, gate 593c69b4…). lint-sow18.log grades the head's SOW blob (7b5d6189…) at 1 passed, 0 failed.
- **The gate mutation result:** 61 of 61 killed. Every name is in scripts/gate_mutations.py at zeonewsroom ca4721e3, with no duplicates.
- **SOW-17's LOWs are closed add-only:**
  1. make-verify-main-ca4721e3.log names ca4721e3e891…, ran at 08:43:54Z, and ends "# exit: 0" (381 passed, 8 skipped), with the first failed attempt named.
  2. A ledger line says the file name governs (the spec is r2), and the spec is unchanged.
  3. A ledger line says the spec (ans_054bf0b5) overrides the plan's Week 0 exports.
  4. q38 (sunset) and q39 (the do-not-re-add store) are OPEN operator questions with options, not decided by the seat.
- No secrets or personal data, and no portal or list ids in the delta. It's HELD.
- **LOW 1:** q39 says the plan "keeps a salted hash", but the plan (SOW-17 newsletter-list-recovery.md:75) says a plain SHA-256 of each normalised address. Add a line saying that salting is the recommendation, not what the plan says.
- **LOW 2:** the plan's automatic HubSpot workflow (line 81), which sets tier D and non-responding tier C contacts to non-marketing for cost, isn't its own operator decision. q38 mentions a workflow only as a way to apply the sunset rule. Add it to q38, or as q40.
- **INFO:**
  - The ledger rows say SHIPPED before the merge (status HELD), so read back the gold URL after merging.
  - The make-verify header is seat-written, not tool-stamped.
