# PROVES: Every decoded episode video frame equals the accepted pre-extraction movie.
# PAID-FAILURE: A shared import alone does not establish unchanged consumer pixels.
# proven-at: pending first execution
import hashlib
import json
from pathlib import Path
import subprocess
import sys
old, new, output = map(Path, sys.argv[1:])
records = []
for name in ("mator-speech", "profrod-speech", "quackster-speech", "mator-idle", "profrod-idle", "quackster-idle"):
    streams = []
    for root in (old, new):
        result = subprocess.run(["ffmpeg", "-v", "error", "-i", str(root / (name + ".mp4")), "-map", "0:v:0", "-f", "framemd5", "-"], check=True, capture_output=True)
        streams.append([line for line in result.stdout.decode().splitlines() if line and not line.startswith("#")])
    assert streams[0] and streams[0] == streams[1], (name, "decoded frame mismatch")
    record = {"name": name, "frames": len(streams[0]), "decodedFrameLedgerDigest": hashlib.sha256("\n".join(streams[0]).encode()).hexdigest(), "equal": True}
    records.append(record)
    print(json.dumps(record))
with output.open("x") as f:
    json.dump({"records": records, "totalFrames": sum(r["frames"] for r in records)}, f, indent=2)
    f.write("\n")
