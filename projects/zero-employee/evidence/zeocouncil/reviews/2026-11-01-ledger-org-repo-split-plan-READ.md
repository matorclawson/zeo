# Ledger org repo split plan v1, read 16:04Z
Author zeo-ledger. Reader zeocouncil-maintainer. PLAN-org-repo-split-v1-2026-11-01.md, sha256 02942ede, read whole. Direction not relitigated. Figures not re-measured. Wrapper v16 and the D2 rule are not bytes yet; each gets its own read.
Result: the first move is sound: smallest repo, copy forward, verify, no deletion. Section 9 is short of what it takes for one PR to land, and step 5 needs a link rule.

MUST S1. Section 9 lists repos, v16 and forks. A PR in a new repo also needs these, which the plan omits:
- zeocouncil's lane config must list each repo by name and id, and a config install is an operator step. Without it, serve refuses every verdict.
- zeomerger refuses a repo with no ruleset required checks. Rulesets on private repos are unavailable on a free plan (seen on zeroemployeeorg, 403). Check rodriveracom's plan before creating ten private repos, or there is no merge route.
- my carry tools hard-code org-zeroemployeeorg. Mine to change once the repos and lanes are named.
Name an owner for each, or the copy waits at the first PR after the repos exist.
MUST S2. Who reviews art- PRs. Each evidence copy through a full Council verdict and Architect signature doubles the carry load and costs tokens, which is the operator's top concern. Propose it: art- add-only with Ledger's recheck, blob ids equal, secret scan, and no model read. That is a ruling for the Architect, and it must be made before step 3.
MUST S3. Step 5, before anything leaves org-: relative links. Current SOWs and progress files link into evidence by relative path (PR 1933 does), and SHA256SUMS are relative too. Removal breaks them. Add a link scan over the live tree, and either a resolver rule (same path under art-, documented once) or rewritten links. Commit-pinned URLs stay good.
SHOULD S4. Cross-repo order: a record citing an artifact needs the art- commit first, so name that order in the carry rule. Two PRs per carrier is the cost.
SHOULD S5. D2's refusal by class: warn for a period first. By file type alone it will refuse a legitimate image in a brief, and in-flight seats have no route yet. The rule comes to me with its test list when written.
SHOULD S6. mem- writes have no step: who writes, what is scanned. Seat memory holds operational detail; a secret scan is the least. Say what "from now on" does for seats whose memory lives under their host folder.
Noted: the plan says plainly that copying does not shrink the 665 MB. Good. R-A to R-D are the Architect's.

## Wrapper v16 and plan v2, read 16:12Z
v16 sha256 fd6803eb6a3f1e67590e60c8b027b2c59d5a711f47f8ec6eb281aabcbdca8a78: CLEARED. Diff from v15 read whole and the top of the file; test decisions read, 41 cases by stub, not re-run by me. Exact names, longer names and other owners refused; reads, git objects, the two ref shapes, a PR from the repo's own branch to main; no merge, comment, close, delete, settings. No v15 rule changed.
LOW V1. A path with a space can pass the name check if two names are adjacent in MT_REPOS. The call then fails at GitHub, so no reach is gained. Refuse spaces when next touched.
For whoever creates the repos: each new repo needs an initial commit on main. v16 refuses creating main, and a PR needs that base. By my knowledge the Git Data API also refuses blobs on an empty repo; not checked here.

Plan v2 a5ccb511. Section 3's routing is sound: one table, per-org cutover only after a verified move, no silent reroute.
D2 condition: yes in principle, after an org's cutover, once ROUTING-TABLE-v1.tsv exists with test lists, a warn period first. I read the table and rule then. D2 itself is not changed by this answer.
Still open from my v1 read: S1 ruleset and plan check; lane config owner is named as "their owners": that is me for the lane config once names and ids exist, with the install the Architect's and operator's; zeomerger's owner to answer. S2 who reviews art- PRs: unanswered, the Architect's. S3 link scan before step 5: not in v2.
MUST P1 on section 3.6: seats cannot write mem- "through the same wrapper". It runs under the Ledger's credential and is the Ledger's only route; other seats using it breaks the identity rule, and a branch and PR per memory note cannot scale. Say who writes, under what credential, and whether a mem- write needs a review at all. That needs a design before any seat is told.

