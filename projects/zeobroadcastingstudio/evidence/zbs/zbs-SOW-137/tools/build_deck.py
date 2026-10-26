#!/usr/bin/env python3
"""Build the 10-15 class episode JSON from beat specs (beats/*.json), the recorded section runs and the sections' code.
    python build_deck.py            -> episode.json (+ episode.report.txt)
Every terminal line is copied from a recorded cell output (runs/<section>/cellKK.out); every code snapshot is the source of recorded cells (or an inline snippet that
must appear in a cell). The builder REFUSES (exit 1) anything it cannot bind to a recording, any code line over 68 columns, and any press without a spoken line.
Beat spec: {"beat": N, "name": "...", "objective": {...}, "cards": [ card, ... ]}   (see CARDS.md for the card kinds)."""
import copy, hashlib, json, re, subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BUILD = HERE.parent
RUNS = BUILD / "runs"; SECS = BUILD / "sections"
ENGINE = Path("/Volumes/ZeoWork/zbs/css-chat-1013")
BASE = json.load(open("/Volumes/ZeoWork/zbs/verify/lucy-1015/final.json"))
errors = []
def err(card, msg): errors.append(f"{card}: {msg}")

# ---------- recorded cells
_cells = {}
def cells_of(sec):
    if sec not in _cells:
        text = (SECS / f"{sec}.py").read_text(); out, cur, kind = [], [], None
        for line in text.splitlines():
            m = re.match(r"# %%(?:\s*\[(markdown)\])?\s*$", line)
            if m:
                if kind: out.append((kind, "\n".join(cur)))
                kind, cur = ("markdown" if m.group(1) else "code"), []
            else: cur.append(line)
        if kind: out.append((kind, "\n".join(cur)))
        _cells[sec] = [s.strip("\n") for k, s in out if k == "code" and s.strip()]
    return _cells[sec]
def src_of(sec, n): return cells_of(sec)[n - 1]
def out_of(sec, n):
    p = RUNS / sec / f"cell{n:02d}.out"
    return p.read_text().rstrip("\n").split("\n") if p.read_text().strip() else []

# ---------- code blocks (shiki + diff via the engine's own buildCode)
def code_jobs(cards):
    jobs = {}
    for c in cards:
        if c["kind"] != "code": continue
        snaps = []
        for s in c["snapshots"]:
            if "cells" in s:
                body = "\n".join(src_of(sec, n) for sec, n in s["cells"]).strip("\n")
                # a snapshot may show only some lines of the cells: "keep": [first, last] (1-based, inclusive) of the joined text
                if "keep" in s: body = "\n".join(body.split("\n")[s["keep"][0] - 1:s["keep"][1]])
            else:
                body = s["src"].strip("\n")
                joined = "\n".join(src_of(sec, n) for sec, n in c.get("from", []))
                for ln in body.split("\n"):
                    if ln.strip() and ln not in joined: err(c["id"], f"inline snippet line not in the cited cells: {ln!r}")
            if len(body.split("\n")) > 16: err(c["id"], f"a snapshot shows {len(body.split(chr(10)))} lines; the engine's limit is 16 (use keep: [first, last] or split the card)")
            for i, ln in enumerate(body.split("\n")):
                if len(ln) > 68: err(c["id"], f"code line {i+1} is {len(ln)} columns (max 68): {ln[:50]!r}")
            snaps.append(body)
        jobs[c["id"]] = {"lang": c.get("lang", "python"), "file": c.get("file", "lucy.py"), "body": "\n---\n".join(snaps), "n": len(snaps)}
    return jobs

def run_code(jobs):
    (HERE / "codejobs.json").write_text(json.dumps(jobs))
    runner = ENGINE / "scripts" / "_deck-code.mts"
    runner.write_text("import { readFileSync, writeFileSync } from 'node:fs';\nimport { buildCode } from '../src/lib/build-cues.ts';\n"
        "const jobs = JSON.parse(readFileSync(process.argv[2], 'utf8')); const out: any = {};\n"
        "for (const [id, j] of Object.entries<any>(jobs)) out[id] = await buildCode(j.body, j.lang, j.file);\n"
        "writeFileSync(process.argv[3], JSON.stringify(out));\n")
    try: subprocess.run(["npx", "tsx", str(runner), str(HERE / "codejobs.json"), str(HERE / "codeblocks.json")], cwd=ENGINE, check=True, capture_output=True, text=True)
    finally: runner.unlink(missing_ok=True)
    return json.load(open(HERE / "codeblocks.json"))

