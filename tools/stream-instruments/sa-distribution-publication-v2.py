"""PROVES: anonymous published file bodies match a clean, exact Git revision.
PAID-FAILURE: locally present teaching downloads previously returned public 404s.
proven-at: profrodai/sovereign-agent@3dafb073c199129e107fea2aab53676a31e463b4; v1 receipt, identical executable AST.
"""

from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import UTC, datetime
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from urllib.request import urlopen

root, sha, output = Path(sys.argv[1]).resolve(), sys.argv[2], Path(sys.argv[3])
assert not output.exists(), "refuse to overwrite publication evidence"
assert subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=root, text=True).strip() == sha
assert not subprocess.check_output(["git", "status", "--porcelain"], cwd=root, text=True)
paths = subprocess.check_output(["git", "ls-files", "book"], cwd=root, text=True).splitlines()
paths += ["README.md", "CONTRIBUTING.md", "docs/book-migration-20260909.md", "docs/book-distribution-20260910.md"]


def verify(path):
    expected = hashlib.sha256((root / path).read_bytes()).hexdigest()
    url = f"https://raw.githubusercontent.com/profrodai/sovereign-agent/{sha}/{path}"
    for attempt in range(3):
        try:
            with urlopen(url, timeout=90) as response:
                data, status = response.read(), response.status
            actual = hashlib.sha256(data).hexdigest()
            return {"path": path, "url": url, "status": status, "bytes": len(data), "sha256": actual,
                    "expectedSha256": expected, "match": actual == expected and status == 200}
        except Exception as exc:
            if attempt == 2:
                return {"path": path, "url": url, "match": False, "error": str(exc)}
            time.sleep(2)


results = []
with ThreadPoolExecutor(max_workers=6) as pool:
    for future in as_completed([pool.submit(verify, path) for path in paths]):
        results.append(future.result())
        if len(results) % 50 == 0:
            print(f"Verified {len(results)}/{len(paths)}", flush=True)
results.sort(key=lambda row: row["path"])
failures = [row for row in results if not row["match"]]
receipt = {"sourceCommit": sha, "checkedAtUtc": datetime.now(UTC).isoformat(),
           "method": "Anonymous public raw HTTP GET; complete body SHA256 against the clean committed worktree",
           "count": len(results), "bytes": sum(row.get("bytes", 0) for row in results),
           "failures": len(failures), "files": results}
output.write_text(json.dumps(receipt, indent=2) + "\n")
print(json.dumps({key: value for key, value in receipt.items() if key != "files"}), flush=True)
for row in failures:
    print(json.dumps(row), flush=True)
raise SystemExit(bool(failures))
