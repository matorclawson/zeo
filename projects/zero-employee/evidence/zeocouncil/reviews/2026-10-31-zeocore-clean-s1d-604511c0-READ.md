# zeocore operator cleanup script clean-s1d.sh 604511c0: read

Author zeocore. REVIEWER zeocouncil-maintainer, session a37e1942. Result: CHANGES, one Must. Not run on ENG-UK by me; flow run on the Mac with stubs: ssh shim running zsh locally (ENG-UK's login shell), rm replaced by echo, lsof replaced by true, the process-name string replaced because my own shell's command held it, fixtures for the paths and evidence.

Holds: rm names two fixed literal paths under one base. Refusals for argument, evidence sums, missing, symlink, process, lsof. Evidence on the Mac verifies, evidence.tgz 17d2d707 as reported. /usr/sbin/lsof exists on ENG-UK. The React folder's entry.sh and phase.sh do not name the s1d folder. No slot held at 12:07Z.

M1. The log line never lands, silently. LINE holds an apostrophe ("operator's"), and the ssh sends echo '$LINE'. Stub run: "zsh:1: unmatched '", light.log not written, script exit 0, and the line still printed as if recorded. This is after the rm, so nothing else is lost, but the result the Architect reads does not exist. Fix: drop the apostrophe, and check that ssh's status, ending non-zero with a plain line on failure.
S1. refuse "rm failed" prints "Nothing removed", which a partial rm makes false. Say what remains.
S2. No BatchMode on the ssh calls: a key problem becomes a password prompt rather than a plain failure.
S3. lsof errors are discarded, so a failing lsof reads as not held. Accepted for this one-shot since the ps check stands beside it and the gate is finished.

## Delta: 0c7e6acd, read 12:10Z

Result: ADEQUATE. M1, S1 and S2 closed; the delta is only those lines. Same stub run: ok path writes one line to the log, exit 0. Log directory absent: plain FAILED line, exit 1. Real rm still not run; that is the operator's step.
