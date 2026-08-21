---
sow: content-persona-review
project: profrod-site
rev: a
n: 35
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 34
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "successor Master session, in-session, 2026-08-21, having read SOW-34's handover
  to EOF and verified live disk/git state per its own instruction: asked the operator directly,
  via AskUserQuestion, how to close the two real open items SOW-34 named as this session's
  first two priorities — the unmet SOW-6 Tier-1 re-verification prerequisite (9 escalations,
  SOW-24 through SOW-32, all blocked or partially-blocked on it), and whether Master should draft
  the per-course Tier-2 ownership briefs now or wait on the not-yet-built compare-and-vote tool."
resolved_by: "operator's own live answer, this session, 2026-08-21, to two direct questions,
  recorded verbatim in section 1 below — a real, filed ruling, not an inferred supersession.
  This is the exact discipline SOW-34's own section 5 instructed ('Do not infer supersession
  silently') and the exact failure this corpus's own doctrine names at SOW-16 and this session's
  own 8 escalations: a decision made live and not filed does not exist for any future stream's
  boot sequence."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 9b08b26
last_head_sow_repo: 161fee3
done_when: "satisfied by filing this record. It authorizes two next acts (dispatch the
  re-verification pass; Master drafts the 3 blocked courses' per-course briefs) but does not
  itself complete either — those are separate, subsequent SOWs in this chain."
restaufwand: "The re-verification pass itself (not yet run — see task dispatched this session).
  The 3 per-course Tier-2 ownership briefs for agentic-coding-with-cursor,
  claude-code-for-business, and two-architectures (not yet drafted). The compare-and-vote tool
  (still not built — operator's decision here does not cancel it, only sequences the 3 blocked
  courses' Tier-2 ownership calls ahead of it; the tool remains the operator's stated preferred
  mechanism for Tier-2 tradeoffs going forward per SOW-34 section 4 item 3). The 3 blocked
  courses' actual rewrite work, unstarted. Articles (13) and notes (28), zero rewrite work
  started. The standing org/ isolation gap and render-check port-contention issue, both named
  but not fixed, unchanged from SOW-34."
