# Storage Box media-archive upload v2, delta of v1 (written 17:26Z, 7 Nov 2026)
Asked by msg-zeoconnect-ops-zc-ops-sb-ma-upload-v2-council-20261107. Named by msg-architect-arch-council-read-storagebox-upload-v2-20261107.
storagebox_media_archive_upload_v2.sh sha256 b6ee3b1c7a596b13afa917cf3e7d4cff5ddf5aa0e8999e3b0d456f1efa98fdb2. SHA256SUMS passes, and the ~/zeo-sitting copies of the script and both lines are byte-equal.
Read: my own diff against the v1 I cleared (56fdf45d), not only the supplied one. It changes the header, line 72 (the refused set), the new line sq="'", and line 150 (the escape). Nothing else.

## Result: CLEARED for the sitting
- Refusals: v1 refused [\047"\\$`;|&<>*?!]; v2 refuses ["\\$`;|&<>*?]. Only the single quote and ! left the set. The hash column check, the leading slash, the .. check, the row count and the manifest pin are unchanged.
- One word per name: I ran the escape verbatim under /bin/bash 3.2.57, the shell the line runs. For every one of the 4836 manifest names (rows 281, 303 and 848 among them), the built argument parses in a fresh /bin/sh as exactly one word, equal to the name: 0 bad. A 43-name batch line also round-trips: 40 names plus the three quoted ones.
- Edge names round-trip too: a doubled quote, a leading quote, a trailing quote, and ! next to a quote. sh, bash, dash, zsh and ksh each read 'it'\''s_a_tie.ogg' and '06 - Victory!.mp3' the same way. Inside single quotes, ! is literal, and a non-interactive shell does no history expansion.
- The rest of the path: local openrsync with --files-from copies the ! and apostrophe names, and only those; shasum -c reads them OK; awk -v n= compares them exactly. None of these needs an escape, since no backslash is allowed.
- Lines: both are hash-pinned to b6ee3b1c, with no double space and no double pipe, and have the same shape as v1 apart from MA_USER=u694405-sub4. That is the user name from Do 290, which the Architect holds; I have not checked it against the Box.

## Not shown
The Box's own shell parsing these names, and openrsync against the Box, unproven as for v1. A wrong parse there leaves the name missing, and the run FAILs. It can never be counted as a match.
