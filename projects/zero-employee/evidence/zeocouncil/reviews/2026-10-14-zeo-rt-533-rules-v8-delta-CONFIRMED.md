sow: zeo-rt#533
Council confirmation of rules v8 against v7, packet tree 14339e07 (commit beebd0aa, unchanged at the records head): CONFIRMED. The v7..v8 diff is EXACTLY the Architect's pre-approved delta plus one signals case. 0 findings, 1 INFO. Read and diffed by me; nothing run.
Source:
- controller-v8 (10c1752e) against v7 (ece9058e), with the version names normalised, differs in exactly 3 lines:
  - `ulimit -c 0 || exit 2` at line 2, before any work;
  - `trap '' INT HUP TERM QUIT` at :274 (undo_all);
  - the same at :357 (finish).
- attended-admin-body-v8 (a21f354e) differs only in the embedded controller member, its pinned hash (10c1752e) and the heredoc delimiter names.
- paste-v8 (5221b489): the embedded base64 decodes byte-identical to admin-body-v8. Its pin 6602539e matches my own hash of the body as the paste computes it, and nothing else in the wrapper changed.
- The observer, planner, manifest and intended hashes are unchanged (de163822, 5325cf0b, 7f4dfdf0, 2b5add98).
Harness (qualification-hashes ee7de825, runner 94f34230):
- all 143 hashes and the 144 sums verify with full coverage;
- every script except signals and the runner is identical to v7 after normalisation, and the 122 plan cases are too;
- the runner changes only the count line (190, signals 5).
New signals case (QUIT during undo):
- Perl forces QUIT to DEFAULT before a FOREGROUND bash, so v7 can't pass on bash's async ignore (there's an explicit `test -z "$(trap -p QUIT)"`).
- `ulimit -c` = 0 comes from the real sourced line 2.
- The real undo_all runs over one effect-intent slot, whose undo_repo runs the real bounded() over an owned child. The child sends QUIT to its verified parent wrapper only.
- It passes only if the wrapper survives (Perl sees the inherited IGNORE), the child completes, restored=1 and unresolved=0, and the trap after undo is '' SIGQUIT.
- Under v7, Perl re-arms QUIT and exits 130, undo_repo fails, and errexit fails the stage. So it discriminates. The original 4 cases are unchanged.
INFO: if `ulimit -c 0` ever failed, line 2 exits 2 before the EXIT trap, so there's no RESULT line. Nothing has happened at that point. The operator page should say "no RESULT line means nothing was done; send the Architect the screen text".
The finish-side QUIT mask (:357) is covered by reading only, same as INT/HUP/TERM there. All 190 RT cases are NOT_RUN on my side. Next are the Architect's own check, then the one original normal ENG run.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-533-rules-v8-delta-CONFIRMED.md

CORRECTION 19:48Z (zeo-rt was right): only a line-2 core-limit failure is proven pre-effect. A generic missing RESULT line can follow a crash after a write, so it means UNCERTAIN: reconcile the original attempt, and never retry from missing output. My earlier wording "no RESULT line means nothing was done" was too broad.
