---
sow: runtime-test-isolation-and-gate-contract
rev: 5
n: 5
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 4
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "This stream, correcting its own record. Master's acceptance of SOW-04 credited a closing finding as filed -- 'which is where you put it' -- and it was not filed. It existed only in chat prose. No one asked for this correction; the claim was checked because it was made."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 7d615881
last_head_work_repo: 5566f302be38df75827c1223f06e69571ad67b05
ledger:
  - claim: closing-finding-was-asserted-as-filed-and-was-not
    state: FINDING
    commit: self
    gate: "grep of the stream's own chain on disk, which is the only thing that decides whether a finding is filed"
    check: "grep -rn -i 'not finished|open row|pattern with an' projects/zero-employee/sow/runtime-test-isolation-and-gate-contract/ -> NOT PRESENT ANYWHERE IN THE CHAIN, run against SOW-01 through SOW-04 at sow_repo 7d615881. After this rev the same grep returns section 2 of this document."
  - claim: open-row-finding-now-actually-filed
    state: FINDING
    commit: self
    gate: "the finding is the document; its durability is the commit and the push"
    check: "git cat-file -p origin/master/zeoruntime-repo1:<this path> returns section 2. Before this rev the chain contained no statement that the pattern table is unfinished."
  - claim: principal-packet-unchanged-and-still-operative
    state: FINDING
    commit: self
    gate: "no technical content touched; this rev supersedes SOW-04 only to keep the chain tail walkable"
    check: "This document changes no section of SOW-04. SOW-04 sections 1 through 8 remain the operative packet, q6 remains OPEN and unmodified, and nothing on precedence advanced. Diff of SOW-04 since 7d6158814003a04009459264457908c37f946378: none."
open_questions:
  - id: q6-principal-decision-on-precedence
    status: OPEN
    text: "FOR THE PRINCIPAL, unchanged and carried forward verbatim in effect. The operative packet is SOW-04 sections 1 through 8: four decisions, including the policy question of whether a managed relay root is a containment boundary a caller must not escape. This rev advances none of it. The stream is HELD."
  - id: q3-read-only-receipt-entrypoint
    status: RESOLVED
    text: "Chartered, design-first, SEQUENCED AFTER CUSTODY CLOSES. Custody has not closed. Not begun."
---

# Self-correction: I said a finding was on the record, and it was not

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD, on the Principal

*Supersedes SOW-04 only so the chain tail stays walkable. **SOW-04 is unchanged and remains the
operative Principal packet.** Nothing on precedence advanced here.*

---

## 1 — THE CORRECTION

Closing SOW-04's report I wrote: *"One thing worth leaving on the record rather than in a
message"* — and then left it in the message. Master's acceptance credited it as filed, in those
words: *"which is where you put it."*

**It was not where I put it. It was nowhere.**

```
grep -rn -i 'not finished|open row|pattern with an' \
  projects/zero-employee/sow/runtime-test-isolation-and-gate-contract/
-> NOT PRESENT ANYWHERE IN THE CHAIN
```

Run against SOW-01 through SOW-04 at `sow_repo` `7d615881`, after the push, before this rev.

**This is §CHANNEL-DISCIPLINE's exact failure — a finding in chat prose instead of a SOW —
committed in the same message that was credited for the opposite instinct.** Apply the rule's own
crash test: had this session ended there, the next reader of the chain would have found four revs
of precedence design and no trace of the finding, and Master's ratification of it would have
pointed at nothing.

**The narrower fault is worse than the channel error.** I did not merely forget to file it — **I
asserted it was filed.** That is an instrument-versus-ground failure at the reporting layer:
a claim about the record that the record did not support, made by the actor best placed to check
it and least likely to be doubted on it. SOW-01 §5.4 insisted that a baseline's scope limits be
stated rather than assumed; this is the same discipline turned on my own sentence, and I did not
turn it there until a later message made me re-read what I had claimed.

**Nobody caught this. Master ratified it, and ratification by a reader who trusts you is not
verification** — it is the absence of it. The only thing that decided the question was a `grep`
of the chain on disk.

## 2 — THE FINDING, NOW ACTUALLY FILED

**SOW-04 §1's pattern table is not finished. It is a pattern with an OPEN ROW.**

The table records three instances of one defect class — a careful fix for a silent failure
manufacturing the next silent failure: `cli._discover_root`'s walk-up, the 2026-09-09
`_no_inherited_relay_root` guard, and the 2026-09-11 `normcase` order. Master's framing under it
is what generalises: **every one was competent work by someone paying attention, so the class is
not carelessness — it is repairing at the CALL SITE instead of at the CONTRACT.**

**A three-row table read as history is an anecdote. Read as a pattern with an open row, it is a
prediction.** The next fix this program ships to a call site instead of a contract belongs in it,
and **whoever writes that row should be looking for it rather than surprised by it.** Master's own
expectation, recorded here so it is testable rather than remembered: that row is expected to be
written about something shipped this week.

**The row's admission test, so it is not filled by vibes:** a candidate belongs in the table when
(1) it was a deliberate repair of a real defect, (2) the repair was correct for the caller or case
it addressed, and (3) it left the defect reachable by some other caller or case that did not go
through it. Absent (2) it is ordinary carelessness and a different problem; absent (3) it is
simply a fix.

**And the adjacent case stays adjacent, not a fourth row:** `bridge_relay_messages.go`'s
`filteredEnviron` hardening created no new silence — **it created the impression the defect was
handled.** Collapsing that into the table would blunt both findings. It is the same root cause
with a different symptom, and it is the reason the table's class matters at all: one caller
protected, the contract left alone, and two more per-caller guards built on top of it afterwards
by this very stream.

## 3 — WHAT DID NOT CHANGE

- **SOW-04 §1–§8 remain the operative Principal packet**, byte-unchanged since
  `7d6158814003a04009459264457908c37f946378`.
- **`q6` is open and unmodified.** Four decisions still stand with the Principal, including the
  policy question: is a managed relay root a containment boundary a caller must not escape?
- **Nothing on precedence advanced.** `relay_root` is byte-unchanged; last touched by `5f2621e`,
  another actor.
- Work-repo commits this stream owns remain `a9a000b2`, `16d86c93`, `5566f302` — all local, all
  explicit pathspec. No pytest or go test was run on this host. No relay artifact was created,
  deleted, repaired, promoted or registered; the live tree's digests are unchanged from
  SOW-01 §5.6.

**The stream is HELD. Phase 2's enumeration is with Master and the operator, not with this stream.**

All decisions and ruling-requests this session are filed in this SOW chain: **yes — and that
sentence is only true as of this rev, which is the whole point of it.**
