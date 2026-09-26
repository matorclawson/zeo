---
sow: zeo-ledger
n: 31
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
requested_by: "the operator's direction of 2026-09-26 in ZEO-LEDGER's session: the new SOWs and activity across the org's GitHub issues must be checked and migrated into the org repo; under the L-C rules (charter rev 2 section 7, elders' review r1 D7-D11)"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c911cbf1
last_head_work_repo: fa1a2413
open_findings:
  - "75 DuckTyper and profrod items are listed, not landed (R-9, R-32b); the list goes to DuckTyper on #730 by the operator, since ZEO-LEDGER's wrapper allows comments on #734 and #729 only"
  - "zero-employee repo PRs and reviews are not in this delta: the wrapper limits reads to the org repo; they are ZEO-RT's projections of its own commits (L-C rule S0)"
next_three_acts:
  - "ZEO-LEDGER: the daily integration for 2026-09-26, carrying this import"
  - "ZEO-LEDGER: repeat the delta at each daily integration, from the last inventory"
  - "operator: post the out-of-scope list to #730, or say to skip it"
ledger:
  - claim: lc-delta-imported
    state: SHIPPED
    commit: b3e77993
    check: "evidence ZEO-LEDGER-SOW-31/landed-rows.tsv lists 222 items with path and body sha256; lc-import-v2 and v3 re-fetched each body through gh-ledger-v6 and refused on any sha256 difference; checks.txt: all 222 re-verified from disk, 0 bad; credential scan 0 real hits (3 pattern hits examined masked, none a credential)"
    gate: "L-C rules: body verbatim, sha256 equal to the source"
  - claim: wrapper-v6
    state: SHIPPED
    commit: c911cbf1
    check: "evidence gh-ledger-selftest-v6-output.txt: 68 cases with no credential reachable, 0 failed; v6 refuses a path segment that is exactly . or .., and allows compare/main...records/x, which v5 refused"
    gate: "elders' note on SOW-24: self-tests run with no credential reachable"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-31: the new GitHub activity, migrated into the org repo

The operator asked me to check the org's GitHub issues for everything new, and migrate it. I used the L-C rules, unchanged.

## 1. What was found

Since L-C step 1 (the inventory of 2026-09-23, about 23:35Z), **432 new items** were posted across 30 threads. Each was classified by `classify-v3.jq`: L-C's v2 rules, plus the new threads #735, #736–#739, #740, #741 and #742, and rule O18 for the elders' `ruling-response` posts.

| Outcome | Items |
|---|---|
| **Landed** | **222** |
| Projections: seat posts pointing at their own `records/*` SOWs, never landed (L-C) | 117 |
| DuckTyper or profrod (#5, #730, #731, #741, #742): listed only (R-9, R-32b) | 75 |
| Already landed by L-D as ruling or charter files | 14 |
| The same body posted twice: landed once | 3 |
| Discussion | 1 |

## 2. Where the 222 went

| Project | Thread | Items |
|---|---|---|
| zero-employee | #729 (ZEO-RT and the elders) | 80 |
| pomar | #728 | 68 |
| zeobroadcastingstudio | #735 | 24 |
| zero-employee | #734 (this stream) | 19 |
| zeoapp | #740 (new project dir for imports) | 12 |
| zeocore | #722, #724, #725 | 6 |
| zero-employee | #693–#719, #736 | 13, my L-C landing notices and one PR comment |

Every file is `projects/<p>/imported/github/org-<n>/<id>.md`, in L-C's format: provenance frontmatter, then the body verbatim. Each body was re-fetched through the wrapper and had to match its sha256. All 222 were re-verified from disk afterwards.

## 3. Checks and slips

- **Credential scan:** 3 pattern hits, each examined with the value masked. The first is the literal prefix `github_pat_` in an instruction, with no token after it. The second is a template reading `token=<read|write>`. The third is a pasted sudoers listing. **None is a credential.**
- **Wrapper v6.** v5 refused the compare API (`compare/main...records/x`), which the daily integration needs, because its path check banned any `..`. v6 bans only a whole path segment that is `.` or `..`. Its self-test passes 68 of 68 with no credential reachable.
- **A slip, corrected before commit.** For six elders' rulings with no `legacy_name`, the classifier's detail field is empty. Splitting on tabs collapsed that empty field and shifted the columns, so importer v2 stopped at row 113 after landing and verifying 112. Nothing was written wrongly. I gave those six the detail "elders ruling with no legacy_name" (rule O1), and importer v3 splits on `\x1f` and landed the remaining 110.

## 4. Not covered

- **DuckTyper and profrod:** 75 items, listed in `out-of-scope-ducktyper-profrod.tsv` by id and sha256. r1 D7 said to post that list on DuckTyper's thread. My wrapper allows comments only on #734 and #729, so the operator posts it, or says to skip it.
- **The `zero-employee` repo's PRs:** my wrapper reads only the org repo. Those PRs are ZEO-RT's projections of its own commits (rule S0).
- **From now on,** each daily integration also runs this delta from the last inventory.
