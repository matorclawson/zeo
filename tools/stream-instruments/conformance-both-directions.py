#!/usr/bin/env python3
# PROVES: a ruled state-transition table and the live object agree in BOTH
#         directions - reporting required edges MISSING as well as forbidden
#         edges PRESENT. Declares which ref it read and refuses to let a dirty
#         working tree masquerade as a committed head.
# PAID-FAILURE: ZC0 head 60e3e5e9 passed a one-directional check by TWO
#         independent seats (Master zcm5, Sparring zcs2). FAILED_SAFE was absent
#         from all three pre-dispatch states and neither seat asked whether a
#         REQUIRED edge was missing. Adversarial injection could not catch it:
#         injection proves a probe fires against a violation that is PRESENT,
#         and absence is not injectable. THIS TOOL'S OWN FIRST RUN was a false
#         GREEN - it read the stream's dirty working tree while naming the
#         committed head - so it now prints its HEAD and flags a dirty tree.
# proven-at: zeocore@55140e1f (A/A-diagnosed: NON-CONFORMANT on known-bad
#         60e3e5e9 naming all three missing edges; CONFORMANT on 55140e1f)
#
# USAGE: run from inside the work repo, with the package importable:
#          PYTHONPATH=src python3 conformance-both-directions.py
#        Keep ruled-table.txt beside it, transcribed from the RULING'S OWN BYTES
#        - never from a Master's or reviewer's paraphrase. A [P]-tagged
#        paraphrase is what produced the paid failure above.

import subprocess, sys, pathlib
from zeo_core.contracts.connections.transitions import ALLOWED_TRANSITIONS
from zeo_core.contracts.connections.enums import ExecutionState as E

# WHICH BYTES AM I READING? An import reads the WORKING TREE, not HEAD. This
# instrument reported CONFORMANT on a head with three missing edges because a
# stream's in-flight edits were live in the tree. State the ref, always.
_head = subprocess.run(["git", "rev-parse", "--short", "HEAD"],
                       capture_output=True, text=True).stdout.strip()
_dirty = subprocess.run(
    ["git", "status", "--porcelain", "src/zeo_core/contracts/connections"],
    capture_output=True, text=True).stdout.strip()
print(f"READING: working tree at HEAD {_head}"
      + ("  *** TREE IS DIRTY -- this is NOT the committed head ***" if _dirty else "  (clean)"))
if _dirty:
    print("         uncommitted changes present in the contracts path:")
    for line in _dirty.splitlines():
        print(f"           {line}")
print()

ruled = {}
for line in (pathlib.Path(__file__).parent / "ruled-table.txt").read_text().splitlines():
    if not line.strip():
        continue
    src, _, rest = line.partition(":")
    ruled[src.strip()] = set(rest.split())

live = {s.value: {t.value for t in ts} for s, ts in ALLOWED_TRANSITIONS.items()}

fail = False
if set(ruled) != set(live):
    print(f"STATE SET MISMATCH  ruled-only={set(ruled)-set(live)}  live-only={set(live)-set(ruled)}")
    fail = True

for state in sorted(set(ruled) & set(live)):
    missing = ruled[state] - live[state]      # required but ABSENT  <- the missed direction
    extra   = live[state] - ruled[state]      # present but FORBIDDEN
    if missing or extra:
        fail = True
        print(f"{state}")
        if missing:
            print(f"    MISSING required edges : {sorted(missing)}")
        if extra:
            print(f"    FORBIDDEN edges present: {sorted(extra)}")

print("CONFORMANT: ruled table and live object agree in BOTH directions" if not fail
      else "NON-CONFORMANT")
sys.exit(1 if fail else 0)
