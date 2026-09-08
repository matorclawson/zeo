"""PROVES: Explicit source and native media records round-trip by byte hash.
PAID-FAILURE: Prior reviewers received method evidence without native cast renders.
proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
"""

import base64
import hashlib
import json
import pathlib
import re
import sys

org, code, zeocore, media, output = map(pathlib.Path, sys.argv[1:])
records = {}


def add(label, file):
    assert label not in records, label
    records[label] = pathlib.Path(file).read_bytes()


add("review/bible.md", org / "projects/ducktyper/briefs/ducktyper-ir-bible-paper-performance-v3-2026-09-08.md")
add("review/reviewers.json", org / "projects/ducktyper/briefs/evidence/paper-performance-reviews-round1-2026-09-08.json")
add("review/portable-replay.json", org / "projects/ducktyper/briefs/evidence/paper-performance-portable-replay-v1-2026-09-08.json")
for relative in ["packages/rigging/src", "packages/rigging/tests"]:
    for file in sorted((code / relative).rglob("*.ts")):
        add("code/" + str(file.relative_to(code)), file)
for relative in ["packages/rigging/package.json", "packages/episode-ir/src/articulated.ts", "packages/episode-ir/tests/unit/articulated.test.ts", "packages/cli/src/commands/rigging.ts"]:
    add("code/" + relative, code / relative)
for name in ["dtp3-paper-cast-comparison-v3.mts", "dtp3-paper-staff-contact-v3.mts", "dtp3-noclip-timing-probe-v2.cjs"]:
    add("instruments/" + name, org / "tools/stream-instruments" / name)
add("review/noclip-timing-probe-v2.json", pathlib.Path("/tmp/dtp3-noclip-timing-probe-v2.json"))
construction = media / "paper-construction-comparison-v2"
add("construction/protocol.json", construction / "protocol.json")
add("construction/review.html", construction / "review.html")
for character in ["mator", "profrod", "quackster"]:
    for file in sorted((construction / character).glob("*")):
        if file.is_file():
            add("construction/" + str(file.relative_to(construction)), file)
    for mode in ["A", "B", "C"]:
        directory = construction / character / mode
        for file in sorted(directory.iterdir()):
            if file.is_file():
                add("construction/" + str(file.relative_to(construction)), file)
        for name in ["build.json", "evaluation.json", "sheet.json"]:
            add(f"construction/{character}/{mode}/build/{name}", directory / "build" / name)
        for index in [0, 3, 9, 14, 18, 23]:
            for extension in ["png", "json"]:
                name = f"frames/{index:06d}.{extension}"
                add(f"construction/{character}/{mode}/build/{name}", directory / "build" / name)
staff = media / "paper-staff-contact-v2"
for file in sorted(staff.iterdir()):
    if file.is_file():
        add("staff/" + file.name, file)
for name in ["build.json", "evaluation.json", "sheet.json"]:
    add("staff/build/" + name, staff / "build" / name)
for index in [0, 6, 11, 12, 18, 23]:
    for extension in ["png", "json"]:
        name = f"frames/{index:06d}.{extension}"
        add("staff/build/" + name, staff / "build" / name)


for relative in ["packages/episode-ir/src/articulated-speech.ts", "packages/episode-ir/src/articulated-audio.ts", "packages/episode-ir/src/schema.ts", "packages/episode-ir/docs/articulated-speech-v1.md", "packages/episode-ir/tests/unit/articulated-speech.test.ts", "packages/comic-episodes/src/EpisodeComposition.tsx", "packages/comic-episodes/src/dispatchers/ArticulatedDispatcher.tsx", "packages/comic-episodes/src/loader.ts"]:
    add("code/" + relative, code / relative)
for directory in ["src/zeo_core/integrations/gemini", "src/zeo_core/connections"]:
    for file in sorted((zeocore / directory).rglob("*.py")):
        add("zeocore/" + str(file.relative_to(zeocore)), file)
for relative in ["tests/test_integrations/test_gemini_images.py", "docs/integrations/gemini-images.md"]:
    add("zeocore/" + relative, zeocore / relative)
for name in ["dtp3-masked-joint-prepare-v1.mjs", "dtp3-masked-joint-prepare-v2.mjs", "dtp3-masked-joint-dispatch-v1.mjs", "dtp3-masked-joint-process-v1.mts", "dtp3-cast-facial-recon-v1.mjs", "dtp3-cast-speech-demo-v1.mts", "dtp3-cast-speech-audit-v1.mjs"]:
    add("instruments/" + name, org / "tools/stream-instruments" / name)
for rootname in ["masked-joint-commissioning-v2", "masked-joint-results-v1", "cast-facial-recon-v1", "cast-speech-demo-v1"]:
    root = media / rootname
    for file in sorted(root.rglob("*")):
        if not file.is_file():
            continue
        rel = file.relative_to(root)
        if file.name in {"response.raw.json", "request.json"}:
            # Outcomes carry sanitized response status; image bytes and exact prompts/refs are separate.
            continue
        if "preview-frames" in rel.parts:
            continue
        if "frames" in rel.parts:
            if file.suffix != ".png" or file.stem not in {"000000", "000003", "000006", "000009", "000012", "000023"}:
                continue
        add(rootname + "/" + str(rel), file)
