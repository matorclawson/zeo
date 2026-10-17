#!/usr/bin/env python3
"""Run a percent-format section file cell by cell in ONE namespace, and record each code cell's output.

    python runcells.py sections/s03-loop.py            # writes runs/s03-loop/cell01.out ... and MANIFEST.sha256
    python runcells.py sections/s03-loop.py --check    # re-run and fail if any cell's output differs from the recorded one

Cells: `# %%` starts a code cell, `# %% [markdown]` a markdown cell (every line is `# ` commented). Stdout and stderr of a code cell are captured as the cell's output
(what a notebook shows). A cell's output file holds EXACTLY what was printed. MANIFEST.sha256 holds the sha256 of the section file and of every output.
A section file is a program: cells run in file order, in a fresh interpreter, in the temp directory runs/<name>/work (so files they write stay there).
Environment: BOOK_ROOT = the book repo's root (profrodai-resources); the runner sets it to the local clone unless already set."""
import contextlib, hashlib, io, os, re, sys, traceback
from pathlib import Path

HERE = Path(__file__).resolve().parent
os.environ.setdefault("BOOK_ROOT", "/Volumes/ZeoWork/zbs/book/profrodai-resources")

def cells(text):
    out, cur, kind = [], [], None
    for line in text.splitlines():
        m = re.match(r"# %%(?:\s*\[(markdown)\])?\s*$", line)
        if m:
            if kind is not None: out.append((kind, "\n".join(cur)))
            kind, cur = ("markdown" if m.group(1) else "code"), []
        else:
            cur.append(line)
    if kind is not None: out.append((kind, "\n".join(cur)))
    return out

def sha(b): return hashlib.sha256(b).hexdigest()

def main():
    path = Path(sys.argv[1]).resolve(); check = "--check" in sys.argv
    name = path.stem; run = HERE / "runs" / name; work = run / "work"
    work.mkdir(parents=True, exist_ok=True)
    os.chdir(work); sys.path.insert(0, str(HERE)); sys.path.insert(0, str(work))
    ns = {"__name__": "__main__"}; manifest = [f"{sha(path.read_bytes())}  {path.name}"]; bad = 0; n = 0
    for kind, src in cells(path.read_text()):
        if kind != "code" or not src.strip(): continue
        n += 1; buf = io.StringIO()
        with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
            try: exec(compile(src, f"{name}:cell{n:02d}", "exec"), ns)
            except BaseException: traceback.print_exc(file=buf)
        out = buf.getvalue(); f = run / f"cell{n:02d}.out"
        if check:
            if not f.exists() or f.read_text() != out: bad += 1; print(f"DIFFERS {f.name}")
        else: f.write_text(out)
        manifest.append(f"{sha(out.encode())}  cell{n:02d}.out")
    if not check: (run / "MANIFEST.sha256").write_text("\n".join(manifest) + "\n")
    print(f"{name}: {n} code cells, {'checked, ' + str(bad) + ' differ' if check else 'recorded'}")
    sys.exit(1 if bad else 0)

main()
