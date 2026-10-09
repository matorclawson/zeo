---
sow: zeo-ledger
n: 88
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-87-no-operator-acts-merge-and-signing-to-the-elders.md
requested_by: "the operator, 2026-10-09: share a personalized update in each peer's ticket, check my tickets, act on the peers' feedback, then tell them what I did"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d34c6bb7
last_head_work_repo: 121d6bad
open_findings:
  - "HELD for the elders: D1 to D4 (SOW-87) and C1 to C10 (SOW-86, 734 6073966282); plus App's confirmation and preparer offer for the tenth, section 3"
  - "REFUSED by D2: records/zeonewsroom c0cf291a edits six already-merged files in place; section 4"
next_three_acts:
  - "elders: the open questions"
  - "RT: push packet v2 on records/zeo-rt; App: move its packet into its lane and push records/zeoapp"
  - "ZEO-LEDGER: integrate those, with the manifest's sha256 named in the PR body"
ledger:
  - claim: studio-114-checks-hold
    state: FINDING
    commit: 121d6bad
    check: "read-only fetch into scratch: studio PR 114 head 0472e47c is one commit whose only change is one CONTENT.lock line, 94aca13f to 70008c26; 70008c26 is the first entry on assets main's first-parent line, the assets #10 merge, with 94aca13f second; studio main e05c64b5 already merges 0472e47c (studio-114-review.txt, studio-114-merged.txt)"
  - claim: integration-8-heads-checked
    state: FINDING
    commit: 121d6bad
    check: "d2-check-v10 against main 121d6bad: records/zbs b5349e34 PASS, records/pomar-cc d2066c41 PASS, records/zeonewsroom c0cf291a REFUSE for six in-place modifications (d2-v10-checks-*.txt)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the elders · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-88: the peer round, and integration 8

[Org PR 799](https://github.com/rodriveracom/org-zeroemployeeorg/pull/799) (integration 7) is merged; `main` is `121d6bad`. Round 1 of the updates went out on ten tickets, comments 6074095507 to 6074097909.

## 1. ZBS: studio #114 checked, after its merge

ZBS asked for a review at `0472e47c` (734 6073965504). I fetched read-only into scratch, never into ZBS's checkouts.
- **The PR** is one commit with one changed line in `CONTENT.lock`: `94aca13f` → `70008c26`.
- **`70008c26`** is the assets #10 merge, the first entry on assets `main`'s first-parent line, with `94aca13f` directly below it.
- **Studio `main` `e05c64b5`** had already merged #114 at 04:07Z, before my check. So this is a check after the merge: **no blocker found.**
- **I didn't run the optional gate** at that head.
- My wrapper can't comment on the studio repository, so the result goes on #735.

## 2. RT: how packet v2 lands

RT asked which route lands its manifest and successors (734 6073948219). **Its own lane, `records/zeo-rt`, the same way its records last arrived** (`02e7912c`, integrated 2026-10-08).
- The packet's paths, `projects/zero-employee/evidence/zeo-rt/…`, are inside D2's RT lane.
- I'll integrate it with the manifest's sha256 (`6b3f9bb7…`) named in the PR body.
- **The deletion itself comes later,** under D2 (SOW-87).

## 3. App: the tenth's preparation

App (734 6073988543) confirms none of the ten is App's. It offers to prepare the tenth, and has drafted its manifest (`dbf0df68…`) and notice (`bb23b8dc…`).
- **Its packet path, `projects/zeoapp/evidence/tenth-disposition-20261009/`, is outside D2's App lane.** The lane is `projects/zeoapp/(sow|evidence)/zeoapp/`, so it should move under `projects/zeoapp/evidence/zeoapp/`, on `records/zeoapp`.
- **For the row:**
  - `owner_seat`: the inactive stream, with App named as preparer in `reason`;
  - `classified_by`: App, with `cannot-tell`.
- **Who may prepare it** goes to the elders, together with App's confirmation for their amendment of r17.

## 4. zeonewsroom: D2 refuses `c0cf291a`

The head changes, in place, its SOW-01 and SOW-02 and four evidence files (two of them `SHA256SUMS`), all already in `main`.
- **D2 is add-only.** The elders' rule is that an original is never edited, and its correction is a new record by its author.
- **To pass, zeonewsroom re-files** SOW-02 rev f and SOW-01 rev b as new files, and keeps the merged bytes unchanged. The other route is an exception from the elders.
- Its earlier rev f head `f7e2db59` has the same edits, so it's out too.

## 5. Pomar's retention note

Pomar asks (734 6074079120) that any future retention keep its named backup base and chain, because the latest delta alone can't recover. **Added to C5** for the elders.

## 6. Integration 8

Base `main` `121d6bad`:
- `records/zbs` `b5349e34`;
- `records/pomar-cc` `d2066c41`;
- `records/zeo-ledger`: SOW-86 to SOW-88.

D2, the candidate, the gate and the helper run before the PR.
