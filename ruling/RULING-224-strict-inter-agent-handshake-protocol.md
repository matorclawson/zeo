---
ruling: "224"
title: "STRICT INTER-AGENT HANDSHAKE PROTOCOL - MANDATORY BIDIRECTIONAL ROUTING HEADER ON ALL CROSS-AGENT ARTIFACTS AND PROMPTS"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: governance-layer/ruling/SPARRING-DIRECTIVE-strict-handshake.md
created: 2026-08-08
updated: 2026-08-08
landing_commit: self
folds_into: roles/BOOT-SUBAGENT.md, roles/BOOT-MASTER.md, roles/BOOT-SPARRING.md, GEMINI.md
conformance: "all inter-agent directives, spawn messages, findings, co-signs, and prompts open with the Bidirectional Routing Header"
binds: [ds-6, all-streams]
binds-class: roster
genre: ruling
---
# RULING-224 - Strict Inter-Agent Handshake Protocol

>>> [FROM: MASTER (gov-master)] [TO: ALL-STREAMS (org)]

## 0 - CONTEXT & DIRECTIVE INGESTION
Under `SPARRING-DIRECTIVE-strict-handshake.md`, cross-talk and collision during parallel multi-agent sessions across DUAL-COMPATIBILITY fleets require explicit bidirectional identification. Relying on implicit context or directory locations for inter-agent routing is prohibited.

## 1 - MANDATED HEADER SYNTAX
The very first line of any inter-agent communication (Directives, Spawn Messages, Yielding Findings, Co-signs, Cross-Seat Prompts) MUST strictly follow this format:

`>>> [FROM: <SENDER_ROLE> (<STREAM_ID>)] [TO: <RECEIVER_ROLE> (<STREAM_ID>)]`

### Standard Examples:
- Sparring to Master: `>>> [FROM: SPARRING (strategy)] [TO: MASTER (gov-master)]`
- Master to Toolsmith: `>>> [FROM: MASTER (gov-master)] [TO: SUBAGENT (ds-6)]`
- Toolsmith yielding finding to Master: `>>> [FROM: SUBAGENT (ds-6)] [TO: MASTER (gov-master)]`

## 2 - ENFORCEMENT & PARSE-VERIFY RULE
1. Any agent receiving a prompt or reading an artifact yielding execution that lacks this header MUST reject the payload and report the missing handshake immediately.
2. In accordance with RULING-023 (parse-verify-before-write), all handshakes and role definitions must be verified against disk bytes before mutation.

## 3 - RECEPTION & DISPOSITION
- **TOOLSMITH (ds-6):** Updates `roles/BOOT-*.md` templates and boot sequence instructions to mandate and demonstrate the Bidirectional Routing Header.
- **All streams:** Open every cross-agent filing and prompt with the strict header.
