"""(Runtime identities variant.) Build a flat review packet bound to the current HEAD of the zeoconnect worktree.

Usage: uv run python build_packet.py <revision-label> <reviewed-head> <verify-log>
Every file is read with `git show <rev>:<path>`, never from the working copy.
"""
import datetime, hashlib, re, subprocess, sys
from pathlib import Path

LABEL, PRIOR, LOG = sys.argv[1], sys.argv[2], Path(sys.argv[3])
ROOT = Path.cwd()
CORE = Path("/Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore")
OUT = Path(__file__).resolve().parent
BASE = PRIOR  # this change stands alone on main
CORE_REV = "355810c8a8b32c056ab6976115bb8869a316940b"


def git(*a, cwd=ROOT):
    return subprocess.check_output(["git", *a], cwd=cwd, text=True)


HEAD = git("rev-parse", "HEAD").strip()
assert not git("status", "--short").strip(), "worktree must be clean"
here = lambda p: git("show", f"{HEAD}:{p}")
core = lambda p: git("show", f"{CORE_REV}:{p}", cwd=CORE)
SECTIONS = [
    ("A. This change", [
        ("supabase/migrations/20260921210000_runtime_identities_and_tenant_policies.sql", here),
        ("app/tenancy.py", here),
        ("app/runtime_identity.py", here),
        ("app/main.py", here),
        ("app/identity/repository.py", here),
        ("app/enrollment/repository.py", here),
        ("app/connections/repository.py", here),
        ("app/broker/approvals.py", here),
        ("app/broker/artifacts.py", here),
        ("app/broker/execution_store.py", here),
        ("app/connectors/newsletter.py", here),
        ("app/connectors/kit_observation.py", here)]),
    ("B. What it builds on: configuration, engines, and the services above these repositories", [
        ("app/config.py", here), ("app/database.py", here),
        ("app/identity/devices.py", here), ("app/identity/schema.py", here),
        ("app/enrollment/oauth.py", here), ("app/enrollment/schema.py", here),
        ("app/broker/schema.py", here), ("app/broker/kernel_schema.py", here),
        ("app/connections/schema.py", here),
        ("app/custody/repository.py", here),
        ("app/identity/browser_store.py", here), ("app/identity/memberships.py", here)]),
    ("C. Every earlier migration (the table, role and policy history this one completes)", [
        (str(p.relative_to(ROOT)), here)
        for p in sorted((ROOT / "supabase" / "migrations").glob("*.sql"))
        if "20260921210000" not in p.name]),
    ("D. Tests", [
        ("tests/test_runtime_identity.py", here),
        ("tests/test_devices.py", here),
        ("tests/test_enrollment.py", here),
        ("tests/test_deployment.py", here)]),
    ("E. The role verifier that cannot be run here", [
        ("scripts/verify_custody_roles.py", here)]),
]

def fence(text):
    n = 3
    while "`" * n in text:
        n += 1
    return "`" * n


body, manifest = [], []
for title, files in SECTIONS:
    body.append(f"\n\n# {title}\n")
    for path, load in files:
        text = load(path)
        sha = hashlib.sha256(text.encode()).hexdigest()
        lines = len(text.splitlines())
        manifest.append((path, lines, sha))
        f = fence(text)
        lang = {".py": "python", ".sql": "sql"}.get(Path(path).suffix, "")
        body.append(f"\n## `{path}`\n\nsha256 `{sha}` · {lines} lines\n\n{f}{lang}\n{text.rstrip()}\n{f}\n")

preamble = (OUT / f"preamble-{LABEL}.md").read_text().replace("{HEAD}", HEAD)
delta = git("diff", "--stat", PRIOR, HEAD) + "\n" + git("diff", PRIOR, HEAD)
cumulative = git("diff", "--stat", BASE, HEAD) + "\n" + git(
    "diff", BASE, HEAD, "--", ".", ":(exclude)uv.lock")
lock = git("diff", BASE, HEAD, "--", "uv.lock")
log = re.sub(r"\x1b\[[0-9;]*[A-Za-z]|\x1b\(B", "", LOG.read_text())
commits = git("log", "--format=%H %ad %an%n    %s", "--date=iso-strict", f"{BASE}..{HEAD}")
now = datetime.datetime.now(datetime.UTC).strftime("%Y-%m-%dT%H:%M:%SZ")
head = preamble + f"\n**Generated:** {now} from a clean worktree at `{HEAD}`.\n\n## Manifest\n\n| Path | Lines | sha256 |\n|---|---:|---|\n"
head += "".join(f"| `{p}` | {n} | `{s}` |\n" for p, n, s in manifest)
head += f"\n## Commits in the cumulative range\n\n```\n{commits}```\n"
tail = (f"\n\n# F. Delta since the reviewed head `{PRIOR[:12]}..{HEAD[:12]}`\n\n````diff\n{delta.rstrip()}\n````\n"
        f"\n\n# G. Cumulative diff `{BASE[:12]}..{HEAD[:12]}`\n\n````diff\n{cumulative.rstrip()}\n````\n\n## `uv.lock` change\n\n````diff\n{lock.rstrip()}\n````\n"
        f"\n\n# H. Verification log at `{HEAD[:12]}`\n\nUnedited except that ANSI colour codes are stripped.\n\n````text\n{log.rstrip()}\n````\n")
packet = head + "".join(body) + tail
out = OUT / f"zeoconnect-review-packet-{LABEL}-{HEAD[:12]}.md"
out.write_text(packet)
print(out.name, len(packet.splitlines()), "lines", round(len(packet) / 1024), "KiB",
      hashlib.sha256(packet.encode()).hexdigest())
