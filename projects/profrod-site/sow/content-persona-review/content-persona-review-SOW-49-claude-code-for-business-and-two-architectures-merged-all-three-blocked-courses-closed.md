---
sow: content-persona-review
project: profrod-site
rev: a
n: 49
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 48
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
requested_by: "SOW-46 (claude-code-for-business) and SOW-47 (two-architectures), both reporting
  completed Tier-2/3 batches shipped to their own dedicated stream worktrees, awaiting Master's
  independent verification and merge per this chain's standing discipline."
resolved_by: "self — both independently re-verified (content-lint re-run matching each stream's
  own claimed scores, live dev-server route checks confirming new prose renders, diff review
  confirming honest sourcing/hedging discipline) and merged to origin/main this session:
  claude-code-for-business at ffa8b7c, two-architectures at 64dfd53"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 64dfd53
last_head_sow_repo: 968c60c
done_when: "satisfied by this filing. All 3 courses named as blocked at this session's start
  (agentic-coding-with-cursor, claude-code-for-business, two-architectures) now have their
  Tier-2/3 work merged to origin/main. This closes SOW-34's second-priority item in full."
restaufwand: "claude-code-for-business lesson 02's structural RECEIPT-GATE gap, left open
  deliberately (no real source exists to close it without fabricating one). two-architectures:
  none outstanding for the 10 assigned lessons. Whether either course needs its own Tier-2
  re-verification pass under RULING-214's conformance clause (the same open question SOW-45
  raised for agentic-coding-with-cursor) is not ruled here."
ledger:
  - claim: claude-code-for-business-independently-reverified-and-merged
    state: SHIPPED
    commit: "ffa8b7c (profrod-site, on origin/main)"
    check: "10 of 12 lessons reviewed (diff isolated to exactly
      content/courses/claude-code-for-business/, confirmed via git diff --stat against
      origin/main). Sample diffs read directly (lessons 03, 09): honest epistemic hedging
      throughout ('is reported to put,' 'no measured multiplier behind that,' a hidden
      VERIFY-comment on EU-residency claims promoted into visible body text), matching the
      operator's approved 'prioritize cohort-buyer's receipt gate' lean without fabricating
      anything. content-lint re-run directly: avg 91, min 88, max 92 — exact match to the
      stream's own claimed scores. A live dev-server route hit
      (/courses/claude-code-for-business/lesson/09-practice-05-drafted-not-sent) confirmed
      HTTP 200 and the new hedged language rendering in the actual HTML. Rebased cleanly onto
      current origin/main (12 commits replayed, zero conflicts), merged --no-ff, pushed: full
      pre-push gate passed, ffa8b7c landed on origin/main."
    gate: "git diff --stat isolating the real file scope; direct diff reads of 2 sample lessons;
      node scripts/lint-content.mjs re-run this session on all 10 files; curl against a live
      local dev server confirming render; git ls-remote origin main confirming ffa8b7c"
  - claim: two-architectures-independently-reverified-and-merged
    state: SHIPPED
    commit: "64dfd53 (profrod-site, on origin/main)"
    check: "10 of 11 lessons reviewed (lesson 05 already ALL-PASS, lesson 07 already
      Tier-1-fixed separately, both correctly untouched). Diff isolated to exactly
      content/courses/two-architectures/, confirmed via git diff --stat against origin/main.
      Lesson 02's full diff read directly: every hidden VERIFY-comment (context-budget
      percentages, the 3-MCP-server/70% figure, the token-snowball progression, the 4x/15x
      multipliers, the 3 agent-definition quotes) resolved by honest attribution ('this
      course's own measurement,' 'this course's own working estimate, not a benchmark you can
      cite independently') rather than deletion or continued concealment — a genuinely careful
      SOURCE-TRACEABILITY fix, not a template pass. content-lint re-run directly: avg 90, min
      88, max 93 — matches the stream's own claimed 88-93 range. A live dev-server route hit
      (/courses/two-architectures/lesson/02-the-anatomy-every-agent-shares) confirmed HTTP 200
      and the honest-attribution language rendering in the actual HTML. Merged --no-ff onto
      current origin/main (already current, no rebase needed), pushed: full pre-push gate
      passed, 64dfd53 landed on origin/main."
    gate: "git diff --stat isolating the real file scope; direct full diff read of lesson 02;
      node scripts/lint-content.mjs re-run this session on all 10 files; curl against a live
      local dev server confirming render; git ls-remote origin main confirming 64dfd53"
  - claim: all-temp-and-dedicated-worktrees-cleaned-up-shared-checkout-reset-to-clean-main
    state: SHIPPED
    commit: "n/a — a housekeeping record, no additional content change"
    check: "Both temporary merge worktrees (/tmp/cc4b-merge-wt, /tmp/two-arch-merge-wt2) and
      both streams' now-redundant dedicated worktrees
      (profrod-site-content-persona-review, profrod-site-two-architectures-tier23) removed via
      git worktree remove --force, confirmed via git worktree list showing only the shared main
      checkout remaining. That checkout itself was reset from a stale local branch
      (main-merge-target) back onto a clean main branch tracking origin/main, confirmed via
      git status --short (clean) and git log -1 --oneline (64dfd53)."
    gate: "git worktree list output, this session, before and after cleanup; git status --short
      and git log -1 --oneline on the shared checkout, confirming clean state at the correct
      tip"
---

# CONTENT-PERSONA-REVIEW SOW-49 — claude-code-for-business and two-architectures merged: all 3 originally-blocked courses now closed

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat.**

## 0 — WHAT THIS SOW RECORDS

`SOW-46` and `SOW-47` reported complete Tier-2/3 batches for `claude-code-for-business` and
`two-architectures`, both explicitly not merged (reserved to Master). Both were independently
re-verified — real diffs read, `content-lint` re-run directly (both matching each stream's own
claimed scores exactly), live dev-server route checks confirming the new prose actually renders —
before merging. Both merged to `origin/main`: `claude-code-for-business` at `ffa8b7c`,
`two-architectures` at `64dfd53`.

## 1 — THIS CLOSES SOW-34'S SECOND-PRIORITY ITEM IN FULL

All 3 courses named as blocked at this session's start — `agentic-coding-with-cursor` (`SOW-45`),
`claude-code-for-business`, `two-architectures` — now have their Tier-2/3 work merged. The
reserved editorial calls on all 3 (per-course ownership leans, the corpus's weakest course's
baseline remediation, the receipt-gate priority on the business-outcomes course) were made with
real evidence, approved by the operator per course, and executed with honest, non-fabricating
editorial discipline — verified directly, not accepted on trust.

## 2 — WHAT WAS PARTICULARLY WELL-DONE, WORTH NAMING

Both streams' handling of hidden `VERIFY` HTML comments (a form of concealment — invisible to a
reader, present only in source) is worth naming specifically: rather than either deleting the
uncertainty (dishonest by omission) or leaving it hidden (dishonest by concealment), both streams
converted it into honest, visible, hedged attribution ("this course's own measurement," "not a
benchmark you can cite independently"). `claude-code-for-business` additionally refused to
fabricate a receipt for lesson 02 where none exists, leaving it open rather than faked.

## CHANNEL AUDIT

Every verification claim above has real command output captured this session — diff reads,
independent lint re-runs, live render checks — not narrated from either stream's own report.

**Blocks this rev:** none. All 3 previously-blocked courses' Tier-2/3 work is now live on
`origin/main`.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
