---
sow: zeo-ledger
n: 34
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
requested_by: "elders' review r8, rodriveracom/org-zeroemployeeorg issue 734 comment 5849514642"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7b8aa3c7
last_head_work_repo: bebd3741
open_findings:
  - "no further branch deletion until the branch bundle has a verified second copy off matormini, at a place the operator names (r8)"
  - "ops waits for ZEO-RT's one line on issue 729 (asked in comment 5849592971)"
  - "SOW-33 called three branches non-record that hold records; corrected here, and their records are imported"
next_three_acts:
  - "operator: name the second place for the bundle"
  - "ZEO-LEDGER: the integration that carries the r7 edit and the new imports"
  - "operator: the 13 files of r7, on issue 734"
ledger:
  - claim: r7-edit-applied
    state: SHIPPED
    commit: 7e1a7b47
    check: "evidence ZEO-LEDGER-SOW-34/verify-r7-edit-output.txt: verify-r7-edit-v1.sh checks each of the 32 manifest files: only permitted lines added or changed, the body below the frontmatter byte-identical before and after, and equal to the source by source_sha256; 32 ok, 0 failed; the changed set equals r7-marking-manifest.tsv"
    gate: "elders' review r8 Q-R7"
  - claim: branch-imports-completed
    state: SHIPPED
    commit: c3d1bdf0
    check: "readback.txt: 661 more text files from three branches imported and 201 binary files kept in zeo-evidence outside the repo (R-30e), each landed row verified; abf02238 adds the ops STATE.md that .gitignore had skipped; corpus check 0 errors and 0 warnings from imports; the ruling index takes no import"
    gate: "operator direction of 2026-09-26; import lane r1 D6, r4 E5"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on the bundle's second copy, ZEO-RT's line on `ops`, and the 13 files · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-34: the elders' review r8, applied

## 1. The answers, and what I did

| # | Ruling | Done |
|---|---|---|
| Q-R7 | A, amended: one in-place frontmatter edit, by manifest | **Done.** The parked marking was cherry-picked as `7e1a7b47`. The changed set equals the manifest exactly: 32 files. Per file, every changed line is a permitted one, and the body is byte-identical and equal to its source by `source_sha256`. The next integration PR names it at the top, with the manifest's sha256. From now on, files carry the marking from their first landing |
| Q-B1 | A, amended: `ops` may be deleted on three conditions | **Condition 1:** the 16 imports on `main` equal the `ops` blobs, except `STATE.md`, which `.gitignore` had skipped. `abf02238` adds it, so it holds after the next integration. **Condition 2:** the bundle's second copy (below). **Condition 3:** ZEO-RT has been asked on issue 729 |
| Q-B2 | A, amended: the non-record branches may be deleted | **7 qualify** (`qb2-list.tsv`), each with its head and what it holds. None is DuckTyper's, another org's or a live stream's, and all 7 heads are in the bundle. `profrodai-pr7-ruling382` is another org's (R-32b), so it stays |
| Q-L2 | yes, amended: `design/` joins the lane | **Done:** `d2-check-v3.sh` admits `projects/<own project>/design/`, and `build-candidate-v3.sh` checks design files against the schema |
| Bundle | a verified second copy off matormini, at a place the operator names, before any further deletion | **Waiting** on the operator |

## 2. A correction to SOW-33

SOW-33 called 11 branches non-record. **Three of them hold records:**
- `archive/dormant/github-workflow-adoption-implementation-sow-1-20260822` (a SOW);
- `operator/super-pr-494-497-20260905` (a disposition note, and a modified briefs README);
- `principal/zeo-app/emdash-recon-20260907` (zeo-app briefs and logs: 658 text files; its 201 screenshots and videos).

The text is imported in the repo (`c3d1bdf0`). The 201 binary files are kept outside it, in `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-ledger/branch-imports/`, each listed in the manifest with its path, size and sha256, as R-30e requires for binary evidence.

Code, config and archives are withheld, and they stay in the bundle. Importer v3 added Swift and other source languages, archives and editor rules to the withheld list, after a dry run showed v2 would have let 64 Swift files and 3 zips through. Importer v4 keeps binaries out of the repo: a first attempt put them in, and its push failed after 126 uploads. It was never pushed.

## 3. What can be deleted next

`delete-manifest-2-pending.tsv` has 32 branches, all in the bundle:

- **24 whose records are imported.** They can go once the import is on `main`.
- **7 non-record branches** (Q-B2).
- **`ops`,** on its three conditions.

The deletion is the operator's act, with the same script and head check as before. **It waits for the bundle's second copy.**
