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
DATA = HERE / "recorded-mon27"
FILES = {}
for rel in ["labels.json", "jev/m27-tasks-in.json", "jev/m27-jev-route.json", "jev/receipts/MANIFEST.json"]:
    FILES[rel] = (DATA / rel).read_text()
for pat in ("*.request.json", "*.response.json", "*.receipt.json"):
    for p in sorted((DATA / "jev" / "receipts").glob(pat)):
        FILES["jev/receipts/" + p.name] = p.read_text()
cells = [md("# What may a helper remember?\n\n"
            "ITAM, 27 October 2026. Prof Rod. Agentic memory, part four. Chapter 18: bounded delegation.\n\n"
            "Lucy hires two helper agents, one that drafts quotes and one that counts stock. Three questions decide what each may do. Who gets the task? That is a probability, and we replay 16 real Jev routing answers. What may that helper do? That is a permission, and our code enforces it. How many helpers may run? That is a bound. Underneath sits the memory question: what may a helper read, write and forget, and what leaves the machine?\n\n"
            "You run every cell yourself. The Jev answers are REPLAYS of answers recorded earlier; each section says so in its first printed line, and none of them calls Jev. No hosted agent session is called anywhere: the request is built and printed, never sent. The notebook needs no key, no network and no extra package, only the Python standard library. The 16 tasks were written by us: nothing here shows how Jev behaves in general."),
         md("## Set up\n\nRuntime: the free CPU is enough."),
         code("#@title 0.1 check the Python version\n"
              "import sys\n"
              "assert sys.version_info[:2] >= (3, 12)\n"
              "print('ready, python', sys.version.split()[0])", "form"),
         code("#@title 0.2 the recorded Jev answers (data, replayed)\n"
              "# Recorded 2026-10-18 with the real model, jev-latest: 16 requests, one call each. Not live.\n"
              "import json, os\n"
              "FILES = " + repr(FILES) + "\n"
              "for rel, text in FILES.items():\n"
              "    path = os.path.join('recorded-mon27', rel)\n"
              "    os.makedirs(os.path.dirname(path), exist_ok=True)\n"
              "    with open(path, 'w') as f:\n"
              "        f.write(text)\n"
              "os.environ['ZBS_M27'] = os.path.abspath('recorded-mon27')\n"
              "print(len(FILES), 'recorded files written (not live)')", "form")]
HEAD = {0: "What may a helper remember?", 1: "Shared and private", 2: "What leaves the machine", 3: "Who gets the task", 4: "A probability is not a permission", 5: "A bound for the helpers", 6: "The map again"}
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
      "colab": {"name": "what_may_a_helper_remember.ipynb"}}, "nbformat": 4, "nbformat_minor": 5}
out = HERE / "dist"; out.mkdir(exist_ok=True)
data = json.dumps(nb, indent=1, ensure_ascii=False) + "\n"
(out / "what_may_a_helper_remember.ipynb").write_text(data)
(out / "MANIFEST.sha256").write_text(f"{hashlib.sha256(data.encode()).hexdigest()}  what_may_a_helper_remember.ipynb\n" + "".join(f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.name}\n" for p in secs))
print("cells", len(cells), "sections", [p.stem[:3] for p in secs])