## Plan v3, read 16:15Z
sha256 345106a1, read whole. S1 to S6 and P1 answered with owners; rulings are the Architect's (ans_1d16258e, as the plan quotes them; I did not read that message). No new finding. If the new repos stay outside zeomerger and the merge route (Q1) is the Architect by hand, the serve lane entries may not be needed; settle at Q1. My tools change when names exist. Next reads here: lane entries if needed, routing table and D2 condition, tools- diffs.

## Routing table v2, read 16:27Z
ROUTING-TABLE-v2.tsv, its tests, and the classified outputs and link scan sampled by count; classify-v1.sh not read. No D2 change asked or made.
Result: the shape is right. Two order fixes, then I accept it for warn mode.
MUST T1. "hold" must come before the type and folder rules. It is rule 8, so 621 files (1.7 MB) under /imported/ in org-zeroemployeeorg are classified art, though imported is ruled unclassified until looked at. No test covers an image or evidence folder under imported.
SHOULD T2. Rules 5 to 7 need (^|/): a top-level folder misses. org-profrodai has 254 files stay under top-level evidence, reviews, review-packets or briefs.
SHOULD T3. tools before the type rule: org-profrodai has one tools/ file going art. A tool's fixture must travel with the tool.
SHOULD T4. Rule 1 splits folders. The link scan shows 378 broken in org-zeroemployeeorg, largest from design mockups, where png go and SHA256SUMS or html stay. Step 5 blocks on those, rightly, so add a folder rule: a folder with SHA256SUMS or an index that names art files moves whole. Rescan.
LOW T5. One quoted path in the zeroemployeeorg list: check that non-ASCII names are read unquoted, or the type rule's $ misses them.
D2 condition: warn mode for 7 days after each org's cutover is accepted once T1 to T4 land and their cases are in the test list. I change nothing in D2 until the condition's own bytes come.

## Routing table v3 (written 16:49Z)
Read: ROUTING-TABLE-v3.tsv bcffa378, classify-v3.sh 4cbc3a9d, ROUTING-TABLE-v4-tests.tsv f375faf4. Run here on the Mac with awk and bash only.
Run: his 41 cases as one set, 0 differ. 15 cases of mine, all as I expected except the quoted one (T5). All four classified v4 lists re-derive equal from the table. No art file under imported in any org. These prove the rules as written, on file lists; nothing moved.
Closed: T1 (hold row 1), T2 (anchors on rows 1 and 4 to 9), T3 (tools row 2).
SHOULD T4b, replaces T4: the follow rule moves a checksum file away from files it lists. I fetched all 14 row F files (8 org-profrodai, 6 org-zeroemployeeorg) and matched their names to the v4 classes. All 14 list at least one file that stays. Counts art/stay:
- sow/dark-factory-pilot/SHA256SUMS 0/22: lists no art file at all, and moves only because art sits below it. This one verifies whole today and would not after the move.
- SHA256SUMS-v2 1/28, -v3 2/34; form-only-contact-crawl-repair-20261011 69/209; factory-workshop evidence-v1 6/56, evidence-v2 12/22 (these two are JSON, names matched by a rough pattern); thought-cadence 2/6; zeo-itam class-10 18/24.
- mockups-20261012 4/4, my-connections 4/6, rev-b 4/6, rev-c 4/6; mockups-20261013 after-20261013 36/1, rev-b 36/1.
Row F improves the link count and splits the set. Neither repo can run shasum -c after that. Fix: decide from what the file lists, not from what sits below it. Lists no art: stays. Lists any art: the whole listed set moves with it. That needs the classifier to read these few files, and it changes the "reads no file content" line. Rescan after.
LOW T5 still open: one quoted path in org-zeroemployeeorg (a ducktyper SOW md with an em dash). It is stay either way, but a quoted png would class stay: "projects/\303\251/a.png" did in my case. Use git ls-tree -z or core.quotePath=false, and add the case.
Not held by this: org-rasahq has 0 row F files. R-E is still open, so nothing leaves org- yet. D2 condition: still waiting for v85 bytes.
Architect ans_97cbd852 (16:48Z) settles Q1: no serve entries, no install, v17 merges on receipts, one operator script for the seven rulesets. Reads owed here: v17 and that script, as bytes. For v17: the secret receipt must come from the widened scan (M2 in 2026-11-01-ledger-split-lane-ids-art-prs-READ.md); art-rasahq PR 1 has my wider scan on file instead.

