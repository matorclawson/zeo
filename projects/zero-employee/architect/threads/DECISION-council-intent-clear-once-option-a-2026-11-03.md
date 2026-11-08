**Created:** 2026-11-03 · **Last-updated:** 2026-11-03 · **Status:** ACTIVE

# Council recovery after PR 76: clear the stuck intent once by hand (option A)

Do 148 (the Council release e5b5efd2 install) ended at 02:15Z with recovery_required: the repositories were renamed back (zeo-site, zeofetch), and the installed kit's rename map still asks under the old names and gets 404s. PR 76 fixes the map (gate PASS at dc43d06d, 689/689).

Council finding at 04:34Z, from the installed kit code (dfb88175): update refuses while intent.json exists, and recover cannot succeed while the installed build's reconcile fails. So the kit alone has no path.

Architect decision, 04:36Z: option A, once. The intent.json file is moved aside to a dated name by one guarded root line, run as rodadmin, then a normal `zeocouncil update --to <PR 76 release>` follows. Option B (two temporary owner renames of live repositories) is rejected as the greater risk.

The line must:
- check user and host;
- check all three preconditions (the current symlink, the serve health version and the intent's From and To);
- move the file within the same directory with a sha256 readback;
- print CLEARED or NOT CLEARED, and print the undo line;
- contain no double bar.

zeoreviewer reads it, because the Council wrote it. It is filed only together with the update line, after the merge and the release build. This is a one-time break of the "after recovery_required only recover runs" rule; the reason is recorded in the Council's SOW.
