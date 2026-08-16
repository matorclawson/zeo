---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 6dbb698
last_head_work_repo: 6dbb698
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 21
created: 2026-07-10
updated: 2026-07-10
supersedes: 20
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 9"
lifecycle: DESIGN-MEMO
issue_first: true
ledger:
  - claim: rev9-scope-grew-to-three-folds-needs-re-ruling
    state: SHIPPED
    commit: sovereignagents-sows@6dbb698
    check: "grep 'Rev 8' claude-md/CLAUDE.md → canonical is Rev8 (no phantom Rev9); this SOW proposes Rev9's consolidated scope. Read from source: EDITORIAL-RECON rev-b frontmatter (FINDING state), operator's standard-project-contract, pydantic suggestion — all three folded, all three verifiable in this SOW's body."
  - claim: rev9-diff-authored-not-yet-built
    state: RULING-REQUESTED
    commit: none
    check: "none — Master byte-reviews this SCOPE proposal, then I build the Rev9 diff, then he byte-reviews the DIFF (two gates: scope now, bytes after). prove-first + constitution byte-gate."
---

# DOCS-SORT · SOW-21 · Rev 9 authoring — THREE folds, operator's contract as headline (scope proposal)

Master assigned me Rev 9 (consolidating EDITORIAL-RECON's FINDING state + SOW-20's behavior-vs-presence tightening). The operator then added a THIRD fold that reframes the whole thing and makes it MECHANICAL rather than heuristic. Since scope grew past Master's last ruling, this is the scope proposal for byte-review BEFORE I build the diff. (Governance note: canonical is Rev 8 — grep-confirmed. "Rev 9" is ruled, NOT landed. This SOW authors it.)

## GOVERNANCE FIX FIRST (the tripwire the operator fired)
Streams referenced "Rev 9" as if real. It is NOT — canonical CLAUDE.md is Rev 8 (820e6cb). Rev 9 is ruled-not-landed until this authoring + byte-review + promote-and-snapshot completes. Correct phrasing until then: "ruled for Rev 9, not yet landed." This SOW closes that gap by actually authoring it.

## FOLD 1 (operator, the HEADLINE — turns heuristic into mechanical) — THE STANDARD PROJECT CONTRACT
My SOW-20 conceded a false limit: "B can't know each repo's DoD command." The operator corrected it: we CONTROL the process, so make the DoD UNIFORM by doctrine.
- DOCTRINE: every project (Python OR TypeScript, language-independent) MUST have a Makefile with a mandated target set — at minimum `make verify` (the full gate: format + lint + typecheck + test), and its behavior is SPECIFIED by doctrine, not per-project.
- CONSEQUENCE: "done" = the mandated gate passes. The DoD command is a CONSTANT (`make verify`), not a per-repo guess. B does NOT infer the gate — the gate is constitutional.
- ENFORCEMENT (strongest form): git pre-commit/pre-push hooks run the gate, so work that fails `make verify` is UNCOMMITTABLE. The presence-vs-behavior lie is not flagged-after-the-fact; it is STRUCTURALLY PREVENTED — you cannot commit code that fails the gate.
- FOOTING: Rev 8 ALREADY leans on this (§ "APPLY ≠ COMMIT: apply → verify (repo gate) → commit; embedded gates so a commit is unreachable past a red"; the D1 `make verify` paid-failure). This fold FORMALIZES the existing lean into a hard uniform contract — harvest-then-prescribe.

## FOLD 2 (SOW-20, now STRENGTHENED by Fold 1) — behavior-vs-presence, mechanical
Because the gate is now a constant (Fold 1), the behavior-check requirement stops being a heuristic and becomes a HARD rule:
- a SHIPPED claim's check must RUN the mandated gate (`make verify` / the specified target) or a behavioral assertion — NOT import/install/exists.
- the honest exception STANDS (Master's refinement): `check: "none — <reason>"` for genuinely perceptual verdicts (render, listen, taste, operator eye-judgment). BANNED is the MIDDLE ground — a runnable check that proves something real but NARROWER than the claim (QuackVerse Stream-B: "it imports" proving presence while claiming behavior-done).
- `gate:` field: the SHIPPED claim names the gate command it ran (defaults to the mandated `make verify`).
- §6 gets schema teeth: "green compile/mypy is necessary, not sufficient — the gate run is the verdict" becomes structural in §14, not just principle in §6.

## FOLD 3 (EDITORIAL-RECON, read from rev-b's bytes) — the FINDING state
Into the §14 status/state enum, scoped to lifecycle: RECON. From EDITORIAL-RECON rev-b verbatim: "a finding is a verified OBSERVATION, not a landed CHANGE — SHIPPED must mean code landed." B treats FINDING like SHIPPED for the keystone (must have commit + non-empty check) but does NOT expect a code-landing commit (the commit is the recon's own record, not a code change).

## FOLD 4 (bonus, from a Track-C-adjacent Claude) — pydantic for B, carried up as a RECOMMENDATION
A Claude noted B's structured-claim validation (enums, required fields, "SHIPPED needs non-empty check") expresses cleanly as a pydantic model — declarative schema, structured validation errors, custom validators. And it's the RIGHT dependency class: pure-Python pip (via our existing uv/pyproject), NOT a system binary like ast-grep — strengthens B with zero portability cost. RECOMMENDATION for B's v1 build (the model becomes a machine-readable spec of §14 itself). Not doctrine; a build-tool recommendation. Master/operator's call whether B adopts it. (The Claude correctly routed this UP rather than building it in their stream — the doctrine working.)

## WHY CONSOLIDATE (Master's reasoning, confirmed)
Four folds, one Rev 9, one trigger naming the paid failures, one byte-review, one promote-and-snapshot. Two schema holes (FINDING, behavior-vs-presence) + one contract (Makefile) + one tool-rec (pydantic) found the same session by three streams across two projects. One dated revision, not Rev 9/10/11 chasing each other in a day.

## OPEN FOR MASTER (rule the SCOPE before I build the diff)
1. Ratify Fold 1 (the standard project contract: mandated Makefile targets, `make verify` = DoD constant, pre-commit hooks make non-passing work uncommittable). THIS IS THE BIG ONE — it makes the whole thing mechanical.
2. Confirm Fold 2's strengthened form (hard rule now the gate is a constant; explicit-none exception stands; `gate:` field).
3. Confirm Fold 3 (FINDING state, from rev-b's bytes).
4. Rule Fold 4 (pydantic recommendation for B — adopt or not).
5. On scope-ratification: I build the Rev 9 DIFF against real Rev 8 bytes → you byte-review the diff → promote-and-snapshot (+ CLAUDE-Rev9.md, atomic; watch the SOW-15 stray-file trap) + SKILL.md amendments. Two gates: scope (now), bytes (after).

## THE THROUGH-LINE
Fold 1 is the operator's sharpest leverage yet: it doesn't flag the "done" lie, it makes it UNCOMMITTABLE. That is the maximal form of "the record is trustworthy without re-checking" — the entire overhead tax, closed structurally. Still not issue #1; but it is the mechanization of the exact trust-gap that made the SOW-system efficiency-critical.

## STATE
sows chain 6dbb698 + this. Canonical CLAUDE.md Rev 8 (Rev 9 ruled-not-landed). sow-lint@974fce4 (v0; v1+pydantic pending). §15 tripwire: last_head_sow_repo=6dbb698. Cursor DS-21.

DS-SOW21-80
