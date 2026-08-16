---
sow: spokenform
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: spokenform-SOW-1-archaeology-recon.md
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
last_head_work_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
carry_forward:
  - "E-RULES via KaTeX->MathML->Speech-Rule-Engine — raised as the deterministic-engine realization, killed one rev later for adding a heavy dependency (SOW-phase-sp-spoken-form-rev-a.md:72, dropped SOW-phase-sp-spoken-form-rev-b.md:32)"
  - "S-FIELD (a persisted spokenText IR field + SCHEMA_VERSION bump) — raised as the seam-fork alternative, rejected the same rev on the consumer trace (SOW-phase-sp-spoken-form-rev-a.md:65, rejected SOW-phase-sp-spoken-form-rev-b.md:49)"
  - "A sanctioned IR field as the stage-2 span carrier — leaned in design, overruled the next rev in favor of ctx-only intra-materialize plumbing (SOW-phase-sp-spoken-form-rev-d-stage2-design.md:50-51, overruled SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:11)"
  - "The base-symbol anchor policy (x^2 -> anchor x) — recommended, overridden at the chain's end in favor of the operation-word anchor (SOW-phase-sp-spoken-form-rev-f-stage2-purecore.md:56, overridden phase-sp-HANDOVER.md:115-118)"
  - "A NotationPanel card built from CodeBlock's chrome — proposed with three open questions for Master, superseded by an extract-engine-inject-brand redirect at the chain's end, none of the three questions answered on their own terms (rev-g-stage2-verdict.md:90-98, superseded phase-sp-HANDOVER.md:128-131,146-170)"
  - "Stage-1.5 (verbalize the code-narrated producer) — formally RULED into stage 2's build scope, never shipped, never explicitly un-ruled; still listed deferred at the chain's end (ruled SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:12, still deferred rev-g-stage2-verdict.md:139 and phase-sp-HANDOVER.md:136-138)"
  - "Bubble shows raw $...$ — the verbalizer rewrote the voice but not the caption's display text, directly contradicting an earlier 'caption is correct by ruling' claim; still open and assigned as a first action for the next session (found rev-g-stage2-verdict.md:113-119, contradicts SOW-phase-sp-spoken-form-rev-c-stage1-close.md:30-32, still open phase-sp-HANDOVER.md:132-135,227-228)"
  - "FallbackPort anchor-growth — the LLM fallback's anchor-selection contract, shape-only, deferred to land with a live LLM port that this chain never wires (SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:28, still deferred phase-sp-HANDOVER.md:137, no live port phase-sp-HANDOVER.md:89-90)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i spokenform"
    gate: "none — stub filing, no code-landing gate applies"
---

# STUB — spokenform (RULING-241 archaeology)

**What the chain was:** an 11-file, pre-schema DuckTyper stream (`sovereignagents-platform`
repo, integration branch `feat/54-arxiv`) that closed the "math reaches the voice as raw
characters" gap in two ruled stages — Stage 1, a fail-closed verbalizer + guard that turns
inline `$...$` into spoken English before TTS (closed, listen-verified: "the query matrix
Q," not "dollar sign Q"), and Stage 2, an auto-emitted, voice-synced formula overlay reusing
the 905 render substrate (sync proven by a dead-highlight gate, 0 dead). Both stages are
reported merged into `feat/54-arxiv` by the chain's final document. Full extraction with
citations, the reconstructed birth order (git birth-commit order ties across a bulk restructure
commit; resolved by per-file first-add + a same-day time-of-day tiebreak), and the
dropped/ruled-then-undelivered/still-open items is in the sibling RECON,
`spokenform-SOW-1-archaeology-recon.md`.

**Why HELD, not CLOSEOUT:** the chain's own terminal document is explicitly a HANDOVER, not
a close — it names concrete unstarted next actions for a fresh session (`phase-sp-HANDOVER.md:218-228`:
fork a worktree, confirm priority, build the notation-card extraction per its own §31
redirect, recon the bubble-`$` sub-issue) and states outright that its own priority ordering
may be stale ("confirm current priority with the operator/Master before starting,"
`phase-sp-HANDOVER.md:140-142`). Two items are live and unresolved at the tail: the notation
card's visual presentation (judged inadequate by the operator, redirected to an
extraction approach that was never executed — `phase-sp-HANDOVER.md:19-20,146-170`) and the
speech-bubble raw-`$` display bug, which directly contradicts an earlier in-chain claim that
"the caption is correct by ruling" (`SOW-phase-sp-spoken-form-rev-c-stage1-close.md:30-32`
vs. the contradiction found at `rev-g-stage2-verdict.md:113-119`, still open at
`phase-sp-HANDOVER.md:132-135`). No ruling ever closed this stream and no later document
picked up its assigned next actions (dated 2026-07-02, unrenewed since) — this is a chain
that stopped mid-thread, ownerless, not a chain that reached its own stated endpoint.

**Where the recon is:** `spokenform-SOW-1-archaeology-recon.md`, same dir, 11 files read to
EOF, every citation grep-verified this session.