for name in ["cast-speech-audit-v1.json", "actual-consumer-receipt-v1.json", "mator-actual-episode-speech-v1.mp4", "mator-actual-episode-speech-frame-v1.png"]:
    add("consumer/" + name, media / name)
for name in ["direct-speech-root-v1.tsx", "direct-speech-props-v1.json"]:
    add("consumer/" + name, code / ".llm/rigging" / name)
add("consumer/remotion-render.log", pathlib.Path("/tmp/dtp3-actual-speech-browser-v1.log"))

header = """# Paper performance, bound speech and governed image commissioning

**Created:** 2026-09-08 · **Status:** FINDING · **Code:** 85631309e04b3153f971aaefb77149a5d17ebe43

One flat Markdown file contains the implementation addendum, source/tests, reviewer
comments, portable reproduction scripts, native source parts, every-exposure contact
sheets and selected native before/stress/return frames. Each embedded record has its
path, encoding, byte count and SHA256. No access to a private sibling repo is needed to
inspect these records. Running the full repository gate still needs its pinned checkout
and existing dependencies. No game assets or credentials are included.

The code implements registered region states, exact visual events, scene-wide order,
moving contact/C0 checks, material restrictions and protected state-choice optimization.
Rigging has 109 passing tests; the full repository gate passed. All candidate artwork
remains UNKNOWN for production. C is an authored edge experiment, not an accepted style.
The separate grip swap changes the registration canvas of canonical grip art; it does
not claim a newly commissioned alternate grip pose. New records include implemented bound
speech, the ZeoCore connector at ec3fbd4433dd85e877a478c34b758c17c8ab5018, three speech
clips, failed direct image pilots and an actual local EpisodeComposition render. Live
Runtime authority, canonical renderer and production art qualification remain outstanding.
The authored scripts retain local path recipes; portable inspection uses the extracted
records. The new speech review.html plays the included complete MP4s. No live model
call is needed to inspect the packet, and dispatch scripts must not be replayed casually.

Review requests:

0. Review Bible sections 11–14 and new speech/connector source against their exact heads.
   Inspect all three full speech clips and the rejected model results. Challenge audio
   identity/duration, dispatch ambiguity and cross-project artifact isolation.

1. Falsify the new contracts with a concrete counterexample, especially event boundaries,
   changing registration, moving contact, state-choice grants and scene interleaving.
2. Inspect each character's A/B/C all-exposures.png and native stress frames. Identify
   stationary fragments, unintended gaps, wrong garment ownership or doubled edges.
   Please name the character, mode and frame; do not infer acceptance from a passing test.
3. Inspect staff/swap-before.png and staff/swap-at.png with their resolved JSON. Distinguish
   the measured registration/contact proof from missing alternate-pose art qualification.

The all-exposure sheets show all 24 output exposures at 256 pixels per thumbnail. Selected
frames are embedded at native 1024 resolution. Other full-size frame bytes can be rebuilt
from the included source parts and authored IR; their exact expected digests are in each
build manifest. The original interactive HTML expects that complete rebuilt frame set.

To extract all records with Python's standard library, save this file as packet.md and run:

```python
import base64, hashlib, json, pathlib, re
text = pathlib.Path('packet.md').read_text()
root = pathlib.Path('paper-review').resolve()
for match in re.finditer(r'^PAPER_RECORD ([^\\n]+)\\n~~~~~~~~\\n(.*?)\\n~~~~~~~~\\nPAPER_END$', text, re.M | re.S):
    meta = json.loads(match[1])
    raw = base64.b64decode(match[2]) if meta['encoding'] == 'base64' else match[2].encode()
    assert len(raw) == meta['bytes'] and hashlib.sha256(raw).hexdigest() == meta['sha256']
    target = (root / meta['path']).resolve()
    assert target.is_relative_to(root)
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(raw)
```

For native-frame replay, use dt rigging freeze with the extracted production.json and
assets.json. The two private study scripts take CODE_ROOT, the prior canonical study
root, and a fresh output directory; their source is included for auditing mask recipes.
The extracted production and inventory files are sufficient for rendering without
rerunning that earlier study.

"""
chunks = [header, records["review/bible.md"].decode(), "\n\n## Embedded records\n"]
for label, raw in records.items():
    try:
        content = raw.decode("utf8")
        assert "\x00" not in content and "~~~~~~~~" not in content
        encoding = "utf8"
    except (UnicodeDecodeError, AssertionError):
        content = base64.b64encode(raw).decode()
        encoding = "base64"
    meta = {"path": label, "bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(), "encoding": encoding}
    chunks.append("\nPAPER_RECORD " + json.dumps(meta, separators=(",", ":")) + "\n~~~~~~~~\n" + content + "\n~~~~~~~~\nPAPER_END\n")
text = "".join(chunks)
matches = list(re.finditer(r"^PAPER_RECORD ([^\n]+)\n~~~~~~~~\n(.*?)\n~~~~~~~~\nPAPER_END$", text, re.M | re.S))
assert len(matches) == len(records)
for match in matches:
    meta = json.loads(match[1])
    raw = base64.b64decode(match[2]) if meta["encoding"] == "base64" else match[2].encode()
    assert raw == records[meta["path"]]
payload = text.encode()
assert len(payload) < 95_000_000
with output.open("xb") as handle:
    handle.write(payload)
print(json.dumps({"path": str(output), "records": len(records), "bytes": len(payload), "sha256": hashlib.sha256(payload).hexdigest()}))
