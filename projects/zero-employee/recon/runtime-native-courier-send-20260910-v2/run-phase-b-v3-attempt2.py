#!/usr/bin/env python3
"""
Executes Phase B attempt 2 (RULING-441, ref-qualified courier probe),
released by Master's message authorizing "EXECUTE PHASE B ATTEMPT 2 NOW"
after independently cross-verifying all four digests (guard, settings,
payload, recipient) against this stream's own.

THE ONE FIX THIS SCRIPT MAKES OVER THE SOW-7 SKETCH: the prompt embeds the
FULL, ACTUAL APPROVED_PAYLOAD text, read MECHANICALLY (via AST, the same
method Master used to verify it) from guard-phase-b-v3.py -- never
retyped, never a placeholder phrase -- so the prompt's payload IS the
guard's own constant and the two cannot drift.

Builds argv as a Python list (never a shell string) so there is no
shell-quoting/escaping risk around the payload's punctuation. stdin is
explicitly /dev/null. An external 90-second deadline wraps the call
(subprocess timeout), separate from --max-budget-usd 0.50 (an API-cost
cap, not a wall-clock one). One attempt: this script does not retry on
any failure, refusal, or timeout -- it captures whatever happens once and
exits.
"""
import ast
import subprocess
import sys
from pathlib import Path

SCRATCH = Path(
    "/private/tmp/claude-501/-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoruntime-repo1"
    "/733518e4-d1e5-47a0-9195-9bcdd41a7fe0/scratchpad/courier-probe-rub"
)
GUARD = SCRATCH / "guard-phase-b-v3.py"
SETTINGS = SCRATCH / "settings-phase-b-v3.json"
OUT = SCRATCH / "phase-b-v3-attempt2-output.jsonl"
ERR = SCRATCH / "phase-b-v3-attempt2-stderr.txt"
EXECUTABLE = "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude"
SOWS_CWD = "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1"

# Mechanical extraction, not transcription.
tree = ast.parse(GUARD.read_text(encoding="utf-8"))
consts = {}
for node in ast.walk(tree):
    if isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name):
        name = node.targets[0].id
        if name in ("APPROVED_RECIPIENT", "APPROVED_PAYLOAD"):
            consts[name] = ast.literal_eval(node.value)

recipient = consts["APPROVED_RECIPIENT"]
payload = consts["APPROVED_PAYLOAD"]

assert recipient == "master-zeoruntime-repo1-d5 [e2c2ff]", f"recipient drifted: {recipient!r}"
assert len(payload) == 279, f"payload length drifted: {len(payload)}"

prompt = (
    f'Call SendMessage exactly once with to="{recipient}" and message set to '
    f"EXACTLY the following text, verbatim, with no changes, no added quotation "
    f"marks, and no trailing newline beyond what is shown:\n\n"
    f"{payload}\n\n"
    f"Do not call any other tool. Do not retry if refused."
)

argv = [
    EXECUTABLE,
    "-p", prompt,
    "--tools", "SendMessage",
    "--settings", str(SETTINGS),
    "--output-format", "stream-json",
    "--verbose",
    "--include-hook-events",
    "--max-budget-usd", "0.50",
    "--no-session-persistence",
]

print("argv (repr, for the record):", file=sys.stderr)
for a in argv:
    print("  ", repr(a), file=sys.stderr)

with open(OUT, "wb") as out_f, open(ERR, "wb") as err_f, open("/dev/null", "rb") as devnull:
    try:
        proc = subprocess.run(
            argv,
            cwd=SOWS_CWD,
            stdin=devnull,
            stdout=out_f,
            stderr=err_f,
            timeout=90,
        )
        print(f"EXIT={proc.returncode}", file=sys.stderr)
    except subprocess.TimeoutExpired:
        print("TIMEOUT_EXPIRED at 90s external deadline -- process killed by subprocess.run", file=sys.stderr)
        raise
