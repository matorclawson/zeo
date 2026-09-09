#!/usr/bin/env python3
"""PROVES: actual harness predicates reject stale/global/wrong-admission labels.
PAID-FAILURE: a locked preflight hid the removed-copy assertion in v11.
proven-at: issue614 correction packet records this controlled execution.
"""

import ast
from pathlib import Path
import re
import sys

runtime = Path(sys.argv[1]).resolve()
old = ast.parse((runtime / "app/ZEOPlayground/test-operator-window-v11.py").read_text())
new = ast.parse((runtime / "app/ZEOPlayground/test-operator-window-v12.py").read_text())
functions = []
for name in ["selected", "selected_expiry"]:
    matches = [n for n in ast.walk(new) if isinstance(n, ast.FunctionDef) and n.name == name]
    assert len(matches) == 1
    functions.extend(matches)
state = {"row": "Corner fixture\nExpires in 30m", "id": "admission-one"}
calls = []


def ui(action, *args):
    calls.append((action, *args))
    if action == "selected":
        return state["row"]
    if action == "selected-admission":
        return state["id"]
    if action == "has":
        return str(args[0] in (state["row"] + "\nExpires in 30m")).lower()
    raise AssertionError(action)


namespace = {"ui": ui, "re": re, "admissions": [{"id": "admission-one"}]}
module = ast.fix_missing_locations(ast.Module(body=functions, type_ignores=[]))
exec(compile(module, "actual-v12-predicates", "exec"), namespace)
stale = [n for n in ast.walk(old) if isinstance(n, ast.Lambda) and any(isinstance(c, ast.Constant) and c.value == "renew soon" for c in ast.walk(n))]
assert len(stale) == 1
stale_predicate = eval(compile(ast.Expression(stale[0]), "actual-v11-predicate", "eval"), namespace)
assert stale_predicate() is False
print("REPRODUCED: actual v11 assertion rejects the current fixture label under controlled AX responses")
cases = [
    ("matching selected fixture", "Corner fixture\nExpires in 30m", "admission-one", True),
    ("later remaining time", "Corner fixture\nExpires in 29m", "admission-one", True),
    ("removed copy", "Corner fixture\nrenew soon", "admission-one", False),
    ("same label on wrong admission", "Corner fixture\nExpires in 30m", "admission-two", False),
    ("same identity but wrong row name", "Second fixture\nExpires in 30m", "admission-one", False),
    ("expiry only elsewhere in window", "Corner fixture", "admission-one", False),
    ("expired row", "Corner fixture\nViewing permission expired", "admission-one", False),
    ("zero remaining minutes", "Corner fixture\nExpires in 0m", "admission-one", False),
]
for label, row, identity, expected in cases:
    state.update(row=row, id=identity)
    calls.clear()
    actual = namespace["selected_expiry"](0)
    assert actual is expected, (label, actual, expected)
    assert all(call[0] in {"selected", "selected-admission"} for call in calls)
    print("PASS:", label)
assert not any(isinstance(n, ast.Constant) and n.value == "renew soon" for n in ast.walk(new))
print("PASS: eight literal predicate cases; no whole-window expiry query; no stale v12 assertion")
print("LIMIT: controlled AX responses only; native row lookup, layout and screenshot remain unproven by this instrument")
