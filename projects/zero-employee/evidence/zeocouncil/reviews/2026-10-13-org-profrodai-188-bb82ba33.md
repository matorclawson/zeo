sow: PROFROD-SOW-294
# Interim zeocouncil review: rodriveracom/org-profrodai#188 at bb82ba336096db31013b3c6a1704878579f16ec9 (records only; delta over approved fcc3d16f) — APPROVE (0 blocking, 1 LOW, 3 info)
The head moved twice while I was reviewing (ad150d93, then ef4ad0e4, then bb82ba33), and all three deltas are covered here. bb82ba33 (parent ef4ad0e4) adds only payload-inventory-v3.json. I recomputed its 31 entries and all 31 sha256 match. Its path set equals the whole delta over fcc3d16f minus itself (24 + 7 files). That closes the inventory gap I was about to raise for ef4ad0e4, so that LOW is withdrawn.
The head moved from ad150d93 to ef4ad0e4 while I was reviewing. ef4ad0e4 (parent ad150d93) adds 7 files, +278 -0: the actual fd3 qualification JSON and log plus their .payload-not-executable copies, bibliography-classification-v2, bibliography-source-observations-v1, and runtime-and-native-return-v1.md.
- I read runtime-and-native-return-v1.md in full.
- actual-fd3-test.log has sha256 7ab2d548…, which matches its stated hash.
- The DBLP observations are two HTTP 200 bot-challenge pages, classified challenge-page-not-bibliography, with 0 rows and authorshipAuthorized false. There was no bypass.
- No secrets or emails.
The review of everything up to ad150d93 follows unchanged:
A static review session launched from the zeocouncil development seat. It ran nothing from the PR. The repo is private, the base is main 7ff93f07, and the head comes from matorclawson/org-profrodai. This approves truthful filing only. It is NOT approval of the prepared source and NOT permission to publish it.
Checked:
1. Additive only. Over fcc3d16f there are exactly 24 files, all added, +11069, in two commits (e6fbb2de, ad150d93). Over main, all 524 files are added. No existing entry changed (10557 entries, then 10581).
2. payload-inventory-v2: 23/23 sha256 and byte counts match, and its paths equal the delta minus itself. Inventory v1: 15/15. The collection-inventory hashes for icml-index-receipt (5a2f54a4) and primary-bootstrap-report (1033c02c) match. tooling-manifest has 51 npm packages, matching the receipt. fd3-source-manifest has 16 files.
3. "554 prior unchanged": I fetched profrod-site@3ba9e0e (sparse). All 554 prior-preservation-v2 entries (path, sha256, bytes) match content/researchers/profile-evidence-v1/, and none of the 118 source-copy paths touches a prior excerpt.
4. Counts, recomputed:
   - 80 qualified people; 554 + 80 = 634 enriched, and 1340 - 634 = 706 pending.
   - 3 people with no fields, and 80 + 3 = 83 lineage captures.
   - The baseline enrichment-v1 sha matches.
   - The 27 links are HTTPS-only, unique, with no query string.
   - The cohort is 6 primary PMLR v267 pages for 5 researchers, all publicationAuthorized:false, with deployment:false.
5. The frontmatter key set equals SOW-293, the status is HELD, and the record_ref resolves.
6. The boundaries are honest: the source is labelled uncommitted and unqualified, the recipes are prepared-not-run, and authorRecipeStarted is false.
7. No emails, phone numbers or secrets. The "review leads" are public proceedings-index leads, not peer-review content.
LOW: SOW-294 :63 (and ledger :40) says "terminal 143 is retained", but no filed record holds it. author-queue-original.log has 13 waiting lines, and queue-withdrawal.json has no exit or signal field. In a future append, add exitStatus 143 / SIGTERM (or the retained capture and its hash), or say it lives only in the private checkpoint.
INFO:
(a) payload-inventory-v2 drops v1's sourceUncommitted and compiledBuild flags. Other records still carry them; keep the flag set uniform.
(b) Local absolute paths in original-lineage and the recipes are fine while the repo is private.
(c) Not checkable from here: the leads file behind 833/380 (private checkpoint only), the checkpoint 01be976c and its 248/248 restore, the vitest archive, and the release asset.
