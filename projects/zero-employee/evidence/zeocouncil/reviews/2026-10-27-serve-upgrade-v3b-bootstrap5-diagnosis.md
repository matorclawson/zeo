# serve-upgrade part B failure at bootstrap ("5: Input/output error"), 2026-10-27 02:44:56Z: diagnosis and v3

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR of v2b and v3: me (the council's own packet). INTEREST DECLARED: the Architect reads it before it is paged.
sow: ZEOCOUNCIL-SOW-002

## What the code did
- The filled migration is the one v2b ran. I reproduced it from the pinned 4f6e33c2 plus the 10 FILL values: sha256 4e86c66391c120011745f5e788ca599a9627d600aad8dd25e3462fca18665d35, equal to v2b's own printout.
- At lines 173-174 it runs `launchctl bootout system/ac.zeo.zeocouncil 2>/dev/null || true`, then `launchctl bootstrap system <plist>` IMMEDIATELY, with no wait. The refusal there called undo_now.
- The undo's bootout found nothing (error ignored). It restored the old plist and config, then bootstrapped, and that SUCCEEDED (pid 20865 started 02:44:57, old build, the Architect's readback).

## Hypotheses, tested against the evidence
- H1, async unload: bootout returned before launchd removed the job, so the bootstrap of the same label was refused.
  - CONSISTENT: the immediate bootstrap failed; the undo's bootstrap, moments later after more launchctl calls and file operations, succeeded.
  - The stub model of H1 reproduces the operator's output line for line with the v2 script (harness case C1).
- H2, the new plist is rejected. It differs from the installed one in only two places, the program path (via the current/ symlink) and the dropped GroupName. plutil -lint is OK on it.
  - NOT EXCLUDED by evidence.
  - A rejected plist would fail every attempt. v3's DIAG (print, print-disabled, plutil, owner/mode, program, and the launchd log as root) would then show the reason before the undo.
- H3, the plist owner or mode: EXCLUDED. It is written by `install -o root -g wheel -m 0644` and read back by sha256 before the bootout (line 171).
- H4, the label is disabled: EXCLUDED. The same label bootstrapped at once in the undo.

## What I could not run (honest labels)
- The launchd log: `log show` as rodbot is refused ("Operation not permitted"). Not evaded.
- A real system-domain test needs root.
- My user-domain test on ENG-UK could not bootstrap any agent: there is no GUI session (error 5 on the FIRST bootstrap too). So that test proves nothing, and I do not cite it.

## v3
- serve-upgrade-v3b-install.sh bef9e9c9 is a NEW file; v2b c3996aec stays.
- It requires the filled script to equal 4e86c663, applies ONE embedded patch (v3.patch 6d7dfd6c), and requires the result to equal migrate-v3.sh 1e8335a3. Verified locally: the patch applies with rc 0 and the sha256 is equal.
- The patch:
  - wait_unloaded: up to 60 s until `launchctl print` no longer finds the label AND the old pid has exited;
  - bootstrap_retry: 5 attempts, 2 s apart;
  - diag: read-only, set +e;
  - the same wait and retry inside undo_now.
- PASS now needs:
  - the job's pid equals health's pid;
  - lsof's executable for that pid resolves (realpath) to versions/20261026.195723-b864c19dbae7/zeocouncil;
  - its sha256 equals the release's 6538fb2d.
  - lsof gives the resolved path for a symlink-launched process: checked on ENG-UK, /bin/sleep via a link. realpath exists on the Mac mini.
- Part A's release stays valid: no rebuild.

## Harness
- harness-v3.sh 738abad6 ran on ENG-UK-0006 (macOS 27.0.1): 7/7 PASS, EXIT 0, log a61b47e3.
  - C1: the v2 script under an async unload reproduces the failure and the undo.
  - S1: v3 waits, then one bootstrap; the new build serves.
  - S2: two refused bootstraps, the third succeeds.
  - S3: five refusals give DIAG, then the undo restores the old build fully.
  - S4: a job that never unloads gives DIAG, undo reason=bootout_wait, and the new build never starts.
- Stubs: launchctl, curl, codesign, id, scutil, install and sudo. In the test copies only, the timing constants are shortened: wait 60 to 6, retry sleep 2 to 0, health wait 420/300 to 9.

## Operator line
operator-line-v3b-rodadmin.txt ddbc2ac9: the same shape as v2b (only the file name and the pin change), zero ||, zero double spaces. SHA256SUMS-v3 is in the packet folder.
