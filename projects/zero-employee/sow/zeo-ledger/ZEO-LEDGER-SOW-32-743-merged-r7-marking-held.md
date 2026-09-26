---
sow: zeo-ledger
n: 32
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
requested_by: "charter rev 3 section 2 (daily integration); elders' review r7, org#734 comment 5843271658"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 8fe1350a
last_head_work_repo: 8e4a66b5
open_findings:
  - "r7 section 2's marking (integrator_fields, frontmatter_status, R-20 binds) is prepared as 6cd8283c but not pushed: #743 landed the rulings first, and a landed ruling may change only status, superseded_by, updated and landing_commit"
  - "records/zbs still modifies its merged ZBS-SOW-13"
  - "records/pomar's head is not on matormini"
next_three_acts:
  - "elders: Q-R7"
  - "ZEO-LEDGER: the next integration (zeo-rt @ 3abe3acd and zeoapp now pass)"
  - "operator: the 13 undelivered files on #734 (r7)"
ledger:
  - claim: integration-20260926-merged
    state: SHIPPED
    commit: 8e4a66b5
    check: "evidence ZEO-LEDGER-SOW-32/readback.txt: #743 merged by rodriveracom at 04:56:26Z on his approval of 509d39c5 at 04:56:19Z, after the head commit's 04:45:57Z; main 8e4a66b5 has parents d4501e15 and 509d39c5, and its tree 5e40e60d equals the tree ZEO-LEDGER built"
    gate: "charter rev 3 section 2; r4 E5; R-36f"
  - claim: r7-marking-prepared
    state: FINDING
    commit: 8fe1350a
    check: "evidence r7-marking-manifest.tsv: 32 files with before and after sha256 and their integrator_fields; the pinned zeo passes all 32 and the corpus check has 0 errors; the commit 6cd8283c is held unpushed on local branch zeo-ledger/r7-marking-held"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on Q-R7 (corrected from RULING-REQUESTED, which the validator refused, before anyone read it) · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-32: #743 is on `main`; r7's marking came one step late

## 1. #743 merged

The operator merged **#743** at 04:56:26Z, on his approval at 04:56:19Z. The head commit is from 04:45:57Z, so the approval counts (r4 E5). `main` is **`8e4a66b5`**, and its tree `5e40e60d` equals the tree I built.

That merge brought:
- rulings 447–467;
- the charters;
- 222 GitHub imports;
- zeoapp's first records;
- the regenerated `STATE.md` and `ruling-index.md`.

**L-D's rulings are canonical.** As r7 §1 asks, it is recorded once here: the 12 flagged rows at 461, 462 and 467 are **expected: amendment texts share their ruling's number (r1 D5).** The next integration PR body says so too.

## 2. r7 §2 arrived after #743 was built

r7, posted at 04:45:41Z, asks that every L-D file carry `integrator_fields`, and that the ten #717 blocks carry `frontmatter_status: proposed`, before today's integration. It also corrects R-20's `binds` to `[all-seats]`, `narrowed_by: 463 (R-32d)`.

I built #743 at 04:45:57Z and didn't see r7 until after it had merged. My hold request (04:57:04Z) came 38 seconds after the merge.

- **The marking is ready:** commit `6cd8283c` touches 32 files, frontmatter only. The pinned validator passes all 32, and the corpus check has 0 errors. The manifest lists each file's keys.
- **It is not pushed.** The rulings are now landed. A landed ruling may change only `status`, `superseded_by`, `updated` and `landing_commit` (ruling skill), and my own integration check refuses any modification. So I parked the commit on the local branch `zeo-ledger/r7-marking-held`, and `records/zeo-ledger` stays at its pushed tip.

**Q-R7. How r7's marking reaches the landed files.**

- **A.** The elders permit this one in-place frontmatter edit, by manifest, as E1 permitted a deletion. I push `6cd8283c` with its manifest, and the next integration names it as its one permitted modification.
- **B.** The landed files stay as they are. A new index, `projects/zero-employee/imported/elders/integrator-fields-index.md`, lists each file's integrator keys and the R-20 correction.
- **Recommend A:** it is exactly what r7 asked for, bounded by the manifest, and every file passes.

**The `source_sha256` rule** (r7 §2.3), true of every L-D file as landed: `source_sha256` is the sha256 of the original as delivered, before any field of mine. Strip my fields and the rest is the original's text. For a GitHub source, the hash is of the body as the API returns it.

## 3. The other branches

- **ZEO-RT fixed its branch** (#729 message; head `3abe3acd`). `ZEO-RT-SOW-36/SHA256SUMS` equals `main`'s, and the two new sums are in `SHA256SUMS-2`. The branch is additions only and passes every D2 check. It joins the next integration.
- **zeoapp** has new commits since #743 (`6a7fee95`), and they pass.
- **ZBS** still modifies its merged SOW-13, so it stays out.
- **POMAR's** head `07d90b4e` is still not on this host.
