---
sow: capabilities-worktree
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: ACTIVE
lifecycle: DESIGN-MEMO
genre: charter
landing_commit: self
requested_by: projects/ducktyper/ruling/RULING-267-cli-lint-escalations-closed.md
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
done_when: "make capabilities-check exits 0 from BOTH the canonical checkout AND a freshly provisioned worktree, demonstrated by running it in each and pasting both rc lines; capabilities.generated.json byte-identical from either invocation point"
restaufwand: 2
ledger:
  - claim: charter-filed
    state: FINDING
    commit: self
    check: "zeo <this file> exit 0; requested_by resolves on disk"
    gate: "none - charter filing"
---

# CHARTER — capabilities-worktree: make the capabilities gate location-honest

## PROBLEM (two-seat recurrence, RULING-267 §2)

`scripts/generate-capabilities.mjs` does not normalize `repoRoot`, so `capabilities-check` — and
with it bare `make verify` — fails in every worktree except the canonical checkout. Measured
independently by voice-cast (VOICE-CAST-SOW-07 findings) and cli-lint (CLI-LINT-SOW-02) on
2026-08-16. Every seat provisions worktrees now (§10 + RULING-261), so the gate is a standing
false-red generator that trains seats to lane-scope around `make verify` — eroding the §6a
one-command contract.

## SCOPE

1. Read the script's root-derivation and the check's comparison logic; ground the cause (the
   charter's stated cause is a hypothesis — falsify it first).
2. Fix so the generated census and its check derive the repo root from git (`git rev-parse
   --show-toplevel` or equivalent), not from an assumed absolute path or cwd.
3. Prove per `done_when:` — both invocation points, both rc lines pasted, byte-identical output.
4. Full `make verify` green from the canonical checkout before commit; own branch; own-branch
   push now allowed under the semantic hook (trunk still denied); Master merges.

## MUST-NOT

No behavior changes to what the census MEASURES; no gate weakening; no touching unrelated
`make verify` stages; no `--no-verify`.

- ducktyper Master (AGENT, RULING-206), 2026-08-16, per RULING-267 §2
