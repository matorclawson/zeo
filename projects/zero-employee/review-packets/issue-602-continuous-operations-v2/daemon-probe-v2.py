#!/usr/bin/env python3
# PROVES: Built CLI reaches a real isolated daemon across restart and refuses unattended delivery before credentials.
# PAID-FAILURE: Library presence and mocked callbacks do not prove the shipped commands reach the standing runtime.
# proven-at: rodriveracom/zero-employee@f4f1b7807a10f4b41ee69e72321e3fe1c0814d37
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time

checkout, binary, output = map(lambda x: Path(x).resolve(), sys.argv[1:])
head = subprocess.check_output(["git", "-C", str(checkout), "rev-parse", "HEAD"]).decode().strip()
assert not subprocess.check_output(["git", "-C", str(checkout), "status", "--porcelain"])
digest = hashlib.sha256(binary.read_bytes()).hexdigest()
build = subprocess.check_output(["go", "version", "-m", str(binary)]).decode()
assert f"vcs.revision={head}" in build and "vcs.modified=false" in build
receipt = {"head": head, "binary_sha256": digest, "probe": "isolated daemon and actual CLI; no live provider or GitHub mutation", "rounds": []}

with tempfile.TemporaryDirectory(prefix="zeo-ops-", dir="/tmp") as root:
    for number in range(2):
        log = Path(root) / f"daemon-{number}.log"
        with log.open("wb") as capture:
            process = subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", root], stdout=capture, stderr=capture)
            try:
                deadline = time.monotonic() + 10
                while True:
                    assert process.poll() is None, log.read_text()
                    ready = subprocess.run([str(binary), "capacity", "status", "--runtime-root", root], capture_output=True, timeout=2)
                    if ready.returncode == 0:
                        assert json.loads(ready.stdout) == []
                        break
                    assert time.monotonic() < deadline, ready.stderr.decode()
                    time.sleep(.05)
                operations = json.loads(subprocess.check_output([str(binary), "operations", "status", "--runtime-root", root], timeout=3))
                assert operations["capacity"] == [] and operations["deliveries"] == []
                assert operations["accepted_business_outcomes"] is None
                invalid = Path(root) / "invalid.json"
                invalid.write_text("{}")
                refused = subprocess.run([str(binary), "delivery", "enqueue", "--runtime-root", root, "--file", str(invalid)], capture_output=True, timeout=3)
                assert refused.returncode != 0 and b"delivery_authority_unavailable" in refused.stderr
                queue = json.loads(subprocess.check_output([str(binary), "delivery", "queue", "--runtime-root", root], timeout=3))
                assert queue == []
                receipt["rounds"].append({"round": number, "pid": process.pid, "operations": operations, "unattended_delivery_refused": True, "queue": queue})
            finally:
                process.terminate()
                try:
                    process.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait(timeout=3)
                    raise AssertionError("owned canary daemon failed graceful shutdown")
            assert process.returncode == 0, log.read_text()
assert receipt["rounds"][0]["pid"] != receipt["rounds"][1]["pid"]
assert hashlib.sha256(binary.read_bytes()).hexdigest() == digest
assert not subprocess.check_output(["git", "-C", str(checkout), "status", "--porcelain"])
with output.open("x") as file:
    json.dump(receipt, file, indent=2)
    file.write("\n")
print(json.dumps(receipt, indent=2))
