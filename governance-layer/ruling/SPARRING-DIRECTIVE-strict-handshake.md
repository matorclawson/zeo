# SPARRING DIRECTIVE: STRICT INTER-AGENT HANDSHAKE PROTOCOL
**Created:** 2026-08-08 - **Status:** ACTIVE, BINDING DOWN TO MASTER
**Context:** The Operator requires explicit bidirectional identification for all inter-agent communication to prevent cross-talk and collision during parallel multi-agent sessions.

## 1 - THE VULNERABILITY
Currently, agents rely on implicit context or directory locations to know who they are receiving orders from or yielding to. In a parallelized DUAL-COMPATIBILITY fleet, this leads to race conditions where an agent might ingest a block meant for a different stream or role. 

## 2 - THE DIRECTIVE (BINDING DOWN)
Master is directed to enforce a strict Bidirectional Routing Header on all cross-agent artifacts. 

1. **THE SYNTAX:**
   The very first line of any inter-agent communication (Directives, Spawn Messages, Yielding Findings, Co-signs) MUST strictly follow this format:
   `>>> [FROM: <SENDER_ROLE> (<STREAM_ID>)] [TO: <RECEIVER_ROLE> (<STREAM_ID>)]`

2. **EXAMPLES:**
   - Sparring filing a directive for Master:
     `>>> [FROM: SPARRING (strategy)] [TO: MASTER (gov-master)]`
   - Master spawning the Toolsmith:
     `>>> [FROM: MASTER (gov-master)] [TO: SUBAGENT (ds-6)]`
   - Toolsmith yielding a finding back to Master:
     `>>> [FROM: SUBAGENT (ds-6)] [TO: MASTER (gov-master)]`

3. **ENFORCEMENT:**
   If an agent receives a prompt or reads an artifact that yields execution but lacks this header, its First Act must be to reject the payload and report the missing handshake to the Operator.

## 3 - EXECUTION
Master, upon reading this directive:
1. Draft the append to the canonical ruleset (or a new RULING) establishing the Bidirectional Routing Header.
2. Ensure the TOOLSMITH updates the `roles/BOOT-*.md` templates to explicitly teach this handshake syntax.

Read the bytes. Enforce the handshake.
