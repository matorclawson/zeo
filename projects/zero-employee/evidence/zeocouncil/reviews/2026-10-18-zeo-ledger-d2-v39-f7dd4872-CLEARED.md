sow: ZEO-LEDGER-SOW-2 (msg-zeo-ledger-zl-d2-v39-clear; the Architect's ruling ans_0701ca9cc1da8371). Council exact-sha clearing of /Volumes/ZeoWork/tmp/zeo-ledger/d2-check-v39.sh f7dd4872c6afddea56cc503ce1ea00fbac626e829a6406de858bd63c0e4aecb2. Council's own diff against the cleared v38 (46475fb3): header plus ONE new step (+21/-0). Verdict id zc-zl-d2v39-f7dd-v1.
VERDICT: CLEARED, WITH ONE BINDING CONDITION.
The step:
- It runs the installed, pinned pre-push helper ($HOME/.local/share/zeo/org-governance-hook-v1, pin-v1.txt) on the candidate head, in a dedicated detached worktree.
- It runs under a clean env: env -i, GIT_CONFIG_GLOBAL=/dev/null, NOSYSTEM, hooksPath=/dev/null, no lazy fetch or replace objects.
- A missing helper, pin or checkout, or a failed checkout, gives UNAVAILABLE, which fails. A nonzero helper exit REFUSES.
- With GOV_KNOWN_RED_FILE set, it passes only if the failing-path set is non-empty AND entirely inside the list (comm -13), printing the list sha and 'KNOWN RED ... NOT a pass'. A crash with no FAIL: lines leaves an empty set, so REFUSE. Any new failing path REFUSES.
CONDITION (binding on use, not on the bytes):
(1) Never run with GOV_KNOWN_RED_FILE for a carry that ADDS or MODIFIES any listed path; the pomar repair carry in particular must run STRICT. Otherwise a still-red repair would pass as 'known red'.
(2) The list holds only paths that fail on gold main at the carry's base, read by a strict run on main. Today that is exactly the three pomar SOW paths. Its sha256 goes in the PR body with the words 'KNOWN RED: inherited, not a pass'.
(3) Drop the list in the first carry after the repair merges.
Tests reported by the Ledger (5260ac28): strict REFUSE (1511/3); the three-path list PASS KNOWN RED; a one-path list REFUSE. They match the code.
