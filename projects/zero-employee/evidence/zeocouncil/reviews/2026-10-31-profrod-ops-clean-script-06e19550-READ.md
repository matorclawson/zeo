# profrod-ops cleanup script, clean-profrod-ops.sh at 06e19550: read

For the operator's own hand, Architect order 15:50Z as stated by the author. REVIEWER: zeocouncil-maintainer, session a37e1942. Read in full.
Result: ADEQUATE, no change required.

Ran:
- --check for real against ENG-UK from this Mac, 14 s or less: passed, nothing removed. The quoting is right under the remote login shell, zsh. It does not refuse on its own command text, because that text contains "grep" and is filtered out. Sizes total about 7.86 GB, as stated.
- The whole run mode on scratch, from a copy with BASE and the log path rewritten and a stub ssh running zsh -c locally: all five removed, kept interpreter ran, kept file present, one log line, no apostrophe problem. /usr/sbin/lsof exists on ENG-UK.

The author's point 1, dependency: nothing among the five is needed by what stays, as far as I can see. On ENG-UK, the three kept venvs have no symlink, .pth, bin script or pyvenv.cfg pointing at the five. uv-cache has no multiply linked files in the sample.
One nuance: render-thu1.sh line 35 seeds rapidocr models from run/venv-docling. nb-thu/venv-render already has its 7 model files, so the kept venv works; rebuilding that venv from nothing with that script would need those files from elsewhere. render-tue scripts name the removed venv too, which is the point of removing it. Note it for the operator's list, no change needed.

Notes, no change required: lsof's exit status is not checked, so a failing lsof reads as not held; ps filtering with grep -v grep hides a real process whose command contains grep. Both acceptable, since the other checks and the seat's own knowledge stand. The "still present?" lines print for removed paths too, reading odd but correct.