# ---------- teaching metadata
FORM = {"code": "code", "terminal": "replay", "question": "presenter", "takeaway": "presenter", "transcript": "conversation", "diagram": "diagram", "compare": "comparison"}
def teaching(c, beat):
    if c["kind"] in ("section", "standby", "intro", "outro", "cta"): return {"role": "utility", "reason": c.get("reason", "Opener or closer.")}
    t = {"role": "lesson", "beat": f"b{beat}", "objectives": [f"b{beat}"], "evidence": ["run"], "takeaway": c.get("takeaway", c["text"])[:200],
         "visual": {"form": FORM.get(c["kind"], "text"), "encodes": c.get("encodes", "The real recorded run."), "focus": c.get("takeaway", c["text"])[:200], "change": c.get("change", "Read it, then the next step.")}}
    if c["kind"] in ("question", "takeaway", "title", "cheat"): t["textReason"] = c.get("textReason", "The list is the plan or the recap the viewer keeps; each line is a decision the class builds." if c["kind"] == "cheat" else "A short spoken question or conclusion lets the viewer reason before the next visual.")
    if c["kind"] == "question":
        if "interaction" not in c: err(c["id"], "a question card needs interaction {prompt, expectedAnswer, explanation}")
        else: t["interaction"] = c["interaction"]
    return t

def to_cue(c, beat, blocks):
    cue = {"id": c["id"], "kind": c["kind"], "label": c["label"], "text": c["text"]}
    if "raw" in c: cue.update(c["raw"])   # fields the builder does not know (a standby clock, a title card's lines, a call to action)
    if "action" in c: cue["action"] = c["action"]
    cue["teaching"] = teaching(c, beat)
    cue["notes"] = c["notes"]; cue["duration"] = 0   # set below from the spoken words
    if not c["notes"].strip(): err(c["id"], "no spoken line (notes)")
    k = c["kind"]
    if k == "section": cue["section"] = c["section"]
    if k == "cheat": cue["lines"] = c["lines"]
    if k == "code":
        cue["mode"] = "wide"; cb = blocks[c["id"]]
        steps = []
        for i, s in enumerate(c["steps"]):
            if not s.get("say", "").strip(): err(c["id"], f"code step {i+1} has no say")
            nl = len(cb["snapshots"][s["snap"]]["lines"])
            for ln in s.get("lines", []):
                if not (0 <= ln < nl): err(c["id"], f"step {i+1} highlights line {ln}, the snapshot has {nl}")
            notes = s.get("notes", []) or ([{"line": s["lines"][0], "text": s["title"], "icon": "tool"}] if s.get("lines") else [])   # a callout on screen for every explained step
            steps.append({k2: s[k2] for k2 in ("snap", "title", "text", "say", "lines") if k2 in s} | {"notes": notes})
        for i, sn in enumerate(cb["snapshots"]):
            if len(sn["lines"]) + len(sn["removed"]) > 16: err(c["id"], f"snapshot {i+1} shows {len(sn['lines']) + len(sn['removed'])} lines with the removed ones; the engine's limit is 16: shorten it with keep or split the card")
        cue["code"] = {**cb, "steps": steps}; cue["steps"] = len(steps)
    if k == "terminal":
        lines, caps = [], []
        for i, p in enumerate(c["presses"]):
            out = out_of(p["run"], p["cell"]); seg = []
            if "cmd" in p:
                if p["cmd"] not in src_of(p["run"], p["cell"]): err(c["id"], f"press {i+1}: command {p['cmd']!r} is not in cell {p['cell']} of {p['run']}")
                seg.append("$ " + p["cmd"])
            sel = p.get("lines", "all"); idx = range(len(out)) if sel == "all" else [j for r in sel for j in (range(r[0], r[1] + 1) if isinstance(r, list) else [r])]
            for j in idx:
                if j >= len(out): err(c["id"], f"press {i+1}: output line {j} does not exist (cell has {len(out)})"); continue
                if len(out[j]) > 140: err(c["id"], f"press {i+1}: output line {j} is {len(out[j])} characters (max 140: reformat the cell and re-record)")
                seg.append(out[j])
            if i: lines.append("---")
            lines.extend(seg)
            if not p.get("say", "").strip() and i: err(c["id"], f"press {i+1} has no say")
            caps.append({"title": p["title"], "text": p["text"], **({"say": p["say"]} if i else {})})
        cue["lines"] = lines; cue["steps"] = len(c["presses"]); cue["captions"] = caps
        cue["action"] = c.get("action") or ("Recorded run: " + ", ".join(sorted({f"{p['run'][:3]} cell {p['cell']}" for p in c['presses']})))
        runs = sorted({f"{p['run'][:3]} cell {p['cell']}" for p in c["presses"]})
        cue["source"] = {"kind": "code", "text": ("recorded run on this Mac, " + ", ".join(runs))[:90]}
    cue["duration"] = duration_of(c, cue)
    return cue

