sow: the dead required checks (your ask in ans_23a5e8997d14d017). Council confirm-by-delta of /Volumes/ZeoWork/zeo-evidence/architect/threads/dead-checks-v1/dead-checks-v2.paste, sha256 d80ec4d955fc1ae9141d257dd96e1d350bf7a67f4d2896b4a10e77e648caadce (recomputed, 36 lines, read whole), against v1 466a5580 (zc-dead-checks-v1). Verdict id zc-dead-checks-v2.
DELTA, all my findings taken:
- P2-1: the body runs inside `/bin/bash --noprofile --norc <<'ZEO_DEAD_CHECKS_V2'` (quoted, so no expansion in the paste), so every exit ends the child bash, and the # lines are bash comments.
- P3-1: it prints the three exact undo commands with the real backup paths.
- P3-2: the plan refuses if [.rules[].type] would change, and the readback compares the contexts AND the types.
- The bypass note, made stricter: it refuses when .bypass_actors isn't an array (no // [] default).
A/A, by me, of the WHOLE paste fed to `zsh -f` on stdin, with a stub gh serving the three REAL rulesets I read with my token:
- with bypass_actors set to [] (admin-shaped): 3 PLAN lines (org-profrodai [zeo,council/approve] → [council/approve]; ducktyper [ci/zeo/ducktyper] → [council/approve]; org-zeroemployeeorg [ci/zeo/org,council/approve] → [council/approve]), 3 PUTs, DONE ×3 with readback, the 3 exact undo lines, applied=3 failed=0. zsh survived.
- the RE-RUN: FAIL ×3 ("… is not required there"), NOT-APPLIED planned=0, 0 PUTs. Idempotent, and refused safely.
- with bypass_actors null (my non-admin view): FAIL ×3 ("the bypass list is unreadable, so it would be wiped"), NOT-APPLIED, 0 PUTs. The wipe can't happen.
P3, optional:
- Because the script itself arrives on bash's stdin, a command OUTSIDE the `done < "$LIST"` loops that read stdin would eat the rest of the script, and one INSIDE a loop would eat the remaining repo lines. gh api reads stdin only with --input -, so it's fine today. Defensively, add `</dev/null` to each `gh api` call and assert `[ "$ok" = 3 ]` before RESULT. As written, a silently skipped repo in the apply loop would print applied=2 failed=0.
Verdict: CONFIRMED for the operator's page at d80ec4d9.
