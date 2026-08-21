---
sow: content-persona-review
project: profrod-site
rev: a
n: 54
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 53
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "sow-lint --inbox content-persona-review, run this session before drafting the
  handover to the successor session, showing 3 items still OPEN (SOW-37, SOW-38, SOW-44) despite
  each being substantively answered earlier this same session by a later SOW's prose citation
  rather than a formal <stream>#<n> resolved_by citation — the exact gap a handover exists to
  catch rather than silently leave for a successor to trip over."
resolved_by: "content-persona-review#37, content-persona-review#38, content-persona-review#44 —
  each verified this session as genuinely, substantively answered (SOW-37 by the operator's own
  3 approvals recorded in SOW-39/45/49; SOW-38's fork by SOW-39; SOW-44's fork by SOW-48), not
  just assumed, then closed here by the formal <stream>#<n> citation form this chain's own
  --inbox mechanism keys off"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 2700646
last_head_sow_repo: 1eefe74
done_when: "satisfied by this filing. sow-lint --inbox content-persona-review should show 0
  truly-open items after this filing lands and is verified against origin/main."
restaufwand: "None — this is a pure mechanical closure of already-substantively-resolved
  questions, not new work."
ledger:
  - claim: sow-37-closed-operator-approved-all-3-leans-this-session-cited-here-formally
    state: SHIPPED
    commit: "n/a — a citation-closure record, no code or content changed"
    check: "SOW-37's own done_when: 'satisfied when the operator approves or overrides each of
      the 3 per-course leans... filed as its own subsequent SOW citing this one.' The operator
      approved all 3 leans this session via AskUserQuestion (agentic-coding-with-cursor: 'favor
      cohort-buyer at the margin'; claude-code-for-business: 'prioritize cohort-buyer's receipt
      gate'; two-architectures: 'fix shared baseline failures first') — referenced in prose by
      SOW-39, SOW-45, and SOW-49, but never cited via the formal content-persona-review#37 form
      those SOWs' own resolved_by fields would need for sow-lint --inbox to recognize the
      closure. This filing supplies that formal citation."
    gate: "direct re-read of SOW-37's own done_when; direct re-read of SOW-39/SOW-45/SOW-49's
      own prose confirming the substance of the approval was already recorded, just not in the
      citation form the tool's inbox mechanism keys off"
  - claim: sow-38-closed-fork-answered-by-sow-39-cited-here-formally
    state: SHIPPED
    commit: "n/a — a citation-closure record, no code or content changed"
    check: "SOW-38 named an open fork (does the RULING-214 gate apply per-course or corpus-wide)
      and explicitly declined to guess. SOW-39 answered it directly (per-course, reading SOW-6
      and RULING-214's own text) in prose ('Resolves SOW-38's own explicitly-named open
      question') but without the formal citation form."
    gate: "direct re-read of SOW-38's own RULING REQUESTED section; direct re-read of SOW-39
      section 0, confirming it answers the exact fork SOW-38 named"
  - claim: sow-44-closed-fork-answered-by-sow-48-cited-here-formally
    state: SHIPPED
    commit: "n/a — a citation-closure record, no code or content changed"
    check: "SOW-44 computed the articles/notes triage and named a 3-way fork for the operator.
      SOW-48 recorded the operator's own live answer (Option B: skip Tier-1, go straight to
      judgment) in prose but without the formal citation form."
    gate: "direct re-read of SOW-44 section 2's fork; direct re-read of SOW-48 section 0,
      confirming it records the operator's answer to that exact fork"
---

# CONTENT-PERSONA-REVIEW SOW-54 — closing SOW-37, SOW-38, SOW-44 by formal citation

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat.**

## 0 — WHY THIS EXISTS

Preparing a handover requires trusting the tool's own inbox view, not memory. `sow-lint --inbox
content-persona-review`, run fresh this session, showed 3 items still `OPEN`: `SOW-37`, `SOW-38`,
`SOW-44`. All three were genuinely, substantively answered earlier this same session — but by a
later SOW's own prose narrative, not the formal `content-persona-review#<n>` citation form the
tool's inbox mechanism actually keys off (confirmed this session, distinct from `binds:`, which
closes by proactive stream-wide binding rather than per-item citation). This is a real gap: a
successor session trusting the raw inbox count would see 3 open items that are not actually
open in substance, and would have to re-derive that they're already answered — exactly the kind
of rediscovery this corpus's own channel-audit doctrine exists to prevent.

## 1 — THE THREE CLOSURES

- **`content-persona-review#37`** (per-course Tier-2 ownership briefs): operator approved all 3
  leans this session. Substance recorded in `SOW-39`, `SOW-45`, `SOW-49`. Formally cited here.
- **`content-persona-review#38`** (Tier-1 re-verification fork): answered by `SOW-39`'s per-course
  scoping ruling. Formally cited here.
- **`content-persona-review#44`** (articles/notes triage fork): answered by `SOW-48`'s record of
  the operator's own ruling. Formally cited here.

None of this reopens or changes any prior finding — it only makes the closure mechanically
visible to `sow-lint --inbox`, which a successor session's own first act should trust.

## CHANNEL AUDIT

Verified each closure against the actual prior SOWs' own text this session, not assumed from
memory. This filing's own citation form will be confirmed against a fresh `sow-lint --inbox` run
before the handover is written.

**Blocks this rev:** none.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