def words(t): return len(re.findall(r"\S+", t or ""))
def duration_of(c, cue):
    """Planned seconds on the card: the spoken words at 2.5 words a second, a few seconds of reading per press, and a minute of silence when Rod asks the class."""
    spoken = words(c["notes"]) + sum(words(s.get("say")) for s in c.get("steps", [])) + sum(words(p.get("say")) for p in c.get("presses", []))
    presses = len(c.get("steps", [])) + len(c.get("presses", []))
    secs = spoken / 2.5 + 6 * presses + (c.get("pause", 60) if c["kind"] == "question" and c["id"].endswith(("morning", "decide")) else 0) + 8
    return int(round(secs / 5.0) * 5)

def main():
    only = sys.argv[sys.argv.index("--only") + 1] if "--only" in sys.argv else None
    bdir = HERE / (sys.argv[sys.argv.index("--beats") + 1] if "--beats" in sys.argv else "beats")
    beats = [json.load(open(p)) for p in sorted(bdir.glob("b[0-9][0-9]-*.json")) if only is None or p.name.startswith(only)]
    cards = [c for b in beats for c in b["cards"]]
    ids = [c["id"] for c in cards]
    for i in {x for x in ids if ids.count(x) > 1}: errors.append(f"duplicate card id {i}")
    blocks = run_code(code_jobs(cards)) if any(c["kind"] == "code" for c in cards) else {}
    cues = []
    per = []
    for b in beats:
        n0 = len(cues)
        for c in b["cards"]: cues.append(to_cue(c, b["beat"], blocks))
        per.append(f"beat {b['beat']:>2} {b['name']:<22} {len(cues) - n0:>2} cards {sum(c['duration'] for c in cues[n0:]) / 60:>5.1f} min")
    print("\n".join(per))
    ep = copy.deepcopy(BASE)
    meta = json.load(open(HERE / "episode-meta.json"))
    ep.update({k: meta[k] for k in ("id", "title", "ticker", "date")}); ep["status"] = "draft"
    ep["youtube"] = {**ep["youtube"], "playlist": ep["youtube"].get("playlist"), "tags": meta["tags"]}
    ep["editorial"] = {"version": 1, "audience": ep["editorial"]["audience"] | {"viewerJob": meta["viewerJob"], "prerequisites": meta["prerequisites"]},
        "promise": meta["promise"], "misconception": meta["misconception"], "scopeExclusions": meta["scopeExclusions"],
        "objectives": [{"id": f"b{b['beat']}", "behavior": b["objective"]["behavior"], "check": b["objective"]["check"]} for b in beats],
        "evidence": meta["evidence"],
        "beats": [{"id": f"b{b['beat']}", "function": b["function"], "question": b["question"], "payoff": b["payoff"]} for b in beats],
        "takeaway": meta["takeaway"]}
    ep["cues"] = cues
    if errors: print("\n".join(errors)); print(f"{len(errors)} problem(s): episode NOT written"); sys.exit(1)
    data = json.dumps(ep, indent=2, ensure_ascii=False); (HERE / (sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else ("episode.json" if only is None else f"episode-{only}.json"))).write_text(data)
    mins = sum(c.get("duration", 0) for c in cues) / 60
    print(f"episode.json: {len(cues)} cards, {mins:.1f} planned minutes, sha256 {hashlib.sha256(data.encode()).hexdigest()}")
main()
