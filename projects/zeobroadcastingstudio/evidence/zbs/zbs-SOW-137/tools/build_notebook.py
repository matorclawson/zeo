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
REC = (HERE / "recorded" / "s04-jev-write-policy.json").read_text()
FIN = (HERE / "recorded" / "s04-facts-in.json").read_text()
cells = [md("# Lucy's memory map: six places an agent keeps anything\n\n"
            "ITAM, 19 October 2026. Prof Rod. Chapter 21, context engineering.\n\n"
            "On Monday Lucy tells her agent never to order mango from Frostline. By Thursday it orders mango from Frostline. Nobody changed the model. "
            "The rule lived in a place that forgets. In this notebook you ask, for each place an agent keeps a fact, who writes it, how it is read, "
            "how it is forgotten and whose machine holds it.\n\n"
            "You run every cell yourself, so every output on your screen comes from your own run. "
            "One section replays eight answers that the model Jev gave earlier. It says so in its first printed line, and it never calls Jev again. "
            "Nothing in this notebook needs a key or the network."),
         md("## Set up\n\nRuntime: the free CPU is enough. The notebook uses only the Python standard library, so there is nothing to install."),
         code("#@title 0.1 check the Python version\n"
              "import sys\n"
              "assert sys.version_info[:2] >= (3, 12)\n"
              "print('ready, python', sys.version.split()[0])", "form"),
         code("#@title 0.2 the question we sent and the recorded Jev answers (data, replayed in section 4)\n"
              "# Recorded before class with the real model, jev-latest: eight sentences, one call each, exactly the question below. Not live.\n"
              "import json, os\n"
              "os.makedirs('recorded', exist_ok=True)\n"
              "with open('recorded/s04-facts-in.json', 'w') as f:\n"
              "    f.write(" + repr(FIN) + ")\n"
              "with open('recorded/s04-jev-write-policy.json', 'w') as f:\n"
              "    f.write(" + repr(REC) + ")\n"
              "os.environ['ZBS_FACTS'] = os.path.abspath('recorded/s04-facts-in.json')\n"
              "os.environ['ZBS_REC'] = os.path.abspath('recorded/s04-jev-write-policy.json')\n"
              "print(len(json.load(open(os.environ['ZBS_REC']))), 'recorded answers from Jev (not live)')", "form")]
HEAD = {0: "Why we are here", 1: "Layers and a budget", 2: "Clear, then compact", 3: "Three policies, measured", 4: "Jev decides the write policy", 5: "Back to the map"}
def relabel(src, n):   # the cell label (3.4, 6.3b) carries the section number, so it matches the heading
    return re.sub(r"\A(#@title |# )(\d+)\.(\w+)", lambda m: f"{m.group(1)}{n}.{m.group(3)}", src)
for p in secs:
    n = int(p.stem[1:3])
    cells.append(md(f"## {n}. {HEAD[n]}"))
    for kind, src in split(p.read_text()):
        if kind == "markdown": cells.append(md(unwrap("\n".join(l[2:] if l.startswith("# ") else l.lstrip("#") for l in src.splitlines()))))
        else: cells.append(code(relabel(src, n)))
for i, c in enumerate(cells): c["id"] = f"c{i:03d}"
nb = {"cells": cells, "metadata": {"kernelspec": {"display_name": "Python 3", "language": "python", "name": "python3"}, "language_info": {"name": "python"},
      "colab": {"name": "lucys_memory_map.ipynb"}}, "nbformat": 4, "nbformat_minor": 5}
out = HERE / "dist"; out.mkdir(exist_ok=True)
data = json.dumps(nb, indent=1, ensure_ascii=False) + "\n"
(out / "lucys_memory_map.ipynb").write_text(data)
(out / "MANIFEST.sha256").write_text(f"{hashlib.sha256(data.encode()).hexdigest()}  lucys_memory_map.ipynb\n" + "".join(f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.name}\n" for p in secs))
print("cells", len(cells), "sections", [p.stem[:3] for p in secs])
