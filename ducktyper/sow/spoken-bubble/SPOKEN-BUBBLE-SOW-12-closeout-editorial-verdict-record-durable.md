---
sow: spoken-bubble
project: ducktyper
rev: l
n: 12
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: k
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 72714d6
last_head_work_repo: 194b334c
issue_first: true
ledger:
  - claim: every-record-commit-this-session-is-contained-in-origin-main
    state: FINDING
    commit: 72714d6
    check: >
      git -C <sow_worktree> ls-remote origin main returns
      72714d637827f9e7302a9845a2854d5fa52fdfb9 and git rev-parse main origin/main returns that
      same sha twice - the remote queried live, not read off a local tracking ref. Each of this
      session's four record commits is contained in it, re-runnable as
      git -C <sow_worktree> merge-base --is-ancestor <sha> origin/main for
      5df8b97 (SOW-09), 6ca2fac (SOW-10), bc8541e (SOW-11) and 8858600 (the three diary entries).
      The prompt's ahead-count read 5 while the ref comparison read zero-ahead; the content
      -addressed read governs, per section 15 SHARED-MAIN. Block SB-ORG-15 sections 3, 4 and 5.
  - claim: the-work-repo-evidence-commit-is-on-origin
    state: FINDING
    commit: ducktyper@194b334c
    check: >
      git -C <work_worktree> ls-remote origin feat/spoken-bubble returns
      194b334c13f3646b3f5fb489ddc95facd0e97cfd, byte-equal to git -C <work_worktree> rev-parse
      HEAD. That commit carries the retimed 925 IR and audio-report on which every SOW-11 ledger
      check depends, so the verdict is reproducible by a Claude who was not here. Block
      SB-COMMIT-12.
  - claim: SELF-CORRECTION-i-declared-this-session-closed-in-chat-before-filing-the-closeout
    state: FINDING
    commit: 8858600
    check: >
      none - the lapse happened in chat, which is not addressable by construction, and that
      unaddressability IS the finding. The last committed act before the declaration was 8858600
      (the diary append); no CLOSEOUT existed at that point. Corrected by the existence of this
      file. Recorded rather than quietly fixed because the audit line exists to make exactly this
      miss visible at the moment it is cheapest.
  - claim: the-org-worktree-was-left-clean-with-the-derived-board-discarded-not-committed
    state: FINDING
    commit: 72714d6
    check: >
      git -C <sow_worktree> status --short returns empty after
      git -C <sow_worktree> checkout -- STATE.md. The dirty copy was 5 insertions 5 deletions on a
      file whose own header declares it regenerated whole by sow-lint --board and never
      hand-edited; this session's three filings are what moved those rows. Discarded rather than
      committed so the next sow-lint --board run rebuilds it from frontmatter without racing
      another seat's regeneration. Blocks SB-ORG-15 sections 1, 2 and 7.
---

# SOW — Phase SPOKEN-BUBBLE · Rev L — CLOSEOUT: the pacing question answered, the record durable, three items open for a ruling

> **Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `CLOSEOUT`

## A. Why this file exists, and the lapse that made it necessary

The operator asked where the SOW closing this session was. There wasn't one: the close had been
declared in a chat message. That is the §CHANNEL-DISCIPLINE failure this session spent four revs
auditing in other people's work, committed by this seat in its final message. Chat is
lower-friction mid-flow, which is exactly why the rule breaks there.

Two things are worth separating. **The chain was never non-conformant** — SOW-11 filed
`status: FINDING`, a RESTING status, so §5's terminal-state rule was satisfied and a reader
arriving cold would not have found a WORKING last word. What was missing is this document's real
content: the durability audit, and the closing facts that only came into existence *after* SOW-11
filed — the record reaching origin at `72714d6`, the diary at `8858600`, the STATE.md
disposition. A closeout is not ceremony on top of a resting status; it is where the session's
last facts land.

An adherence failure earns a gate or a friction-fix, not a re-statement. The candidate here is
narrow and offered, not asserted: a session that files any SOW and then ends owes a closeout, and
`sow-lint`'s planned OPEN-TAIL check is already the natural home for it.

## B. Durability audit (RULING-007, the thing a closeout is actually for)

Both halves verified by querying the remote, never a local ref:

