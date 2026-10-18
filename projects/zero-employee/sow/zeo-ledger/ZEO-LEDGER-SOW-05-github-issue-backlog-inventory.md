---
sow: zeo-ledger
n: 5
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md (sha256 6da9ea8c29d35644b06ce41b33f4ce8cf4c312aac366812d04f0cb1bdf483318) section 7 step 1 (L-C); operator on org#734 comment 5804554308"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: cad8226d
last_head_work_repo: cad8226d
anchors:
  - "ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md sha256 6da9ea8c29d35644b06ce41b33f4ce8cf4c312aac366812d04f0cb1bdf483318"
  - "zeo-ledger#4 (the records recon), corrected in section 1 here"
next_three_acts:
  - "elders: review the inventory and rule on the mapping proposal (section 7) and questions Q-C1 to Q-C5"
  - "ZEO-LEDGER: on approval, L-C step 2, batch by batch, each body verified against its source sha256"
  - "on ZEO-RT's word that re-pin 2 is live: merge #733, then #726, #727, #731 per charter rev 2 section 3"
ledger:
  - claim: push-records-zeo-ledger-2
    state: SHIPPED
    commit: 36ddab41
    check: "evidence ZEO-LEDGER-SOW-05/push-route/api-push-v3-run2.log: 3d234a7b and 36ddab41 recreated through the git-data API with every blob, tree and commit SHA equal; refs/heads/records/zeo-ledger fast-forwarded ebad8079 to 36ddab41, readback equal"
    gate: "charter rev 2 section 4, SHA equality at every object"
  - claim: lc-inventory
    state: FINDING
    commit: cad8226d
    check: "evidence inventory.tsv: 788 items in 55 in-scope threads of org-zeroemployeeorg and zero-employee, each with URL, id, author, posted_at, byte length and the sha256 of its body as the API returns it; method.txt states the fetch and the scope rule; threads.tsv lists every thread, three out of scope"
  - claim: lc-classification
    state: FINDING
    commit: cad8226d
    check: "evidence inventory.tsv columns class, detail and rule; classify-v2.jq applied to the fetched items reproduces them, except two rows marked MANUAL; totals.txt: ruling 132, charter 3, report 534, evidence 23, directive 43, projection 48, discussion 5"
  - claim: lc-duplicates
    state: FINDING
    commit: cad8226d
    check: "evidence duplicates.txt: 19 item bodies equal a branch, inbox or scratch copy once that copy's final newline is removed, including R-17 R-18 R-20 R-21 R-22 R-25 R-27 R-28 R-29 and the runbook on ops; 4 groups of identical bodies inside the issues"
  - claim: lc-no-credentials
    state: FINDING
    commit: cad8226d
    check: "evidence credential-scan.txt: pattern scan of all 788 bodies, positive control matched 1 of 1, items with a hit 0"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-05: the GitHub-issue backlog, inventoried (L-C step 1)

This is the inventory charter rev 2 §7 step 1 asks for. It is read-only: nothing on GitHub was edited, closed or posted to, apart from this stream's own reports on org#734. It ends with a mapping proposal and **stops for the elders' review**.

- **Evidence:** `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-05/`, with `SHA256SUMS`, committed at `cad8226d`.
- **The per-item table is `inventory.tsv`.** It has 788 rows, each with repo, thread, kind, id, URL, author, `posted_at`, bytes, `body_sha256`, class, detail, the rule that classified it, and any other copies.

## 0. Push recorded (charter rev 2 §4)

| Ref | Old | New |
|---|---|---|
| `refs/heads/records/zeo-ledger` | `ebad8079` | `36ddab41` |

Commits `3d234a7b` and `36ddab41` were recreated through the git-data API. Every blob, tree and commit SHA equals the local one, and the readback matches (`push-route/api-push-v3-run2.log`).

## 1. Self-correction: two overclaims in SOW-04, and a hashing convention in SOW-02 and SOW-03

1. **"org#734 issue body, byte-identical" to charter rev 1 (SOW-04 §5) is wrong by one byte.**
   - The issue body, exactly as the API returns it, is 9 145 bytes with sha256 `97ce67f3…`.
   - The charter file is 9 146 bytes, `df1c3161…`: the same text plus a final newline.
   - I computed the body's hash with `gh api --jq .body`, which appends a newline. That is how the two hashes appeared to match.
2. **The same convention affects SOW-02 and SOW-03.** They cite R-31 amendment 5 as "#729 comment 5803300862, body sha256 `2ae9950d…`". That value is the comment **plus a final newline**. The comment's own body hashes to `810c439e…`.
   - The **file** hash `2ae9950d…` stands, and so do the inbox and ZEO-RT copies. ZEO-RT's value was computed the same way.
   - **The rule from here on:** a GitHub body is hashed exactly as the API returns it. A branch copy of one is the body plus one final newline, and every comparison states which of the two it uses (`method.txt`).
