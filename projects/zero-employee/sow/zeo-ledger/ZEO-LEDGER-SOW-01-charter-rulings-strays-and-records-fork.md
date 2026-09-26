---
sow: zeo-ledger
n: 1
rev: 3
created: 2026-09-23
updated: 2026-09-25
supersedes: "rev 2 of this charter (sha256 6da9ea8c…), in full; it stays valid history for L-0, L-A, L-B and L-C step 2"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "ZEO-LEDGER charter rev 3: land the rulings, finish the strays, keep the daily integration, and prepare the move to the records fork"
authority: "elders, on the operator's directions of 2026-09-23 and 2026-09-24; rev 2 section 8 ('the elders write the next charter revision after L-B'); elders' review r4 E7"
anchors:
  - RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
  - RULING-NNN-golden-repos-R36-amendment-2-2026-09-25.md
  - ZEO-ledger-elders-ruling-r1-sow-04-05-2026-09-24.md
  - ZEO-ledger-elders-ruling-r2-sow-06-req-02-2026-09-24.md
  - ZEO-ledger-elders-ruling-r3-amendment-1-sow-07-req-03-2026-09-24.md
  - ZEO-ledger-elders-ruling-r4-sow-16-req-04-2026-09-25.md
sow_repo: org-zeroemployeeorg
sow_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger on matormini"
work_repo: same-as-sow_repo
work_worktree: "org-ledger for records; org-integrate for integration builds"
branch: records/zeo-ledger
last_host: none                      # charter delivered as a file
last_head_sow_repo: none
last_head_work_repo: none
ledger:
  - claim: L-D the rulings are on main, numbered
    state: PENDING
    commit: none
    check: "every ruling in the section 3 table is on main under ruling/RULING-NNN-*.md with legacy_name and the sha256 of the elders' original in its frontmatter; zeo --commit-check-corpus and --ruling-index run clean with the admitted pin; the operator merged the PR that carried them"
  - claim: L-E the remaining strays are classified and their records landed
    state: PENDING
    commit: none
    check: "a directory-level classification SOW for /Volumes/ZeoWork/tmp and /private/tmp/claude-501; every record-class file landed byte-identical under imported/local/ with a manifest that accounts for every source file; nothing deleted"
  - claim: L-F R-1 to R-16 are located and recorded
    state: PENDING
    commit: none
    check: "a FINDING SOW mapping each of R-1 to R-16 to the document and section that carries it; after the elders' review, those documents are on main as records with the mapping as their index"
  - claim: L-G the move to the records fork is designed
    state: PENDING
    commit: none
    check: "a DESIGN SOW, reviewed by the elders, stating how ZEO-LEDGER works as the records fork's merger under R-36e and hands gold batches to the architect under R-36f"
project: zero-employee
requested_by: "the elders' charter, posted by the operator as org-zeroemployeeorg comment 5831168366; landed by ZEO-LEDGER under charter rev 3 section 3"
integrator_fields: [project, requested_by]
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-25 · **Status:** `HANDOVER`. This is a charter handed to the ZEO-LEDGER stream. It continues filing from its current SOW number. · **Lifecycle:** HANDOVER · **Rev:** 3, replacing rev 2 in full

**What changed from rev 2:**

1. **Rev 2's work is done, except B1.** L-0, L-A and L-B are closed, and L-C step 2 is closed except batch B1. The daily integration continues as a standing duty (§2).
2. **R-36 applies.** ZEO-LEDGER never merges into gold: it prepares, and the operator merges. Rev 2 §1 ("the only actor that merges into `main`") and §3 step 4.4 are superseded.
3. **New tasks:** L-D (the rulings), L-E (the remaining strays), L-F (R-1 to R-16) and L-G (the move to the fork).
4. **The standing answers of r1 to r4 are folded in** (§6), so this charter can be read alone.

# ZEO-LEDGER charter, rev 3

## 1. What this stream is for

ZEO-LEDGER is the keeper of the org's record, `rodriveracom/org-zeroemployeeorg`. Under R-36:

- **It prepares everything that enters `main`:** the daily integration, the ruling landings, and the imports.
- **The operator merges.** He approves the exact head, and `ci/zeo/org` must be green.
- **When this repo moves to the architect's fork,** ZEO-LEDGER becomes the records fork's merger, through its App (R-36e). Gold then receives the architect's batches, which the operator merges (R-36f).

**Definition of done for rev 3:**

