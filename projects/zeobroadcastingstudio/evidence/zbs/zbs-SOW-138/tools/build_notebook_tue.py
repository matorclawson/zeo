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
LESSONS = Path("/Volumes/ZeoWork/zbs/class-1019/incoming/profrod/bound-zbs-SOW-138-90df570cc39d/source/shows/profrod/lessons")
DATA = HERE / "recorded-tue"
# the replayed recordings the sections read (ZBS_TUE) and the one lesson module they import (ZBS_LESSONS): sqlite3 only, no SDK
FILES = {}
for rel in ["NOTES.md", "hosted-run-2.receipt.json", "hosted-run-2.items.json", "hosted-run-3.receipt.json", "hosted-run-3.saved.json",
            "hosted-run-4.receipt.json", "hosted-run-4.items.json", "jev/t05-facts-in.json", "jev/t05-jev-score.json"]:
    FILES[rel] = (DATA / rel).read_text()
for p in sorted((DATA / "jev" / "receipts").glob("*.request.json")):
    FILES["jev/receipts/" + p.name] = p.read_text()
for p in sorted((DATA / "jev" / "receipts").glob("*.receipt.json")):
    FILES["jev/receipts/" + p.name] = p.read_text()
MODULE = (LESSONS / "itam_1020_memory_store.py").read_text()
assert "openai" not in MODULE and "import httpx" not in MODULE
cells = [md("# Same task, two memories: Lucy's SQLite file and a hosted agent session\n\n"
            "ITAM, 20 October 2026. Prof Rod. Agentic memory, part two.\n\n"
            "Last class we mapped the six places an agent keeps a fact. Today we give ONE task to two of them: Lucy's own SQLite file, and a hosted session "
            "that lives on someone else's machine. For each we ask the same four questions: who writes it, how it is read, how it is forgotten, and whose machine holds it.\n\n"
            "The SQLite parts run on your machine. The hosted parts are REPLAYS of runs we made earlier with a restricted key, and each one says so in its first printed line. "
            "One section replays eight answers that the model Jev gave earlier; it never calls Jev. Nothing in this notebook needs a key or the network."),
         md("## Set up\n\nRuntime: the free CPU is enough. The notebook uses only the Python standard library, so there is nothing to install."),
         code("#@title 0.1 check the Python version\n"
              "import sys\n"
              "assert sys.version_info[:2] >= (3, 12)\n"
              "print('ready, python', sys.version.split()[0])", "form"),
         code("#@title 0.2 the one lesson module (sqlite3 only) and the recorded runs (data, replayed)\n"
              "# Written from this notebook, not downloaded. Hosted runs were recorded on 2026-10-17 (UTC, 22:50 to 23:44). Not live.\n"
              "import json, os\n"
              "os.makedirs('lessons', exist_ok=True)\n"
              "with open('lessons/itam_1020_memory_store.py', 'w') as f:\n"
              "    f.write(" + repr(MODULE) + ")\n"
              "FILES = " + repr(FILES) + "\n"
              "for rel, text in FILES.items():\n"
              "    path = os.path.join('recorded-tue', rel)\n"
              "    os.makedirs(os.path.dirname(path), exist_ok=True)\n"
              "    with open(path, 'w') as f:\n"
              "        f.write(text)\n"
              "os.environ['ZBS_LESSONS'] = os.path.abspath('lessons')\n"
              "os.environ['ZBS_TUE'] = os.path.abspath('recorded-tue')\n"
              "print(len(FILES), 'recorded files and 1 lesson module written (not live)')", "form")]
HEAD = {0: "Same task, two memories", 1: "Lucy's file", 2: "A hosted session", 3: "The export that did not come", 4: "The comparison", 5: "Trust before you persist", 6: "Rent or hold"}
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
      "colab": {"name": "same_task_two_memories.ipynb"}}, "nbformat": 4, "nbformat_minor": 5}
out = HERE / "dist"; out.mkdir(exist_ok=True)
data = json.dumps(nb, indent=1, ensure_ascii=False) + "\n"
(out / "same_task_two_memories.ipynb").write_text(data)
(out / "MANIFEST.sha256").write_text(f"{hashlib.sha256(data.encode()).hexdigest()}  same_task_two_memories.ipynb\n" + "".join(f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.name}\n" for p in secs))
print("cells", len(cells), "sections", [p.stem[:3] for p in secs])
