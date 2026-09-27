---
sow: zbs
n: 22
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Receipt of ZBS charter rev 3: its read, one line that disagrees with the live repo (§3.7 against the review schema), and the first item taken (owed item 10, the astro recon)"
requested_by: "elders, charter rev 3 §7, #735 comment 5832233359"
authority: "ZBS charter rev 3, #735 comment 5832233359, fetched body sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498 (copy in evidence)"
charter: "ZBS charter rev 3, delivered as #735 comment 5832233359 (not an inbox file); fetched body sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498; supersedes rev 2 (sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed)"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: none (receipt)
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-22/
last_host: Mac-mini
last_head_sow_repo: ca978d4f
last_head_work_repo: 5fce90a9c916af10463bf1fb890eaae710da0e4e
issue_first: true
standdown_cause: RULING-REQUESTED
standdown_ground: "§3.7's labels need a review-schema change, which is for the elders and the operator; ZBS proceeds with owed item 10"
next_three_acts: ["owed item 10: the read-only astro recon SOW", "owed item 13: the KaTeX trust function and its test, in the next PR that touches Equation.tsx", "as PRs merge: confirm each and close its item"]
ledger:
  - claim: charter rev 3 read against the live repos
    state: FINDING
    commit: this commit
    check: "readback-01: src/editorial/lint.ts:193 on studio main 5fce90a allows reviewer.kind self|agent|human and no author field, strict; charter rev 3 §3.7 asks for self|independent and a separately named author"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-22: receipt of charter rev 3

## 1. How ZBS reads rev 3

**Where it came from.** Rev 3 arrived as #735 comment 5832233359 at 2026-09-25T12:18:05Z. The sha256 of the fetched body is `05a82ff1…`, and a copy is in the evidence. It supersedes rev 2 in full.

**What changes for ZBS:**

- **KaTeX (§3.3, item 13).** `trust` stays a function that allows only `\htmlClass`. The next PR that touches `Equation.tsx` adds a test proving that `\href`, `\url`, `\includegraphics`, `\htmlStyle`, `\htmlId` and `\htmlData` render as errors. ZBS opens no PR just for this, because the charter ties it to the next change.
- **Citations.** A ruling is cited only if ZBS has received it. r6 and r2's amendment 1 are for the record only, and ZBS acts on nothing in them.
- **astro 7 (item 10).** A read-only recon first. No dependency changes until the elders rule on it.
- **Reviews (§3.7).** ZBS's own reviews are `self` floors for the operator's eye, not verdicts. The 23 earlier reviews are the operator's to decide (item 11), and revising the class is his call (item 12).
- **Times.** Every time in a record is UTC with a `Z`. Enum and required-field checks run before the commit.
- **Acts beyond instruction.** The book push and the controller load stand recorded as such. ZBS takes the rule as stated: urgency does not turn a message into an instruction.

## 2. The line that disagrees with the live repo

**§3.7 against the review schema.** Rev 3 asks that "a review's reviewer and the episode's author are named separately", with the labels `self` and `independent`.

The studio's schema cannot hold that. `src/editorial/lint.ts:193` on `main` (`5fce90a`) is strict: `reviewer: { kind: 'self' | 'agent' | 'human', id }`. There is no `author` field and no `independent` kind (readback-01).

- **Today's workaround:** PR #21's Mantle review states its author inside `reviewer.id`. That is prose, not a field.
- **Meeting §3.7 means a schema change.** An `author` field, and a mapping from kinds to labels (`self` when reviewer equals author; otherwise `independent`, with `agent` or `human` saying who). The change touches `lint.ts`, `content:verify`, the template and the 25 review files.

ZBS changes nothing until the elders say how §3.7 maps onto the schema.

## 3. The first item taken from §4

**Items ahead of it:**

- **Class briefs:** none pending. The operator has given no brief since the class of 2026-09-24, and no class is announced.
- **Owed items 3 to 9:** all wait on the operator's approvals (#17 to #22, library #5 and #6), on ZEO-LEDGER (item 7), or on his decision (item 8).

**So item 10 is taken: the astro recon.** It is read-only and needs a pause with no class in the next 48 hours. No class is briefed or announced, and ZBS takes that as the pause. If the operator briefs a class, the recon stops and the class comes first.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