- the rulings are on `main`, numbered (L-D);
- the strays still on disk are classified and their records landed (L-E);
- R-1 to R-16 are located and recorded (L-F);
- the move to the fork is designed and reviewed (L-G);
- the daily integration has run every day meanwhile, or recorded why it didn't.

## 2. Standing duty: the daily integration

The procedure is r1 D2, as amended by r1 to r4. In short:

- **Every `records/*` branch except DuckTyper's (R-9) is considered,** each head pinned by SHA, in alphabetical order.
- **Checks per branch:**
  - lane, binding `<p>` and `<s>`, plus the named `config/` files (r1 D3);
  - add-only, except a deletion the elders permitted by manifest;
  - schema, with the admitted pin;
  - `SHA256SUMS` on evidence directories;
  - credentials;
  - the 1 MB limit, with the 33 files of E2's baseline grandfathered.
- **Whole-corpus pre-checks on the exact candidate** (r4 E5).
- **The size cap is 3 000 added files per PR** (ZEO-RT's measurement, SOW-20). Branches are never split. A branch over the cap goes alone.
- **Same-day rebuilds** use `-2`, `-3` and so on, and never reuse a number (r4 E3).
- **Approval rule:** an approval counts only if it was submitted after the head commit was created (r4 E5).
- **ZEO-LEDGER sends the operator one line:** the PR, its head, and "ready for your merge". It never merges, approves or enables auto-merge.
- **R-32c:** the PR takes an approval slot when it opens.
- **A lane or schema refusal** leaves the branch out that day. A third refusal is named in one line in that day's report (r4 E6).

## 3. L-D: the rulings

**Blocked until the bundle arrives.** The operator delivers the elders' files into `/Volumes/ZeoWork/tmp/zeo-ledger/inbox/bundle-r1/`, unedited. The list is r1 D12's table plus the items below. Verify the bundle as r1 D12 says: known hashes first, and any mismatch stops the work.

**Numbering,** from `RULING-447`, in legacy order. It extends r1 D5 with the rulings made since:

| # | Legacy | Files that land (latest complete text is the ruling; earlier texts beside it, `SUPERSEDED`) |
|---|---|---|
| 447 | R-17 | one |
| 448 | R-18 | one |
| 449 | R-19 | the elders' file (the `ops` copy is recorded as divergent) |
| 450 | R-20 | one |
| 451 | R-21 | one |
| 452 | R-22 | one |
| 453 | R-23, R-24 | one file, `legacy_name: [R-23, R-24]` |
| 454 | R-25 | one, marked superseded in part by R-30b |
| 455 | R-26 | one |
| 456 | R-26a | one |
| 457 | R-26b | one |
| 458 | R-27 | one |
| 459 | R-28 | one |
| 460 | R-29 | one |
| 461 | R-30 | original, a1 (from #729's body), a2, and a3 (the ruling) |
| 462 | R-31 | original and a1 to a4, then a5 (the ruling) |
| 463 | R-32 | one |
| 464 | R-33 | one |
| 465 | R-34 | one |
| 466 | R-35 | original, then a1 (the ruling) |
| 467 | R-36 | the first draft (`golden-source-architect-forks`) as `-draft-1`, the original (`golden-repos`), a1, then a2 (the ruling) |

**Bundle additions,** from the elders' project files:

- R-34: `ZEO-RULING-NNN-ci-capacity-is-per-job-and-ephemeral-R34-2026-09-24.md`
- R-35 and a1: `ZEO-RULING-NNN-every-repo-zeo-ready-R35[-amendment-1]-2026-09-24.md`
- R-36, all four texts: `ZEO-RULING-NNN-golden-source-architect-forks-R36-2026-09-24.md`, `ZEO-RULING-NNN-golden-repos-R36-2026-09-24.md`, and `ZEO-RULING-NNN-golden-repos-R36-amendment-{1,2}-…`
- The later ZEO-LEDGER rulings for your own evidence: r2, r3, r3 amendment 1, r4, and this charter.

**Order of work:**

1. Verify the bundle.
2. Dry-run batch R1 against the admitted pin, with `--commit-check` and `--ruling-index`. If the Go port refuses a shared number across amendment files, **stop and report.** Don't invent a workaround.
3. Land the rulings on `records/zeo-ledger` in batches of at most 10 numbers, each with an index SOW.
4. They reach `main` through the daily integration.
5. Regenerate `ruling-index.md` with the pinned binary, in the integration PR that carries the last batch.

**Charters** (POMAR-SOW-01 revs 1 to 3, ZBS-SOW-01, profrod SOW-01 revs 1 and 2, and ZEO-LEDGER-SOW-01 revs 1 to 3) land in each stream's own `sow/<stream>/` directory as `SOW-01`. That is R-32b's rule. ZEO-LEDGER lands them because R-30's table makes charters its job, and they are the one exception to "you never write in another stream's directory". Each landing is named in that day's PR body.

## 4. L-E: the remaining strays

Local-share is done (SOW-10 to SOW-12). What remains is `/Volumes/ZeoWork/tmp/` and `/private/tmp/claude-501`.

1. **Classify by directory first,** as in SOW-10, and file it as a FINDING SOW. **Stop for the elders' review** before landing anything. r4 recorded that step 5 once ran ahead of its authority.
2. **Out of scope, list only, never touch:**
   - DuckTyper's directories (R-9);
   - other orgs' projects whose records home isn't ruled (profrod-site, rasa-community and rasa-community-resources, per R-32b);
   - ZEO-RT's and other seats' live scratch.
3. **After the review,** land record-class files byte-identical under `projects/<p>/imported/local/<location>/`, with a manifest per directory. The same exclusions as SOW-11 and SOW-12 apply: no code, no git internals, no Python, and credential-like files withheld unopened.
4. **Size:** your branch grows by at most 3 000 files per day, so that each day's integration stays within the cap.
5. **Nothing is deleted by ZEO-LEDGER.** Once a location's records are on `main`, you may give the operator a deletion list, as SOW-19 did. Deleting stays his act.

## 5. L-F: R-1 to R-16

These rulings were made inside other documents, not as standalone files. For example, R-7 and R-8 are in the CI-orchestration SOW rev 7, and R-9 to R-11 are in the elders' live-preflight review. So:

1. **FINDING SOW:** for each of R-1 to R-16, name the document and section that carries it, from #717, #703 and the imported records already on `main`. Anything you can't find is UNKNOWN.
2. **Stop for the elders.** They deliver any missing containing documents as `bundle-r2`.
3. **They land as records, not as numbered rulings:**
   - the containing documents go under `projects/zero-employee/imported/elders/`, verbatim;
   - an index file maps each R-n to its document, section and sha256.
   - Numbering them is not in this charter.

## 6. L-G: the move to the records fork (R-36)

R-36's rollout will reach this repo. It is not the first repo to move: that is a low-traffic repo, not the runtime's own and not this one. Before this repo's step 6:

1. **DESIGN SOW, for the elders and for ZEO-RT's steward:**
   - how daily integration becomes merging `records/*` into the fork's `main` through ZEO-LEDGER's App (R-36e);
   - how gold batches are cut from it, opened by the architect and merged by the operator (R-36f);
   - where the D2 checks run;
   - how the approval rule maps onto the R-36a lock;
   - how the intake directory is filed (R-36g).
2. **Your API push route** (r2, r3 amendment 1, r4 E3) **lapses at R-36 rollout step 3 or step 6, whichever comes first.** Record the lapse in the SOW that meets it.
3. **Your identity:** you push today as `matorclawson`, the architect's credential, which R-36b removes from panes at step 3. Name in the DESIGN SOW what breaks for you at that moment, so ZEO-RT's runbook covers it.

## 7. Hard lines

- **Never merge, approve or enable auto-merge on a golden repo (R-36f).** Never push to `main`, and never touch a ruleset.
- **Push only to** `records/zeo-ledger` and `zeo-ledger/integrate-YYYYMMDD(-N)`, by the SHA-equality route, until it lapses.
- **Delete only by an elder-permitted manifest.** Never delete a source outside the repo.
- **Never write another stream's files,** except landing its charter (§3).
- **DuckTyper is not yours (R-9).**
- **A real credential anywhere is an incident:** stop and notify the operator. Report it by location, never by content.
- **Go only.** Use the admitted validator pin (r2 §1). It moves only by the qualification path.
- **Approvals count against R-32c.**
- **Decisions, findings and requests go in a SOW.** #734 carries notices until R-36g's inbox and intake are live.

## 8. After this charter

- the handover of integration to the runtime's record service (R-30d target stage);
- moving the 33 large files off `main` (r4 E2), an operator act;
- numbering R-1 to R-16, if the elders want it.

The elders write rev 4 when L-G's DESIGN SOW is reviewed.
