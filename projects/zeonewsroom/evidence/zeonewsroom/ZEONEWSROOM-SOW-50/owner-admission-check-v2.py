"""Owner's independent admission check over the same fixture files (written from the grammar note, not from profrod's checker)."""
import json, glob, re, sys
from zeo_creator.contracts.common import canonical_digest

HEX = re.compile(r"[0-9a-f]{64}")
MODES_OK = {"100644", "100755"}

def admit(inp, declarations, limits, modes):
    if not isinstance(inp, dict) or set(inp) != {"entries", "schema"} or inp["schema"] != "zeonewsroom.read_set/v1" or not isinstance(inp["entries"], list):
        return "read_set_entry_refused"
    ents = inp["entries"]
    for e in ents:
        if not isinstance(e, dict) or set(e) != {"bytes", "path", "sha256"}: return "read_set_entry_refused"
        if type(e["bytes"]) is not int or not 0 <= e["bytes"] < 2**53: return "read_set_entry_refused"
        if not isinstance(e["sha256"], str) or not HEX.fullmatch(e["sha256"]): return "read_set_entry_refused"
        p = e["path"]
        if not isinstance(p, str) or not p: return "read_set_entry_refused"
        try: p.encode("utf-8")
        except UnicodeEncodeError: return "read_set_entry_refused"
        parts = p.split("/")
        if any(x in ("", ".", "..") or x.startswith(".") or x.lower() == "node_modules" for x in parts): return "read_set_entry_refused"
        if modes.get(p, "100644") not in MODES_OK: return "read_set_entry_refused"
    if any(not e["path"].isascii() for e in ents): return "read_set_path_unsupported"
    seen = set()
    for e in ents:
        k = e["path"].translate({c: c + 32 for c in range(65, 91)})
        if k in seen: return "read_set_path_collision"
        seen.add(k)
    for e in ents:
        p = e["path"]
        if not any((d.endswith("/") and p.startswith(d)) or p == d for d in declarations): return "read_set_not_covered"
    if limits:
        if len(ents) > limits.get("max_files", 10**9) or sum(e["bytes"] for e in ents) > limits.get("max_bytes", 10**18): return "read_set_too_large"
    return None

bad = 0
for f in sorted(glob.glob("[0-9]*.json")):
    d = json.load(open(f, "rb"), strict=False) if False else json.loads(open(f, "rb").read().decode("utf-8", "surrogatepass"))
    if "expected_refusal" in d:
        got = admit(d["input"], d.get("declarations", []), d.get("limits"), d.get("git_modes", {}))
        ok = got == d["expected_refusal"]
    else:
        ents = sorted(d["input"]["entries"], key=lambda e: e["path"].encode("utf-8"))
        got = canonical_digest({"entries": ents, "schema": d["input"]["schema"]})
        ok = got == d["expected_digest"]
    print(("OK  " if ok else "FAIL"), f, got if not ok else "")
    bad += not ok
sys.exit(1 if bad else 0)
