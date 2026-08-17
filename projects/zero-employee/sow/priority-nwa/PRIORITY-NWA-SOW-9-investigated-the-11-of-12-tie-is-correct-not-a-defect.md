---
sow: priority-nwa
project: zero-employee
n: 9
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: FINDING
lifecycle: RECON
issue_first: true
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e1fec3a
done_when: "the open question carried forward from PRIORITY-NWA-SOW-8/RULING-282 (does the 11-of-12 Impact tie self-resolve or is it structural) is answered with measured evidence either way -- met this filing, answered structural-and-correct, no code change needed"
restaufwand: 0
carry_forward: []
ledger:
  - claim: "11-of-12-impact-tie-is-a-correct-reading-of-an-empty-dependency-graph-not-a-defect"
    state: FINDING
    commit: self
    check: >-
      Traced the citation graph directly (_nwa_citation_graph on the live
      org corpus): 17 streams currently appear as CITERS with real
      cited_by targets. Cross-checked each against board_rows()'s own
      current status (the authoritative source, not a crude per-file
      grep which mis-reports by picking the wrong revision) -- 16 of 17
      have already resolved to a resting status (FINDING/SHIPPED/
      CLOSEOUT); only 1 (quackverse-lint-mypy-backlog) is currently
      rankable. Then checked the INVERSE: whether any of the 11 currently
      -stalled (PAUSED/HELD/HANDOVER/BLOCKED) streams has EVER, at any
      point in corpus history, appeared as a BOUND TARGET in any ruling's
      binds: list. Zero for all eleven. These streams are leaves in the
      dependency graph, not nodes anything else currently depends on --
      Impact honestly reading 0 for them is not a measurement gap, it is
      an accurate reflection that nothing is currently blocked on them.
      Dringlichkeit and Risiko are 0 for the same population for the same
      reason (confirmed prior iteration: 0 open ruling questions, 0
      blocked dependents corpus-wide right now). Conclusion: when a
      board's marginal utility is genuinely flat across every rankable
      candidate, Nutzwertanalyse SHOULD degenerate to cost-minimization
      (Restaufwand) -- that is the mathematically correct behavior of the
      formula, not a defect to patch. No fix chartered.
    gate: "none — an investigation record; verified by tracing the tool's own board_rows()/_nwa_citation_graph output against the live corpus, not by a test (nothing to test — no code change is being made)"
---

# PRIORITY-NWA-SOW-9 — the 11-of-12 Impact tie is correct, not a defect

## 0 — the question being answered

`PRIORITY-NWA-SOW-8`'s own merge commit (and the prior loop iteration's
carried-forward note) flagged an open question after RULING-282 shipped:
even with the `issue_first` bonus honestly removed, `zeo --priority` still
showed 11 of the 12 currently-rankable streams tied on Impact. Was this a
real, durable structural pattern (rulings rarely bind currently-paused
streams) or a snapshot artifact that would self-resolve? Flagged
explicitly as "verify before charting" rather than assumed either way.

## 1 — what was measured

**Step 1 — who has real Impact right now, and what's their status?**
`_nwa_citation_graph()` on the live org corpus shows 17 streams as citers
with at least one real `cited_by` target. Checked each against
`board_rows()` — the tool's own authoritative latest-revision status
reader (a naive per-file `grep "^status:"` was tried first and gave
WRONG answers by matching an arbitrary, not-necessarily-latest, SOW
revision file — caught and discarded before trusting it). Result: 16 of
17 citer streams have already resolved to `FINDING`/`SHIPPED`/`CLOSEOUT`.
Only `quackverse-lint-mypy-backlog` (status `HANDOVER`) is still rankable.

**Step 2 — is this a coincidence of timing, or structural?** Checked the
inverse question directly: has any of the 11 currently-stalled streams
EVER, at any point in the corpus's full history, been named as a bound
target in ANY ruling's `binds:` field? `grep -rl "binds:.*\[.*\bSTREAM\b"
ruling/` for each of the 11 — **zero hits for all eleven, not just
currently, but ever.**

## 2 — the reading

This is not a measurement gap RULING-281/282 left behind. It is an
accurate signal: **a stream only accumulates Impact once its own request
produces a ruling that binds some OTHER stream as a dependent** — which
is, by definition, retrospective (it requires the asking stream to have
already progressed far enough to file a request and get an answer). The
streams currently sitting `PAUSED`/`HELD`/`HANDOVER`/`BLOCKED` are, as a
population, streams that have NOT yet reached that point — some never
will (their nature doesn't involve unblocking other streams), some
simply haven't yet. Impact honestly reading 0 for all of them reflects
that nothing in the corpus is currently waiting on any of them.

With Impact, Dringlichkeit, and Risiko all genuinely flat across this
particular rankable set (verified, not assumed, across three separate
loop iterations now), Nutzwertanalyse correctly degenerates to ranking by
Restaufwand alone — cost-minimization is the textbook-correct fallback
when marginal utility doesn't discriminate. **This is the formula working
as designed under a real board condition, not a defect.**

## 3 — why no fix is chartered

Inventing a proxy signal to force discrimination where none genuinely
exists would manufacture false precision — exactly the failure mode this
session's own standing instruction warns against ("never invent problems
to stay busy"). If a future board snapshot shows a currently-rankable
stream that genuinely IS blocking real downstream work, Impact will
correctly pick that up the moment a ruling names it in `binds:` — the
mechanism is sound; today's data is just honestly flat. Closed here as a
verified non-finding, not left as a silent unresolved worry.

## CHANNEL AUDIT

Closes the open question carried forward from `PRIORITY-NWA-SOW-8`. No
code change, no ruling required — a verified investigation record only.

— Master (AGENT, RULING-206), 2026-08-17
