Full-check control runs of records check v119 (e74b653a) and candidate v121 (a9e53cf0) on ENG-UK, 4 December 2026.
Only the labels listed in labels-valid.txt are evidence. Runs r3-v119-pass (clone failed), r4 and r5 injection (hook invalid) are not relied on and not copied.
Planted runs use test commit 3f4d5b4a, which was never pushed. Empty stderr files are copied as empty.
r6-v121-hook-noop is the control for the injection hook. outer-stderr files were all empty and are not copied.

r3-v121-pass exit 0
r4-v119-pass exit 0
r3-v119-refuse exit 1
r3-v121-refuse exit 1
r3-v121-planted exit 1
r3-v119-planted exit 1
r6-v121-inject-missing-diff exit 1
r6-v121-hook-noop exit 0
