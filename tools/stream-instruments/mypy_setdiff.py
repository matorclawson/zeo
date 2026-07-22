#!/usr/bin/env python3
# PROVES: that a mypy error-set change between two runs is EXACTLY the intended delta —
#         which keys (file, code, normalized-message) disappeared, which appeared — immune
#         to line-number shifts from edits/reformats above the error site.
# PAID-FAILURE: row-shift-keyed-diff defect recurred 3x in one session (repo-hygiene diary
#         2026-07-21 gotcha 1; SOW-07 ledger row 3): a diff keyed on raw line number read
#         pure renumbering as false collateral (139==139 gone/added balance was the tell).
#         Root cause: instrument lived in /tmp, evaporated, rebuilt from memory each session.
#         Born in the SOW-07 §E pin (the interim pattern); moved here per the home ruling —
#         the SOW copy stays frozen as history.
# proven-at: quackverse@a717fac9   # batch-1 landing: proved 335->331, delta exactly 4, zero added
#
# Usage:
#   mypy -p quack_core > /tmp/before.txt 2>&1   (run from the work-repo venv)
#   ... apply the batch ...
#   mypy -p quack_core > /tmp/after.txt 2>&1
#   python3 mypy_setdiff.py /tmp/before.txt /tmp/after.txt --expect-gone N
# Verdict: CLEAN iff added is empty AND gone-count == --expect-gone. Nonzero exit otherwise.
# VACUITY GUARD: zero parsed errors on BOTH sides exits nonzero (checked==0 is not a pass —
# the Stream-B lesson at the proof layer).

import re
import sys
from collections import Counter


def load(path: str) -> Counter:
    c: Counter = Counter()
    with open(path) as fh:
        for line in fh:
            if "error:" not in line:
                continue
            code = line.split("[")[-1].rstrip("]\n") if "[" in line else "?"
            m = re.match(
                r"^(.*?):(\d+):(?:\d+:)?\s*error:\s*(.*?)(?:\s*\[[a-z-]+\])?\s*$", line
            )
            if m:
                f = m.group(1).split("/")[-1]
                msg = re.sub(r"\b\d+\b", "N", m.group(3))
                c[(f, code, msg)] += 1
    return c


def main() -> int:
    if len(sys.argv) < 3:
        print("usage: mypy_setdiff.py BEFORE AFTER [--expect-gone N]")
        return 2
    before, after = load(sys.argv[1]), load(sys.argv[2])
    expect = None
    if "--expect-gone" in sys.argv:
        expect = int(sys.argv[sys.argv.index("--expect-gone") + 1])

    if sum(before.values()) == 0 and sum(after.values()) == 0:
        print("VACUOUS: zero errors parsed on BOTH sides — NOT A PASS (check paths/venv)")
        return 3

    gone, added = before - after, after - before
    print(f"before_total={sum(before.values())} after_total={sum(after.values())}")
    print(f"gone_keys={len(gone)} gone_count={sum(gone.values())}")
    for k, n in sorted(gone.items()):
        print(f"  GONE  x{n}  {k}")
    print(f"added_keys={len(added)} added_count={sum(added.values())}")
    for k, n in sorted(added.items()):
        print(f"  ADDED x{n}  {k}")

    clean = len(added) == 0 and (expect is None or sum(gone.values()) == expect)
    print("VERDICT: CLEAN" if clean else "VERDICT: NOT CLEAN")
    return 0 if clean else 1


if __name__ == "__main__":
    sys.exit(main())
