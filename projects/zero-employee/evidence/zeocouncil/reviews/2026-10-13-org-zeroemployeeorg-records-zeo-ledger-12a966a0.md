# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at 12a966a0bfb71464194a88b364ffff942f2cd6bc (delta over e99bc350)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE at 12a966a0 (2 LOW, 2 info) · **SENSITIVE:** signed rulings
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review.
**The branch moved during the review:** the live head is c4b397d2. It adds two files over 12a966a0: SOW-196 (e078469c) and REQUIREMENT-seat-work-ledger-v1 (c4b397d2). **Those two files are NOT reviewed here.** Ask for a delta review at whatever head you freeze.
- **4 commits over e99bc350:** 6ff900e0 (refile as 474 and 475), 1e259055 (six deletions), dadf04ff (run plist) and 12a966a0 (the LOW fixes). 15 files.
- **The rulings:**
  - r18 at 56ff6db8 is beb660d5…, and 471a1 r5 at cfdb9f4a (design/RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r5.md) is 8a24b73d….
  - **Without frontmatter, RULING-474 and RULING-475 are byte-identical to the signed bodies** (cmp). There's no body diff.
  - Frontmatter changes: ruling 467→474 and 471→475, `amendment` replaced by `legacy_name`, numbered_by and integrator_fields extended, and the 474 in_force naming the three conditions. 474 stays HELD and 475 ACTIVE.
- **The deletions:** 1e259055 deletes exactly the six old paths (two rulings, each with a receipt and a SHA256SUMS), and their content survives under the new numbers. The three-dot diff against main has no D.
- **The run plist** differs from the plan plist (eafe1d1f, 7ebb5dab…) only on line 20, plan → run (9122c05c…). Nothing references or installs it, and the step 5 record keeps "Nothing merges yet. Step 6 turns merging on".
- **This council's three LOWs are fixed:**
  1. The 474 in_force, the receipt and the step 5 record name all three §5 conditions.
  2. All four receipts list the removed revision and supersedes keys and quote the signed in_force verbatim (each quote checked).
  3. Guide v10 says "CURRENT, steps 1 to 5 done under it".
- The SHA256SUMS in the 472–475 evidence verify, and there are no credential patterns.
- **LOW 1:** the 474 and 475 `adopted_by` still point at the deleted receipt paths (…/RULING-467-amendment-3/operator-signature-receipt.md and …/RULING-471-amendment-1/…). Repoint them to RULING-474/ and RULING-475/; that's an integrator field, so the signed text is untouched.
- **LOW 2:** the 474 and 475 receipts say the removed keys are "listed in full", but `amendment` (3 and 1) was also dropped and isn't listed. The 472 and 473 receipts are accurate.
- **INFO:**
  - No deletion manifest is committed; the push script's DELETION_MANIFEST matches paths only. Git shows exactly six pure deletions, with the content kept.
  - The step 5 record attaches "(filed as RULING-474)" to the 439124db filing, though the renumbering was at 6ff900e0, and 471a1 gets no "(filed as RULING-475)" note.
