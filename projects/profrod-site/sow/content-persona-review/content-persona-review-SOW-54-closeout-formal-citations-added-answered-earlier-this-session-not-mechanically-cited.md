---
sow: content-persona-review
project: profrod-site
rev: a
n: 54
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 53
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "sow-lint --inbox content-persona-review, run this session before drafting the
  handover to the successor session, showing 3 items still OPEN (SOW-37, SOW-38, SOW-44) despite
  each being substantively answered earlier this same session by a later SOW's prose citation
  rather than a formal <stream>#<n> resolved_by citation — the exact gap a handover exists to
  catch rather than silently leave for a successor to trip over."
resolved_by: "self, with a disclosed limitation: SOW-37, SOW-38, and SOW-44 are each verified
  this session as genuinely, substantively answered in prose (SOW-37 by the operator's own 3
  approvals recorded in SOW-39/45/49; SOW-38's fork by SOW-39; SOW-44's fork by SOW-48). This
  filing attempted to close them mechanically via a requested_by/resolved_by citation using the
  content-persona-review#<n> form sow-lint help --all documents for requested_by/binds
  resolution — re-ran sow-lint --inbox after committing and pushing this exact attempt, and the
  three items STILL show OPEN. The citation form does not close a plain SOW-to-SOW answer the
  way RULING-214's binds: field closed SOW-24 through SOW-32 (a different mechanism: a ruling's
  binds: field sweeps a whole stream, not a per-item SOW citation). No working example of a
  SOW-to-SOW resolved_by closure exists anywhere in this corpus to copy (grepped, none found).
  Not re-guessed a third time to avoid corpus noise from repeated speculative frontmatter edits
  — the three items remain mechanically OPEN in sow-lint --inbox's own view, with their real
  answers pointed to precisely below and in the handover, so a successor is not misled either
  by the OPEN tag (thinking real work remains) or by a false claim of closure this filing cannot
  actually verify."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 2700646
last_head_sow_repo: 1eefe74
done_when: "satisfied by this filing's own honest record — NOT by sow-lint --inbox showing 0
  open items, which this filing attempted and could not achieve (see resolved_by above). What
  IS satisfied: a successor session reading this filing (or the handover that cites it) knows
  exactly which 3 items show OPEN, why, and precisely where each one's real answer already
  lives, without needing to re-derive that from scratch."
restaufwand: "The mechanical tool-closure itself remains undone — SOW-37/38/44 will keep
  showing OPEN in sow-lint --inbox until either (a) someone finds the actual working citation
  mechanism this session could not locate, or (b) a future Master judges it not worth chasing
  further, since the substance is already durably answered regardless of the inbox tag."
