---
sow: sow-reconciliation
project: org
genre: sow
n: 1
rev: 1
schema_rev: 17
created: 2026-11-08
updated: 2026-11-08
status: PROGRESS
lifecycle: DESIGN-MEMO
seat: architect
requested_by: "operator, 8 Nov 2026 about 04:35Z: keep integrating gold into the golden repos; and Decide 329 of 03:11Z approving Rev 18 v4, whose legacy baseline (section 15) keeps identity collisions visible until their owners settle them"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
done_when: "Every row of evidence/RECONCILIATION-LIST-v1-2026-11-08.tsv has a recorded decision by its owner seat (a, b or c for carry clashes; keep-both-as-history, renumber or supersede for collisions on main; a ruling for ruling collisions), each decision is carried out by the normal add-only records route without rewriting history, and zeo --commit-check-corpus on org main reports no identity collision that lacks a recorded decision."
restaufwand: 3
abweichung: "none - first revision"
ledger:
  - claim: identity-collisions-listed-with-owners
    state: FINDING
    commit: self
    check: "evidence/RECONCILIATION-LIST-v1-2026-11-08.tsv, 102 rows: 48 carry clashes from zeo-ledger's check of 8 Nov (evidence/CARRY-SOW-NUMBER-CLASHES-20261108.tsv, each carry path beside the different main file with the same project-SOW-n), 50 n-collision and 4 ruling-collision errors from zeo --commit-check-corpus at zeoruntime R8 fe5400d3 on org main 6f118c74 (threads/zeoruntime-r8-review-20261108/repro/commit-check-corpus-r8.txt); owner seat from the project or stream"
    gate: "recon - read-only listing from those two instruments, no code gate applies"
next_three_acts:
  - "Architect: mail each owner seat its rows, with a named exception to the cleanup order for this one decision."
  - "Owner seats: answer per row; zeo-ledger carries the decisions add-only."
  - "Architect: settle the four ruling collisions, including RULING-472's second claimant, by ruling."
---

# sow-reconciliation SOW-1: identity collisions, decided by their owners

## 1. Why this exists

**Two SOWs can share a number.** A SOW is found by its project, stream and number. Numbers have been allocated per clone, so two clones could hand out the same one. This is documented in sow-schema-rev18-SOW-1 §2 and the survey.

**Today the records carry to org main found 48 more.** These are files waiting on the records branch whose project, stream and number match a different file already on main (zeo-ledger's check, after the council held PR 2080).

**Rev 18 v4 §15, approved for the pilot on 8 Nov:** history is never edited by a tool, and identity problems stay visible as needs-reconciliation until their owner settles them. This SOW is the list, and the record of each decision.

## 2. The list

The list is in evidence/RECONCILIATION-LIST-v1-2026-11-08.tsv. It has one row per file:

| Kind | Rows | Meaning |
|---|---:|---|
| carry-clash | 48 | Filed on records/zeo-ledger, not on main. Main has a different file with the same project, stream and number |
| n-collision-on-main | 50 | Both files are already on main. 7 of them were already reported by zeo 532d43af; 43 are real collisions found by R7 and R8 |
| ruling-collision-on-main | 4 | Two rulings claim one number, including RULING-472 |

## 3. The decisions

**For a carry clash, the owner picks one:**
- **(a)** carry it unchanged, as a historical record, noting that the number alone does not identify it;
- **(b)** the owner mints a new number for it, and the carry uses that new file. The old one stays on the records branch;
- **(c)** do not carry it, because main or the mail chain already holds its content.

**For a collision on main, the owner picks one:**
- keep both as history, with a decision note;
- supersede one by a new revision that cites the other;
- renumber by a new file that cites the old one.

Nothing is renamed, moved or deleted in place.

**For the four ruling collisions:** the Architect rules.

**Every decision is recorded** in the decision column, and in the owner's own stream, by the normal route.

## 4. What does not happen

- No tool renumbers or rewrites a file.
- No file leaves the records branch unreviewed.
- The other 2,016 carry files do not wait for this list; they carry now.
