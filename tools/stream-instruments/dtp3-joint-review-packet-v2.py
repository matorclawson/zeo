#!/usr/bin/env python3
"""Build a bounded flat review file; original paint stays outside this packet."""
# PROVES: Every embedded text record has an exact hash and the complete file is below 1 MB.
# PAID-FAILURE: Repeated raster IR and video made elder forwarding packets 14 to 76 MB.
# proven-at: rodriveracom/org-zeroemployeeorg@8dbd30e62e26bb98cc23c1adec7997ccc54e0dfa
import hashlib
import json
from pathlib import Path
import sys

org, media, output = map(Path, sys.argv[1:])
brief = org / "projects/ducktyper/briefs"
content = (brief / "ducktyper-ir-bible-joint-diagnostics-v2-2026-09-09.md").read_text()
content += "\n## Self-contained measurement appendix\n\n"
content += ("All records below are UTF-8 text. The original rasters are not embedded; "
            "this packet supports source and numerical review, not independent native-paint "
            "inspection or full replay without the hash-pinned local inputs. "
            "The instrument's --self-test runs without cast assets.\n\n")
sources = [
    ("instrument.mts", org / "tools/stream-instruments/dtp3-joint-diagnostics-v4.mts"),
    ("diagnostics.json", brief / "evidence/joint-diagnostics-v4-2026-09-09.json"),
    ("elder-replies.json", brief / "evidence/elder-review-replies-v1-2026-09-09.json"),
    ("elder-corrections.json", brief / "evidence/elder-review-replies-v2-2026-09-09.json"),
    ("source-protocol.json", media / "cross-cast-canonical-parts-v3/protocol.json"),
    ("comparison-protocol.json", media / "paper-construction-comparison-v2/protocol.json"),
]
for name, source in sources:
    data = source.read_bytes()
    text = data.decode("utf-8")
    assert "~~~~~~~~~~~~" not in text
    record = {"path": name, "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
    content += "<!-- JOINT_RECORD " + json.dumps(record, separators=(",", ":")) + " -->\n"
    content += "~~~~~~~~~~~~text\n" + text + "\n~~~~~~~~~~~~\n<!-- JOINT_END -->\n\n"
data = content.encode("utf-8")
assert len(data) < 1_000_000, f"Forwarding budget exceeded: {len(data)}"
with output.open("xb") as handle:
    handle.write(data)
print(json.dumps({"file": str(output), "bytes": len(data), "records": len(sources),
                  "sha256": hashlib.sha256(data).hexdigest()}))