ledger:
  - claim: operator-ruled-run-the-reverification-pass-for-real
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Asked directly, via AskUserQuestion, with the actual stakes named (SOW-6 requires a
      Tier-1 re-verification persona-review pass before Tier-2/3; it has never run; 8 streams
      independently hit this gap and correctly refused to proceed on 3 fully-blocked courses, 32
      lessons, zero edits made), the operator chose: 'Run the re-verification pass for real' over
      'Rule that your prior proceed instruction already supersedes it.' This closes the exact
      fork SOW-24 through SOW-32 each raised and declined to resolve unilaterally. The
      re-verification pass itself is NOT run by this filing — it is authorized and dispatched as
      a separate task this session, to be filed as its own SOW on completion."
    gate: "operator's own selection, this session, recorded verbatim in section 1 below, via the
      AskUserQuestion tool's structured response"
  - claim: operator-ruled-master-drafts-per-course-briefs-now-not-gated-on-vote-tool
    state: SHIPPED
    commit: "n/a — an operator decision record, no code or content changed"
    check: "Asked directly whether Master should draft the 3 blocked courses' per-course Tier-2
      ownership briefs now, or wait for the compare-and-vote tool and use it to decide instead,
      the operator chose: 'Master drafts per-course briefs first' over waiting on the tool. This
      does not cancel the compare-and-vote tool (SOW-34's own most concrete unstarted
      deliverable, and the operator's explicitly stated preferred mechanism for Tier-2 tradeoffs
      going forward) — it sequences the 3 blocked courses' ownership briefs ahead of the tool's
      build, since 32 lessons across 3 courses are sitting fully blocked and the tool is not a
      SOW-6 precondition for them, brief-drafting is."
    gate: "operator's own selection, this session, recorded verbatim in section 1 below, via the
      AskUserQuestion tool's structured response"
  - claim: sow-7-closed-stale-zeo-itam-signoff-was-filed-and-shipped
    state: SHIPPED
    commit: "n/a — a verification finding closing an open item by citation, no new content edit"
    check: "SOW-7 escalated that a spawn message's claimed live-course sign-off for
      zeo-itam-autumn-2026's 02-first-contact.md and 04-the-harness-at-work.md was not found on
      disk. Verified this session: git log --oneline -- content/courses/zeo-itam-autumn-2026/
      lessons/02-first-contact.md on origin/main (HEAD 9b08b26) shows commit 368d6ae, message
      'Tier-1 hook fix: zeo-itam-autumn-2026 lessons 02, 04 (live-course, sign-off filed
      SOW-12/16)' — the sign-off SOW-7 could not find WAS subsequently filed (as SOW-12 and/or
      SOW-16 in this same chain) and the edit shipped, matching SOW-34 section 2's own merge
      inventory ('zeo-itam-autumn-2026 Tier-1 (2, live course)'). SOW-7's own done_when (option a:
      a SOW lands carrying the sign-off) is satisfied by events already on record before this
      filing; nothing further to do."
    gate: "git log --oneline -- content/courses/zeo-itam-autumn-2026/lessons/02-first-contact.md,
      run this session against origin/main HEAD 9b08b26, showing commit 368d6ae citing SOW-12/16"
  - claim: sow-8-closed-stale-nebius-course-fully-present-no-sibling-worktree-remains
    state: SHIPPED
    commit: "n/a — a verification finding closing an open item by citation, no new content edit"
    check: "SOW-8 escalated that its worktree's branch never had nebius-token-factory-in-production
      authored onto it, and that the needed commit (f287436) existed only on a sibling worktree's
      local, unpushed main branch. Verified this session: git ls-tree -r main --name-only --
      content/courses/nebius-token-factory-in-production/ against origin/main (HEAD 9b08b26)
      shows the full course present, including both target lessons
      (01-what-token-factory-actually-is..., 02-the-cost-latency-decision-framework...). git
      worktree list shows exactly one worktree now (the main profrod-site checkout at 9b08b26) —
      the sibling worktree SOW-8 could not safely merge against no longer exists; its content
      reached origin/main by ordinary means. Matches SOW-34 section 2's merge inventory ('nebius
      lesson 00 real editorial fix... nvidia-nim Tier-2/3 (3)... nebius-token-factory-in-production
      lesson 03... correctly left untouched' — the course is live and current). SOW-8's own
      done_when (option a: f287436's content reaches this worktree's branch by an authorized
      route) is satisfied by events already on record; nothing further to do."
    gate: "git ls-tree -r main --name-only -- content/courses/nebius-token-factory-in-production/,
      and git worktree list, both run this session against the current work_repo checkout"
  - claim: course-briefs-json-confirmed-present-no-regeneration-needed
    state: FINDING
    commit: "n/a — a verification finding, no code or content changed"
    check: "SOW-34 section 4 item 2 flagged that /tmp/course_briefs/{course}.json for the 3
      blocked courses might not survive the session boundary. Verified this session: command ls
      /tmp/course_briefs/ shows all 11 course brief files present, including
      agentic-coding-with-cursor.json, claude-code-for-business.json, and two-architectures.json
      — the 3 needed for the blocked courses. No regeneration is needed before Master drafts the
      per-course ownership briefs (task dispatched this session) or before the re-verification
      pass or eventual Tier-2/3 resumption reads this evidence."
    gate: "command ls /tmp/course_briefs/, run this session, output showing all 11 files
      including the 3 needed"
  - claim: all-11-open-questions-read-oldest-first-before-any-content-touched
    state: SHIPPED
    commit: "n/a — a process claim, no code or content changed"
    check: "sow-lint --inbox content-persona-review, run this session from org/, reported 11
      truly-open items: SOW-7, SOW-8, SOW-24 through SOW-32. All 11 were read in full or (for
      SOW-26 through SOW-30, where the shared finding was already established by SOW-24/25's
      full reads) skimmed for material deltas by a dedicated research subagent this session,
      before any operator question was asked or any content file touched. No lesson, article, or
      note file was opened for writing at any point in this session before this filing."
    gate: "sow-lint --inbox content-persona-review output, this session; direct full reads of
      SOW-34, SOW-6, SOW-7, SOW-8, SOW-24, SOW-25, SOW-31, SOW-32 partial; subagent full reads of
      SOW-26 through SOW-30 with findings relayed and spot-checked; git status --short in
      work_worktree confirming clean tree throughout"
---

# CONTENT-PERSONA-REVIEW SOW-35 — operator closes the SOW-6 gate: re-verification pass authorized for real, Master drafts per-course briefs now; SOW-7 and SOW-8 closed as stale

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT**

## 0 — WHAT THIS SOW RECORDS

This session's Master read `SOW-34` (the handover) to EOF, re-verified its claims against live
disk/git state rather than trusting the filing's own summary, read all 11 truly-open items in
this chain oldest-first (`SOW-7`, `SOW-8`, `SOW-24` through `SOW-32`), and confirmed two of them
(`SOW-7`, `SOW-8`) are now stale — resolved by events already on record — while the other nine
all resolve to a single unmet gate: `SOW-6`'s Tier-1 re-verification precondition. Per this
session's own first-priority instruction ("Decide with the operator how to close the SOW-6
re-verification gap... Do not infer supersession silently"), Master asked the operator directly
rather than guessing. This SOW records the operator's live answer as a durable, corpus-readable
ruling — the same discipline `SOW-6` itself used for the original tier-strategy decision, and the
same discipline `SOW-7`'s own escalation was filed to protect ("a claimed-but-unfiled decision is
not yet a fact a stream can act on").

