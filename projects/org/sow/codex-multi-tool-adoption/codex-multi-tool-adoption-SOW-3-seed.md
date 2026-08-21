---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 3
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 2
requested_by: intake/2026-08-21-codex-full-behavioral-parity.md
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "a seat is spawned against this stream and files SOW-4 with the
  design/ filing CHARTER-codex-multi-tool-adoption-SOW-3-full-parity.md
  asks for - this seed exists to make the stream VISIBLE to the board,
  nothing more"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger: []
next_three_acts:
  - "read CHARTER-codex-multi-tool-adoption-SOW-3-full-parity.md in this dir to EOF
     before anything else"
  - "read roles/BOOT-MASTER.md and roles/agents/zeo-master.md in full, enumerate
     what Master actually does in a real session, check each act against what a
     .codex/agents/*.toml subagent (explicit-request-spawned, per SOW-2's own
     finding) can actually be given - name the divergence plainly, do not paper
     over it"
  - "if feasible, actually run a real swap-drill test (a scratch, uncommitted
     .codex/agents/*.toml definition dispatching one real low-stakes piece of
     already-scoped work) rather than only reasoning about it on paper - this
     corpus's own RULING-314 precedent: behavioral verification beats textual"
---

# codex-multi-tool-adoption — SOW-3 — SEED (full behavioral parity phase)

This is a new phase of an existing chain. SOW-2 (SHIPPED) built the mechanical
`AGENTS.md` instructions bridge. This seed opens the next phase: full
behavioral parity, per direct operator instruction.

## Why this exists

Operator directive, live in-session 2026-08-21
(`intake/2026-08-21-codex-full-behavioral-parity.md`): "we must be able to
fully replicate our behavior in claude code within codex. At some point, we
will hit the limits in claude code and we will need to smoothly swap all our
work to codex." This is a materially higher bar than SOW-2's own scope — not
"can Codex read our doctrine" (yes, shipped) but "can a Master/Stream/
Sparring seat actually DO its job on Codex the way it does today, well
enough that a mid-flight tool swap doesn't lose real behavior."

SOW-2 itself already found the load-bearing complication: Codex subagents
are explicit-request-spawned, not always-on the way Claude Code's seat
dispatch is. The charter beside this seed assigns investigating that fork
honestly — including, where feasible, an actual behavioral test, not just a
paper comparison — and producing a `design/` filing (RULING-286's fifth
genre) comparing real approaches. It does not authorize shipping any
`.codex/agents/*.toml` or `.codex/config.toml` as real doctrine; that is a
later Master ruling's call, once the design is filed.

Status HELD, not DRAFT: a chosen wait on a spawn, a RESTING state, per this
corpus's own terminal-state rule, same pattern as SOW-1's own seed.

- GOVERNANCE Master, 2026-08-21
