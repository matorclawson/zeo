#!/usr/bin/env python3
"""PROVES: current native screenshots and source round-trip from one flat file.
PAID-FAILURE: external reviewers cannot inspect private source or linked images.
proven-at: issue614 Rev3 publication receipt accompanies this execution.
"""

import ast
import base64
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import textwrap

root = Path(__file__).resolve().parents[2]
runtime = Path(sys.argv[1]).resolve()
code = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=runtime, text=True).strip()
assert code == sys.argv[2]
evidence = root / "projects/zero-employee/evidence/console-window-polish-2026-09-09"
packet = root / "projects/zero-employee/briefs/ZEO-APP-CONSOLE-TRIAL-POLISH-SINGLE-FILE-REVIEW-2026-09-09-Rev-3.md"
fence = "~" * 32
builder = ast.parse((root / "tools/stream-instruments/zeo-unified-packet-v1.py").read_text())
extractor = next(ast.literal_eval(n.value) for n in builder.body if isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == "EXTRACTOR" for t in n.targets))
old = "<h1>Zeo native study and historical evidence</h1><p>Current study images are hosted native layout renders. They are not live runtime proof or an accepted visual verdict.</p>"
assert extractor.count(old) == 1
extractor = extractor.replace(old, "<h1>Zeo actual native window evidence</h1><p>Actual signed native window screenshots from an isolated synthetic runtime and tmux fixture. Human readability and real-seat usefulness remain unaccepted.</p>")
parts = [f"""# Console polish — actual-window evidence and one-file review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING; technical window checkpoint passed, human trial remains open.

Issue: https://github.com/rodriveracom/org-zeroemployeeorg/issues/614
PR: https://github.com/rodriveracom/zero-employee/pull/100
Exact executed source: `{code}`. Actual window run: `window-run-013958`, 2026-09-09 00:39:58–00:40:12 UTC.

## What changed in this revision

The desktop was unlocked. The existing accepted v12 harness now completed through the actual signed native application. No product code changed for this evidence update. The selected-row full admission ID, current expiry label and actual screenshots are now exercised. Rev2's locked-desktop limitation is superseded for this recorded run; the earlier evidence remains preserved.

Both elders closed the stale expiry assertion finding. Their full final comments are embedded below. The relevant console, renderer, probe, Makefile and v12 source at this integration head are byte-identical to accepted correction `8efa6bc6e51162e2b48213b9d947c880c16fcca8`. The separate runtime gateway merge does not turn this local console test into a remote deployment test.

## Purpose and behavior

Rod needs reliable access to continuing seats while Zeo grows into his everyday operating environment. This bounded increment presents explicitly admitted tmux panes as read-only observations. It does not own their execution lifetime. Each row is bound to an admission identity; seat labels do not prove actor authority. Read-only observation is the current scope, not completion of Rod's original interactive-console objective.

The accepted polish keeps one app-owned authority qualifier in the selected header, shows remaining time without suggesting an unavailable Renew control, moves repair information below the roster, exposes the full admission ID through row help/accessibility, and removes the repeated native title from content. The roster has 210–300 point bounds. The current captures show the resulting compact roster; divider dragging and the full resize range were not exercised.

## Executed evidence

`make verify-operator-window` returned zero. The full gate log is embedded. It includes race-enabled console/runtime tests, signed native builds, renderer tests, native policy smoke, native client → runtime socket → admitted tmux pane → SwiftTerm smoke, and v12's actual-window checks.

The live counter advanced 2→4. Pause held 4 while the source reached 11; resume displayed 12. Selection required the correct fixture marker, absence of its sibling, and the exact full admission ID from the selected AX row. The selected row also had to contain the current `Expires in Nm` label. Runtime restart cleared stale output and produced a unique new phase with a fresh observation timestamp. Closing and reopening the app restored the same admission with a fresh counter. Withdrawal while paused cleared the observation and preserved the healthy sibling. Source processes and geometry stayed `79766:240:60` and `79771:240:60` before/after. All four screenshot corner markers passed OCR checks. Receipts and the harness state exactly how these assertions were made.

The four embedded PNGs are the original, unedited actual native window captures, showing different scroll positions of one synthetic 240×60 pane. They are not four simultaneous actor panes, hosted design-study renders, or a real Rod work session. All four were visually inspected for the recorded structural facts; human taste was not self-certified. The fixture's entitlement text itself includes an authority disclaimer; that is fixture data in addition to the app's qualifier.

## Limits and next acceptance

`readability_accepted` remains false in the receipt. Rod's laptop comfort, real-seat usefulness, writable terminal interaction, remote gateway journey and overall Things-quality product character are not established by this run. This closes the elders' unlock/run/publish checkpoint only. The next human assessment is whether the actual console is comfortable and useful on Rod's laptop during real work. The broader issue641 product direction and its separate design study retain their own scope.

## Review without repository access

This single file contains complete current console/probe/renderer/harness source, build entry points, the two elder verdicts, the full gate log, receipts, accessibility dump, OCR text and all four PNG bytes. Runtime implementation outside this bounded delta and the bulky AX diagnostic tree are not embedded; the manifest identifies the complete canonical run archive. Earlier accepted implementation records remain unchanged. Nothing outside this file is needed to assess the new actual-window evidence and its stated limits.

Save this helper as `extract.py` and run `python3 extract.py PACKET.md extracted`. It verifies every embedded file and creates an offline screenshot gallery at `extracted/index.html`. It performs no network access and executes no embedded application source.

{fence}python
{extractor}
{fence}
"""]
records = []


