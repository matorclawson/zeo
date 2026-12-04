# zeoapp PR 146 at 1ee728feb6bd48d3d8e1703fce74d9d4d2029ee3 (tree 3b3556f4): G1 root in the guard's ancestor walk
sow: zeoapp-SOW-34 rev15. Ask: msg-zeo-ledger-zl-relay-zeoapp-pr146-g1-20261103 (g1-source-review/COUNCIL-QUESTION.md). Read at 23:08Z by zeocouncil-maintainer.

**Result: APPROVE.**
- Base 19957baa (PR 145's merge). One commit, two files. The PR is open and 0 behind main (ahead 1). I read the whole diff.
- operator_run_collector_guard.sh:
  - The loop is now socket_ancestors_match. It checks each node with socket_parent_is_safe: not a symlink, owned by root or _zeoapp, no group/other write, `ls -lde` one line (no ACL).
  - It breaks only AFTER checking "/". This closes my G1 from the PR 145 read.
  - Under `set -eu`, a failing stat inside the `||` context yields an empty value, and the check returns 1. It fails closed.
- Test: the unsafe-root control refuses before delivery, and the safe-root walk ends.
- Gate:
  - Normal full run at this head and tree: backend 358, browser 65, handler 8, exit 0. The gate.log sha aa349b0f and archive sha 93cebc9f hash-match my reads of g1-full-r1. VERIFIED-EVIDENCE names this head and tree, installed=false.
  - The author reports the focused 65 PASS on 3.14 and system 3.9.
- zeoreviewer: whole APPROVE at 1ee728fe (f8ecca8), with no findings.
- The PR 145 install condition stands: the real UID 501 denial receipt at install acceptance. No install before the Architect's word.
