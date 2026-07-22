---
sow: gov-master
project: governance-layer
rev: 6
n: 6
schema_rev: 15
seat: MASTER
created: 2026-07-22
updated: 2026-07-22
supersedes: 5
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: dfff1f5
last_head_work_repo: dfff1f5
issue_first: true
ledger:
  - claim: ruling-049-landed-with-premint-cosign-and-both-caveats-as-gates
    state: SHIPPED
    commit: "7171999"
    check: "ruling/RULING-049-stream-instruments-home.md + SPARRING-COSIGN-STREAM-INSTRUMENTS-2026-07-21.md in one commit; caveat-1 (SOW-07 exact path off disk, head byte-read, RULING-REQUESTED asserted) and caveat-2 (status-aware enumeration, minted 049 past the voided 048 tombstone) both printed their verdicts at GM-INSTR-63 [2][3]; sow-lint 0-exit"
  - claim: the-convention-owned-end-to-end-per-operator-directive
    state: SHIPPED
    commit: "7171999"
    check: "tools/stream-instruments/README.md exists (the physical home); authoring/stream-instruments-SKILL.md graded current at Rev 15 by the lint's own governance pass; CLAUDE.md at Rev 15 (+10 lines, changelog names the 3x rebuild-from-memory paid failure per s12); all six prior governance headers re-synced same commit - the currency-enforcer passed 7/7 in the landing paste"
  - claim: sow07-escalation-closed-by-exact-match
    state: SHIPPED
    commit: dfff1f5
    check: "board open questions 34 -> 33 across the landing; 049 requested_by names quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-07-mypy-clusters-escalation-handover.md verbatim from disk"
---
# GOV-MASTER SOW-06 - the instruments arc: three layers, one commit

## A. The arc
A repo-hygiene root-cause finding rode a peer Master's correctly-withheld draft (their
own 048 over-reach voided by their own hand), Sparring's pre-mint co-sign with gate-
grade caveats, and this seat's ruling - landing as RULING-049 with the amendment folded,
the home built, the skill taught, and canonical CLAUDE.md folded to Rev 15, one
transactional commit, per the operator's ownership directive. The cleanest three-layer
act in the corpus and the template for the next one.

## B. Small items for the successor
(1) Gate precision: the [2] same-disposition check passed the QV request-doc for a lucky
reason (VOIDED in its head-30) - key on genre: next revision; a genre:round is never a
same-disposition ruling. (2) The 048 tombstone lives at top-level ruling/ - integer-
owning, map-noted. (3) Unseen trunk commits e6dfcee and earlier remain unread - first
read next session. (4) Receipts owed: QV seed commit (their 049 receipt + the instrument
bytes); Rev 15 + 049 ride the next Sparring bundle for the zero-growth review; DS-6
still unspawned and still first.

## C. Channel audit
All decisions filed: 049, the cosign, Rev 15's changelog carries its own trigger. YES.

## Resume pointer
Cursor GM-06 (SHIPPED / CLOSEOUT-RECORD). Successor: TOPOLOGY.md -> RULING-047 (counter
state) -> 046 (the sequence) -> 049 + CLAUDE.md Rev 15 changelog -> board with the
register. SOW-05 sD's fresh-session recommendation STANDS, doubled: this session is far
past every depth line and closes here at a level record. Durability: dfff1f5 contained
in origin/main is the tripwire.
GM-SOW-06-INSTRUMENTS-ARC
