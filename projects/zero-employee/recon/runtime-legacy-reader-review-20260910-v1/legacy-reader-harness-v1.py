"""Container-only real old-reader proof, pinned independently to fleet receipts."""
import hashlib
import os
import pathlib
import subprocess

base = pathlib.Path("/tmp/zeo-fleet-proof-inputs-v1")
base.mkdir(mode=0o700)
old = base / "old-source"
subprocess.run(["git", "config", "--global", "--add", "safe.directory", "/woodpecker/src/.git"], check=True)
subprocess.run(["git", "clone", "--no-hardlinks", "--no-checkout", "/woodpecker/src", str(old)], check=True)
subprocess.run(["git", "checkout", "--detach", "35b7d99f29d065c33f9df055dfa4d5051e94f57b"], cwd=old, check=True)
assert not subprocess.check_output(["git", "status", "--porcelain"], cwd=old)
binary = base / "zeo-old"
subprocess.run(["go", "build", "-o", str(binary), "./cmd/zeo"], cwd=old, check=True)
digest = hashlib.sha256(binary.read_bytes()).hexdigest()
expected = "6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259"
assert digest == expected, ("independently pinned Linux old-reader digest mismatch", digest, expected)
print("LEGACY_READER_BINARY_SHA256=" + digest, flush=True)
subprocess.run(["go", "version", "-m", str(binary)], check=True)
env = os.environ.copy()
env["ZEO_LEGACY_ZEO_BINARY"] = str(binary)
result = subprocess.run(["go", "test", "-tags=legacy_reader_proof", "./internal/terminalactivation/...",
                         "-run", "TestOldBinary", "-count=1", "-v"],
                        cwd="/woodpecker/src", env=env)
raise SystemExit(result.returncode)
