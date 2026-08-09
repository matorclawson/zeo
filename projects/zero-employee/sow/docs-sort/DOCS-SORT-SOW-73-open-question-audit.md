---
sow: docs-sort
project: governance-layer
rev: 73
n: 73
schema_rev: 13
created: 2026-07-18
updated: 2026-07-18
supersedes: 72
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: a1a7f46
last_head_work_repo: a0adda8
issue_first: true
resolved_by: "ruling: RULING-032"
ledger:
  - claim: audited-all-21-board-OPEN-docs-sort-questions-to-bytes
    state: FINDING
    commit: a1a7f46
    check: "Each of the 21 docs-sort SOWs the board renders OPEN (sow-lint --inbox docs-sort) was walked to its resolver on disk, NOT trusted from the board (SOW-23: no board row is proof). Method DS5-AUDIT-243/244/246: per SOW, its own final status, every later docs-sort SOW that cites it + that citer s status, every ruling body that names it, and for the ambiguous five a read of section headers + the fork sentence + any in-file resolution. RESULT: of 21 board-OPEN, only 2 are genuinely awaiting a ruling (SOW-71, SOW-72 - today s). The other 19 are answered by a RULING with a broken requested_by (3), by a SHIPPED implementation the board cannot see (10), by a CLAUDE.md Rev that landed (5), or partially (SOW-48 Ask-1 shipped, Ask-2 deferred). The board over-reports because it sees ONLY ruling-closure-via-exact-requested_by; a question dies four ways and it sees one."
  - claim: the-board-is-blind-to-three-of-four-closure-types
    state: FINDING
    commit: a1a7f46
    check: "A question closes four ways: (1) answered-by-ruling (needs requested_by to resolve - the gate 0.6.0 fixes forward, the closure-map fixes back); (2) answered-by-implementation (the proposed feature shipped - SOW-16/19 linter=sow-lint exists, SOW-22 board=SOW-68 shipped, SOW-46/52/53 arming=SOW-49/55 shipped); (3) answered-by-doctrine (folded into a CLAUDE.md Rev - SOW-14=s15, SOW-20=s6a, SOW-21=Rev9, SOW-27=Rev11, SOW-34=Rev12, SOW-29=Rev12); (4) superseded (SOW-41 partial: migration shipped, issue-per-branch retired). The board sees only type 1. The closure-map (RULING-016 A1) must therefore map a request to a RULING, a COMMIT, or a CLAUDE.md-Rev - not only to a ruling."
---

# DOCS-SORT SOW-73 - FINDING: the 21 board-OPEN questions, walked to bytes. 2 real-open, 19 closed.

The operator asked: 21 is a lot, and some predate our checks - go through all of them, double-check,
and file the REAL open questions. Done. Each walked to its resolver on disk (SOW-23: the board says
WHERE to look, never WHAT is true). Author: DOCS-SORT-5. This is a FINDING (a verified observation),
not a change - its ledger commit is this recon record, not a code landing.

## A. THE DISPOSITION TABLE (all 21, each with the artifact that closed it)

