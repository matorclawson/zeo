---
sow: T-10
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 8bbebf595671f93cadc5b8b167e46cd35ecbcd2e
last_head_work_repo: 8bbebf595671f93cadc5b8b167e46cd35ecbcd2e
issue_first: true
carry_forward:
  - "Generation-time wordStart index — raised then explicitly dropped for ASR-retokenization drift, replaced by render-time subsequence matching (SOW-T10-S14-code-narrator-addendum.md:104, dropped SOW-T10-S14-code-narrator-addendum-2.md:109)"
  - "Decision A2 (cache tokenized code to disk under $SA_MEDIA_ROOT) — documented escape hatch, never revisited after rev-2, never explicitly killed (SOW-T10-phase-e6-code-block-rev-2.md:115)"
  - "Annotated-mode arrow + StickerWrapper side-card pointing at active lines — named in the DoD's own opening sentence, absent from every rev after rev-2 with no stated reason (SOW-T10-phase-e6-code-block.md:12,233)"
  - "staticHold/neutral-hold prop and harness case — planned E6-6 deliverable, absent from FINAL's 4-case acceptance list (SOW-T10-phase-e6-code-block-rev-2.md:262, FINAL acceptance SOW-T10-codeblock-FINAL-as-built.md:262-263)"
  - "Per-line diffKind (add/del/context) and the diff-mode +/- gutter visual — spec'd through E6-0 recon, never confirmed built after rev-2 (T10-E6-0-recon-dump.md:101)"
  - "Character auto-flow to the opposite grid column — deferred at E6-0 for a later piece, never revisited; the shipped phase-e6-grid is a different mechanism (fixed cell per chosen layout, not character flow) with no stated relationship to the original concept (T10-E6-0-recon-dump.md:44, shipped mechanism SOW-T10-15-codeblock-presentation.md:40-51)"
  - "SCHEMA_VERSION=8 relay to the Phase-MS track — FINAL's own forward plan marks this open, action needed, no confirmation of completion anywhere in this chain (SOW-T10-codeblock-FINAL-as-built.md:336-343)"
  - "Beat-to-line accuracy in 05.4-narrate-code, narrator audition, right-panel character mirror bug, focus/lang enrichment — all flagged deferred in FINAL's forward plan, never resolved within this chain (SOW-T10-codeblock-FINAL-as-built.md:345-356)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep T-10"
    gate: "none — stub filing, no code-landing gate applies"
---

# STUB — T-10 (RULING-241 archaeology)

**What the chain was:** a 9-file, pre-schema DuckTyper stream (`sovereignagents-platform`
repo, branch `feat/54-arxiv`) that designed and shipped `CodeBlock` — a syntax-highlighted,
audio-bound-reveal code primitive — then grew through three layered efforts under the same
umbrella: the compiler/IR/dispatcher spine (E6), a two-pass generated-narration service
(`CodeNarrator`, §14), and an anchored-element presentation layer (Wave 1 + E7). Full
extraction with citations, including the reconstructed birth order (git birth-commit order is
uninformative — all 9 files landed in one bulk-import commit) and the dropped/answered/deferred
items, is in the sibling RECON, `T-10-SOW-1-archaeology-recon.md`.

**Why CLOSEOUT:** the chain's terminal document states plainly that everything it describes is
"built and `make verify-full`-green on the real repo"
(`SOW-T10-codeblock-FINAL-as-built.md:3-6`) and explicitly supersedes every prior draft and
handoff in the chain (`SOW-T10-codeblock-FINAL-as-built.md:8-12`). Its own §9 "Forward plan"
frames what remains as follow-on work (a cross-team schema relay, correctness polish, a future
generalization wave, separate future SOWs) rather than blocking gaps in the scope it claims —
the same self-classification pattern (done core scope + named standing backlog) this program's
precedent (`directional-facing`) also resolved to CLOSEOUT. The open items are recorded in
`carry_forward:` above rather than treated as reasons to call this HELD or BLOCKED.

**Where the recon is:** `T-10-SOW-1-archaeology-recon.md`, same dir, 9 files read to EOF, every
citation grep-verified this session.
