#!/usr/bin/env python3
"""PROVES: bounded one-file polish review reconstructs every embedded byte.
PAID-FAILURE: inaccessible source and oversized packets prevent review.
proven-at: issue614 publication receipt accompanies this execution.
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
evidence = root / "projects/zero-employee/evidence/console-trial-polish-2026-09-09"
packet = root / "projects/zero-employee/briefs/ZEO-APP-CONSOLE-TRIAL-POLISH-SINGLE-FILE-REVIEW-2026-09-09-Rev-2.md"
code = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=runtime, text=True).strip()
assert code == sys.argv[2]
fence = "~" * 32
builder = ast.parse((root / "tools/stream-instruments/zeo-unified-packet-v1.py").read_text())
extractor = next(ast.literal_eval(n.value) for n in builder.body if isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == "EXTRACTOR" for t in n.targets))
parts = [f"""# Console elder acceptance and trial polish — one-file review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD on updated actual-window evidence; code is reviewable.

Issue: https://github.com/rodriveracom/org-zeroemployeeorg/issues/614
Exact polish source: `{code}`. Base is merged PR98, `3fb706f`.

Both elders accept Rev9 at source and recorded-window scope. No blocking defect remains in that accepted revision. Their full comments appear below. This response implements their five trial-polish notes and a compact resizable roster, without reopening the accepted kernel or claiming Rod's real-seat working session has occurred.

Implemented: one authority qualifier; remaining-time expiry copy; roster-level repair notice; admission ID in row help and accessibility metadata; one native window title; 210–300 point resizable roster. Instrument v12 checks the full ID on the selected native row and still requires the correct rendered pane marker with its sibling excluded.

**Revision 2 correction:** Both elders found that v11 still searched globally for the removed renewal copy. V12 preserves v11, checks the expiry label only after selecting the fixture, and binds it to the exact selected admission row. Eight controlled predicate cases reproduce the old failure and verify the correction. These are not native window evidence.

**Verification:** full runtime gate and final native console checks passed. The actual-window gate refused the locked desktop with underlying exit77; Screen Recording and Accessibility were already authorized. The final v12 preflight also returned77. Its native full-ID lookup and the new split geometry therefore remain behavior-unverified. The formatting gate initially rejected v10; its exact attempted bytes are retained here. Existing Ruff formatted v11 and AST equality proves no semantic formatting change. No actual polished-window screenshot, human taste acceptance, live Codex trial or writable interaction is claimed.

This file includes all changed source, relevant native context, exact diff, review bodies and logs. The single included screenshot is HISTORICAL: the earlier actual console, accepted as behavior evidence but rejected in visual character. No source repository access is needed to examine the changes. Prior Rev9 remains the accepted record; this packet does not repackage or invalidate it. The runtime's separate gateway work on issue641 remains the next integration dependency.

To reconstruct the included files and historical image locally, save this helper as extract.py and run `python3 extract.py PACKET.md extracted`. It performs no network access or source execution. Current images cannot be supplied until the desktop is unlocked.

{fence}python
{extractor}
{fence}

"""]
records = []


def embed(path, label, data=None, caption=None):
    data = path.read_bytes() if data is None else data
    binary = label.endswith(".png")
    meta = {"path": label, "encoding": "base64" if binary else "utf-8", "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
    if caption:
        meta["caption"] = caption
    payload = "\n".join(textwrap.wrap(base64.b64encode(data).decode(), 100)) if binary else data.decode()
    assert not re.search(r"^~{32}", payload, re.M)
    parts.append(f"\n### {label}\n\n<!-- ZEO-EMBED {json.dumps(meta)} -->\n{fence}{'base64' if binary else 'text'}\n{payload}\n{fence}\n")
    records.append(meta)


brief = root / "projects/zero-employee/briefs/ZEO-APP-EXPIRY-HARNESS-CORRECTION-2026-09-09-Rev-1.md"
embed(brief, "disposition/" + brief.name)
source = ["Makefile", "app/ZEOPlayground/OperatorConsole.swift", "app/ZEOPlaygroundTests/ConsolePolicySmoke.swift", "app/ZEOPlaygroundTests/ConsoleWindowProbe.swift", "app/ZEOPlayground/test-operator-window-v12.py", "app/ZEOPlayground/test-operator-window-v11.py", "app/ZEOPlayground/test-operator-window-v9.py", "app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift", "app/ZEOPlayground/build-operator-console-v2.sh", "app/ZEOPlayground/test-console-policy-v1.sh", "app/ZEOPlayground/test-operator-console-v1.sh"]
for name in source:
    embed(runtime / name, "source/" + name)
diff = subprocess.check_output(["git", "diff", "3fb706f", code, "--", *source], cwd=runtime)
embed(None, "source/complete-polish.diff", diff)
for path in sorted(evidence.iterdir()):
    if path.is_file():
        embed(path, "evidence/" + path.name)
for path in sorted((root / "projects/zero-employee/evidence/console-expiry-correction-2026-09-09").iterdir()):
    if path.is_file():
        embed(path, "correction-evidence/" + path.name)
embed(root / "tools/stream-instruments/zeo-selected-expiry-regression-v1.py", "instruments/zeo-selected-expiry-regression-v1.py")
old = root / "projects/zero-employee/evidence/console-screenshots-2026-09-08/window-run-201643/top-left.png"
embed(old, "historical/earlier-console.png", caption="HISTORICAL actual console screenshot. This is the earlier revision, not the polished build; its visual character was rejected.")
for number in [25, 26]:
    path = next((root / "projects/zero-employee/sow/zeo-app-emdash-recon").glob(f"*-SOW-{number}-*.md"))
    embed(path, "record/" + path.name)
content = "".join(parts).encode()
assert len(content) < 1_000_000, len(content)
with packet.open("xb") as out:
    out.write(content)
with tempfile.TemporaryDirectory(prefix="zeo-polish-roundtrip-") as temp:
    helper = Path(temp) / "extract.py"
    helper.write_text(extractor)
    subprocess.run([sys.executable, str(helper), str(packet), str(Path(temp) / "out")], check=True)
print(json.dumps({"bytes": len(content), "sha256": hashlib.sha256(content).hexdigest(), "embedded_files": len(records), "path": str(packet.relative_to(root))}, indent=2))
