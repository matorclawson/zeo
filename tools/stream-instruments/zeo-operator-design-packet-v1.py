#!/usr/bin/env python3
"""PROVES: one design packet reconstructs source, brief and original mock images.
PAID-FAILURE: source links and screenshot-only submissions excluded external reviewers.
proven-at: issue614 Operator design publication receipt.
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
assert code == "4437dfbf36d0eb12a8e199d81c403d927080eab6"
evidence = root / "projects/zero-employee/evidence/operator-composition-2026-09-09"
packet = root / "projects/zero-employee/briefs/ZEO-APP-OPERATOR-COMPOSITION-SINGLE-FILE-REVIEW-2026-09-09-Rev-1.md"
fence = "~" * 32
tree = ast.parse((root / "tools/stream-instruments/zeo-unified-packet-v1.py").read_text())
extractor = next(ast.literal_eval(n.value) for n in tree.body if isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == "EXTRACTOR" for t in n.targets))
old = "<h1>Zeo native study and historical evidence</h1><p>Current study images are hosted native layout renders. They are not live runtime proof or an accepted visual verdict.</p>"
assert extractor.count(old) == 1
extractor = extractor.replace(old, "<h1>Zeo Operator composition — design mocks</h1><p>Original WebKit renders of an HTML design mock. Example data only. These are not native app screenshots, live terminal proof or an accepted visual verdict.</p>")
parts = [f"""# Zeo Operator composition — one-file review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD FOR OPERATOR MOCK VERDICT.

Design owner: **Principal (zeo-app)**. Perceptual authority: **Rod**.
Application source: `{code}`. Design PR: https://github.com/rodriveracom/zero-employee/pull/102 . Review issue: https://github.com/rodriveracom/org-zeroemployeeorg/issues/614 . Broader work: issue641.

## The decision in front of you

Rod rejected the diagnostic console as a product screen. Both elders preserve its engineering acceptance and require a designed work surface. This submission provides **one composition**, a concrete console brief and a first design-system file before production UI code. PR100 is already merged; the diagnostic title label is queued behind the explicit mock-first gate. No production SwiftUI, tmux geometry, runtime endpoint or real actor changed.

The console sits inside an open work item. A compact seat strip switches its associated seats, while the work and related artifact remain reachable. Narrow navigation folds away before terminal text shrinks. Light and dark retain the same hierarchy, authored glyph and Quiet Authority palette. A truthful mirror fallback is visually distinct from the proposed viewport-owned terminal. This is not a new task manager or a terminal grid as the app home.

**The geometry decision:** real TUI redraw under an explicit single-owner geometry lease, scoped to an exact actor/session/pane/window generation. Geometry and input remain separate permissions. Existing shared four-pane tmux layouts are never silently resized or rearranged. Mirror fit-to-width is an orientation overview, not readable everyday work; 1:1 inspection and external-terminal recovery must remain available. The complete proposed behavior and its required negative cases are in the brief below.

## What these pictures establish

Six original PNGs show the same HTML mock rendered in WebKit: normal light and dark, narrow and wide, mirror, and related artifact. **They are static design mocks, not native app screenshots.** Each image says “Design mock · example data · no live connection.” Terminal text, checkmarks, cursor, labels and artifact are illustrative; they do not establish real progress, input permission, source provenance or runtime state. The local HTML only toggles mock presentation and labels.

This file includes the entire brief, design-system document, current mock source, final renderer, all six original PNG byte streams, full elder/operator comments and exact logs. A reviewer needs no source repository access. The earlier failed render images and mock versions remain in the canonical evidence archive; selected diagnosis logs are included here. The packet selects current operative source and final images rather than duplicating the full historical archive.

Runtime `make verify` passed, with 1156 Python tests and one explicit skip plus the active Go gate. Corpus configured checks passed with 88 tests. Those checks do not grade the mock's beauty, native behavior or responsive terminal implementation. The dark capture initially retained light control colors during offscreen transitions; computed-style receipts show that disabling motion for static snapshots corrects the rendered controls. Native motion, accessibility, materials, SF Symbols, resizing and external-client coexistence still need implementation and a real laptop recording after the mock verdict.

**Operator review:** Is this the composition to implement, or which visible part still misses Zeo's character and your working needs? The elders' explicit instruction is that the first mock reaches Rod before further console UI code. Approval is of this concrete direction, not a request to reopen the already authorized programme. The next code includes the diagnostic label and the native component, followed by the live real-seat/geometry demonstration; no milestone is being declared complete from these mock images.

## Offline viewing from this file alone

Save the helper below as `extract.py`, then run `python3 extract.py PACKET.md extracted`. It verifies every embedded byte and creates `extracted/index.html`, an offline gallery. It performs no network requests and executes no embedded source. You can optionally open the extracted HTML mock to inspect its local presentation controls; these do not connect to a runtime or perform external effects.

{fence}python
{extractor}
{fence}
"""]
records = []


def embed(path, label, caption=None):
    data = path.read_bytes()
    binary = path.suffix == ".png"
    meta = {"path": label, "encoding": "base64" if binary else "utf-8", "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
    if caption:
        meta["caption"] = caption
    payload = "\n".join(textwrap.wrap(base64.b64encode(data).decode(), 100)) if binary else data.decode()
    assert not re.search(r"^~{32}", payload, re.M)
    parts.append(f"\n### {label}\n\n<!-- ZEO-EMBED {json.dumps(meta)} -->\n{fence}{'base64' if binary else 'text'}\n{payload}\n{fence}\n")
    records.append(meta)


brief = root / "projects/zero-employee/briefs/ZEO-APP-OPERATOR-CONSOLE-DESIGN-BRIEF-2026-09-09-Rev-1.md"
embed(brief, "brief/" + brief.name)
for name in ["Operator-Design-System-2026-09-09-Rev-1.md", "operator-console-mock-v4.html"]:
    embed(runtime / "app/DesignStudies/OperatorConsole" / name, "design/" + name)
embed(root / "tools/stream-instruments/zeo-operator-mock-render-v3.swift", "instruments/zeo-operator-mock-render-v3.swift")
for name in ["managed-light-final", "managed-dark-final", "managed-narrow-final", "managed-wide-final", "mirror-light-final", "artifact-light-final"]:
    embed(evidence / (name + ".png"), "screens/" + name + ".png", "STATIC DESIGN MOCK — " + name + " — original WebKit render, example data; not native UI or live behavior")
for p in sorted(evidence.iterdir()):
    if p.suffix in [".json", ".log"]:
        embed(p, "evidence/" + p.name)
sow = next((root / "projects/zero-employee/sow/zeo-app-emdash-recon").glob("*-SOW-31-*.md"))
embed(sow, "record/" + sow.name)
content = "".join(parts).encode()
with packet.open("xb") as out:
    out.write(content)
with tempfile.TemporaryDirectory(prefix="zeo-operator-packet-") as temp:
    helper = Path(temp) / "extract.py"
    helper.write_text(extractor)
    subprocess.run([sys.executable, str(helper), str(packet), str(Path(temp) / "out")], check=True)
print(json.dumps({"bytes": len(content), "sha256": hashlib.sha256(content).hexdigest(), "embedded_files": len(records), "path": str(packet.relative_to(root))}, indent=2))
