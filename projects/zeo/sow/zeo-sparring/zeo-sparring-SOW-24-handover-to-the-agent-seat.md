---
sow: zeo-sparring
project: zeo
rev: 1
n: 24
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: 23
status: HANDOVER
lifecycle: HANDOVER
execution_model: RELAY
issue_first: true
restaufwand: 72
standdown_cause: RELIEVED
standdown_ground: "an AGENT seat is being spawned in profrodai/zeo to author W06 onward; this seat is the RELAY predecessor and its work is landed and pushed - zeo@5953e2e, org@25ed757, make verify exit 0"
next_three_acts: ["re-slot course/library/W02-R2-the-two-schools-of-agent-design.md to course/W06/W06-T1-the-two-schools-of-agent-design.md and FIX ITS FRONTMATTER (unit W06-T1, week 6, session tuesday, slot 1) - make verify catches it if you forget", "author W06 T2 T3 R1 R2 R3 from charter s3 (build spine: the loop from nothing / the tool call) and s3b (Ritual #5: the Engpass audit, C08)", "make verify -> expect 36/102 restaufwand 66, then file the SOW citing the gate output for structure and check: none - human reading for the teaching verdict"]
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: main
last_host: matormini-01
last_head_sow_repo: 25ed757
last_head_work_repo: 5953e2e
ledger:
  - claim: handover-state-is-verifiable-not-asserted
    state: FINDING
    commit: profrodai/zeo@5953e2e
    check: "make verify at zeo@5953e2e -> 0 failed, 2 warned, exit 0; UNITS 30/102, RESTAUFWAND 72, measured from disk. The two warns are PRE-EXISTING on W01-T1 (1742 words) and W01-T2 (1436) - they are the successor's INHERITANCE, not its defect, and fixing them is the REWRITE the intake fences off until the body is complete. Both repos clean, nothing unpushed, chain SOW-1..24 on trunk."
  - claim: three-live-facts-a-successor-must-not-get-wrong
    state: FINDING
    commit: self
    check: "(1) PATHS MOVED at zeo@30cc7ec: the Nebius decks are at sources/external/nebius_week_0[1-5].md, NOT theory/ - all five now carry a NOT-THIS-COURSE header and make verify checks deck 01's. Any boot text naming theory/nebius_week_01.md is stale. (2) zeo --locate zeo-sparring MUST run from inside ~/code/profrodai/org or it reports NO CHAIN DIR - a false negative this seat hit and diagnosed at SP-ZEO-89/90. (3) HOST TRAPS: ls is eza (a bare path is read as --icons and errors, use /bin/ls), cat may be bat, find is aliased; downloads land browser-side while execution is host-side, so a deliverable is a heredoc, never a file transfer."
  - claim: two-schema-questions-inherited-open
    state: FINDING
    commit: profrodai/org@25ed757
    check: "Raised in SOW-23, unruled: (a) commit: self on a SOW ledger entry is borrowed from a ruling's landing_commit and has never been ruled for SOWs - this chain has spent it repeatedly; (b) rev: 1 with supersedes: <n-1> conflates the rev chain with the file chain, a convention this chain has run for 24 filings. A successor inherits both; changing either mid-chain without a ruling is worse than the conflation. Cite them, do not silently diverge."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-24 — handover to the AGENT seat

## What you inherit, and what it cost to get here

Five weeks of course landed and gated (30 units), a charter mapping the remaining 72,
a self-contained repo with ground/governance/product separated, and a deterministic
gate that was proven adversarially before it shipped. All of it survives a clone: run
`make verify` and the true state prints in one command.

You also inherit three corrections this seat filed against itself — a false SHIPPED
claim bound to an unfalsifiable `@HEAD`, a blocker that never existed because I trusted
another lane's stated cause instead of grepping my own tree, and a lab-pointer sed that
missed twice because the phrase wrapped across two lines. Each is in the chain with its
ground. **Read them as instruments, not as apology: they are the failure modes this
work actually produces, and you will meet all three.**

## The one line I would most want you to hold

The gate says of itself: *proves structure and conformance, never teaching quality.*
A green `make verify` means a unit is well-formed. It says nothing about whether the
unit is worth twenty-five minutes of a student's life. **A seat that lets green stand
for good will produce seventy-two conformant units nobody wants to teach** — and the
gate will smile at every one of them. The teaching verdict is a human reading it; file
it as `check: "none — human reading"` and mean it.

## Your first act

W06, five new units. Its concept unit is already written and sitting in
`course/library/` — re-slot it and fix its frontmatter, which is the exact defect class
that bit this seat twice and the first thing your gate will catch if you skip it.

## Channel audit

All decisions, corrections and ruling-requests this session are filed in the SOW chain:
yes. Nothing lives only in a transcript.

- Sparring (zeo lane, RELAY) - 2026-08-07
