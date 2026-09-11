"""PROVES: a test cannot restore an inherited managed relay root by undoing its own patches.
PAID-FAILURE: host pre-push fixture p-second appeared in the operating authority registry.
proven-at: PENDING isolated Linux execution. Never run on the operating host.
"""
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

with tempfile.TemporaryDirectory(prefix="root-managed-relay-sentinel-") as temporary:
    sentinel = Path(temporary)
    sentinel.chmod(0o700)
    (sentinel / "custody-marker").write_bytes(b"not-a-test-corpus\n")
    before = {str(f.relative_to(sentinel)): hashlib.sha256(f.read_bytes()).hexdigest()
              for f in sentinel.rglob("*") if f.is_file()}
    env = os.environ.copy()
    env["ZEO_RELAY_ROOT"] = str(sentinel.resolve())
    result = subprocess.run(
        ["uv", "run", "pytest", "-q",
         "tests/test_relay.py::test_principal_bootstrap_marker_window_is_structurally_impossible"],
        env=env, text=True, capture_output=True, timeout=120)
    print(result.stdout)
    print(result.stderr)
    after = {str(f.relative_to(sentinel)): hashlib.sha256(f.read_bytes()).hexdigest()
             for f in sentinel.rglob("*") if f.is_file()}
    record = sentinel / "principal-authority.json"
    print(json.dumps({"suite_exit": result.returncode, "before": before, "after": after,
                      "unexpected_authority": json.loads(record.read_text()) if record.exists() else None}))
    assert after == before, "pytest escaped its corpus into the inherited managed relay root"
    assert result.returncode == 0, "the isolated corpus invariant must still pass"
