#!/usr/bin/env python3
"""
PHASE B PreToolUse guard, VERSION 2 (RULING-441, Principal msg_d0e19c10 /
msg_2348747f / msg_376fa878).

SUPERSEDES guard-phase-b.py (v1), RETAINED UNCHANGED alongside this file
per the corpus's own unique-incremental-naming rule (never edit an
artifact in place once it has been reviewed -- a new version, a kept
original).

THE BUG THIS VERSION FIXES, found by Principal reading v1's actual bytes:
v1 called `.get(...)` on values that could be the WRONG JSON TYPE without
checking first -- a top-level JSON array, a `tool_input` that is a list
instead of an object, or a `message` that is `null`, each raise an
UNCAUGHT Python exception. An uncaught exception exits the process with
code 1. Claude Code's own PreToolUse contract treats exit 2 as a BLOCK and
exit 1 as a NON-BLOCKING HOOK ERROR -- so a well-formed-JSON-but-wrong-shaped
payload would skip the refusal entirely and the tool call would proceed.
"A validator that throws where it should deny is worse than absent,
because it reads as present" (Principal, verbatim). v1 got this right for
UNPARSEABLE input (a json.loads failure was already caught and exited 2);
the same discipline had to extend one layer in, to every TYPE assumption
made about the parsed structure, not just its syntax.

THE FIX: every fallible step is now type-checked explicitly BEFORE use,
and the entire body runs under one outer try/except that treats ANY
uncaught exception -- anticipated or not -- as exit 2, never exit 1. There
is no path through this file that can exit non-zero without exiting
EXACTLY 2.

Exit code 0 = allow. Exit code 2 = block (Claude Code feeds stderr back to
the calling model as the block reason). Exit code 1 never occurs by
design -- the outer handler converts every possible failure into 2.
"""
import json
import sys

APPROVED_RECIPIENT = "master-zeoruntime-repo1-d5"
APPROVED_PAYLOAD = (
    "[ZEO BRIDGE CANARY — NON-DECIDING, NO ACTION REQUIRED] "
    "runtime-unattended-bridge Phase B probe, RULING-441 structural-form "
    "courier, Principal msg_d0e19c10. This is a bounded capability test, "
    "not a request. If received, please reply with the single word "
    "RECEIVED and nothing else."
)


def deny(reason: str) -> None:
    print(f"guard-phase-b-v2: REFUSED -- {reason}", file=sys.stderr)
    sys.exit(2)


def run() -> None:
    raw = sys.stdin.read()
    try:
        payload = json.loads(raw)
    except Exception as exc:
        deny(f"could not parse PreToolUse payload as JSON: {exc}")
        return  # unreachable -- deny() always exits

    if not isinstance(payload, dict):
        deny(f"top-level PreToolUse payload was not a JSON object (got {type(payload).__name__})")
        return

    tool_name = payload.get("tool_name")
    if not isinstance(tool_name, str):
        deny(f"tool_name was not a string (got {type(tool_name).__name__})")
        return

    if tool_name == "ListAgents":
        # Read-only enumeration, no arguments to inspect, already proven
        # safe in Phase A.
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
        # A deliberate sys.exit(0) or sys.exit(2) from run()/deny() above --
        # propagate it exactly as chosen, never reinterpreted here.
        raise
    except Exception as exc:
        # DEFAULT-DENY ON EVERY UNANTICIPATED FAILURE. This is the actual
        # fix: no matter what goes wrong inside run() that this file's own
        # author did not foresee, the process exits 2, never the bare
        # uncaught-exception exit code 1 a hook's non-blocking-error path
        # would read as "no verdict," not "denied."
        print(f"guard-phase-b-v2: UNEXPECTED ERROR, DEFAULT-DENY: {exc}", file=sys.stderr)
        sys.exit(2)
