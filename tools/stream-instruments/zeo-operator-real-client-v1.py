#!/usr/bin/env python3
# PROVES: compiled Swift client reads a configured real Go gateway and daemon.
# PAID-FAILURE: a schema-compatible fixture is not evidence of a wired client.
# proven-at: pending first execution on master/zeo-unified-operator-20260909
import datetime as dt
import json
import pathlib
import subprocess
import sys
import tempfile
import time

repo = pathlib.Path(sys.argv[1]).resolve()
binary = repo / "build/operator-client/zeo"
client = repo / "build/operator-client/tests"
with tempfile.TemporaryDirectory(prefix="zeo-native-", dir="/tmp") as directory:
    root = pathlib.Path(directory)
    now = dt.datetime.now(dt.timezone.utc)
    stamp = lambda delta: (now + dt.timedelta(seconds=delta)).isoformat()
    scope = {"organization_id": "qualification", "project_id": "native-client"}
    settings = {"operator_id": "qualification", "shift_id": "qualification", "revision": 1, "timezone": "Europe/London", "availability_source": "DECLARED", "valid_until": stamp(7200), "projects": [scope], "windows": [{"id": "later", "start": stamp(600), "end": stamp(3600)}], "rest": [], "policy": {"max_prepared": 10, "window_exceptions": [], "rest_exceptions": []}}
    device = {"id": "native-test", "operator_id": "qualification", "revision": 1, "revoked": False, "expires_at": stamp(7200), "scopes": [scope], "capabilities": ["read", "plan"], "bindings": []}
    def save(name, value):
        path = root / name
        path.write_text(json.dumps(value))
        path.chmod(0o600)
        return path
    for command, value in [("configure", settings), ("enroll", device)]:
        subprocess.run([str(binary), "operator", command, "--runtime-root", str(root), "--file", str(save(command + ".json", value))], check=True, stdout=subprocess.DEVNULL)
    state = json.loads((root / "operator/state.json").read_text())
    connection = {"mode": "local", "executable": str(binary), "runtimeRoot": str(root), "deviceID": device["id"], "serverID": state["epoch"], "operatorID": settings["operator_id"]}
    config = save("connection.json", connection)
    with (root / "daemon.log").open("w") as output:
        daemon = subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=output, stderr=output)
        try:
            for _ in range(100):
                if (root / "service/zeo.sock").exists():
                    break
                if daemon.poll() is not None:
                    raise RuntimeError("qualification daemon stopped before opening its socket")
                time.sleep(.05)
            subprocess.run([str(client), "--connect", str(config)], check=True)
            assert daemon.poll() is None, "client close stopped the runtime"
            print("PASS native client disconnect leaves real daemon running")
        finally:
            daemon.terminate()
            daemon.wait(timeout=15)
