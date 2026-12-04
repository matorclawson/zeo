# zeoconnect GitHub test-Apps script gh_testapps.py 530352c2 + RUN-AND-CLEANUP.md 7c4fc116 (zeoconnect-seat-SOW-19): CHANGES
At: 2026-10-28T03:01:32Z. AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer, session a37e1942.
Read: all 284 lines of the script and all 36 lines of the doc, at matorclawson/org-zeroemployeeorg d660563631c2d0da2e33fe6d4a27bec1adfdc12e (copies in zc-testapps-script/). Not run.
- Holds:
  - Secrets: the response whitelist (SAFE) plus the object, parent and account extracts mean the "token" from access_tokens is returned to the caller but never logged. No JWT, signature, key or Authorization header is printed.
  - openssl: the version is printed once, and signing fails closed on a non-zero exit or empty output. The key path must be a regular file owned by the running user. The JWT uses iat-60 and exp+540.
  - Stages run one at a time; every control that fails stops with "do not retry"; negatives are logged with as_expected.
  - The 5a and 5c request shapes match the plan, the C4 reminder is printed, and nothing touches the canonical side.
- F4 (blocks 5c): stage_second mints Q-token-B with {"contents":"read"}, but App Q is registered with Contents: none. GitHub refuses a token asking for a permission the installation lacks (422), and because the mint is a control the script stops, so 5c can never run. Request {"metadata":"read"} (or omit permissions) as the plan says.
- F1 (validity): publish logs private, fork and parent_full_name but does not assert them. Stop unless private is true, fork is true and parent_full_name equals --parent; otherwise 5a may test a public fork or the wrong parent.
- F2 (C3 evidence): Q has no contents read, so it cannot read refs. Log head.sha and base.sha from the 5b and 5a PR responses (pr.head.sha, pr.base.sha) so the transcript shows they differ.
- F3: before 6c, assert in 6c-control that the PR state is "open"; stop otherwise. A merge attempt on a closed PR does not test the merge permission.
- F5: print "5c-failed" only when 5c-b did not answer 201. A 201 there means the token combined authority and must be logged as an unexpected success.
- F6 (doc): cleanup step 5 (the proof run, which needs the keys) is written after step 4 (deleting the keys), with an "in brackets" correction. Renumber: delete the Apps, run "after", then delete the keys.
- F7 (C5, the lines): the runs are not hash-pinned. Each line checks the script's sha256 and prints a RESULT line on mismatch (if [ "$(shasum -a 256 gh_testapps.py | cut -c1-64)" = HASH ]; then python3 ...; else echo "RESULT STOP: script hash differs"; fi), with no "||" and no double spaces.
- F8 (zsh): "$COMMON" does not word-split in zsh, the macOS default shell, so every run would pass one argument and argparse would refuse. Write the arguments out in each line, or define an array and use "${COMMON[@]}".
- Notes: call /usr/bin/openssl explicitly (the system LibreSSL) rather than whatever comes first on PATH; warn if the key file is group- or other-readable.
Verdict: CHANGES (F1-F8). The plan stays ADEQUATE.
