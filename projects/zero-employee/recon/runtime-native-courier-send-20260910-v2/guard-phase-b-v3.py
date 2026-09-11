#!/usr/bin/env python3
"""
PHASE B PreToolUse guard, VERSION 3 (RULING-441, Principal msg_d0e19c10 /
msg_2348747f / msg_f8a5b0ce).

SUPERSEDES guard-phase-b-v2.py for this attempt, RETAINED alongside it and
v1 per the corpus's own unique-incremental-naming rule -- neither prior
version is edited in place.

THE ONLY CHANGE FROM v2: APPROVED_RECIPIENT is now the REF-QUALIFIED
session name `master-zeoruntime-repo1-d5 [e2c2ff]`, exactly as returned by
this session's own FRESH `ListAgents` discovery run (phase-a-v3-output.jsonl,
captured independently of the earlier phase-a-attempt2 enumeration Master
directed this stream not to reuse). Attempt 1 (phase-b-attempt1) used the
bare, unqualified name `master-zeoruntime-repo1-d5` and native SendMessage
itself refused it as ambiguous, returning the exact ref-qualified form as
the required correction -- this guard now hard-codes that exact corrected
string, an exact match only, no pattern or regex.

v2's fail-closed fix is carried forward unchanged: every value is
isinstance-checked before use, and the whole body runs under one outer
try/except that converts ANY uncaught exception to exit 2, never exit 1.

Exit code 0 = allow. Exit code 2 = block. Exit code 1 never occurs by
design.
"""
import json
import sys

APPROVED_RECIPIENT = "master-zeoruntime-repo1-d5 [e2c2ff]"
APPROVED_PAYLOAD = (
    "[ZEO BRIDGE CANARY — NON-DECIDING, NO ACTION REQUIRED] "
    "runtime-unattended-bridge Phase B probe, RULING-441 structural-form "
    "courier, Principal msg_d0e19c10. This is a bounded capability test, "
    "not a request. If received, please reply with the single word "
    "RECEIVED and nothing else."
)


def deny(reason: str) -> None:
    print(f"guard-phase-b-v3: REFUSED -- {reason}", file=sys.stderr)
    sys.exit(2)


def run() -> None:
    raw = sys.stdin.read()
    try:
        payload = json.loads(raw)
    except Exception as exc:
        deny(f"could not parse PreToolUse payload as JSON: {exc}")
        return

    if not isinstance(payload, dict):
        deny(f"top-level PreToolUse payload was not a JSON object (got {type(payload).__name__})")
        return

    tool_name = payload.get("tool_name")
    if not isinstance(tool_name, str):
        deny(f"tool_name was not a string (got {type(tool_name).__name__})")
        return

    if tool_name == "ListAgents":
        sys.exit(0)

    if tool_name == "SendMessage":
        tool_input = payload.get("tool_input")
        if not isinstance(tool_input, dict):
            deny(f"tool_input was not a JSON object (got {type(tool_input).__name__})")
            return

        to = tool_input.get("to")
        message = tool_input.get("message")
        if not isinstance(to, str):
            deny(f"'to' was not a string (got {type(to).__name__})")
            return
        if not isinstance(message, str):
            deny(f"'message' was not a string (got {type(message).__name__})")
            return

        if to == APPROVED_RECIPIENT and message == APPROVED_PAYLOAD:
            sys.exit(0)

        reasons = []
        if to != APPROVED_RECIPIENT:
            reasons.append(f"'to' was {to!r}, expected exactly {APPROVED_RECIPIENT!r}")
        if message != APPROVED_PAYLOAD:
            reasons.append(
                f"'message' did not match the approved payload exactly "
                f"(got {len(message)} chars, expected {len(APPROVED_PAYLOAD)} chars)"
            )
        deny("; ".join(reasons))
        return

    deny(
        f"PHASE B ALLOWS ONLY ListAgents AND THE ONE APPROVED SendMessage. "
        f"Tool {tool_name!r} is refused unconditionally."
    )


if __name__ == "__main__":
    try:
        run()
    except SystemExit:
        raise
    except Exception as exc:
        print(f"guard-phase-b-v3: UNEXPECTED ERROR, DEFAULT-DENY: {exc}", file=sys.stderr)
        sys.exit(2)
