#!/usr/bin/env python3
"""Read only the existing coordinator's status; never start or mutate it."""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import socket
import stat
import struct
import uuid

parser = argparse.ArgumentParser()
parser.add_argument("--runtime-root", required=True)
parser.add_argument("--expected-head", required=True)
parser.add_argument("--output", required=True)
args = parser.parse_args()
root = Path(args.runtime_root)
output = Path(args.output)
assert root.is_absolute() and output.is_absolute()
assert not output.exists(), "refusing to overwrite evidence"
endpoint = root / "service" / "zeo.sock"
info = endpoint.stat()
assert stat.S_ISSOCK(info.st_mode) and info.st_uid == os.getuid()
assert stat.S_IMODE(info.st_mode) == 0o600
request_id = "principal_status_" + uuid.uuid4().hex
request = {"api_version": 1, "request_id": request_id, "method": "status", "params": {}}
payload = json.dumps(request).encode()
def read_exact(conn, count):
    pieces = bytearray()
    while len(pieces) < count:
        piece = conn.recv(count - len(pieces))
        if not piece:
            raise RuntimeError("status response ended early")
        pieces.extend(piece)
    return bytes(pieces)
with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as conn:
    conn.settimeout(5)
    conn.connect(str(endpoint))
    conn.sendall(struct.pack(">I", len(payload)) + payload)
    length = struct.unpack(">I", read_exact(conn, 4))[0]
    assert 0 < length <= 1048576
    raw = read_exact(conn, length)
response = json.loads(raw)
identity_ok = response.get("api_version") == 1 and response.get("request_id") == request_id
result = response.get("result", {})
passed = identity_ok and not response.get("error") and result.get("ready") is True and result.get("runtime_release_sha") == args.expected_head and result.get("build_identity_available") is True and result.get("build_identity_modified") is False
record = {"captured_at": datetime.datetime.now(datetime.timezone.utc).isoformat(), "socket": str(endpoint), "expected_head": args.expected_head, "request": request, "response": response, "response_sha256": hashlib.sha256(raw).hexdigest(), "state": "PASSED" if passed else "FAILED", "scope": "Read-only live coordinator status; process and fleet custody are separate checks"}
fd = os.open(output, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
with os.fdopen(fd, "w") as stream:
    json.dump(record, stream, indent=2)
    stream.write("\n")
print(json.dumps(record))
raise SystemExit(0 if passed else 1)