| SOW | asked | disposition | the citable ground |
|---|---|---|---|
| 14 | identity-block required-for-new vs all | ANSWERED-doctrine | CLAUDE.md s15 (identity block, Rev 8) |
| 16 | build a linter | ANSWERED-impl | sow-lint EXISTS (SOW-17 linter-v0-shipped) |
| 19 | linter v1 scope | ANSWERED-impl | sow-lint v0.7.0, keystone+genre+board+inbox |
| 20 | done-means-the-gate | ANSWERED-doctrine | CLAUDE.md s6a (the project gate contract, Rev 9) |
| 21 | rev9 authoring scope | ANSWERED-doctrine | CLAUDE.md Rev 9 (landed) |
| 22 | a per-repo board | ANSWERED-impl | sow-lint --board, SOW-68 shipped, SOW-23 co-signed |
| 26 | schema-evolution (n:, schema_rev:) | ANSWERED-doctrine | CLAUDE.md Rev 11 (n: + schema_rev:) |
| 27 | byte-review Rev 11 | ANSWERED-impl | Rev 11 in canonical (its own check confirms the patch) |
| 29 | governance-self-conformance | ANSWERED-doctrine | CLAUDE.md Rev 12 (self-lint, channel-discipline) |
| 34 | byte-review Rev 12 | ANSWERED-impl | Rev 12 in canonical |
| 41 | repo project-axis structure | ANSWERED-impl | the migration shipped (a0ed539); RULING-016 s5 |
| 46 | b2-arming | ANSWERED-impl | SOW-49 SHIPPED (arming landed) |
| 48 | learnings-diary (Ask 1) + SOUL.md (Ask 2) | PARTIAL | Ask 1: diary built (RULING-004, learnings skill this session). Ask 2 (SOUL.md): DEFERRED-OPEN, research-gated by its own text |
| 52 | ncollision-arming | ANSWERED-impl | SOW-55 SHIPPED |
| 53 | revchain-collision refinement | ANSWERED-impl | SOW-55 SHIPPED (n:/revchain shipped) |
| 56 | postmortem-corpus disposition | ANSWERED-ruling | RULING-004 + SOW-57/58 disposition (REINFORCE ruled) |
| 63 | v2-lint design | ANSWERED-ruling | RULING-016 (broken requested_by -> closure-map) |
| 65 | q5 mutable-field collision | ANSWERED-ruling | RULING-014 (Master A1 named the real requester) |
| 66 | keystone-hole + missing ruling | ANSWERED-ruling | RULING-016 + RULING-012-tombstone |
| 71 | 3 CLAUDE.md deltas | **OPEN** | awaiting Master fold + Sparring co-sign |
| 72 | org-chart board | **OPEN** | awaiting Master ruling + Sparring co-sign |

## B. THE REAL OPEN LIST (what actually needs a ruling)
TWO, both today, both already correctly RULING-REQUESTED with resolvable requested_by:
  - **SOW-71** - the three CLAUDE.md deltas (identity line, roles pointer, routing table).
  - **SOW-72** - the org-chart board (ID scheme, ownership, three zoom levels, + Master #2/#4).
Plus ONE deferred sub-question, NOT blocking, explicitly research-gated by its own author:
  - **SOW-48 Ask 2** - whether SOUL.md is a real artifact distinct from CLAUDE.md. Deferred by
    design (it said so); re-raise only if the diary corpus produces evidence it is needed.

## C. THE FINDING THAT OUTLIVES THIS CLEANUP
The board renders 21 OPEN but 19 are closed, because the board sees ONE closure type (a ruling
whose requested_by exactly names the request) and a question dies FOUR ways: by ruling, by shipped
implementation, by a landed CLAUDE.md Rev, or by supersession. 10 of the 19 closed by IMPLEMENTATION
- a proposal SOW whose feature shipped (the linter, the board, the arming gates) - which no ruling
ever recorded because the shipping WAS the answer. This corrects RULING-016 A1: the closure-map
cannot be request->ruling only. It must map a request to whichever closed it - a RULING-NNN, a
COMMIT (impl), or a CLAUDE.md-Rev (doctrine). Otherwise the impl- and doctrine-answered questions
render OPEN forever even after the closure-map runs.

## D. RECOMMENDATION (for Master, whose closure-map this feeds)
1. The 3 answered-by-ruling (56, 63, 65, 66) get closure-map entries mapping requested_by -> the
   real ruling. Mechanical; the gate 0.6.0 prevents recurrence forward.
2. The 10 answered-by-impl and 6 answered-by-doctrine need a NEW closure-map field: resolved_by
   accepting commit@sha or claude-md-Rev-N, not only a ruling. This is the A1 correction above.
3. SOW-71 and SOW-72 are the only live rulings owed to docs-sort. SOW-48 Ask-2 stays deferred.
The board number drops from 21 to 2 the moment the closure-map lands - not by ruling 19 things,
but by RECORDING where 19 were already answered.

## E. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-73 (FINDING / RECON). All 21 board-OPEN docs-sort questions walked to bytes: 2 real-open
(71, 72), 1 deferred (48 Ask-2), 18 closed with citable ground (table A). The board over-reports
because it sees only ruling-closure; the closure-map (RULING-016 A1) must accept ruling|commit|Rev
as resolver (finding C). sow-lint --inbox <stream> shipped (0.7.0) - the reliable per-stream view.
NEXT for me: layer 2 of the requested_by fix (fold A1 into ruling-authoring-SKILL), then the
closure-map itself once Master rules the resolved_by shape. AWAITING: SOW-71, SOW-72 (Master+Sparring).
Chain 30->73 contiguous, dated, every rev self-linted.

DS5-SOW-73-21-QUESTION-AUDIT-FILE-85
