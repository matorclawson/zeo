#!/usr/bin/env python3
"""Independently audit the eighteen output files and the unchanged measurement payload."""
# PROVES: Output ledger names, byte counts and hashes match disk and the previous run.
# PAID-FAILURE: A forwarded report claimed probe hashes that existed only in a separate file.
# proven-at: rodriveracom/org-zeroemployeeorg@2a70dc8c323d0b195def65025866d11aa826dbb5
import hashlib
import json
from pathlib import Path
import sys


def check(entry, data):
    assert type(entry["bytes"]) is int and entry["bytes"] == len(data)
    assert entry["sha256"] == hashlib.sha256(data).hexdigest()


new, old = map(Path, sys.argv[1:])
report = json.loads((new / "diagnostics.json").read_bytes())
outputs = report.pop("outputs")
expected = {f"{cast}-{mode}-negative-probe.{extension}"
            for cast in ("mator", "profrod", "quackster")
            for mode in "ABC" for extension in ("json", "png")}
assert len(outputs) == 18
assert {e["file"] for e in outputs} == expected
assert {p.name for p in new.iterdir()} == expected | {"diagnostics.json"}
for entry in outputs:
    assert set(entry) == {"file", "bytes", "sha256"}
    data = (new / entry["file"]).read_bytes()
    check(entry, data)
    assert data == (old / entry["file"]).read_bytes(), entry["file"]
    for bad in ({**entry, "bytes": entry["bytes"] + 1},
                {**entry, "sha256": "0" * 64}):
        try:
            check(bad, data)
        except AssertionError:
            pass
        else:
            raise AssertionError("Corrupt output metadata was accepted")
assert report == json.loads((old / "diagnostics.json").read_bytes())
assert sum(len(r["frames"]) for r in report["records"]) == 225
print(json.dumps({"outputsVerified": 18, "outputsByteIdenticalToPriorRun": 18,
                  "measurementPayloadUnchanged": True, "samples": 225,
                  "corruptMetadataRejected": 36}, sort_keys=True))