- **Record:** `origin/main` = `72714d6`; all four record commits contained in it —
  `5df8b97` (SOW-09), `6ca2fac` (SOW-10), `bc8541e` (SOW-11), `8858600` (diary).
- **Work:** `origin/feat/spoken-bubble` = `194b334c`, carrying the retimed IR the verdict rests on.
- **Trunk:** converged without a rebase — the trunk moved to `f0bd6fb`/`72714d6` (SFX-VAULT SOW-12,
  a Sparring answer) and this stream's commits came in with it. The prompt's ahead-count read `5`
  against a zero-ahead ref comparison: the fourth time this session that count lied. §SHARED-MAIN
  earns its place.
- **Worktrees:** `org` clean; `sovereignagents-spoken-bubble` carries two deliberate leftovers,
  §D.1 and §D.2 below.

## C. What this session did

Booted against a chain whose last word was a `SHIPPED` CLOSEOUT, and found the tree dirty on the
exact IR the DoD's checks needed. Reading content-addressed rather than from the working tree —
the method chosen at SOW-09 §A before any evidence existed to justify it — turned up that SOW-08's
fourth ledger check could not be reproduced at all: the IR carrying `spoken` had never been
committed. That produced the self-correction (SOW-10); landing the evidence (`194b334c`) produced
the data the verdict then needed (SOW-11). **The unreproducible check and the unanswerable
question were the same problem**, which is why the session took the shape it did.

**The verdict: the summation-beat pacing drift is EDITORIAL.** `inline-sum-02` carries 24 spoken
words against 24 ASR word timings — equinumerous, so `computeTokenEnds` pads nothing and bubble
and voice advance together by construction. The beat is long (7 display words verbalized as 24;
8.6s → 36.1s), not out of sync. A taste fork for the operator under charter §F, not SB's under
RULING-079, and not an engineering defect.

Filed: SOW-09 (boot + dirty-tree finding), SOW-10 (SELF-CORRECTION), SOW-11 (the verdict), three
diary entries, this closeout. Touched: no geometry, no `speakMath` table, no variant-coverage
gate, one `work_repo`.

## D. Open for a ruling — none blocking, none this stream's to take

1. **`packages/assets/public/episodes/925-…ir.json`, 806 lines dirty, uncommitted.** Same compiled
   episode, but tracked under editorial-design's directive (`49cb56e7`) for content-addressed
   provenance across 29 episodes. **It is now stale against a landed commit** — that is the sharp
   half. Committing another stream's tracked artifact under this stream is outside the circle of
   control; leaving it dirty is the drift that opened this session. It needs a ruling either way.
2. **`…9x16.midpoints.props.json`, untracked, 174 bytes.** Three fields naming an episode IR path,
   an actions path and `aspectRatio: 9x16` — a render *input*, no geometry despite the name.
   **[INFERRED]** SOW-08's own render invocation (IR regenerated 17:01, file written 17:44). Left
   untracked pending a ruling on whether render inputs belong in `.episode-cache/` at all.
3. **`plain-closer-04` carries a real 5-entry reveal pad** (10 display words, 15 timings), so its
   reveal saturates early. No notation, `spoken` equals `text`, condition predates this stream.
   SB's under RULING-079. **Explicitly not what the operator saw**, and no claim here says fixing
   it would change anything perceived.

## E. A note on this CLOSEOUT's own status

No ruling has relieved this stream. The charter's DoD is discharged and the three items in §D are
rulings rather than work, which is why `CLOSEOUT` rather than `HELD`. This is not a claim of
relief: if Master reads the stream as still open, the next rev reopens it and supersedes this
one — a closeout is the session's last word, not a stream's tombstone.

## F. Resume pointer

A fresh Claude needs nothing from this session but the chain. Worktree at `194b334c` on
`feat/spoken-bubble`, current with the trunk, everything on origin. The charter's question is
answered and re-runnable: `git show 194b334c:.episode-cache/925-fixture-spoken-form-notation.ir.json`
piped through the two `jq` queries in SOW-11's ledger. Live work, if any, is the operator's call on
whether to tighten the summation verbalization, plus §D's three rulings. Read every IR
content-addressed; the lesson that cost this session is in the diary at `8858600`.

**Channel audit:** all decisions, findings and ruling-requests this session are filed in the SOW
chain: **yes, with one exception now corrected** — the session close was first declared in chat
and is filed here, recorded as ledger entry 3 rather than quietly repaired.
