"""Lean review file: a short focus note plus the PR diff. Nothing else.

Usage (from the zeoconnect repo): python build_lean.py <label> <base-rev> <head-rev> <focus.md> <verify-log>
"""
import hashlib, re, subprocess, sys
from pathlib import Path

LABEL, BASE, HEAD, FOCUS, LOG = sys.argv[1:6]
OUT = Path(__file__).resolve().parent
git = lambda *a: subprocess.check_output(["git", *a], text=True)
head, base = git("rev-parse", HEAD).strip(), git("rev-parse", BASE).strip()
stat = git("diff", "--stat", base, head)
diff = git("diff", base, head, "--", ".", ":(exclude)uv.lock")
log = re.sub(r"\x1b\[[0-9;]*[A-Za-z]", "", Path(LOG).read_text())
result = [l for l in log.splitlines() if " passed" in l][-1].strip("= ")
text = (Path(FOCUS).read_text().replace("{HEAD}", head).replace("{BASE}", base).replace("{VERIFY}", result)
        + f"\n## Diff `{base[:12]}..{head[:12]}`\n\n```\n{stat}```\n\n````diff\n{diff.rstrip()}\n````\n")
out = OUT / f"zeoconnect-{LABEL}-{head[:12]}.md"
out.write_text(text)
print(out.name, len(text.splitlines()), "lines", round(len(text) / 1024), "KiB", hashlib.sha256(text.encode()).hexdigest())