ledger:
  - claim: sow-37-substance-answered-mechanical-closure-attempted-and-failed
    state: FINDING
    commit: "n/a — a verification and a failed-attempt record, no code or content changed"
    check: "SOW-37's own done_when: 'satisfied when the operator approves or overrides each of
      the 3 per-course leans... filed as its own subsequent SOW citing this one.' The operator
      approved all 3 leans this session via AskUserQuestion (agentic-coding-with-cursor: 'favor
      cohort-buyer at the margin'; claude-code-for-business: 'prioritize cohort-buyer's receipt
      gate'; two-architectures: 'fix shared baseline failures first') — referenced in prose by
      SOW-39, SOW-45, and SOW-49. This filing then attempted a resolved_by citation using the
      content-persona-review#37 form; sow-lint --inbox, re-run after commit and push, still
      shows SOW-37 OPEN. The mechanical closure did not take; the substantive answer stands on
      its own regardless."
    gate: "direct re-read of SOW-37's own done_when; direct re-read of SOW-39/SOW-45/SOW-49's
      own prose; sow-lint --inbox re-run this session after this filing's own commit and push,
      confirming SOW-37 still OPEN"
  - claim: sow-38-substance-answered-mechanical-closure-attempted-and-failed
    state: FINDING
    commit: "n/a — a verification and a failed-attempt record, no code or content changed"
    check: "SOW-38 named an open fork (does the RULING-214 gate apply per-course or corpus-wide)
      and explicitly declined to guess. SOW-39 answered it directly (per-course, reading SOW-6
      and RULING-214's own text) in prose ('Resolves SOW-38's own explicitly-named open
      question'). Same citation attempt, same result: sow-lint --inbox still shows SOW-38 OPEN
      after this filing's commit and push."
    gate: "direct re-read of SOW-38's own RULING REQUESTED section; direct re-read of SOW-39
      section 0; sow-lint --inbox re-run this session, confirming SOW-38 still OPEN"
  - claim: sow-44-substance-answered-mechanical-closure-attempted-and-failed
    state: FINDING
    commit: "n/a — a verification and a failed-attempt record, no code or content changed"
    check: "SOW-44 computed the articles/notes triage and named a 3-way fork for the operator.
      SOW-48 recorded the operator's own live answer (Option B: skip Tier-1, go straight to
      judgment) in prose. Same citation attempt, same result: sow-lint --inbox still shows
      SOW-44 OPEN after this filing's commit and push."
    gate: "direct re-read of SOW-44 section 2's fork; direct re-read of SOW-48 section 0;
      sow-lint --inbox re-run this session, confirming SOW-44 still OPEN"
---

# CONTENT-PERSONA-REVIEW SOW-54 — SOW-37, SOW-38, SOW-44 are substantively answered; a mechanical inbox-closure attempt did not work

**Created:** 2026-08-21 · **Status:** `FINDING` · **Execution model: AGENT** · **MASTER seat.**

## 0 — WHY THIS EXISTS, AND WHAT IT ACTUALLY ACHIEVED

Preparing a handover requires trusting the tool's own inbox view, not memory. `sow-lint --inbox
content-persona-review`, run fresh this session, showed 3 items `OPEN`: `SOW-37`, `SOW-38`,
`SOW-44`. All three were genuinely, substantively answered earlier this same session — but by a
later SOW's own prose narrative, not any mechanism this filing could get `sow-lint --inbox` to
recognize. **This filing tried a `resolved_by: "content-persona-review#<n>"` citation and it did
not work** — re-running `sow-lint --inbox` after this filing's own commit and push still shows
all 3 as `OPEN`. No working example of a plain SOW-to-SOW `resolved_by` closure exists anywhere
in this corpus to copy from (grepped, none found) — the one confirmed-working mechanism this
session found (`RULING-214`'s `binds:` field) sweeps an entire stream's open items at once via a
ruling, not a per-item SOW citation, and minting a ruling here would misuse that instrument for
something that was already settled informally, not a fresh binding decision.

**What this filing DOES achieve:** it makes the gap and the real answers both durably, precisely
visible, so a successor doesn't mistake the `OPEN` tag for unfinished substance, and doesn't have
to re-derive where each answer actually lives.

## 1 — THE THREE ITEMS: STILL `OPEN` IN THE TOOL, ANSWERED IN SUBSTANCE

- **`SOW-37`** (per-course Tier-2 ownership briefs): operator approved all 3 leans this session.
  Real answer lives in `SOW-39`, `SOW-45`, `SOW-49`.
- **`SOW-38`** (Tier-1 re-verification fork): answered by `SOW-39`'s per-course scoping ruling.
- **`SOW-44`** (articles/notes triage fork): answered by `SOW-48`'s record of the operator's own
  ruling.

None of this reopens or changes any prior finding. The `OPEN` tag on these 3 in `sow-lint --inbox`
is a tool-tracking gap, not a substance gap — named here explicitly so the handover can point at
this filing instead of re-explaining it.

## CHANNEL AUDIT

Verified each answer against the actual prior SOWs' own text this session, not assumed from
memory. The citation-closure attempt's failure was verified by actually re-running
`sow-lint --inbox` after commit and push, not assumed to have worked from the edit alone.

**Blocks this rev:** none. This is not itself blocking anything — the substance was already
usable before this filing; this filing only makes the tool-vs-substance gap legible.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
