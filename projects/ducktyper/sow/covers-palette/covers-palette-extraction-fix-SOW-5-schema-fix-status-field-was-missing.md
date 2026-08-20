---
sow: covers-palette-extraction-fix
project: ducktyper
n: 5
rev: 1
schema_rev: 17
seat: MASTER
incarnation: 6c086337
created: 2026-08-20
updated: 2026-08-20
supersedes: 4
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
requested_by: "board-sweep stream, live in-session 2026-08-20: dispatched
  by Master to triage every ducktyper board row sitting in a non-terminal
  or UNKNOWN status. covers-palette-extraction-fix#4 rendered as board
  status UNKNOWN because its own frontmatter carried no top-level
  status:/lifecycle: fields at all -- a mechanical filing gap, not a
  substance problem. This rev supplies the missing fields; no other
  content is corrected."
resolved_by: "ruling: SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20 (see
  note below on this tool's own numeric-only resolved_by matcher)"
done_when: "N/A -- terminal state, this filing IS the closure record"
restaufwand: 0   # SOW-4's own dispatched s6 landing list is confirmed
  # SHIPPED via the sibling covers-palette-f1-prime chain (see check
  # below) -- nothing further owed under THIS chain's own identity.
  # The Quackster anchor/threshold fork reopening remains real,
  # outstanding work, but it is covers-palette-quackster-f1's own
  # restaufwand (see that chain's own SOW-5 correction, filed this same
  # session), not this chain's.
ledger:
  - claim: schema-gap-fixed-status-field-was-simply-absent-substance-unchanged
    state: SHIPPED
    commit: self
    check: "covers-palette-extraction-fix-SOW-4 (org@2662a5d-era, prior to
      this session's commits) correctly receives SPARRING-RULING-F1-
      SEPARABLE-MASS-2026-08-20 (real, read in full this session at
      projects/ducktyper/ruling/SPARRING-RULING-F1-SEPARABLE-MASS-2026-
      08-20.md), answers its own s4b/s4a demands directly, and dispatches
      the s6 landing list as its own next act. That dispatch is
      CONFIRMED SHIPPED: covers-palette-f1-prime-SOW-1 (stream, SHIPPED,
      ducktyper@729203d7) implements the full s6 list in order (floor
      reversion, F1' itself, exhaustive re-sweep, three acceptance
      checks with the 902 gate passing, the 902 regression pin, the art
      charter confirmation) and covers-palette-f1-prime-SOW-2 (Master,
      SHIPPED, ducktyper@8a847df5) independently re-verifies and merges
      it, both read in full this session. What SOW-4 got wrong
      mechanically: it never set a top-level status:/lifecycle: field,
      which is why zeo --board rendered this chain as UNKNOWN despite
      dispatching real work that has since genuinely shipped under a
      differently-named sibling chain."
    gate: "N/A -- a schema-conformance correction; covers-palette-f1-
      prime-SOW-1/2 read in full this session as the real evidence the
      s6 dispatch landed"
  - claim: resolved_by-format-note-numeric-matcher-gap-named-not-fixed
    state: FINDING
    commit: "N/A -- a tool-mechanics observation"
    check: "sow-lint --inbox covers-palette-extraction-fix still reports
      SOW-2's own ruling request as 'truly open' even with this rev's
      resolved_by in place, because the installed zero-employee
      package's _resolved_by_cites() (core.py) only accepts a numeric
      RULING-NNN target (int(t) == int(ruling_nnn)) -- a Sparring ruling
      named SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20 cannot be cited
      in resolved_by in a form the tool's own resolver recognizes. This
      is a real, mechanical, corpus-wide gap (confirmed the same pattern
      recurs on covers-pose-vocab, covers-palette-quackster-f1,
      profrod-logo-normalize -- every chain a Sparring ruling closes),
      not specific to this chain, and not something this schema-only
      filing attempts to fix."
    gate: "N/A -- a tool-mechanics finding, named for Master/toolsmith
      follow-up"
---

# SOW — covers-palette-extraction-fix, Rev 5 (schema fix: the missing status/lifecycle fields, substance unchanged)

## What this filing does, and why it's narrow

`covers-palette-extraction-fix-SOW-4` is a real, correct reception of
`SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20` and a real, correct
dispatch of that ruling's own §6 landing list — which has since shipped,
confirmed by direct read of `covers-palette-f1-prime-SOW-1/2` this
session. But SOW-4's own frontmatter never set a top-level `status:` or
`lifecycle:` field, which is why `zeo --board` rendered this chain as
`UNKNOWN`. This rev supplies the missing fields only.

## A corpus-wide tool-mechanics gap, named for Master

The installed `zero-employee` package's `_resolved_by_cites()` (in
`core.py`) only recognizes a numeric `RULING-NNN` target in
`resolved_by:`. This corpus's Sparring rulings are named descriptively
(`SPARRING-RULING-<TOPIC>-<DATE>`), not numbered — so **no chain closed
by a Sparring ruling can ever register as "resolved" via `--inbox`'s own
mechanical check**, regardless of how correctly the citation is written.
This was found repeatedly this session (this chain, `covers-pose-vocab`,
`covers-palette-quackster-f1`, `profrod-logo-normalize` all show the same
symptom) and is a real, structural gap in the tool, not a per-chain
authoring mistake. Flagged here for Master/toolsmith; not fixed by this
filing.

## Channel audit

`SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20` and the sibling
`covers-palette-f1-prime-SOW-1/2` chain are the governing evidence, read
in full this session. No chat-only decision. The Quackster anchor fork's
own real restaufwand is explicitly left to `covers-palette-quackster-f1`'s
own chain (corrected separately this session), not duplicated here.

— board-sweep stream, 2026-08-20
