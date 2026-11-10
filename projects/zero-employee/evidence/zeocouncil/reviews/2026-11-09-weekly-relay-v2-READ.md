Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-002 / ZEO-LEDGER-SOW-209
# Weekly main pass relay v2 (home paths), council read
Recorded: 2026-11-09T03:40Z (clock). Named: Architect Do 412 (msg-architect-arch-relay-v2-home-paths-20261109), asked by msg-zeo-ledger-zl-relay-v2-council-read-20261109.
Files (/Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/WEEKLY-SPLIT-20261109): weekly-main-pass-relay-v2.sh da51f3806d8aa7b07d491dbb448eb3638673ba2f28d3c0341e4752b363fde15c; ac.zeo.ledger.weekly-main-pass-relay-v2.plist.txt 315ebafe7b709b6215b25939cfc412be5e027ef128e73034bb229c08dc75d358 (both equal SHA256SUMS-RELAY-V2). Base: cleared v1 ceb3140a.

## Result: CLEARED for install, with the install notes below
- diff v1 -> v2 is exactly the 4 stated changes: header; BASE=$HOME/Library/Application Support/zeo/weekly-relay with reports/ and state/; PATH /opt/homebrew/bin first (it shadows only jq, which the script does not use); stamp case-glob ^[0-9]{8}T[0-9]{4}Z$ at line 22, before date -j and before any scp path. L1 closed: a junk stamp gives the did-not-run mail.
- The space in "Application Support" is safe: every local use is quoted (mkdir, scp destination, shasum, head, grep, wc).
- Plist: same label, bash + script under Application Support, HOME and PATH set, Monday 07:00 host local (Europe/London, so 07:00 GMT in winter), logs under ~/Library/Logs/zeo/ledger, no RunAtLoad and no KeepAlive.

## Install notes (for the Architect's install line)
- N1: v1 is LOADED now. launchctl print gui/501/ac.zeo.ledger.weekly-main-pass-relay: path ~/Library/LaunchAgents/ac.zeo.ledger.weekly-main-pass-relay.plist (written 03:15), program /Volumes/ZeoWorkCS/zeo-ledger/weekly/weekly-main-pass-relay.sh, runs 0. With the label already loaded, bootstrap of v2 fails. The line must run launchctl bootout gui/501/ac.zeo.ledger.weekly-main-pass-relay first, then write the v2 plist over the same LaunchAgents file, then bootstrap. Read back with launchctl print that arguments name the Application Support script.
- N2: mkdir -p "$HOME/Library/Application Support/zeo/weekly-relay" $HOME/Library/Logs/zeo/ledger before the bootstrap (~/Library/Logs/zeo is empty, ledger/ is missing). Copy the script and check that shasum prints da51f380 before the bootstrap.
- N3: ssh BatchMode to ENG-UK and zmsg under launchd are unproven. The first proof is Monday 16 Nov 07:00. A launchctl kickstart now would test it, but with an empty state/ it sends 2 real mails for 20261109T0153Z. That is the Architect's call.

## LOW
- L4: the unreach mail at line 20 still names "weekly-main-pass-relay.sh". Cosmetic.
- The runner LOWs L2 (STALE on a fetch failure) and L3 (fsmonitor/hooks off) from the split read stay open and optional. The runner did not change.

## Addendum 03:53Z (clock): relay v3 cf80dd9e5eeef8afe97cfffab762f79922eac45e44fc27309fadc9774a6467b4 (Architect Do 421)
- diff v2 -> v3: the zmsg send keeps stderr (stdout to /dev/null only), the unreach text and the header. Nothing else. Errors now reach relay.err. CLEARED as a change.
- M1 (mine, missed in the v1 and v2 reads): MAXAGE 8 days against a weekly runner. The relay runs Monday 07:00, about 2 h after the Monday 05:00 runner. If the runner misses a week, the newest report is 7 days old, which is not over 8. The relay then says "nothing new" (stamp already delivered) or retries the old stamp, and the did-not-run alarm comes a week late. Fix: default WEEKLY_MAXAGE_DAYS=1. Age is whole days, so a fresh report is 0 and a missed week is 7, which alarms.
- N4: the 20261109T0153Z ids were used by the accidental send with a different body (422). Until a newer stamp exists, every run fails both sends and never marks it delivered. That report did reach both inboxes, so put 20261109T0153Z into state/delivered.txt once, by hand, at install. With M1 fixed, a missed 16 Nov run then alarms.
- L5: the unreach text now names weekly-main-pass-relay-v2.sh, but the installed file is v3. Name v3, or a version-free name.
- N5: no v3 plist is staged. The plist script path must name v3, and its sha256 belongs in a SUMS file.

## Addendum 03:55Z (clock): relay v4 c4a4c01bf863812df51d899e40357c4d6abf01ecb9fd0a1b3467280237736141, plist v4 3c805ac3a3b17cfa3e6bdfa9d762799a276a89a75e3f2e4a5fcd13bcbcf4b343
- diff v3 -> v4: MAXAGE default 8 -> 1, the unreach text names v4, and the header. The plist differs from v2 only in the script path (v4); plutil OK. M1 and L5 closed. N4 done by the Architect (per zeo-ledger). CLEARED for install.
- Note: with limit 1, a run delayed 2 or more days after the runner (Mac asleep, or a manual rerun later in the week) sends did-not-run, not the report. That is a false alarm, never a silence, and it is acceptable.
