#!/usr/bin/env python3
"""PROVES: one flat review packet reconstructs every embedded byte by digest.
PAID-FAILURE: external reviewers cannot consume private source pointers.
proven-at: execution receipt accompanies the issue 641 packet.
"""

import base64
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import textwrap


ROOT = Path(__file__).resolve().parents[2]
RUNTIME = Path(sys.argv[1]).resolve()
EVIDENCE = ROOT / "projects/zero-employee/evidence/unified-experience-2026-09-08"
PACKET = ROOT / "projects/zero-employee/briefs/ZEO-APP-UNIFIED-EXPERIENCE-SINGLE-FILE-REVIEW-2026-09-08-Rev-1.md"
FENCE = "~" * 32
SOURCE = json.loads((EVIDENCE / "source-selection-v1.json").read_text())
assert subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=RUNTIME, text=True).strip() == SOURCE["code_commit"]

EXTRACTOR = r'''import base64, hashlib, html, json, pathlib, re, sys
packet = pathlib.Path(sys.argv[1]).read_text()
destination = pathlib.Path(sys.argv[2])
destination.mkdir(exist_ok=False)
pattern = r'^<!-- ZEO-EMBED (\{[^\n]+\}) -->\n~{32}[^\n]*\n(.*?)\n~{32}\n'
seen = set()
images = []
for match in re.finditer(pattern, packet, re.M | re.S):
    meta = json.loads(match.group(1))
    relative = pathlib.PurePosixPath(meta['path'])
    assert not relative.is_absolute() and '..' not in relative.parts
    assert meta['path'] not in seen
    seen.add(meta['path'])
    data = base64.b64decode(match.group(2), validate=False) if meta['encoding'] == 'base64' else match.group(2).encode()
    assert len(data) == meta['bytes']
    assert hashlib.sha256(data).hexdigest() == meta['sha256'], meta['path']
    path = destination.joinpath(*relative.parts)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    if relative.suffix == '.png':
        images.append((meta['path'], meta.get('caption', meta['path'])))
assert seen, 'No embedded records found'
page = ['<!doctype html><meta charset="utf-8"><title>Zeo review evidence</title><style>body{font:16px system-ui;max-width:1200px;margin:32px auto;background:#f4f0e8;color:#171816}img{max-width:100%;height:auto}figure{margin:24px 0}figcaption{padding:12px 0}</style><h1>Zeo native study and historical evidence</h1><p>Current study images are hosted native layout renders. They are not live runtime proof or an accepted visual verdict.</p>']
for path, caption in images:
    page.append('<figure><figcaption>' + html.escape(caption) + '</figcaption><img src="' + html.escape(path, quote=True) + '"></figure>')
(destination / 'index.html').write_text('\n'.join(page))
print('Verified and extracted', len(seen), 'files; open', destination / 'index.html')
'''

