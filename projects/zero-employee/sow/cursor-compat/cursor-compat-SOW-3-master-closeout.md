---
sow: cursor-compat
project: zero-employee
rev: a
n: 3
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: cursor-compat-SOW-2-ducktyper-bridge-installed.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
requested_by: "cursor-compat#1, cursor-compat#2"
resolved_by: "n/a — this rev closes the chain's own escalated findings, not a
  citation of an external ruling"
done_when: "n/a — CLOSEOUT"
restaufwand: 0
ledger:
  - claim: org-and-ducktyper-bridges-landed
    state: SHIPPED
    commit: "zeroemployeeorg/org@b796600 (mdc refresh), zeroemployeeorg/ducktyper@374bc05c
      (bridge install)"
    check: "diff against zero_employee/scaffold_templates/000-governance.mdc -> exit 0
      (byte-identical) for both repos, re-verified by Master independently before
      landing the ducktyper commit"
    gate: "diff(1) against the shipped template, both repos"
  - claim: real-help-writes-to-disk-defect-fixed
    state: SHIPPED
    commit: "zero-employee@065b499"
    check: "RULING-329; two regression tests assert zero filesystem writes on
      --help, 875 passed"
    gate: "make verify"
  - claim: zero-employee-missing-claude-md-decided
    state: DECIDED
    commit: self
    check: "Master's own call, recorded here: zero-employee does not need a
      CLAUDE.md/Cursor bridge of its own. It is a public, standalone open-source
      package (the tool this org's governance corpus USES), not itself a
      governance corpus in the sense org/ducktyper are — it has no SOW chain,
      no ruling directory, no ORG doctrine to make Cursor-aware of. Installing
      the bridge there would produce a dangling .cursorrules symlink (the
      stream's own sandboxed check confirmed this) pointing at a CLAUDE.md that
      has no reason to exist. If zero-employee's own contributors later want
      AI-agent-authoring conventions documented (a CONTRIBUTING.md-shaped need,
      not a SOW-governance one), that is a separate, smaller ask — not blocked
      by anything in this chain."
---

# SOW-3 — cursor-compat chain closed by Master, both escalated findings dispositioned

`cursor-compat-SOW-1` and `SOW-2` correctly escalated two findings rather than deciding
them unilaterally (per the charter's own restraint on redesigning the bridge mechanism).
Both are dispositioned here:

## 1 — `zero-employee` missing `CLAUDE.md`: decided, not built

See the `zero-employee-missing-claude-md-decided` ledger claim above for the full
reasoning. Short version: `zero-employee` is the tool, not a governance corpus the tool
operates on — it has no SOW chain, no `ruling/`, nothing for a Cursor governance bridge
to point at. The gap the stream found is real (confirmed independently: no
`CLAUDE.md` at the repo root) but the right disposition is "this repo doesn't need the
bridge," not "install it anyway and accept a dangling symlink."

## 2 — `--help` writing to disk: fixed, ruled, shipped

Confirmed independently by Master, root-caused precisely (`init`/`equip` both accept
zero required positionals, so `--help` alone was indistinguishable from "no target,
use cwd"), fixed with a shared `_wants_help()` guard, two regression tests added
asserting a positive "nothing was written" rather than just "no crash." `RULING-329`,
shipped to `zero-employee@065b499`. This is a real safety fix worth including in the
next release alongside `RULING-326`/`RULING-328`.

## 3 — The `DOC-DATE: 2026-08-02` staleness in `claude-md/CLAUDE.md`

Named by the stream, confirmed real (four real content commits landed against the file
through 2026-08-17 without the header being bumped), **not investigated further or
fixed in this chain** — it's a governance-doc-currency question orthogonal to Cursor
compatibility specifically, and this session has already spent significant effort
tonight on adjacent doctrine-currency issues (`RULING-251`'s STATE-fence-name finding,
`doctrine-amend`'s BOOT-doc work). Left as a named, unaddressed finding for a future
session or a deliberate charter — not silently dropped, but also not chased here.

## Chain state

**CLOSEOUT.** All three items `cursor-compat` was chartered to investigate are now
either shipped (bridges installed, `--help` bug fixed) or explicitly decided
(`zero-employee` doesn't need the bridge). The `DOC-DATE` finding survives as an open,
named item outside this chain's own scope — should be picked up as its own charter if
warranted, not assumed closed by this rev.

- cursor-compat, 2026-08-20 (Master closeout)
