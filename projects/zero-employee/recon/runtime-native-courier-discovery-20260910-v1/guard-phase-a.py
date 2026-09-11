#!/usr/bin/env python3
"""
PHASE A PreToolUse guard for the runtime-unattended-bridge bounded courier
probe (RULING-441, Principal msg_d0e19c10).

Phase A is DISCOVERY ONLY: it proves ListAgents is callable in a real -p
session and enumerates real, addressable peers. It must NEVER send
anything. This guard is the second, independent enforcement layer beside
--tools/--disallowedTools (belt and suspenders): even if the tool surface
were misconfigured, this hook still refuses SendMessage outright, and
refuses every other tool call too, so a Phase A session can do nothing but
call ListAgents.

Exit code 0 = allow. Exit code 2 = block (Claude Code feeds stderr back to
the calling model as the block reason).
"""
import json
import sys

try:
    payload = json.load(sys.stdin)
except Exception as exc:
    print(f"guard-phase-a: could not parse PreToolUse payload: {exc}", file=sys.stderr)
    sys.exit(2)

tool_name = payload.get("tool_name", "")

if tool_name == "ListAgents":
    sys.exit(0)

print(
    f"guard-phase-a: PHASE A IS DISCOVERY-ONLY. Tool {tool_name!r} is refused "
    f"unconditionally in this phase. Only ListAgents is permitted.",
    file=sys.stderr,
)
sys.exit(2)
