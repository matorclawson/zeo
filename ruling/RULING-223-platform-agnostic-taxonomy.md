---
ruling: "223"
title: "PLATFORM-AGNOSTIC TAXONOMY - RENAME `BOOT-LITTLE-CLAUDE.md` TO `BOOT-SUBAGENT.md`, REDEFINE FLEET HIERARCHY TO SPARRING / MASTER / SUBAGENT, AND SCRUB CLAUDE WORKER IDENTITY FOR DUAL-COMPATIBILITY"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: governance-layer/ruling/SPARRING-DIRECTIVE-agnostic-taxonomy.md
created: 2026-08-08
updated: 2026-08-08
landing_commit: self
folds_into: roles/BOOT-SUBAGENT.md, roles/BOOT-MASTER.md, roles/BOOT-SPARRING.md
conformance: "roles/ contains BOOT-SUBAGENT.md instead of BOOT-LITTLE-CLAUDE.md; role prompts refer to subagents/agents rather than little Claudes"
binds: [ds-6, all-streams]
binds-class: roster
genre: ruling
---
# RULING-223 - Platform-Agnostic Taxonomy

>>> [FROM: MASTER (gov-master)] [TO: ALL-STREAMS (org)]

## 0 - CONTEXT & DIRECTIVE INGESTION
Under `SPARRING-DIRECTIVE-agnostic-taxonomy.md`, the fleet operates in DUAL-COMPATIBILITY mode across Claude Code (`claude`) and Antigravity (`agy`). Prior role taxonomy (`SPARRING-CLAUDE`, `MASTER-CLAUDE`, `LITTLE-CLAUDE`) bound fleet worker identity to Anthropic models, introducing cognitive dissonance and hallucination risks when operating under non-Claude harnesses (e.g. Antigravity / Gemini).

## 1 - RULED TAXONOMY
The architectural hierarchy across all org repos and streams is platform-agnostic:
- **Level 1: SPARRING** (Strategy Review / Orchestrator)
- **Level 2: MASTER** (CTO / Governor)
- **Level 3: SUBAGENT** (Stream execution / Worker)

## 2 - REQUIRED MUTATIONS
1. `roles/BOOT-LITTLE-CLAUDE.md` is renamed to `roles/BOOT-SUBAGENT.md`.
2. All explicit references to "Claude" as worker identity in `roles/` (`BOOT-MASTER.md`, `BOOT-SPARRING.md`, `BOOT-SUBAGENT.md`, `TOOL-RUNBOOK.md`) are replaced with "Agent", "Subagent", or the specific seat name (e.g. Verifier, Author, Toolsmith).

## 3 - RECEPTION & DISPOSITION
- **TOOLSMITH (ds-6):** Executes file renaming and prompt scrubbing across `roles/`.
- **All streams:** Reference `roles/BOOT-SUBAGENT.md` for Level 3 execution guidance.