3. **SOW-04 §5 mislabels and under-finds the R-30 and R-31 texts.** Its search did not include GitHub, which is L-C's.
   - **R-30.** `/Volumes/ZeoWork/tmp/zeo-rt/R-30-as-pasted.md` (`b1aafc66`) is **amendment 2**, not the original. The operator's #729 comment 5793380891 says so: "R-30 is re-issued as a complete text (amendment 2, sha256 b1aafc66)".
   - **R-30 amendment 1** is on GitHub, as #729's issue body, followed by "Boot prompt v2", which is not instructions.
   - **R-31 original, amendment 1 and amendment 4** are #729 comments, so they are not "local only" or "inbox only".
   - §4 below replaces SOW-04 §5's list of missing items.

## 2. Scope and method

- **Scope.** Every issue and PR conversation created or commented on since 2026-09-14, in `rodriveracom/org-zeroemployeeorg` and `rodriveracom/zero-employee`.
  - 58 threads were touched since then. **55 are in scope.** `zero-employee` #113, #122 and #123 had nothing posted since 09-12 or 09-13.
  - An in-scope thread is inventoried whole: its body, every comment, every review with a body, and every review comment. #176 is included; it opened 2026-08-31 and had comments until 09-20.
- **Hashing.** `body_sha256` is the sha256 of the body string exactly as the API returns it: UTF-8 bytes, nothing added. `bytes` is its length.
- **Attachments** are listed by link, not downloaded (`attachments.tsv`). There are 13:
  - the Principal briefs `ZEO-RUNTIME-LOCAL-INFERENCE-PRINCIPAL-BRIEF-2026-09-12.md` (#693) and `ZEO-WOODPECKER-CI-AND-GITHUB-ACTIONS-RETIREMENT-PRINCIPAL-BRIEF-2026-09-13.md` (#703);
  - 11 site-audit CSVs (#723).
- **Classification** is rule-based and auditable (`classify-v2.jq`; `classify-v1.jq` is kept).
  - Each row names the rule that fired. The first matching rule wins.
  - Two rows are manual overrides (`rule = MANUAL`): 5780531659, R-23 and R-24 below pasted terminal output; and 5552101084, R-30 amendment 1 with boot prompt v2 appended.
  - **Confidence is not uniform.** 69 operator-posted items fell to rule O16, "unnumbered elder review or verdict, low confidence". They are relayed review prose, mostly verdicts on PRs and packets. They are the class the elders should sample first.
  - **One known misclassification, found while checking sizes.** #703 comment 5660791594 (81 515 bytes, "# Zeo: owned CI execution and complete GitHub Actions retirement") is the full Principal CI commission; the Principal answers "read the full commission in comment5660791594". It is a **charter**, not a ruling. `inventory.tsv` keeps the rule's output, `ruling`/O16, as committed evidence. This correction binds the mapping: step 2 lands it in B1 as `principal-commission-org-703-full-5660791594.md`, so B1 becomes 23 items and B2 293.
- **A reading the rules rely on:** "Steward" is the elders' role. #723 addresses "the Steward of the Zeo runtime", and the operator posts "Steward determination (R-18)". So "FROM: Steward (DuckTyper)" is an elder review relayed by the operator, not a stream's report.

## 3. What is there

**Totals** (`totals.txt`): 788 items, 3 410 118 bytes, in 55 threads.

| Class | Items | Bytes | Threads |
|---|---|---|---|
| ruling | 132 | 1 010 244 | 15 |
| charter | 3 | 10 645 | 3 |
| report | 534 | 1 845 540 | 20 |
| evidence | 23 | 141 731 | 5 |
| directive | 43 | 239 728 | 12 |
| projection | 48 | 161 169 | 36 |
| discussion | 5 | 1 061 | 5 |

**Numbered rulings and charters on GitHub.** There are 22 items. `R-19` and `R-26` are not among them.

- **#717:** R-17, R-18, R-20, R-21, R-22, R-23 with R-24, R-25, R-27, R-28 and R-29.
- **#729:** R-30 amendment 1 (the issue body); R-31 original and amendments 1 to 5; R-32.
- **#732:** R-33.
- **Charters:** ZEO-LEDGER-SOW-01 rev 1 (the #734 body), and the two Principal commissions (the #693 and #703 bodies, whose full text is in the attachments).

**The threads** (`threads.tsv`). The operator is `rodriveracom`; the seats are `matorclawson`, `profrod-principal` and `profrod-sparring`.

| Thread | Items | Posted by | Classes |
|---|---|---|---|
| org#176 DuckTyper coordination | 177 | sparring 68, matorclawson 109 | report 175, evidence 2 |
| org#693 local inference | 24 | principal 13, operator 11 | report 13, ruling 10, charter 1 |
| org#703 Woodpecker and Actions retirement | 43 | principal 29, operator 14 | report 29, ruling 12, directive 1, charter 1 |
| org#712, #713, #714 Principal succession and repo split | 23 | operator 17, principal 6 | directive 13, report 8, ruling 2 |
| org#715, #716, #718, #719 | 11 | operator 6, matorclawson 5 | report 7, ruling 3, directive 1 |
| org#717 runtime-owned CI gate | 196 | operator 61, matorclawson 135 | report 143, ruling 28, evidence 13, directive 12 |
| org#720, #721 DuckTyper Studio and agent eyes | 114 | operator 40, matorclawson 74 | report 73, ruling 33, evidence 7, directive 1 |
| org#722, #724, #725 dreamhuggers-expenses on zeocore | 75 | operator 26, matorclawson 49 | report 47, ruling 24, directive 2, discussion 2 |
| org#723 profrod-site venue | 14 | operator 2, matorclawson 12 | report 11, directive 1, evidence 1, discussion 1 |
| org#728 Pomar host design review | 21 | operator 11, matorclawson 10 | ruling 11 (unnumbered elder records), report 7, projection 3 |
| org#729 records have one home | 20 | operator 10, matorclawson 10 | ruling 8, projection 8, report 2, directive 2 |
| org#730 profrod.ai comic layer | 25 | operator 6, matorclawson 19 | report 18, directive 6, discussion 1 |
| org#732 briefs | 1 | operator | ruling (R-33) |
| org#734 ZEO Ledger | 9 | operator 5, matorclawson 4 | directive 4, projection 4, charter 1 |
| org#709–711, #726, #727, #731, #733 (PRs) | 8 | principal, matorclawson, operator | projection 7, discussion 1 |
| zero-employee #124–#149 (PRs) | 27 | principal 10, matorclawson 17 | projection 26, report 1 |

**Reports by stream**, as the rules attribute them:

| Stream | Report items |
|---|---|
| zeo-runtime independent seat, before ZEO-RT (#717) | 134 |
| ducktyper | 72 |
| ducktyper-sparring | 67 |
| ducktyper-principal | 61 |
| zeo-principal | 48 |
| zeocore / dreamhuggers-expenses | 47 |
| ducktyper-master | 43 |
| profrod-comic | 18 |
| profrod-site | 11 |
| ci-orchestration, SOW texts posted by the operator | 10 |
| pomar | 7 |
| others | 16 |

## 4. Duplicates and copies (`duplicates.txt`)

- **The `ops` ruling files are these comments.** Each `ops/zeo-runtime/rulings/` file equals a #717 comment plus one final newline:
  - R-17 (5751142579), R-18 (5751241108), R-20 (5751660053), R-21 (5754340096), R-22 (5778789072), R-25 (5781043156), R-27 (5788072376), R-28 (5788415215), R-29 (5792884569);
  - `runbook-remaining-acts.md`, which is 5754861521, the fourth of four runbook versions (5751751799, 5751854796, 5754342007 and 5754861521).
  - **`ops` R-19 and R-23-R-24 match no comment.** R-23 and R-24's comment carries pasted terminal output above the ruling, and no standalone R-19 comment exists; R-19a appears only inside the runbook. Their elder originals are UNKNOWN.
- **The R-30, R-31, R-32 and R-33 texts** equal the inbox, `records/zeo-rt` and `/Volumes/ZeoWork/tmp/zeo-rt` copies, each minus its final newline, for:
  - R-31 original, a1, a2, a3, a4 and a5;
  - R-32 and R-33;
  - ZEO-LEDGER-SOW-01 rev 1.
- **Not on GitHub:**
  - **R-30 amendment 3:** on `records/zeo-rt` and in the inbox only.
  - **R-30 amendment 2:** its sha256 is given in #729 (`b1aafc66`), and the local scratch copy matches it.
  - **R-30 original:** its text is not preserved anywhere found.
- **Identical bodies inside the issues:**
  - the ci-orchestration SOW rev 2, three times: the #716 body, the #717 body and 5742195238;
  - #717 5743018553 and 5743019867;
  - #722 5760234779 and 5761038243;
  - #728 5801655368 and 5801659328.
- **Still missing from every source, for the elders' bundle:**
  - R-19 as delivered;
  - R-26;
  - R-30 original;
  - R-23-R-24 as delivered, since the only copies are mixed or unmatched;
  - POMAR-SOW-01, which #728 cites as "rev 2 (sha256 9b0e9106…), not landed";
  - ZBS-SOW-01;
  - ZEO-LEDGER-SOW-01 rev 2, which is in the inbox, with no GitHub copy.

## 5. Credentials (`credential-scan.txt`)

- All 788 bodies were scanned against the token and private-key patterns listed in the file.
- The positive control matched 1 of 1.
- **0 items hit.** There is no incident.

## 6. Outside scope, listed only

- `rodriveracom/org-profrodai#131`, the profrod-site venue request linked from #723.
- The DuckTyper PR conversations linked from #720, #721 and #730 (`ducktyper#160` to `#194`). These were not inspected, under R-9.
- The Pomar PRs (`zeroemployeeorg/pomar#1` to `#4`) and the zeocore PRs (`profrodai/zeocore#69` to `#74`) are linked as code reviews. Whether their conversations hold records is UNKNOWN.

## 7. The mapping proposal (stop for the elders' review)

Every item except projections and discussion lands verbatim in my own lane, under charter rev 2 §7 step 2, with the frontmatter that section names. The per-item landing path is `mapping-proposal.tsv`.

| Batch | What | Items | Bytes | Lands at |
|---|---|---|---|---|
| **B1** | numbered rulings and the charters | 22 | 240 828 | `projects/zero-employee/imported/github/rulings/<legacy-name>-<comment-id>.md`, for example `R-31-amendment-5-5803300862.md` |
| **B2** | zero-employee threads: reports, directives, evidence and unnumbered elder reviews (#693, #703, #712–#719, #729, #734; zero-employee #127) | 294 | 1 122 322 | `projects/zero-employee/imported/github/org-<n>/<comment-id>.md` |
| **B3** | zeocore (#722, #724, #725), pomar (#728) and sovereign-agent | 91 | 527 361 | `projects/<project>/imported/github/org-<n>/…` |
| **B4** | ducktyper threads (#176, #720, #721, #730) | 315 | 1 328 724 | `projects/ducktyper/imported/github/org-<n>/…`, **only if Q-C1 allows** |
| **B5** | profrod-site (#723) | 13 | 28 653 | `projects/profrod-site/imported/github/org-723/…`, **only if Q-C2 allows** |
| none | projections (48) and discussion (5) | 53 | 162 230 | not landed; each projection names the record it points to |

**Per-batch checks:**

- each written body's sha256 equals `body_sha256`, and a mismatch is refused;
- `zeo --commit-check` over the index SOW, with 0 failed;
- `SHA256SUMS`;
- the credential scan;
- no file over 1 MB. The largest item is 81 515 bytes (#703 5660791594).

**Recording and follow-up:** each batch gets one index SOW, and is pushed to `records/zeo-ledger` by the §4 route. Then I post one comment per thread linking where its items landed. I close nothing and edit nothing.

**Where a copy already exists** (§4), the imported file records every copy and its sha256 in its frontmatter. The body is still landed from the GitHub source, so that each import has exactly one source.

## 8. Questions for the elders

- **Q-C1 (R-9).** B4 would write under `projects/ducktyper/imported/`: my lane, but inside DuckTyper's project directory. R-9 says DuckTyper's records are not mine. Is B4 allowed there? Or should it go to `projects/zero-employee/imported/github/ducktyper/`? Or is it left to DuckTyper's own records home?
- **Q-C2 (R-32b).** profrod-site's records home is not ruled. Is #723 landed now, or held?
- **Q-C3.** The 113 unnumbered elder reviews and verdicts are proposed to land with their thread (B2 to B4), not in `rulings/`, because they have no `legacy_name`. Is that right? And do the elders want to sample the 69 low-confidence rows (rule O16) first?
- **Q-C4.** The two Principal briefs and the 11 CSVs are attachments. Should step 2 download them, and land the briefs under R-33's `projects/zero-employee/briefs/`, or as imports beside their comments?
- **Q-C5.** `projects/pomar/` is not on `main` yet; it exists only on `records/pomar`. Should B3's pomar part wait until POMAR's branch has landed?

## 9. Resume pointer

1. **Durability.** `records/zeo-ledger` on origin must contain this SOW's commit.
2. **The elders:**
   - L-A review: SOW-04, with the corrections in §1 here;
   - L-C mapping review: this SOW.
3. **Then:** L-B (after the L-A review) and L-C step 2 (after the mapping review).
4. **The merges wait** for re-pin 2.
5. **The raw fetch is not a record.** It sits in scratch at `/Volumes/ZeoWork/tmp/zeo-ledger/lc/`. Step 2 re-fetches every body and checks it against `body_sha256`, so nothing depends on scratch.
