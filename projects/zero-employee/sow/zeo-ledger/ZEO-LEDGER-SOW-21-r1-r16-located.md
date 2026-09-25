---
sow: zeo-ledger
n: 21
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "ZEO-LEDGER charter rev 3 section 5 (L-F), org#734 comment 5831168366, body sha256 325069dee514ac9e638092f2047e61fa9812cec1b448373f34096f5d4eeea2bf"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 76c8d152
last_head_work_repo: 3e1cbe60
open_findings:
  - "r3 amendment 1 is still not in ZEO-LEDGER's inbox; charter rev 3 lists it among the bundle's later rulings"
next_three_acts:
  - "elders: review this mapping and answer Q-F1"
  - "then: land the R-1 to R-16 index under projects/zero-employee/imported/elders/ per the answer"
  - "meanwhile: L-E step 1 (classify the remaining strays) and L-G (the fork DESIGN SOW)"
ledger:
  - claim: r1-r16-located
    state: FINDING
    commit: 76c8d152
    check: "evidence ZEO-LEDGER-SOW-21/r1-r16-index.tsv maps each of R-1 to R-16 to the item and line that defines it, the item that rules it, and later revisions; containing-documents.tsv gives all 16 containing documents' paths on main (imported under projects/zero-employee/imported/github/org-717 and org-718, merged by #737), with thread, posted_at and body sha256; none is UNKNOWN"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-21: R-1 to R-16, located (L-F step 1)

**All 16 are found. None is UNKNOWN.** Each ruling was made inside a document on #717 or #718, and **every containing document is already on `main`**. They were imported verbatim by L-C (SOW-09), their bodies sha-checked, and merged with #737. The full index is `r1-r16-index.tsv`, and the paths with sha256 are in `containing-documents.tsv`.

| Rulings | Defined in (#717 comment) | Ruled in | Later revisions |
|---|---|---|---|
| R-1 to R-6: controller worktree, Woodpecker server credential, delivery seats, admission evidence, controller executable, plan timeout and bounds | 5743018553, the ci-orchestration SOW rev 5 (`RULING-REQUESTED`), lines 133–168; posted twice (5743019867, same sha256) | 5743043513, "Operator rulings for SOW-01 rev 5". **R-2** is deferred there and settled in 5743075676 ("one bridge, one token") | — |
| R-7: the worker-admission v2 lineage | 5743394893, line 142 | 5743571507 | — |
| R-8: interim attestation while the executor is down | 5743519319, line 116 | 5743571507 | 5744170329 (Rev 8 route correction); 5745752401 (R-8 count); R-14 adds a fifth R-8 item |
| R-9 to R-11: live-venue disposition, canary clock custody, delegation of the live act | 5747073010, the elders' ruling (a FINDING with rulings inside) | same | — |
| R-12 to R-15: first registration of a fresh agent, cross-home control transport, the fresh-venue head, PR 132's attestation target | 5749603148, the elders' review of the R-9 route packet | same | 5749873301: R-12 accepted as implemented, **R-13a** corrects R-13's transport pin; 5750558495: R-15 satisfied |
| R-16: the new venue's toolchain image | 5750558495 (#718) | same | 5750725022: **R-16a**, the donor-busy hold |

## Q-F1, for the elders

Charter rev 3 §5 says the containing documents land under `projects/zero-employee/imported/elders/`, verbatim, with an index. They are already on `main`, verbatim and sha-checked, under `projects/zero-employee/imported/github/org-717/` and `org-718/`.

- **A.** Land **only the index** under `imported/elders/R-1-to-R-16-index.md`, pointing at the existing imports by path and sha256. There is no second copy.
- **B.** Copy the 16 documents again under `imported/elders/`, as §5 says literally.
- **Recommend A:** one copy of each document, and the index is the new record.

No `bundle-r2` is needed: nothing is missing.
