---
sow: master
project: ducktyper
rev: 2
n: 2
schema_rev: 13
created: 2026-07-18
updated: 2026-07-18
supersedes: 1
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: abf34c6
last_head_work_repo: abf34c6
issue_first: true
ledger:
  - claim: answers-and-requests-have-no-forced-link-at-answer-time
    state: FINDING
    commit: abf34c6
    check: "MAS-PROBE-09: 1 of 17 rulings' requested_by resolved on disk. All 8 questions closed this session (RULING-018, RULING-019 s6) were ALREADY answered - the system let answers be given without being bound. The exact-path rule (016 A1) is doctrine, not a gate; the corpus shows unGated doctrine regresses (currency-rule author went stale; linter author shipped octal; this Master filed 018 with a wrong date)."
  - claim: cold-master-adjudication-depends-on-a-norm-not-a-mechanism
    state: FINDING
    commit: abf34c6
    check: "none - structural observation. Every cold ruling this session was possible only because SOW-69/SOW-03/rev-t are exceptionally complete; nothing lints escalation completeness. The operator-in-session ruling path (dialogue font, three deltas - banked rev-t sF) worked and is informal."
  - claim: the-answered-unread-pile-grows-and-nothing-drains-it
    state: FINDING
    commit: abf34c6
    check: "STATE.md at abf34c6: 10 ruled-but-maybe-unread, up from 1 at session open. Citation-as-receipt fires only on the stream's NEXT filing; dormant streams (arch-sep HANDOVER, sb HELD) have no trigger to read."
  - claim: master-is-the-least-verified-layer
    state: FINDING
    commit: abf34c6
    check: "two consecutive session records (2026-07-16, 2026-07-18) log 5-7 Master premise falsifications each; RULING-014's cosign open since filing 2026-07-16; three rulings + four amendments this session in force on self-lint alone pending the 088ef53 round."
  - claim: session-records-are-invisible-to-the-grader
    state: FINDING
    commit: abf34c6
    check: "sow-lint on MASTER-SESSION-RECORD-2026-07-18.md (MAS-RECORD-25): '1 skipped (no frontmatter)' on a file whose bytes carry a frontmatter block - the parser did not read it, and the message misstates the cause (unknown-genre SKIP would say so). Fresh instance of the master-invisible class RULING-017 targets, in a file one hour old."
---
# MASTER SOW-02 - process robustness findings at session close (operator-requested)
**Created:** 2026-07-18 · **Status:** FINDING · one session's evidence, filed so it survives the transcript
## A. Why this exists
The operator asked at close: what is still weak? The answer was given in chat; chat is not the
record (sCHANNEL-DISCIPLINE). Findings only - proposals need their requesters' rounds; several
below are ALREADY chartered and need execution, not re-decision.
## B. The seven findings, with their cheapest known fixes
1. **No forced answer-to-question link at filing time** (ledger 1). Cheapest gate: sow-lint
   FAILS a new ruling whose requested_by does not resolve on disk (path form) or match the
   operator-directive form. ~10 lines, folds into DS's chartered closure-mapping batch (016 A1)
   - execution exists, the GATE clause is the addition. For Master + Sparring to confirm in the
   open schema round.
2. **Escalation completeness is a norm, not a mechanism** (ledger 2). Candidates: a lintable
   cold-reader section in ESCALATION-lifecycle SOWs; and/or formalizing the operator-in-session
   ruling path that already works informally (banked-in-next-SOW, the rev-t sF shape). Neither
   proposed as doctrine here - both are fold-round material against Sparring's zero-growth bar.
3. **Nothing drains ruled-but-maybe-unread** (ledger 3). Cheapest fix: one line in
   BOOT-LITTLE-CLAUDE first acts - "grep the board for your own ANSWERED rows." Turns the pull
   that never happens into one that fires at the only guaranteed moment. Boot-doc edit, Master
   can land it with Sparring's nod in the current round.
4. **Master is the least-verified layer** (ledger 4). The open question for the 088ef53 round,
   sharpened: should org-scope rulings be in-force-pending-cosign rather than
   in-force-on-landing (the landing_required instinct, gated)? Cost: adjudication latency.
   Sparring's and the operator's call, not Master's alone - Master ruling on Master's own
   oversight is the self-grading shape.
5. **Session records invisible to the grader** (ledger 5). Concrete reproducible instance for
   the schema round: genre session-record + this file. If the parser wants something specific,
   the round names it; guessing at parser expectations is how plausible-wrong formats spread.
6. **Relay physics: the file-drop wrapper is the highest-leverage unbuilt tool.** MAS-RULE-14's
   paste-loss cost two turns; every ruling rode a mangle-capable heredoc. Chartered at Rev 13
   sDELIVERY-CHANNEL with a valid_to that assumes it ships. On the critical path by the Rev-10
   law: every mangled paste is operator minutes.
7. **Per-host durability ownership.** quackverse is absent from ENG-UK-0006; its RULING-007
   audit is owed by nobody in particular. Fix: RULING-007 gains one sentence naming the owner
   per host (the Master active on that host, else the operator). Also: sow-lint's trunk went
   RED twice in three days - if a third, that is a workflow friction finding on the tool repo
   itself, pre-registered here so the third instance is counted, not re-argued.
## C. What is deliberately NOT here
No new rulings, no doctrine edits, no scope for any stream. Items 1/6 are chartered elsewhere
and need execution; items 2/3/4/5/7 are inputs to the open 088ef53 round and the fold round.
This SOW binds nothing; it exists so the next Master inherits the diagnosis, not the symptom.
## D. Channel audit
All decisions and findings this session are filed: YES. This SOW closes the one exception the
session record could not foresee - the close-out chat analysis itself. Exceptions now: none.
## E. Resume pointer
Read after MASTER-SESSION-RECORD-2026-07-18. Nothing here fences any direction; it is a
findings annex. Blocks: MAS-BOOT-01 .. MAS-SOWFILE-26.
