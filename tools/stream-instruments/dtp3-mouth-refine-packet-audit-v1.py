# PROVES: Every embedded text/image digest and every local output ledger entry matches actual bytes.
# PAID-FAILURE: A forwarding summary omitted the new outputs its prose claimed to include.
# proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import base64
import hashlib
import json
import re
import sys
from pathlib import Path

packet, org, media = map(Path, sys.argv[1:4])
data = packet.read_bytes()
assert len(data) < 1_000_000
source = data.decode()
records = re.findall(
    r"## Embedded record: ([^\n]+)\n\nBytes: (\d+); SHA256: ([a-f0-9]{64})\n\n~~~~~~~~~~text\n(.*?)~~~~~~~~~~\n",
    source,
    re.S,
)
assert len(records) == 19
assert len({r[0] for r in records}) == 19
for name, size, digest, text in records:
    framed = text.encode()
    payload = framed[:int(size)]
    assert framed[int(size):] in (b"", b"\n")
    assert len(payload) == int(size)
    assert hashlib.sha256(payload).hexdigest() == digest
    root = org if name.startswith(("projects/", "tools/")) else media
    target = (root / name).resolve()
    assert target.is_relative_to(root.resolve())
    assert target.read_bytes() == payload
images = re.findall(
    r"JPEG bytes: (\d+); SHA256: ([a-f0-9]{64})\n\n<img alt=\"([^\"]+)\" src=\"data:image/jpeg;base64,([^\"]+)\">",
    source,
)
assert len(images) == 2
for size, digest, name, encoded in images:
    payload = base64.b64decode(encoded, validate=True)
    assert len(payload) == int(size)
    assert hashlib.sha256(payload).hexdigest() == digest
    assert (media / "mouth-refine-review-v1" / name).read_bytes() == payload
ledger = json.loads(next(r[3] for r in records if r[0] == "mouth-refine-review-v1/outputs.json"))
assert len(ledger["outputs"]) == 391
assert len({r["file"] for r in ledger["outputs"]}) == 391
for row in ledger["outputs"]:
    target = (media / row["file"]).resolve()
    assert target.is_relative_to(media.resolve())
    payload = target.read_bytes()
    assert len(payload) == row["bytes"]
    assert hashlib.sha256(payload).hexdigest() == row["sha256"]
print(json.dumps({"textRecords": len(records), "images": len(images), "outputs": 391,
                  "packetBytes": len(data), "packetSha256": hashlib.sha256(data).hexdigest(),
                  "qualification": "Byte identity only; no art acceptance"}))