def embed(path, label, caption=None):
    data = path.read_bytes()
    binary = label.endswith(".png")
    meta = {"path": label, "encoding": "base64" if binary else "utf-8", "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
    if caption:
        meta["caption"] = caption
    payload = "\n".join(textwrap.wrap(base64.b64encode(data).decode(), 100)) if binary else data.decode()
    assert not re.search(r"^~{32}", payload, re.M)
    parts.append(f"\n### {label}\n\n<!-- ZEO-EMBED {json.dumps(meta)} -->\n{fence}{'base64' if binary else 'text'}\n{payload}\n{fence}\n")
    records.append(meta)


for name in ["Makefile", "app/ZEOPlayground/OperatorConsole.swift", "app/ZEOPlaygroundTests/ConsolePolicySmoke.swift", "app/ZEOPlaygroundTests/ConsoleWindowProbe.swift", "app/ZEOPlayground/test-operator-window-v12.py", "app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift", "app/ZEOPlayground/build-operator-console-v2.sh", "app/ZEOPlayground/test-console-policy-v1.sh", "app/ZEOPlayground/test-operator-console-v1.sh"]:
    embed(runtime / name, "source/" + name)
embed(root / "projects/zero-employee/evidence/console-v12-acceptance-2026-09-09/elders-verdicts.json", "reviews/elders-verdicts.json")
for name in ["verify-operator-window.log", "manifest-v1.json"]:
    embed(evidence / name, "evidence/" + name)
run = evidence / "window-run-013958"
for name in ["receipts.json", "environment.json", "admissions.json", "completed-dump.txt"]:
    embed(run / name, "evidence/" + name)
for corner in ["top-left", "top-right", "bottom-left", "bottom-right"]:
    embed(run / (corner + "-ocr.txt"), "evidence/" + corner + "-ocr.txt")
    embed(run / (corner + ".png"), "screens/" + corner + ".png", "CURRENT actual signed native window — " + corner + " scroll position — isolated synthetic pane; human readability unaccepted")
content = "".join(parts).encode()
assert len(content) < 1_000_000, len(content)
with packet.open("xb") as out:
    out.write(content)
with tempfile.TemporaryDirectory(prefix="zeo-native-roundtrip-") as temp:
    helper = Path(temp) / "extract.py"
    helper.write_text(extractor)
    subprocess.run([sys.executable, str(helper), str(packet), str(Path(temp) / "out")], check=True)
print(json.dumps({"bytes": len(content), "sha256": hashlib.sha256(content).hexdigest(), "embedded_files": len(records), "path": str(packet.relative_to(root))}, indent=2))
