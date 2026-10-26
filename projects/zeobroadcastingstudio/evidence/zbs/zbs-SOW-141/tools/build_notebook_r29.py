#!/usr/bin/env python3
"""Assemble the class notebook (Colab) from the recorded sections: markdown and code cells in order, NO outputs, a setup cell first.
    python build_notebook.py [--sections s00,s01,...]  ->  dist/lucys_memory_map.ipynb  (+ dist/MANIFEST.sha256)
Colab-only cells (the setup cell and the key cell of the Jev section) are labelled UNTESTED IN COLAB."""
import hashlib, json, re, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

def split(text):
    out, cur, kind = [], [], None
    for line in text.splitlines():
        m = re.match(r"# %%(?:\s*\[(markdown)\])?\s*$", line)
        if m:
            if kind: out.append((kind, "\n".join(cur)))
            kind, cur = ("markdown" if m.group(1) else "code"), []
        else: cur.append(line)
    if kind: out.append((kind, "\n".join(cur)))
    return [(k, s.strip("\n")) for k, s in out if s.strip()]

def unwrap(src):   # the source wraps prose at 60 columns; a Colab text cell should not
    out, para = [], []
    for l in src.splitlines():
        if not l.strip() or re.match(r"\s*([-*|#>]|\d+\.|```)", l) or l.startswith("    "):
            if para: out.append(" ".join(para)); para = []
            out.append(l)
        else: para.append(l.strip())
    if para: out.append(" ".join(para))
    return "\n".join(out)

def md(src): return {"cell_type": "markdown", "metadata": {}, "source": src.splitlines(True)}
def code(src, fold=None):
    lines = src.splitlines()
    if not lines[0].startswith("#@title") and len(lines) >= 24 and fold is None:
        title = re.sub(r"^#\s*", "", lines[0]); fold = "form"
        src = "#@title " + title + "\n" + src
    elif lines[0].startswith("#@title"): fold = "form"
    return {"cell_type": "code", "execution_count": None, "metadata": ({"cellView": "form"} if fold else {}), "outputs": [], "source": src.splitlines(True)}

SRC = HERE / "sections"
secs = sorted(p for p in SRC.glob("s[0-9][0-9]-*.py"))
if "--sections" in sys.argv:
    want = sys.argv[sys.argv.index("--sections") + 1].split(","); secs = [p for p in secs if p.stem[:3] in want]
DATA = HERE / "recorded-thu29"; BOOK = HERE / "book-root"
FILES = {}
for p in sorted(DATA.rglob("*.json")):
    FILES[str(p.relative_to(DATA))] = p.read_text()
BOOKFILES = {str(p.relative_to(BOOK)): p.read_text() for p in sorted(BOOK.rglob("*.py"))}
cells = [md("# Memory that survives failure\n\n"
            "ITAM, 29 October 2026. Prof Rod. Agentic memory, part five. Chapters 12 and 13: idempotency, leases and crash recovery.\n\n"
            "Lucy's worker sends an order to add six tubs of vanilla and then dies before it writes down that it finished. Did the stock update happen? If you retry you might double the order. If you do not, you might lose it. Three tools settle it: a stable key so the receiver recognizes a retry, a lease with a generation so the old worker is fenced out, and the receiver's own record as the memory of what happened.\n\n"
            "You run every cell yourself. The six process kills are REPLAYS of a recording made earlier on one Mac: this notebook never starts a process or kills anything, and each section says so in its first printed line. The same goes for the two hosted sessions whose saved items you read. The notebook needs no key and no network. It uses the Python standard library plus pydantic 2, which Colab already has, because the book's frozen queue code needs it. The receiver is a SQLite teaching fixture with fictional stock: nothing here proves exactly-once delivery for a real supplier."),
         md("## Set up\n\nRuntime: the free CPU is enough."),
         code("#@title 0.1 check the Python version and pydantic\n"
              "import sys\n"
              "assert sys.version_info[:2] >= (3, 12)\n"
              "import pydantic\n"
              "assert pydantic.VERSION.startswith('2.')\n"
              "print('ready, python', sys.version.split()[0], 'pydantic', pydantic.VERSION)", "form"),
         code("#@title 0.2 the recorded kills and hosted reads, and the pinned book code (data, replayed)\n"
              "# Recorded 2026-10-18 on one Mac (kills) and 2026-10-17 (hosted reads). The book files are pinned by sha256. Not live.\n"
              "import json, os\n"
              "FILES = " + repr(FILES) + "\n"
              "BOOKFILES = " + repr(BOOKFILES) + "\n"
              "for rel, text in FILES.items():\n"
              "    path = os.path.join('recorded-thu29', rel)\n"
              "    os.makedirs(os.path.dirname(path), exist_ok=True)\n"
              "    with open(path, 'w') as f:\n"
              "        f.write(text)\n"
              "for rel, text in BOOKFILES.items():\n"
              "    path = os.path.join('book-root', rel)\n"
              "    os.makedirs(os.path.dirname(path), exist_ok=True)\n"
              "    with open(path, 'w') as f:\n"
              "        f.write(text)\n"
              "os.environ['ZBS_THU29'] = os.path.abspath('recorded-thu29')\n"
              "os.environ['ZBS_BOOK'] = os.path.abspath('book-root')\n"
              "print(len(FILES), 'recorded files and', len(BOOKFILES), 'pinned book files written (not live)')", "form")]
HEAD = {0: "Lucy is killed mid-task", 1: "The retry that doubles the order", 2: "The lease and the fence", 3: "Kill it for real", 4: "What a hosted session keeps", 5: "Which memory survives", 6: "The map, closed"}
def relabel(src, n):
    return re.sub(r"\A(#@title |# )(\d+)\.(\w+)", lambda m: f"{m.group(1)}{n}.{m.group(3)}", src)
for p in secs:
    n = int(p.stem[1:3])
    cells.append(md(f"## {n}. {HEAD[n]}"))
    for kind, src in split(p.read_text()):
        if kind == "markdown": cells.append(md(unwrap("\n".join(l[2:] if l.startswith("# ") else l.lstrip("#") for l in src.splitlines()))))
        else: cells.append(code(relabel(src, n)))
for i, c in enumerate(cells): c["id"] = f"c{i:03d}"
nb = {"cells": cells, "metadata": {"kernelspec": {"display_name": "Python 3", "language": "python", "name": "python3"}, "language_info": {"name": "python"},
      "colab": {"name": "memory_that_survives_failure.ipynb"}}, "nbformat": 4, "nbformat_minor": 5}
out = HERE / "dist"; out.mkdir(exist_ok=True)
data = json.dumps(nb, indent=1, ensure_ascii=False) + "\n"
(out / "memory_that_survives_failure.ipynb").write_text(data)
(out / "MANIFEST.sha256").write_text(f"{hashlib.sha256(data.encode()).hexdigest()}  memory_that_survives_failure.ipynb\n" + "".join(f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.name}\n" for p in secs))
print("cells", len(cells), "sections", [p.stem[:3] for p in secs])
