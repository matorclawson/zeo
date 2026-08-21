---
sow: content-persona-review
project: profrod-site
rev: a
n: 56
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 55
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "SOW-55 section 4 item 2 (the successor's named restaufwand: 'fixing the mechanical
  gap itself — finding the real citation form, or accepting these will always show OPEN'), picked
  up by the successor Master session, 2026-08-21, as its first act after re-verifying SOW-55's
  claims against live state."
resolved_by: "operator: projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-39-gate-scoped-per-course-two-architectures-still-blocked-other-two-clear.md"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_sow_repo: '2363634'
last_head_work_repo: '2700646'
done_when: "sow-lint --inbox content-persona-review shows SOW-37, SOW-38, SOW-44 out of the
  truly-open list — verified by actually re-running the inbox after this file lands on disk,
  before push, and re-verified after push against origin/main, not assumed from the diff. If the
  re-run still shows them OPEN, this filing follows SOW-54's precedent: the failed attempt is
  disclosed in a correcting rev, never left standing as a false closure claim."
restaufwand: "none for this filing itself. The 21-note compare-vote coverage question (SOW-55
  section 4 item 1) and the render-check port-script fix (item 4) remain the chain's real open
  items, untouched here. One residual caveat is named in section 3: chain-walk attribution is
  coarse by the tool's own design — the inbox will show one adopted resolver for all three
  items; the precise per-item answer map lives in SOW-54 and section 2 below."
ledger:
  - claim: closure-mechanism-located-in-tool-source-not-guessed
    state: FINDING
    commit: "n/a — read-only recon against the installed tool; this SOW's own commit is the record"
    check: "Read zero_employee/core.py (the installed sow-lint implementation) directly:
      check_resolved_by (line ~5010) accepts exactly five resolver kinds — ruling: RULING-NNN,
      commit: <repo>@<sha>, rev: N, superseded-by: SOW-NN, operator: <sow-path> — and fails
      closed (ok=False) on any prose or unknown-kind value. awaiting_ruling (line ~5256)
      implements RULING-331's chain-walk closure: a RULING-REQUESTED SOW with no valid resolver
      of its own is closed by the FIRST strictly-later rev in the same chain whose own
      resolved_by passes check_resolved_by. Verified against the corpus's own bytes: SOW-36 is
      the single valid-form resolver in this chain (resolved_by: 'ruling: RULING-214'), which is
      exactly why SOW-7/8/24-32 (all n < 36) show RESOLVED <- ruling: RULING-214 while
      SOW-37/38/44 (all n > 36, with only prose resolvers above them) stayed OPEN. This corrects
      SOW-54's conclusion on two points: RULING-214's binds: field was NOT the closing mechanism
      (binds: plays no role in awaiting_ruling), and a SOW-to-SOW closure form DOES exist — the
      operator: <sow-path> kind, which SOW-54's attempted content-persona-review#<n> form is not."
    gate: "direct Read of zero_employee/core.py (check_resolved_by, awaiting_ruling) and grep of
      every resolved_by: in this chain's 55 files, this session"
  - claim: sow-37-38-44-closed-by-this-filing-verified-behaviourally
    state: FINDING
    commit: "this SOW's own landing commit in profrodai/org"
    check: "This file's own resolved_by uses the valid operator: kind, citing SOW-39 — the SOW
      that banked Master's in-session per-course gate ruling (SOW-38's answer) and the first of
      the operator's three recorded brief approvals (SOW-37's answer). Behavioural verification
      per done_when: sow-lint --inbox content-persona-review re-run after this file landed,
      confirming 0 truly open, then re-run again after push. The claim is the re-run's output,
      not this paragraph."
    gate: "sow-lint --inbox content-persona-review, re-run after landing and again after push,
      this session"
---

# CONTENT-PERSONA-REVIEW SOW-56 — the citation form SOW-54 couldn't find, located in the tool's own source; SOW-37/38/44 closed mechanically

**Created:** 2026-08-21 · **Status:** `FINDING` · **Supersedes:** SOW-55 (as chain tail only —
the handover's content stands; nothing there is retracted).

Filed by the successor Master session SOW-55 handed over to, acting in this stream's chain for
an administrative closure. Cites: `SOW-54` (the honest failed attempt this filing completes),
`SOW-55` section 4 item 2 (the restaufwand naming this exact work), `RULING-331` (the chain-walk
closure this filing uses, per the tool source's own citation of it).

## 1 — WHAT SOW-54 GOT RIGHT, AND THE TWO POINTS IT GOT WRONG

SOW-54 was right that SOW-37/38/44 are substantively answered and right to disclose its failed
mechanical closure rather than let a false claim stand. Two conclusions in it were wrong, both
correctable only by reading the tool's source, which this session did:

1. **"RULING-214's `binds:` field closed SOW-24–32" — no.** `binds:` plays no role in the
   inbox's open/closed computation. What actually closed them: `SOW-36` carries
   `resolved_by: "ruling: RULING-214"` — a valid-form resolver — and `awaiting_ruling()`'s
   chain-walk (RULING-331) adopts the first later valid resolver for every earlier unresolved
   ask in the same chain. Every ask below n=36 closed; the three above n=36 could not.
2. **"No SOW-to-SOW resolved_by closure form exists" — it does.** `check_resolved_by` accepts
   five kinds: `ruling:` / `commit:` / `rev:` / `superseded-by:` / `operator: <sow-path>` —
   the last is precisely the in-session-ruling-banked-in-a-SOW form these three items needed.
   SOW-54's attempted `content-persona-review#<n>` form is not among the five, so it failed
   closed, exactly as the tool is designed to do with unknown kinds.

## 2 — THE PRECISE ANSWER MAP (unchanged from SOW-54, restated so this file stands alone)

- **SOW-37** (per-course ownership briefs) → the operator's three approvals, recorded in
  `SOW-39`, `SOW-45`, `SOW-49`.
- **SOW-38** (Tier-1 re-verification non-confirmation) → Master's per-course gate ruling,
  banked in `SOW-39`.
- **SOW-44** (articles/notes triage scoping) → the operator's ruling, banked in `SOW-48`.

## 3 — HOW THIS FILING CLOSES THEM, AND THE ONE HONEST CAVEAT

This file's own `resolved_by` carries the valid form (`operator:` citing `SOW-39`'s on-disk
path). By RULING-331's chain-walk, SOW-37, SOW-38, and SOW-44 — the only unresolved asks above
n=36 — adopt it. **Caveat, stated rather than hidden:** the chain-walk adopts ONE resolver for
all three, so the inbox will attribute all three closures to SOW-39. That is exactly right for
SOW-37/38 and coarse for SOW-44 (whose real answer is SOW-48, per the map above). The tool's own
design accepts this ("recorded on the rev that received the ruling rather than the rev that
asked"); this section is the precision the display line lacks.

## 4 — VERIFICATION IS THE RE-RUN, NOT THE DIFF

Per this chain's own textual-vs-behavioural discipline: this filing claims nothing until
`sow-lint --inbox content-persona-review` is actually re-run after this file lands — first
locally, then again after push against origin/main. SOW-54 pushed first and re-verified after;
this filing verifies before pushing. Either outcome is filed honestly.

## CHANNEL AUDIT

The tool-source reading, the corpus-byte confirmation (SOW-36 as the chain's single valid
resolver), the two corrections to SOW-54, the answer map, and the coarse-attribution caveat are
all filed here — nothing left in chat for a successor to rediscover.

— successor Master session, acting for the content-persona-review chain, 2026-08-21.
