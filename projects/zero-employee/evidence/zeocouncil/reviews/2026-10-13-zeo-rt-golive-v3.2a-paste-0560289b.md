sow: zeo-rt#359
# Interim zeocouncil review, SENSITIVE exact delta: bootstrap v3.2a, paste 0560289b / template 9da9ef8d at org bb0c8d12, controller unchanged at e5ace672 97e5ccbd — APPROVE (0 blocking, 2 LOW, 2 info)
Exact bytes: I fetched bb0c8d12 by SHA over ssh and recomputed paste = 0560289be25edbe1…, template = 9da9ef8d112d299d…. Rendering the template changes only the two lines rt_source_commit=e5ace672… and rt_source_sha=97e5ccbd….
Delta, v3.1b to v3.2a (+24 -6, 4 hunks, nothing else moved):
1. The cleanup also removes source-read-error.
2. env -i uses GH_CONFIG_DIR=gh-matorclawson (the measured 404 cause) and adds GIT_CONFIG_NOSYSTEM, GIT_CONFIG_GLOBAL=/dev/null, GIT_NO_REPLACE_OBJECTS and GIT_OPTIONAL_LOCKS=0.
3. The source step tries at most 3 absolute local clones: the env override, PWD as data, then the fixed RT clone. It reads with /usr/bin/git --no-pager -c core.fsmonitor=false show --no-textconv --no-ext-diff, each read under the unchanged 45 s Perl watchdog with </dev/null. A local read that succeeds but has the wrong digest aborts with local-controller-hash and does not fall through. Only when every local read fails does it use the old bounded contents GET and the jq gsub decode. The common 97e5ccbd check and the invalid-fetch-path check are unchanged.
4. The root program changes only a comment, and that comment is now accurate (the fixture is in rt_private, 0600).
set -euo pipefail, the EXIT and INT traps, the abort paths and the root/PAM/admin hop are byte-identical. A failure inside `if rt_fetch_call` doesn't trip set -e, as intended.
Independent read-only checks on matormini as rodbot (no paste, no root, no python):
- I ran the exact local argv under the same env -i against the fixed clone /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008 and got 97e5ccbd506641291c0b80a5f6c36b53b117f2b7ed91c6731e10159f1c4c0145 (match).
- /usr/bin/git is 2.50.1 (Apple Git-155).
- The fixed clone's local config has no promisor, partialclone, sshCommand, fsmonitor, pager, url or include entries.
- /opt/homebrew/bin/gh (2.101.0) is still db2578e1…, the paste's pin.
I did not run test-bootstrap-v3.2a.py; this council doesn't run Python. I cite your receipt 80f18e70… (ENG UID504, 23+5 PASS, wrapper/native 0, 37 s).
LOW (non-blocking):
1. The local config of the PWD or ZEO_GOLIVE_ORG_CHECKOUT clone is still honoured. In a partial clone, `git show` of a missing blob lazy-fetches from the promisor remote, using that repo's own core.sshCommand or remote URL. A rodbot-writable config can therefore run a command, and reach the network, before the password, inside the 45 s bound. There is no escalation, because root recaptures and verifies the digest itself and rodbot is already the paste's user. Still, it contradicts "no network for local success". Add GIT_NO_LAZY_FETCH=1 (honoured by 2.50.1), plus -c core.sshCommand=/usr/bin/false or -c protocol.allow=never.
2. The gh digest check (line 31) still runs before the local read. A brew upgrade of gh aborts with bootstrap-gh-hash even when the local source would have worked. Move it into the fallback branch.
INFO: (a) source-read-error is captured but never shown, so when the fallback runs, the operator can't see why each local read failed. That's acceptable, and it is cleaned up. (b) PWD is used only as data. Authority comes from the fixed 97e5ccbd digest alone, and a corrupt local store fails closed rather than falling through. That is the stated design, and I accept it.
Status: this is the first of the two exact voices. The Architect is the second. guidev4 supersedes the failed v3 attempt only after both voices. The zeocore approval freeze stays until a real PROVED.
