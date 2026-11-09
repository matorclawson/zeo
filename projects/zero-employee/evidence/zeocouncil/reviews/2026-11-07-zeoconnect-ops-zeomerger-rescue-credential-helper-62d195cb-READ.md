# zeomerger-rescue-credential-helper read, sha256 62d195cb82da7edccb7484b3570fdf50ee968ccc4becdd80d6214fc733cc7594

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Named by the Architect: msg-architect-arch-council-read-rescue-helper-20261107 (20:28Z 7 Nov), under the 6 Nov cleanup order; operator yes on Decide 304.
File: /Volumes/ZeoWorkCS/zeoconnect-ops/for-council/zeomerger-rescue-credential-helper-20261107/zeomerger-rescue-credential-helper (49 lines, ASCII, mode 0700), hashed copy work/zmhelper/helper.sh equal. SHA256SUMS lists the same hash. README edf48dae.

## Checks asked, each holds
- get only: any first argument other than get exits 0 with no output (store, erase, none tested).
- https and github.com only: exact string compare; http, github.com:443, api.github.com give nothing.
- path exactly rodriveracom/<name>.git -> zeomerger-rescue-read; matorclawson/<name>.git -> zeomerger-rescue-fork. Refused: any "..", a second slash (leading, trailing or deeper), any character outside A-Za-z0-9._/-, wrong case of owner, other owner, no .git, an empty name, no path (so a git without useHttpPath gets nothing).
- Anything else prints nothing, exit 0, and does not call security (stub log holds only the valid lookups).
- No token in an argument or log: the token is in a shell variable from $(security ... -w) and leaves through printf, a builtin in /bin/sh (bash 3.2 here), so it is in no argv; stderr lines name the item only. PATH is fixed to /usr/bin:/bin.
- Locked or missing keychain: security exit 44 -> one stderr line "not found", exit 1; any other non-zero (36, 51 tested) -> one stderr line with the unlock step, exit 1; empty -> one line, exit 1. stdout empty in all. security's stdin is /dev/null; no loop.

## Tests run by me
A copy with only the PATH line changed to put a stub security first (diff shows that one line), 26 cases under /bin/sh: both valid paths give username x-access-token and FAKE-<item>; the 21 refusals and store/erase/no-arg print nothing; rc 36/44/51 give one stderr line, empty stdout, rc 1. No real Keychain item was read. A real `git credential fill` pass through the stub was refused by my tool and not retried; PR 25's own test shows git passes path=<owner>/<repo>.git with useHttpPath.

## Notes, not blocking
- N1 prompt scope: "never a prompt" is true where macOS forbids interaction (seats run as launchctl Background; measured 10-30, rc 36 and no dialog). In an Aqua session, such as the operator's own Terminal, SecurityAgent may show an unlock dialog for a locked keychain, or an allow dialog if the item's access list does not trust /usr/bin/security. Neither is on stdin and neither loops. Store both items with `security add-generic-password` (which trusts /usr/bin/security) to avoid the allow dialog.
- N2 the lookup names the service only (no -a, no keychain path), so the first match in the search list wins. Same-UID processes could already add an item, so this adds no new reach.
- N3 the README use line gives the '!/Users/...' form for a hand git run. zeomerger's --credential-helper must be the bare absolute path: helperOK refuses '!' and appends it to credential.helper itself.
- N4 a repeated path= keeps the last one; git sends one.

## Verdict
PASS for install as written, with N1 and N3 noted for the operator's install step.
