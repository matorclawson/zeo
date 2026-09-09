"""Run the required governance gate once over an exact committed range.

Supersedes v1 for hosted CI with released legacy CLI compatibility.
Pinned local images can continue using v1 with their known batch-capable CLI.
Known debt comes from the integration base, never a candidate's new exemption.
"""

import argparse
from concurrent.futures import ThreadPoolExecutor
import re
import subprocess


def governance(path: str) -> bool:
    return path.endswith(".md") and any(part in {"sow", "ruling"} for part in path.split("/")[:-1])


def changed_paths(raw: bytes) -> list[str]:
    fields = raw.decode("utf-8").split("\0")
    if fields[-1] != "":
        raise ValueError("incomplete Git diff")
    fields.pop()
    paths = []
    while fields:
        status = fields.pop(0)
        count = 2 if status.startswith(("R", "C")) else 1
        if not status or len(fields) < count:
            raise ValueError("invalid Git diff")
        names, fields = fields[:count], fields[count:]
        if status.startswith(("D", "R")) and any(governance(name) for name in names):
            raise ValueError("append-only governance deletion or rename")
        if governance(names[-1]) and status[0] in "ACMT":
            paths.append(names[-1])
    return sorted(set(paths))


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--base", required=True)
    parser.add_argument("--head", required=True)
    parser.add_argument("--zeo", default="zeo")
    args = parser.parse_args()
    if any(re.fullmatch(r"[a-f0-9]{40}", value) is None for value in (args.base, args.head)):
        parser.error("base and head must be full commit IDs")
    subprocess.run(["git", "merge-base", "--is-ancestor", args.base, args.head], check=True)
    actual = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    if actual != args.head:
        raise ValueError("checkout differs from requested head")
    raw = subprocess.check_output(["git", "diff", "--name-status", "-z", "--find-renames", f"{args.base}...{args.head}", "--"])
    paths = changed_paths(raw)
    debt = subprocess.run(["git", "show", f"{args.base}:.github/zeo-ci-known-debt-ruling366.txt"], capture_output=True, text=True)
    # Missing exemption files grant no exemptions; neither errors nor new files
    # can make a changed governance artifact disappear from the check.
    exemptions = set(debt.stdout.splitlines()) if debt.returncode == 0 else set()
    paths = [path for path in paths if path not in exemptions]
    subprocess.run(["python3", "tools/brief-registry/check_brief_numbers.py", "."], check=True)
    if paths:
        help_result = subprocess.run([args.zeo, "help", "--all"], capture_output=True, text=True, check=True)
        if "--commit-check PATH [PATH ...]" in help_result.stdout:
            subprocess.run([args.zeo, "--commit-check", *paths], check=True)
        else:
            # Released legacy parsers may silently select only the last path.
            # Explicit per-file calls preserve coverage until the batch CLI ships.
            def check(path: str) -> int:
                return subprocess.run([args.zeo, "--commit-check", path]).returncode
            with ThreadPoolExecutor(max_workers=4) as workers:
                results = list(workers.map(check, paths))
            if any(results):
                raise RuntimeError("one or more required governance validations failed")
    print(f"Required governance passed for {len(paths)} changed artifacts")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
