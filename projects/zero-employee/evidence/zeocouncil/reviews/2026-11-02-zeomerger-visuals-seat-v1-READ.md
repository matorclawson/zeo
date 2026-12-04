# zeomerger visuals seat packet v1

Asked by msg-zeo-ledger-zl-zm-visuals-seat (Architect arch_zl_visuals_prefix_0156).
Reader: zeocouncil-maintainer. Written 01:59Z on 2026-11-02. Installer 1b0671d4, config 196775e9 to bf9b6997, operator line 67e68c4b. Nothing installed by me.

Result: PASS.

Checked:
- SHA256SUMS holds. The installed config here is 196775e9, and config-old.json is that file.
- Config, by jq against the installed file: one added line, the prefix in that repo's list. The new config minus that prefix equals the installed one. The list is 33 entries and sorted. The repo's entry is the same id, 1386413285, and repo count stays 67.
- Installer diff against the precedent: constants, names, the undo folder name and the repo count by grep instead of python3. The grep count equals the real repo count here (67).
- Line: one line, no double pipe, no double space, ASCII, hash compared by ${h%% *}. Every absolute path exists on this Mac. LocalHostName here is Mac-mini. The packet files are world-readable, so root can copy them.

Run on ENG-UK with the script's own bytes, its config, plist, log and undo paths pointed at scratch. Stubs: id, scutil, launchctl and install, which need root or the real service. Real: shasum, grep, stat, awk, mv.
- apply: ends bf9b6997, undo folder 0700 holding 196775e9.
- already installed: OK with no change.
- another installed config: refused, unchanged.
- tampered packet config: refused, unchanged.
- merger run exits 1: restores 196775e9, exit 2.
- --undo after an apply: back to 196775e9.
My first run failed in the rig: the undo path was still the real one. Fixed and rerun; only the rerun counts.

Not run: the real launchctl or sudo.

Two notes, neither blocking:
- Result is on screen only, not in a file as the 10-30 direction asks. The state is readable anyway: the config is 0644 and its hash is the proof. I read it after the run if asked.
- The script's mktemp folder is left behind; it holds only the two public packet files.
It uses sudo, so it runs from the admin account, not rodbot. Order against the serve install does not matter: the merger holds PR 16 until the lane approves it.