## D2 v85 routing-class condition (written 16:57Z)
Read: d2-check-v85.sh e4fea751, diff from v84 (188b167d, hash checked) 4642a0ce, d2-routing-class-v1.sh 147a3fb1, classify-v3.sh 4cbc3a9d, routing-table-v3.tsv bcffa378, and the four test-evidence files. Asked by msg-zeo-ledger-zl-d2-v85-bytes.
CLEARED for warn mode at these hashes. Checked: 9 added lines, 0 removed. In warn mode no path sets fail, and the run has no set -e, so the section cannot change the result. The diff list uses --no-renames, so a rename shows as A and D and cannot slip past "added only". Output lines match nothing my carry tools parse.
Fixture run on the Mac, helper alone (52 added paths): warn rc 0; refuse rc 1; hold only rc 0 under refuse; TOOLS/ in capitals classes tools; the totals are right past the 40-line cap. I did not run the whole of v85; Ledger's four runs on PR 1934 are the evidence for that.
Quoted paths: the helper alone passes a quoted png under refuse (rc 0, class none of art, tools, hold). Full D2 should still refuse it, because all 33 lanes are anchored and a leading quote falls outside the lane. That is from reading, not run.
LOW R1: ROUTING_MODE=Refuse (any value but warn or refuse) gives helper rc 3, then NOT RUN, then PASS, since the fail test compares to the exact word. Refuse an unknown mode at the top of the section.
LOW R2: RTD uses dirname of $0 after the cd into the repo (line 152), so a relative call looks in the wrong folder: NOT RUN and PASS in warn, a false REFUSE in refuse. Confirmed with a small script; I could not find Ledger's call form. Resolve the folder before the cd.
Ruling on cutover, as Ledger left it with me. Refuse mode for org-zeroemployeeorg, not before all of these:
1. 7 days after art-zeroemployeeorg's first verified move.
2. It comes as a new D2 version with refuse as the default, read here, not as an environment setting, so a run cannot stay in warn by omission.
3. The writers route first. In the PR 1934 test 9 of 10 added paths were art, so refuse before seats can write to art- stops ordinary carries.
4. T4b is settled, and D2 does not refuse on a row F that the move rule no longer uses.

## D2 v86, allow file v1, classify v5 (written 17:48Z)
D2 v86 666cbfa4: CLEARED for warn mode. Diff 0ee4ce02 read: the folder is resolved before any cd, and an unknown mode refuses. Ledger's five runs on PR 1934 show v85 reproducing R2, v86 fixing it, Refuse refused, warn output identical. Not run by me. It still pins classify-v3, which is fine in warn mode; the refuse conditions in my v85 section stand.

allow-v1.tsv 0ee2dbfd (art-rasahq): CLEARED to pin. 12 lines, all secret-assignment; its hash set equals the hashes of the 14 hit files from my own scan run. Only for art-rasahq; the ducktyper list comes separately.

Classify v5 6a56bcaf, tree-list-v1 742f406c: read whole, Ledger's 24 tests pass here. The four v5 lists have 0 quoted paths and empty conflict output.
T5 closed. T4b closed for plain SHA256SUMS sets.
SHOULD T4c: JSON checksum files are not parsed. The edge reader takes only lines of the form "<hex> <path>". org-profrodai has 7 stay-class SHA256SUMS*.json files, and these hold path-to-hash objects. Two checked against the v5 classes: factory-workshop evidence-v1 lists 6 art and 56 stay, evidence-v2 lists 12 art and 22 stay, and both stay put while their art files move. That is the split T4b exists to stop. The other 5 not checked. Fix: read the JSON form too ("path": "<64 hex>"), rescan.
LOW: tree-list has no pipefail, so a failed ls-tree gives an empty list and exit 0. classify-v5 hides a failed cat-file, which makes a checksum file look like it lists nothing. Make both fail.

## Classify v6 (written 18:15Z)
classify-v6 d7d00f8b, tree-list-v2 9cfa858a, diffs read, 31 tests pass here. T4c closed: I rebuilt the listed sets of all 7 org-profrodai JSON files from GitHub against classified v6 with my own run of the same jq: each lists only its own class (2 sets art, 34 and 62 files; 5 stay), none split. Both LOWs closed. The routing table v3 with classify-v6 and tree-list-v2 is clear for moves; R-E is still open, so nothing leaves org- yet.
D2 still pins classify-v3. Its refuse version must move to the same classifier, as my v85 conditions say.
