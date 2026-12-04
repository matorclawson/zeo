"""Build a flat review packet bound to the current HEAD of the zeoconnect worktree.

Usage: uv run python build_packet.py <revision-label> <reviewed-head> <verify-log>
Every file is read with `git show <rev>:<path>`, never from the working copy.
"""
import datetime, hashlib, re, subprocess, sys
from pathlib import Path

LABEL, PRIOR, LOG = sys.argv[1], sys.argv[2], Path(sys.argv[3])
ROOT = Path.cwd()
CORE = Path("/Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore")
OUT = Path(__file__).resolve().parent
BASE = "05550cd6350dd7eac2f3c8c37a004d3d336bd64c"
CORE_REV = "355810c8a8b32c056ab6976115bb8869a316940b"


def git(*a, cwd=ROOT):
    return subprocess.check_output(["git", *a], cwd=cwd, text=True)


HEAD = git("rev-parse", "HEAD").strip()
assert not git("status", "--short").strip(), "worktree must be clean"
here = lambda p: git("show", f"{HEAD}:{p}")
core = lambda p: git("show", f"{CORE_REV}:{p}", cwd=CORE)
SECTIONS = [
    ("A. Refresh and custody implementation", [
        ("app/connectors/revolut_enrollment.py", here),
        ("app/connectors/revolut_credentials.py", here),
        ("app/connectors/revolut_auth.py", here),
        ("app/connections/repository.py", here),
        ("app/connections/models.py", here),
        ("app/connections/availability.py", here)]),
    ("B. Existing ZEOconnect contracts this code depends on", [
        ("app/custody/__init__.py", here), ("app/custody/envelope.py", here),
        ("app/custody/repository.py", here), ("app/custody/supabase.py", here),
        ("app/custody/schema.py", here), ("app/connections/schema.py", here),
        ("app/broker/member.py", here), ("app/identity/browser_store.py", here),
        ("app/enrollment/oauth.py", here)]),
    (f"C. Imported zeocore contracts at the pinned revision {CORE_REV[:8]}", [
        ("src/zeo_core/contracts/connections/__init__.py", core),
        ("src/zeo_core/contracts/connections/identity.py", core),
        ("src/zeo_core/integrations/revolut/__init__.py", core),
        ("src/zeo_core/integrations/revolut/models.py", core),
        ("src/zeo_core/integrations/revolut/transport.py", core),
        ("src/zeo_core/integrations/revolut/client.py", core)]),
    ("D. Migrations", [
        ("supabase/migrations/20260920190000_connection_credential_state.sql", here),
        ("supabase/migrations/20260920203000_credential_refresh_states.sql", here),
        ("supabase/migrations/20260921020000_credential_suspension.sql", here),
        ("supabase/migrations/20260921033000_credential_cleanup_obligations.sql", here),
        ("supabase/migrations/20260921150000_idempotent_dek_revoke.sql", here),
        ("supabase/migrations/20260921151000_credential_envelope_enumeration.sql", here),
        ("supabase/migrations/20260921180000_revolut_enrollments.sql", here),
        ("supabase/migrations/20260921200000_revolut_enrollment_binding.sql", here),
        ("supabase/migrations/20260906010000_envelope_custody_roles.sql", here)]),
    ("E. Tests", [
        ("tests/test_revolut_enrollment.py", here),
        ("tests/test_revolut_credentials.py", here),
        ("tests/test_custody.py", here),
        ("tests/test_supabase_custody.py", here),
        ("tests/test_revolut_credentials_postgres.py", here)]),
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
