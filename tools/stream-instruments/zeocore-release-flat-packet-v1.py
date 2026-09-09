#!/usr/bin/env python3
"""PROVES: a flat UTF-8 review packet round-trips every selected file by SHA256.
PAID-FAILURE: a ZIP or private source pointer is not self-contained review material.
proven-at: profrodai/zeocore@cbb875e42a4f6d56e6eefa8cd0095d46c71c2862
"""

import hashlib
import json
import re
import sys
from pathlib import Path


def main() -> None:
    specification = json.loads(Path(sys.argv[1]).read_text())
    output = Path(sys.argv[2])
    records = specification["records"]
    labels = [item["label"] for item in records]
    if len(labels) != len(set(labels)):
        raise ValueError("duplicate record label")
    packet = bytearray(specification["introduction"].encode())
    originals = {}
    for index, record in enumerate(records, 1):
        payload = Path(record["file"]).read_bytes()
        payload.decode("utf-8")
        meta = {"record": index, "path": record["label"], "bytes": len(payload),
                "sha256": hashlib.sha256(payload).hexdigest(), "source": record["source"]}
        fence = b"`" * max(4, 1 + max(
            (len(match.group()) for match in re.finditer(rb"`+", payload)), default=0))
        packet.extend(("<!-- ZEO-REVIEW-FILE " + json.dumps(meta) + " -->\n\n").encode())
        packet.extend(fence + b"\n" + payload + b"\n" + fence + b"\n\n")
        originals[meta["path"]] = payload
    with output.open("xb") as stream:
        stream.write(packet)
    # Parse the persisted file independently using explicit payload lengths.
    persisted = output.read_bytes()
    cursor = 0
    found = {}
    marker = re.compile(rb"<!-- ZEO-REVIEW-FILE (\{[^\n]+\}) -->\n\n(`{4,})\n")
    while match := marker.search(persisted, cursor):
        meta = json.loads(match.group(1))
        end = match.end() + meta["bytes"]
        payload = persisted[match.end():end]
        if hashlib.sha256(payload).hexdigest() != meta["sha256"]:
            raise ValueError("record digest mismatch")
        suffix = b"\n" + match.group(2) + b"\n\n"
        if persisted[end:end + len(suffix)] != suffix:
            raise ValueError("record fence mismatch")
        if meta["path"] in found:
            raise ValueError("duplicate parsed record")
        found[meta["path"]] = payload
        cursor = end + len(suffix)
    if found != originals:
        raise ValueError("round-trip record inventory or bytes differ")
    print(json.dumps({"path": str(output), "records": len(found),
                      "bytes": len(persisted),
                      "sha256": hashlib.sha256(persisted).hexdigest()}, indent=2))


if __name__ == "__main__":
    main()