## 1 — THE OPERATOR'S ANSWER, VERBATIM (VIA STRUCTURED QUESTION, THIS SESSION)

**Question 1** — named the real stakes: `SOW-6` requires a Tier-1 re-verification pass before any
Tier-2/3 work; it has never run; 8 streams independently hit this gap and correctly refused to
proceed on 3 fully-blocked courses (32 lessons, zero edits). Two options offered: run the pass for
real, or rule that the prior "proceed with Tier-2/3" instruction already supersedes it.

**Operator's answer: "Run the re-verification pass for real."**

**Question 2** — named the second `SOW-6` precondition: a per-course Tier-2 ownership brief (which
persona a course's real audience most resembles), operator-approved per course, explicitly not a
blanket rule. None of the 3 blocked courses has one. Two options offered: Master drafts them now,
or wait for the compare-and-vote tool and use it instead.

**Operator's answer: "Master drafts per-course briefs first."**

## 2 — WHAT THIS DECIDES AND WHAT IT DOES NOT

**Decides:** the re-verification pass will actually run (not be declared satisfied by inference);
Master will draft the 3 blocked courses' per-course ownership briefs now, ahead of the
compare-and-vote tool's build, for the operator's approval or override per course, exactly as
`SOW-6` section 4 originally specified.

**Does not decide:** the content of either the re-verification pass's findings or any per-course
brief — both are separate, subsequent acts, dispatched as tasks this session, to be filed as
their own SOWs on completion. Does not cancel the compare-and-vote tool — it remains named
restaufwand and the operator's own stated preferred mechanism for Tier-2 tradeoffs going forward;
this decision only sequences the 3 blocked courses' brief-drafting ahead of the tool's build,
since the tool is not itself a `SOW-6` precondition for unblocking them.

## 3 — SOW-7 AND SOW-8, CLOSED AS STALE (VERIFIED, NOT ASSUMED)

Both were live, real blockers when filed. Both are now moot, per live git state checked this
session rather than trusted from either filing's own text:

- **`SOW-7`** (zeo-itam-autumn-2026 live-course sign-off not found on disk): `git log` on
  `02-first-contact.md` against current `origin/main` (`9b08b26`) shows commit `368d6ae`,
  "Tier-1 hook fix: zeo-itam-autumn-2026 lessons 02, 04 (live-course, sign-off filed SOW-12/16)."
  The sign-off was filed and the edit shipped, matching `SOW-34`'s own merge inventory.
- **`SOW-8`** (nebius worktree lacked the course; needed commit on a sibling worktree's unpushed
  local branch): `git ls-tree` against current `main` shows the full
  `nebius-token-factory-in-production` course present, both target lessons included. `git
  worktree list` shows a single worktree — the sibling worktree `SOW-8` could not safely merge
  against no longer exists; its content reached `origin/main` by ordinary means.

Neither required an operator ruling — both close by direct disk verification, per this corpus's
own "the tool reads disk" doctrine.

## 4 — NEXT ACTS DISPATCHED THIS SESSION (NOT COMPLETED BY THIS FILING)

1. Dispatch a `zeo-stream` agent to run the Tier-1 re-verification persona-review pass (all 3
   blind personas, re-run against the 29 shipped Tier-1 lessons — 27 non-live + 2
   `zeo-itam-autumn-2026` live-course, all confirmed on `main` this session) and file results.
2. Master drafts the 3 per-course Tier-2 ownership briefs (`agentic-coding-with-cursor`,
   `claude-code-for-business`, `two-architectures`) using `/tmp/course_briefs/*.json` — confirmed
   present this session, all 11 files, no regeneration needed — as evidence, for operator
   approval/override per course.

## CHANNEL AUDIT

The operator's two live answers this session are recorded verbatim above, not left in this
session's own transcript. The verification that `SOW-7`/`SOW-8` are stale is backed by real `git
log`/`git ls-tree`/`git worktree list` output, not asserted from either filing's own claims. The
course-briefs survival check is backed by a direct `ls`, not assumed from `SOW-34`'s own
uncertainty about it.

**Blocks this rev:** none — both ledger operator-decision claims and both stale-closure claims are
`SHIPPED`. Next act: the re-verification pass dispatch and the per-course brief drafting, both
already in motion this session, each to be filed as its own SOW in this chain on completion.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
