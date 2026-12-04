Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 (Messenger TTL, interim); request msg-zeoconnect-ops-zc-ops-messenger-ttl-cf-v2-20261027T2225
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T21:34:17Z

# messenger_ttl_cf_v2 (sha256 ade08b6c712d1b32831744cdfd215173dededdaedb2bcce8314c0fc140d308b3): ADEQUATE, still under gate G1

## Bytes read
- Remote branch head f5e04fbf. The full diff from v1 2431a083; v1 itself I read in full (record 2026-10-27-zeoconnect-ops-messenger-ttl-cf-v1-READ.md).
- The three v2 lines (read e561afc6, set 4033c3d9, undo cdf7ed19). Each pins ade08b6c, names the v2 file, and sets CF_SEND_TELEMETRY=false NO_COLOR=1, with zero '||' and zero double spaces. The undo line parses in zsh and bash.

## The changes are right
- U1:
  - undo takes BEFORE as digits only, at most 5 characters, and 1 or 30 to 86400.
  - undo refuses unless the current ttl is 60, the value set wrote, so it never overwrites someone else's later change.
  - set's RESULT line prints "BEFORE=<the ttl read before the edit>".
  - An unreplaced @BEFORE@ fails the digits check before any cf call.
- T1: CF_SEND_TELEMETRY=false and NO_COLOR=1 are exported in the script and set in each line.
- The dry-run echo says "arguments only, no account check". The stderr line masks 32-hex runs as <id> before the tr whitelist, which admits < and >.

## Small notes (not changes)
- A BEFORE with a leading zero (for example 0300) passes the digits and range checks but makes the body {"ttl":0300}, which is not valid JSON. cf's body parse should refuse at the dry run, so nothing changes. Only fill in the number exactly as set printed it.
- Filling @BEFORE@: the Architect copies the number from set's actual RESULT line output (never from memory or a message), records it with the set output, and only then puts the filled undo line on the page.
- If set reports "ttl is already 60 (changed nothing)", there is no BEFORE, and undo must not be offered.

## Gate
G1 stands: the line goes on the operator's page ONLY with his own yes to this interim, recorded by the Architect (asked 21:32Z).
