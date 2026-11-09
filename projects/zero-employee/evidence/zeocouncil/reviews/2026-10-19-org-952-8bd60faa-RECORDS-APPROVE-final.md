# org-zeroemployeeorg #952 at 8bd60faaa3afed4dcbb17b6dc1b7f8fac5c929cf (tree 7bbedf83): RECORDS APPROVE, final whole-PR

sow: zeofetch-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Council owns the custody JSON and the final verdict; zeoreviewer reviewed the one-SOW split.
- 3 files against merge-base ee79bdfa (local git). GitHub's base has moved to 973578e8, but none of those 4 commits touch projects/zeofetch/.
  - M projects/zeofetch/sow/zeofetch/zeofetch-SOW-01-newsletter-frozen-raw-collection-handoff.md (+123/-6)
  - A .../evidence/original-page-offline-20261019/admission-receipt.json (1748 B, 1f28146a)
  - A .../handoff-outcome.json (2787 B, 70d34c2f)
- Custody JSON: valid, ASCII, body-free (counts, digests, modes, timestamps, opaque references). Bytes unchanged since Council's earlier RECORDS-ADEQUATE at this same head (2026-10-19-zeofetch-records-offline-8bd60faa-route-evidence-ADEQUATE.md). Claims honest: next_page_fetched=false, full_download_complete=false, receiver_clean_acceptance=false, outcome exception (hidden_markup_present), received 1 / exception 1 / clean 0 (seat-reported, attributed to dt-library), full_ingestion_complete=false; capture and processing times kept apart.
- SOW split, independently confirmed: head 44990 B (6be6f142), base 37529 B (8b676ae4). Only 6 frontmatter lines differ; status and identity fields are unchanged. The base body (36491 B) is an exact byte prefix of the head body (cmp), with 7463 B appended. The serving release/header/switch UNKNOWN wording and the withdrawn no-overlap claim are in the SOW text. zeo doctor PASS per zeoreviewer; Council did not re-run it.
- The sow line is in the PR body and the commit. The required labels are present: no clean acceptance, no live page success, no completed ingestion, no new custody policy.
- Secret scan, counts only: 0, except 2 standard worktree locator /Volumes lines already in the base frontmatter.
- INFO: the admission-receipt phase id carries 20261018 while the folder is 20261019 (the phase id was issued 10-18); nothing cites it.
Restated (carry rule): Council's earlier custody conditions from the ADEQUATE record stand unchanged. The f07f413 successor goes as the next ordinary records PR after this merges.
Precheck RESULT PASS; live head OPEN, not draft. Verdict: APPROVE (records).