parts = [f"""# Zeo unified experience — one-file external review packet

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING / READY FOR REVIEW; product and taste acceptance remain open.

Issue: https://github.com/rodriveracom/org-zeroemployeeorg/issues/641
Native design-study PR: https://github.com/rodriveracom/zero-employee/pull/98 (ready, not draft).
Exact study source: `{SOURCE['code_commit']}`. Runtime base: `77f776f4801d9d6b530141609a1e80cb9faaea24`.

## Read this first

Rod rejected the tested console's generic appearance and reaffirmed Things 3 as the craft ambition. That is the current perceptual verdict. This response restores Zeo's existing Quiet Authority vocabulary around the work itself: the proposed change, its source, its consequence and a deliberate stopping point. Existing pane access belongs inside Show details; a terminal grid is not the product home.

This packet contains the complete Principal disposition, both original issue attachments, the runtime Principal's two-Mac contract, all new native study source, relevant complete existing source files, executable policy examples, exact logs and image bytes. Reviewers need no repository or source access. No link in this document is a prerequisite for reviewing its operative substance. Embedded original briefs and historical evidence retain their own dates and claims; the current Rev 2 disposition and the evidence boundaries here govern this proposal.

**Delivered:** ten explicit decisions, eight deliverable dispositions, a six-state product journey specification, a separate executable native study, four final native hosted renders, and ten passing synthetic policy checks. **Not delivered by this study:** remote gateway, production Go planner, calendar connector, browser continuation, connected native meeting-to-PR journey, interactive console release, real Rod-day/David-week operation, editorial reuse or human taste acceptance. Those remain named implementation and live-evidence work; their specifications are not completion receipts.

## Decisions to assess

- One durable work identity spans input, proposed understanding, preparation, review, effect and receipt. Voice is contextual input; prior work stays discoverable without a chat.
- Zeo proposes use of the operator's declared capacity across all organizations. Rod ratifies or corrects; he does not administer task estimates and placements. Plan ratification is distinct from effect authorization.
- Today requires actual runtime work and a real plan. This study deliberately has no Today and labels every example.
- Automatic presentation follows the agreed windows; protected rest has no enabled exception classes. Deliberate inspection remains available. A missed window creates an explicit hold.
- The native client owns capture, drafts and presentation. Matormini owns durable work, actor/worktree lifecycles, credentials, authority and effects. A typed scoped remote gateway is required; the current Unix socket is not cross-machine proof.
- Preserve the real meeting → reviewed app/README.md change → one receipted PR as the first connected increment. General calendar integration and a generic surface compiler are not prerequisites.
- Keep Zeo's warm paper, Carbon ink, restrained Oxblood and glyph. Things is the reference for crafted native behavior and hierarchy; it does not supply Zeo's organizational model.

## How to inspect the screens from this one file

GitHub may hide large Markdown or strip data-URI images. Download this exact Markdown file. Save the following extractor as `extract_zeo_review.py` and run `python3 extract_zeo_review.py PACKET.md zeo-review`. It verifies every embedded byte and creates a local image gallery at `zeo-review/index.html`; it performs no network request and executes no embedded source. A reviewer can also decode the individually labeled PNG base64 blocks directly.

{FENCE}python
{EXTRACTOR}
{FENCE}

The four current states are review-v4, understanding-v4, details-v4 and held-v4. They render the same native SwiftUI view through an AppKit host at 1180×790. They are **hosted-view layout renders, not desktop screenshots**. The study has no runtime or external effects. The desktop was locked, so no actual GUI interaction or accessibility walkthrough is claimed. Screen Recording permission had already been granted. The earlier ImageRenderer output with missing scroll content and the first flawed details layout are retained as failed instruments, separate from the final renders.

## Verification and limits

Runtime `make verify`, separate `make verify-work-study`, and the existing corpus `make verify` all returned zero. Runtime push validation also passed. The corpus's first invocation selected a Python without pytest and failed; the second used the already installed runtime development environment and passed. Both logs are included. No new dependency was installed. Initial PR CI state is included as an observation, not a claim of all-green CI.

The reference model passes ten literal cases with synthetic day/week inputs. It is not a Go implementation, calendar integration or durable store. It sorts by priority and stable organization/work identity, uses normalized minute intervals, and does not test deadlines, DST, fairness, ratification, entitlement or restart persistence. Repeated suppression inputs do not prove durable suppression. Review the source and its exact limits rather than treating ten tests as production-plan conformance.

Taste remains for Rod: does this feel like useful Zeo work with its own character, or still like a presentation? Does the artifact come before the machinery? Does opening details preserve the work context? The earlier negative verdict has not been replaced by an inferred positive verdict.

## Current Principal disposition

"""]

records = []


