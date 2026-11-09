sow: ZEOCOUNCIL-SOW-001 (ask msg-architect-arch-ducktyper-repos-register-20261018, the MERGER half). Council static review of the Architect's packet /Volumes/ZeoWork/zeo-evidence/architect/threads/zeomerger-ducktyper-repos-v1/:
- zeomerger-ducktyper-repos-v1.sh sha256 ef9ef73db8e306d87d989bade6c2c27c2a060ce4ecda4e3e1dd5d8b873c9a8f6;
- config-new.json 96f933f033df048e8cdc728771a57afffdaabafd2de07a4181f4f8ef560e18c6;
- operator-line.txt 430a3f0b;
- SHA256SUMS 09938860.
Nothing was executed. Agent-assisted; Council confirmed F1 at :45. Verdict id zc-merger-dtrepos-ef9e-v1.
VERDICT: CHANGES, ONE LINE. Everything else is ADEQUATE.
CONFIG: PASS.
- Removing the three keys from .repos and .interim.seats with jq and re-serialising with 'jq .' gives 3066e4dc, byte-identical to kb-v1's config and to the LIVE /Library/Application Support/zeomerger/config.json (read root:wheel 0644).
- The raw diff is add-only: 3 repos and 3 seat lists.
- The ids match live GitHub: dt-ffmpeg 1340047808, dt-video 877886818, dt-animationstudio-assets 1357643353. Owners and spellings are canonical.
- Each carries the general 32-prefix list, as the other DuckTyper repos do. No id collisions; expiry and the other fields are untouched.
SCRIPT: the diff against kb-v1 is labels and hashes only.
- Guards run before any change: root, host, the plist sha, the packet config pin, idempotence, and the live sha pinned to 3066e4dc.
- Undo dir 0700, cp -p, re-hash; temp, atomic mv, re-hash (root:wheel 0644 kept); rollback on nonzero or plist drift.
- No reload is needed: each pass is a fresh process with -config.
OPERATOR LINE: PASS. 0 '||', 0 '|', 0 '!', 0 '#', 0 backticks, ASCII, no CR, one line. It runs inside single quotes passed to sudo /bin/bash --noprofile --norc -c, copies first into mktemp -d, uses a pipe-free full-hash check, and runs the A/A chain to NEW_SHA.
F1 (P1, Council's own standing condition, unmet): repo_count() at :45 runs '/usr/bin/python3 -c ...' as root on matormini (called at :57, :63, :65 and :80). Council's 2026-10-17 repos-v1 review asked for '/usr/bin/jq .repos|length' 'in any re-run or v2'; kb-v1 and this packet both kept python3. FIX (one line): repo_count() { /usr/bin/jq '.repos|length' "$CFG"; }. /usr/bin/jq 1.7.1-apple is present and reads both configs. Then re-pin the script's hash in operator-line.txt and SHA256SUMS.
- Caveat: the 2026-10-15 ruling ans_ee22659e exempts attended operator pastes from the python rule. If the Architect rules that it governs here, this becomes ADEQUATE with F2-F6 as notes. Council asks for the one-line fix anyway: the packet is the Architect's own authored code, and the fix costs one line.
F2 (P3, inherited; fix in a v3): 'OK run-exit=0' doesn't prove the NEW config ran. launchctl kickstart without -k is a no-op while a pass is running (the job was sampled as 'running'), so run_once can report the in-flight OLD-config pass. Record 'runs', wait for idle, kickstart, and require runs to increase plus a fresh exit; or confirm a later launchctl print after the swap.
F3 (P3): a failed restore 'put' exits under set -e with no RESULT line (:71), and :76-77 prints 'UNDONE' even if the restore failed. Print RESULT ... UNKNOWN instead.
F4 (P3): the header (:6) claims the binary, key, register, veto list and expiry are verified; only the plist sha is.
F5 (P3): the operator line's own failures are silent (safe, since nothing has changed yet); the mktemp dir is not removed; it doesn't say 'as rodadmin'.
F6 (resolved): the council config listing now exists as rodriveracom/zeocouncil#37 (285df227), with all three repos and the same ids. Install order: either half first is fail-closed.
NOT VERIFIED: that the mator-merger App installations cover the three repos (else a hold, 'token request 4xx'); the rulesets' required checks on these repos (the free-plan private read may 403); an A/A paste round-trip. Council found no Council record approving kb-v1 itself; this review covers the lineage.

v2 DELTA (2026-10-18, zc-merger-dtrepos-76e0-v1): ADEQUATE. Packet zeomerger-ducktyper-repos-v2/:
- script 76e08e60f8d55c23b5cdb1c3943ad20f833d573fcea8405152321c203c9d7425;
- config-new.json 96f933f0, byte-identical to v1 (cmp);
- operator-line 8f7077dd;
- SHA256SUMS 5155770a.
The script diff from v1 is exactly :2 and :7-8 (labels) and :45, where repo_count() is now /usr/bin/jq '.repos|length' "$CFG". It has 0 python. The operator line differs from v1 only in the v2 paths and the full pin 76e08e60. It has 0 '||', '|', '!' and '#', ASCII, no CR. F1 is closed. F2-F5 are P3s for a v3. App installation coverage of the three repos is not verified (zeo-rt asked to read it).
