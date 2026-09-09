#!/usr/bin/env python3
# PROVES: A shallow release checkout refuses missing source objects and the same bytes pass after fetching history.
# PAID-FAILURE: Sovereign Agent always-on-book-recon SOW-44, PR 94 hosted five receipt failures.
# proven-at: profrodai/sovereign-agent@4baba0a1c051d9d02af552b95a14a5b9c76f3f13
"""Run with an existing pytest Python, passing the Sovereign Agent checkout path."""
import pathlib
import subprocess
import sys
import tempfile

source = pathlib.Path(sys.argv[1]).resolve()
branch = subprocess.check_output(
    ["git", "branch", "--show-current"], cwd=source, text=True
).strip()
assert branch, "Provide a named branch with the source-bound release tests"
with tempfile.TemporaryDirectory(prefix="sa-release-history-") as temporary:
    root = pathlib.Path(temporary) / "repo"
    subprocess.run(
        ["git", "clone", "--quiet", "--depth", "1", "--branch", branch,
         source.as_uri(), str(root)], check=True
    )
    args = [sys.executable, "-m", "pytest", "-q",
            str(root / "tests/test_exercise_release_v5.py")]
    shallow = subprocess.run(args, cwd=root, capture_output=True, text=True)
    print("SHALLOW EXIT", shallow.returncode, flush=True)
    print(shallow.stdout, flush=True)
    assert shallow.returncode == 1 and "commit drift" in shallow.stdout
    subprocess.run(["git", "fetch", "--quiet", "--unshallow"], cwd=root, check=True)
    complete = subprocess.run(args, cwd=root, capture_output=True, text=True)
    print("FULL HISTORY EXIT", complete.returncode, flush=True)
    print(complete.stdout, flush=True)
    assert complete.returncode == 0, complete.stderr
print("PASS: missing source history reproduced; full history resolves identical receipt tests")
