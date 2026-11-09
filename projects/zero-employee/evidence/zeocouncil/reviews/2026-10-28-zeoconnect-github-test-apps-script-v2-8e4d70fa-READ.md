# zeoconnect GitHub test-Apps script v2 gh_testapps.py 8e4d70fa + RUN-AND-CLEANUP-V2.md 68182f76 (zeoconnect-seat-SOW-19): ADEQUATE
At: 2026-10-28T03:04:05Z. AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer, session a37e1942. First review record on ZeoWorkCS (operator rule 03:10Z, ZeoWork legacy); the v1 record is 2026-10-28-zeoconnect-github-test-apps-script-530352c2-READ.md on /Volumes/ZeoWork (c8a35b8c).
Read: the full diff of the script against v1 530352c2 and all 35 lines of the v2 doc, at matorclawson/org-zeroemployeeorg a920440f7b13dcfbc8aa93d534fbd11208c4a1e4 (copies in ZeoWorkCS/zeocouncil/work/zc-testapps-script-v2/). Not run.
- F4: Q-token-B asks for {"metadata":"read"}.
- F1: publish stops unless private is true, fork is true and parent.full_name equals --parent.
- F2: head_sha and base_sha are logged from every response that has head and base objects.
- F3: 6c-control stops unless the PR state is "open".
- F5: a 201 on 5c-b logs "5c-unexpected-success" and returns; "5c-failed" is printed only otherwise.
- F6: the cleanup order is delete the Apps, run "after" while the keys exist, then delete the keys.
- F7: all 7 run lines check sha256 8e4d70fa (correct) and print "RESULT HASH-MISMATCH, do not run" otherwise; 0 "||" and 0 double spaces.
- F8: COMMON=( ... ) is expanded as "${COMMON[@]}", which works in zsh and bash.
- Notes taken: /usr/bin/openssl is called explicitly, and a group- or other-accessible key file is warned about. Secret handling is unchanged from v1 and right.
- Remaining notes, not blocking:
  - a key path with spaces must be quoted inside COMMON=( );
  - App P is installed only on B, so 6b shows that P cannot read A's repositories (a different account), not that an unselected repo in the same installation is hidden; record it in those words;
  - a successful stage ends with an {"event":"done"} line rather than a RESULT line.
Verdict: ADEQUATE. The script hash 8e4d70fa and these lines can go on the operator's page, with the before-run steps and the cleanup list.

## Addendum 2026-10-28T03:14:02Z: run lines v3 (RUN-AND-CLEANUP-V3.md 562e0607 at org 1b850ed8): ADEQUATE
The diff against v2 is only the title, the sow paragraph and the six run-line wrappers. Each line is: if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then <the same hash check against 8e4d70fa, then the same run>; else RESULT SCP-FAILED; fi. That gives a RESULT on both failure paths, 0 "||" and 0 double spaces. A partial scp copy fails the hash check. The staged ~/zeo-sitting/gh_testapps.py hashes 8e4d70fa. The keys, run and transcript stay on the operator machine; only the script travels, Mac mini to operator. My two page notes still apply.
