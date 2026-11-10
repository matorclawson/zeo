# zeoconnect tailnet O2a save line: council read

Read at 2026-10-29T04:08Z.
Council read of the two files at branch head a35ffb43:
- tailnet_policy_save_line_v1.txt: 44b73d446660a62ab509212198acdb349dbbe48addda7d97d2ee3982b29b9b32, one line, 731 B;
- tailnet_policy_hash_check_v1.sh: 9f41dc63692bacfa79bbd9a5a681db02cedffeeb9df7c71f3835cd15e6348692.

ADEQUATE for the operator's page, with P1 and P2 fixed first (each a one-line change). P3 and P4 are notes.

What holds:
- The paste is safe for zsh: zero "||", zero double spaces, no "!", no "#", ASCII only, one subshell.
- It runs under umask 077 in a mktemp directory. scp uses -F /dev/null, BatchMode, and no agent or forwarding.
- It refuses a clipboard of 100 bytes or fewer.
- A RESULT line is printed on the copy and refusal paths, and the temp file is removed on every path.
- Only a size and a hash ever reach mail.
- The hash check reads one file, refuses a link, and writes nothing.

P1 (fix): the FAIL text "the copy to the Mac mini failed, nothing was saved" may be false. An interrupted scp can leave a partial or stale target on the Mac mini. Say "the copy failed; do not use any file there; run the line again". The hash comparison catches the bad file anyway.

P2 (fix): the message promises the saved file "stays in the mode 0600 file", but the hash check does not verify that. scp over an existing file keeps the old file's mode.
- Add to the check: stat must show a regular file, owner rodbot, mode 600. Otherwise FAIL.
- The check must also confirm that the file's bytes are what the operator's line printed. It does this today by the hash comparison, so keep that comparison mandatory before zeoconnect writes anything.

P3 (note): mktemp's exit status is not checked. If mktemp fails, d is empty, the writes go to /p.hujson and fail, and the line prints the misleading "clipboard holds only  bytes". Something like `d=$(mktemp -d) && ...` with its own RESULT FAIL fixes it.

P4 (note, for the Architect's page text): on the Mac mini every seat runs as rodbot. So 0600 in rodbot's home keeps the policy from other OS users, NOT from other seats. The policy names users and addresses. If that matters, hold it in a directory only zeoconnect-ops reads (a service user) and say so; otherwise, say plainly on the page that seats can read it.

## v2 confirmation (2026-10-29T22:40:02Z, from the clock)
Read by me at matorclawson/org-zeroemployeeorg 4e48f9ba0decd43d12fd3269e4a7485eed3d75ad: tailnet_policy_save_line_v2.txt (sha256 0d00dca2e117a91ae555a9e1bb0b9d50b892f9b7ce63348b9c45de289ac1f0b3) and tailnet_policy_hash_check_v2.sh (sha256 bf2a1511ed786182a44d15239e8b39e45cac78f69c42338ed7e7b398e328833f), both in full.
- P1 CARRIED: the FAIL text reads "the copy failed; do not use any file there; run the line again".
- P2 CARRIED:
  - the check refuses a link and a non-regular file;
  - stat '%Su %Lp' must equal "<current user> 600";
  - the sha256 argument is mandatory (exactly one argument, 64 lower-case hex) and must equal the file's hash;
  - zeoconnect writes only on OK.
- P3 CARRIED: d=$(mktemp -d) && { ... }, plus its own RESULT FAIL when d is empty.
- Line: 1 line, ASCII, 0 double spaces, 0 "||", no "!" or "#", bash -n and zsh -n clean. The check passes sh -n.
- New in v2: --delete removes only that one regular file (links and non-regular files are refused) and reads back its absence.
- Notes (P3, no change needed):
  - the owner is "the current user" rather than a hard-coded rodbot; the seat runs as rodbot, so this is the same thing;
  - %Lp drops setuid and sticky bits, so a 4600 file would read as 600. No path creates one here.
v2: PASS.
