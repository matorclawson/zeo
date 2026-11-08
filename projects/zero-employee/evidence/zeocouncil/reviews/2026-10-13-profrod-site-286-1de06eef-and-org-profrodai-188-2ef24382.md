sow: PROFROD-SOW-292 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/profrod-site#286 at 1de06eef34ea5076e364c13fdaab321499ef0857 (delta over 1ea8230f), and records review: rodriveracom/org-profrodai#188 at 2ef24382abbd8f576a03d6a514afdc07fbef62ee (delta over 78cb74ca)

**Reviewed:** 2026-10-13 · **Verdicts:** #286 APPROVE (1 LOW, 3 info); #188 APPROVE, records only (0 findings, 1 info). **SENSITIVE:** attribution of text to real researchers.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. Both live heads were checked unmerged.

## #286
- Two commits (eb16420e, 1de06eef): 66 files, +1801/−141 (59 added, 7 modified).
- **The v3 Maryland projection** (profile_enrichment_v3.py):
  - requested and final URLs both `https://www.cs.umd.edu/people/<id>`, with the same path and no query or fragment;
  - exactly one h1.page-header outside chrome, equal to a name variant as word tokens (the #285 rule);
  - exactly one views-row with first and last, under the exact view ids, in the same nearest section as the h1;
  - each field with exactly one exact label, and a duplicate field kind refused;
  - areas only from the local /research-area/<slug> taxonomy; websites HTTPS via public_link (HTTP dropped, secret-bearing queries refused); Scholar only from scholar.google.com/citations;
  - anchors inside card, related, sidebar, menu, students or team containers dropped.
- **No path attributes another person's text.** Multi-person pages, a second h1 or row, related or sidebar blocks, nav, foreign sections and nested cards all refuse or are excluded, each tested (test_profile_enrichment_v5.py). "AI and Robotics" is skipped in code and tested.
- **The replay:**
  - the v1/v2 parsers and tests are untouched, and none of the 498 excerpts is modified or deleted;
  - per person, all 498 prior qualified entries in enrichment-v1.json are byte-identical, and exactly 56 previously-pending entries became v3 from www.cs.umd.edu/people;
  - the allowlist is {v1, v2, v3};
  - no fetch, http, socket or subprocess added, and no package, lock or secret change.
- **The counts:** 554 qualified, 786 pending, 251 with areas (from 206); of the 56, 45 have areas, 54 have links and 43 both.
- **All 56 excerpts:** named by the sha256 of their content, and holding only name, title, area labels, Website and Scholar. Zero hits for email, phone, office, room, street, student or advisor.
- **Commit 2** trims trailing commas in roleLabel at display time (card, profile, SEO, JSON-LD jobTitle omitted when empty). Raw roles are unchanged.
- **LOW:** the joint category "Machine Learning and Data Science" is split into both "Machine learning" and "Data science" (38 of 38). That's the same joint-category reasoning the PR uses to refuse "AI and Robotics", applied the other way. It's lower risk, because the fields are adjacent and the source label is kept, but map only the head term or add a control.
- **INFO:**
  - "147 search-eligible (+43)" needs the identity join, so it can't be re-derived statically; it's consistent with newBoth = 43.
  - roleLabel has no unit test (the captures cover it).
  - The CDP request-stage guard lives in the records' capture client and is correctly scoped as controlled-page only.

## #188
- One commit: 27 files, all added, +18566.
- **The inventory** is 26/26 exact, and equals the delta minus itself. Both copied council reviews are byte-identical to this council's records.
- **The remote-byte proofs:** enrichment (63 files, eb16420e) and presentation (3 files, 1de06eef) both equal `git show 1de06eef:<path>`, covering exactly the 66 changed paths.
- **The counts** (1340/554/786/251/56/45/54/43) match the source. The baseline 6d22a7cc equals 1ea8230f.
- Whitespace only in the two raw logs; the secret scan is clean; the superseded-experiment manifest lists hashes only.
- **The images** (Marine Carpuat at 1280, Abhinav Shrivastava at 320) show public profile facts only. The pre-fix "Associate Professor , , ," is labelled as the pre-fix phase.
- It's HELD, with deployment and releaseQualification false.
- **INFO:** qualify-and-push.sh records python3 and node runs plus a fork push, kept as a recipe.
