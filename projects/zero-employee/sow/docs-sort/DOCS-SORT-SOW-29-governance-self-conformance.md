---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 29
n: 29
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 28
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 12"
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: c5d8e00
last_head_work_repo: c5d8e00
issue_first: true
ledger:
  - claim: governance-stream-self-staleness-recurrence
    state: FINDING
    commit: c5d8e00
    check: "Two independent instances of the governance layer losing its own currency: (1) Rev 7 found the §13 staleness disease in CLAUDE.md's own §11 (grep the Rev 7 changelog block: 'the §13 staleness disease, found in §13's own home file'); (2) this session found the SOW-authoring skill stale at pre-Rev-9 while the schema had advanced to Rev 10 (SOW-24 handover flagged it; SOW-25 fixed it), plus Master-communication slipping to chat for several turns (SOW-27 recorded the channel correction). Two actors/instances = §12 recurrence bar. Observation, not a code change."
---

# DOCS-SORT · Governance self-conformance — Rev 12 proposal (RULING REQUESTED)

**Created:** 2026-07-11 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (proposes three Rev 12 folds for Master's byte-review; nothing authored into CLAUDE.md yet)

> **The ask.** Master ruled the structural gap the operator flagged: the stream that AUTHORS the schema, the skill, and the linter is the least checked against them — it governs everyone else with tools it is still building, so there is a window where the governance stream is the least-governed. This SOW proposes the fold that closes that window, for byte-review as CLAUDE.md Rev 12. Nothing is authored into the constitution here; this is the design + my lean, per the byte-gate discipline.

## The paid failure (the §12 trigger, named)
The DOCS-SORT stream authored the SOW schema (§14), the skill, and sow-lint — and then did not consistently follow them: the skill went stale at pre-Rev-9 while the schema advanced to Rev 10 (fixed only when the next DOCS-SORT Claude caught it on resume), and Master-communication slipped from SOWs to chat prose for several turns (caught only when the operator noticed). Nothing STRUCTURAL caught either — which is the tell that neither was yet a rule with teeth. The governance stream was the least-governed precisely because it was building the governance.

## The symmetry (why it is doctrine-worthy, not a one-off)
Twice now the governance layer has caught ITSELF going stale: Rev 7 found the §13 staleness disease in CLAUDE.md's own §11 (the promotion the snapshots recorded but never applied to the canonical name); this session found the same disease in §13's own author's output — the skill. Two instances of "the thing that enforces currency lost its own currency" clears the §12 recurrence bar. The fix must make the governance stream mechanically subject to its own rules, so DOCS-SORT-3 cannot inherit a stale skill or lose a decision to chat.

## The three folds (my lean, for byte-review)
**Fold 1 — `schema_rev:` self-application, governance docs FIRST.** The `schema_rev:` field Rev 11 just added is the mechanical fix for staleness: a SOW (or the skill, via its dated Rev header) stamped below canonical flags `STALE-SCHEMA` automatically. Lean: when Impl-B builds the `schema_rev`/staleness check in sow-lint, the FIRST corpus it runs against is the governance stream's own artifacts — the skill and the DOCS-SORT SOW chain. Dogfood the staleness check on the doc that went stale. Placement: a line in §13 (staleness) naming the governance docs as the check's first corpus, plus an Impl-B linter requirement.

**Fold 2 — self-lint-before-file as doctrine (not habit).** A SOW is not filed until the CURRENT sow-lint passes on it — and the governance stream is explicitly NOT exempt (it runs the linter it owns on its own chain, every rev, as a pre-file gate). I have done this all session (every SOW self-lints), but nothing made it a RULE, so it can slip for the next Claude. Lean: fold into §5/§14 as a filing gate, with the governance-stream-not-exempt clause explicit. Closes the "the linter's author skips the linter" window.

**Fold 3 — channel-discipline as an explicit §9 rule.** Communicating a decision, a ruling-request, or a finding to Master in CHAT prose is a channel violation: it is not in the durable record, so a resuming Claude cannot find it and Master cannot byte-review it. The durable channel is the SOW. The test: "if I crashed now, would the next Claude find this in the chain?" — if it is a decision/ruling-request/finding narrated in chat, the answer is no, and it must be a SOW. Lean: fold into §9 (chat is volatile, the SOW chain is the state) applied specifically to Master-communication — addressing Master in prose is the violation; the SOW is the channel. This slipped silently this session and only the operator caught it; a rule gives it teeth.

## §12 accounting
Growth rev, justified by the named paid failure (governance-stream non-conformance) and the two-instance recurrence. Compression it enables: Fold 1 mechanizes the staleness-on-governance-docs check that was absent/manual (the linter flags a stale skill instead of a human noticing on resume); Fold 2 makes self-lint a gate rather than repeated prose reminders; Fold 3 makes channel-discipline a mechanical test rather than operator vigilance. Each pays its tokens back when its gate/check ships.

## Boundary
`work_repo: same-as-sow_repo` — this is a proposal doc in the sows repo; it changes no code. On approval, Rev 12 lands as its own promote-and-snapshot (its own byte-diff for Master's gate, like Rev 11), and Fold 1's linter requirement lands in Impl-B (sow-lint). I do not author Rev 12 here — this is the design for the gate.

## Resume pointer
Cursor governance-fold RULING-REQUESTED. Awaiting Master's byte-review of the three folds as Rev 12. On approval: author Rev 12 (byte-diff to Master) + fold the schema_rev-first-corpus requirement into Impl-B's charter. Prior: Rev 11 landed (sows 496c6c6); Impl-A skill SHIPPED (platform d62f4a06); both unpushed. NEXT SOW after this: the handover chartering Impl-B for DOCS-SORT-3 + the chain-state for push clearance. §OWED #2 (board) HELD on Sparring.

DS2-SOW-GOV-FILE-22
