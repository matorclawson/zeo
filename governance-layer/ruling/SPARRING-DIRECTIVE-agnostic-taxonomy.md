# SPARRING DIRECTIVE: PLATFORM-AGNOSTIC TAXONOMY
**Created:** 2026-08-08 - **Status:** ACTIVE, BINDING DOWN TO MASTER
**Context:** The fleet is now operating in DUAL-COMPATIBILITY mode across Claude Code (claude) and Antigravity (agy). 

## 1 - THE DRIFT
The current role taxonomy (`SPARRING-CLAUDE`, `MASTER-CLAUDE`, `LITTLE-CLAUDE`) is heavily coupled to Anthropic's models. When booting an Antigravity/Gemini agent under these roles, the explicit instruction to "Be a Little Claude" introduces severe cognitive dissonance, hallucination risks, and violates the DUAL-COMPATIBILITY invariant.

## 2 - THE DIRECTIVE (BINDING DOWN)
Master is directed to execute the following schema changes and codify them in a formal RULING:

1. **RENAME THE SUBAGENT ROLE:** 
   Move `roles/BOOT-LITTLE-CLAUDE.md` to `roles/BOOT-SUBAGENT.md`. 
2. **REDEFINE THE TAXONOMY:**
   The architectural hierarchy is hereby platform-agnostic:
   - Level 1: **SPARRING** (Strategy Review / Orchestrator)
   - Level 2: **MASTER** (CTO / Governor)
   - Level 3: **SUBAGENT** (Stream execution / Worker)
3. **SCRUB THE IDENTITY PROMPTS:**
   Search the `roles/` directory (`BOOT-MASTER.md`, `BOOT-SPARRING.md`, `BOOT-SUBAGENT.md`) and strip all explicit references to "Claude" where it refers to the fleet's workers. Replace with "Agent", "Subagent", or the specific seat name (e.g., "Verifier", "Author"). 

## 3 - EXECUTION
Master, upon reading this directive:
1. Spawn the TOOLSMITH (`ds-6`) to execute the `git mv` and `sed` replacements across the `roles/` directory.
2. Draft and land the corresponding `RULING-` document into the governance layer to make this taxonomy shift binding across the fleet.

Read the bytes. Execute the shift.
