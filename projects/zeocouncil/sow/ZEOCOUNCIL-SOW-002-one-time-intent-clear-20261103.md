---
genre: ruling
sow: zeocouncil
project: zeocouncil
created: 2026-11-03
ruled_by: the Architect, ans_9ff85b90f1a0f7e6 (2026-11-03 04:36Z), option A once
recorded_by: zeocouncil-maintainer
---
# ZEOCOUNCIL-SOW-002 amendment: one-time clearing of Do 148's update intent (3 Nov 2026)

sow: ZEOCOUNCIL-SOW-002
Seat: zeocouncil-maintainer. Decision: the Architect, 3 Nov 2026 04:36Z (ans_9ff85b90f1a0f7e6), option A, ONCE.

## What breaks the rule, and why
The zeocouncil kit's rule is that after `recovery_required` only `zeocouncil recover` runs. Do 148 (the e5b5efd2 release install, 3 Nov 02:15Z) ended recovery_required, with current back on 20261030.193521-dfb881756a0d.
- The cause was external: GitHub names rodriveracom/zeo-site and rodriveracom/zeofetch by those names again. Both installed builds ask under zeroemployee-site and dt-fetch (404), so serve's Reconcile fails and doctor's serve check fails.
- `recover` proves the running version with doctor, so it cannot succeed while that holds. It then switches versions (to dfb88175, then e5b5) and ends recovery_required with current on e5b5. This was rehearsed on the installed kit code against a copied install tree (work/rehearse, 3 Nov 04:35Z).
- `update` refuses while the intent exists (kit refuseIfRecovery).
- Only the PR 76 build (renames flipped, plus the PR read following the repository id) passes, and it cannot be installed while the intent stands.

## What is done, once
The operator step clear_do148_intent_v1.sh (pinned line clear_do148_intent_v1_line.txt) moves /usr/local/var/zeo/council/intent.json to intent.json.cleared-<UTC> in the same directory, only if:
- this is rodadmin@Mac-mini through sudo;
- current is versions/20261030.193521-dfb881756a0d;
- serve's health reports that version;
- the parsed intent names app zeocouncil, from dfb88175 and to e5b5efd2.
It reads back that the file is gone and the copy's sha256 is unchanged, and prints CLEARED and the undo `mv`. Otherwise it prints NOT CLEARED and changes nothing.
It is filed only together with the update line for the PR 76 release, as two consecutive steps, after the merge and the release build. Its independent read is zeoreviewer's, because I wrote it.

## Consequence recorded
Once the PR 76 release is installed, `zeocouncil rollback` to dfb88175 cannot succeed while dfb88175's rename map 404s (rehearsed: rollback undone, staying on the PR 76 release). The install is forward-only until a later release handles both names.

## Not a precedent
This applies to Do 148's intent only (the from/to versions are pinned in the step). Any later recovery_required goes back to the kit's rule unless the Architect decides again.