def embed(path, label, caption=None):
    data = path.read_bytes()
    binary = path.suffix.lower() == ".png"
    meta = {"path": label, "encoding": "base64" if binary else "utf-8", "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
    if caption:
        meta["caption"] = caption
    payload = "\n".join(textwrap.wrap(base64.b64encode(data).decode(), 100)) if binary else data.decode()
    assert not re.search(r'^~{32}', payload, re.M), label
    parts.append(f"\n### Embedded file: {label}\n\n<!-- ZEO-EMBED {json.dumps(meta, ensure_ascii=False)} -->\n{FENCE}{'base64' if binary else 'text'}\n{payload}\n{FENCE}\n")
    records.append((meta, data))


brief = ROOT / "projects/zero-employee/briefs/ZEO-APP-UNIFIED-EXPERIENCE-DISPOSITION-2026-09-08-Rev-2.md"
parts.append(brief.read_text())
embed(brief, "decision/" + brief.name)
for name in ["review-v4.png", "understanding-v4.png", "details-v4.png", "held-v4.png"]:
    embed(EVIDENCE / name, "screens/" + name, "CURRENT native hosted study — " + name + " — synthetic; no live connection or taste acceptance")
for name in ["ZEO-APP-briefing-shift-model-2026-09-08.md", "ZEO-APP-UNIFIED-EXPERIENCE-PRINCIPAL-BRIEF-2026-09-08.md", "runtime-principal-contract-2026-09-08.md"]:
    embed(EVIDENCE / name, "briefs/" + name)

parts.append("\n## Complete native study and supporting source\n\nExisting source is evidence of its stated scope, not a claim that its native consumer or remote integration exists. Source files retain code line order for direct examination. The new study is excluded from the two existing application build inputs.\n")
for p in sorted((RUNTIME / "app/DesignStudies").iterdir()):
    if p.is_file():
        embed(p, "source/" + str(p.relative_to(RUNTIME)))
embed(RUNTIME / "Makefile", "source/Makefile")
for name in SOURCE["files"]:
    embed(RUNTIME / name, "source/" + name)

parts.append("\n## Executed reference model and preserved evidence\n")
for name in ["zeo-attention-reference-v1.py", "zeo-attention-reference-v2.py"]:
    embed(ROOT / "tools/stream-instruments" / name, "model/" + name)
for p in sorted(EVIDENCE.iterdir()):
    if p.name in ["review-v4.png", "understanding-v4.png", "details-v4.png", "held-v4.png", "ZEO-APP-briefing-shift-model-2026-09-08.md", "ZEO-APP-UNIFIED-EXPERIENCE-PRINCIPAL-BRIEF-2026-09-08.md", "runtime-principal-contract-2026-09-08.md"]:
        continue
    embed(p, "evidence/" + p.name, "HISTORICAL rendering attempt — " + p.name if p.suffix == ".png" else None)
old = ROOT / "projects/zero-employee/evidence/console-screenshots-2026-09-08/window-run-201643/top-left.png"
embed(old, "historical/rejected-console-top-left.png", "EARLIER actual console screenshot — behavior evidence; Operator rejected its visual character")
for n in [18, 19, 20]:
    matches = list((ROOT / "projects/zero-employee/sow/zeo-app-emdash-recon").glob(f"*-SOW-{n}-*.md"))
    assert len(matches) == 1
    embed(matches[0], "record/" + matches[0].name)

parts.append(f"\n## Custody and next review\n\nThis packet embeds {len(records)} independently hashed files. The build script for this packet remains in the private corpus; the extractor above verifies the complete result independently. Code is at the exact commit stated at the top. The GitHub issue publication receipt supplies this packet's outer SHA-256 and a pinned download link after remote byte readback.\n\nThe immediate review is of the concrete visual direction and the reconciled implementation contract. The next implementation must use the same work across the actual client-to-matormini journey and produce the real PR receipt, hold/restart and shutdown evidence. This packet does not certify those outcomes from a study.\n")
content = "".join(parts)
with PACKET.open("x") as f:
    f.write(content)

pattern = r'^<!-- ZEO-EMBED (\{[^\n]+\}) -->\n~{32}[^\n]*\n(.*?)\n~{32}\n'
parsed = list(re.finditer(pattern, content, re.M | re.S))
assert len(parsed) == len(records)
for match, (expected, original) in zip(parsed, records):
    meta = json.loads(match.group(1))
    data = base64.b64decode(match.group(2)) if meta['encoding'] == 'base64' else match.group(2).encode()
    assert meta == expected and data == original
with tempfile.TemporaryDirectory(prefix="zeo-flat-review-verify-") as directory:
    helper = Path(directory) / "extract.py"
    helper.write_text(EXTRACTOR)
    subprocess.run([sys.executable, str(helper), str(PACKET), str(Path(directory) / "out")], check=True)
print(json.dumps({"packet": str(PACKET.relative_to(ROOT)), "bytes": PACKET.stat().st_size, "sha256": hashlib.sha256(PACKET.read_bytes()).hexdigest(), "embedded_files": len(records)}, indent=2))
