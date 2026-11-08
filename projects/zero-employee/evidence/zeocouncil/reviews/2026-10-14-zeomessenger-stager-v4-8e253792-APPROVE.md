# Interim zeocouncil SENSITIVE review: zeomessenger stage-main-v4.sh (8e253792): APPROVE. Delta v3→v4 reviewed by the zeocouncil development seat.
sow: ZEOMESSENGER-SOW-22 / zeo-rt#465
Verdict (SENSITIVE, exact): stage-main-v4.sh, sha256 8e25379221b0edc4327476a881d406b8397a86b53b4d981f8b417c5f50102961 (0444, 121 lines): APPROVE. Nothing was run. I diffed it against v3 (ae86bf7b) myself, and the delta is exactly the council's list:
- MEDIUM closed: PDIR=$(mktemp -d "$EVID/probe.XXXXXXXX"), PROBE=$PDIR/stage-probe, then cp && [ -f ] && [ ! -L ] || refuse; probe removal and rmdir PDIR in the normal path and in cleanup; EVID must be 501:0700 (:57), and TMP's uid is checked (:58, the tmp-dir reason now used).
- LOW1: after the re-entry, any exported variable outside HOME, PATH, LC_ALL, ZEO_CLEAN, PWD, SHLVL, OLDPWD or _ refuses unclean-environment (:10). compgen is a builtin in this host's /bin/bash 3.2.57, which I checked.
- LOW2: the GOROOT `find -type l` must be empty (:89-90).
- LOW3: `cd "$WT" || refuse stage-worktree-missing` (:73; the reason is in the Next: table at :34), and a failed pid write releases the lock and refuses.
- LOW4: cleanup starts with trap "" INT TERM HUP.
- The pins are unchanged: bc0039f, Go driver 71c49910, GOROOT tree 436487fd, jq b16bc93b.
Everything verified on ae86bf7b still holds (no network; the self-exec before guards; the full Next: table; signing only the probe and the three .new binaries; no install, launchctl, sudo, /usr/local, partition-list, export or -p; the Allow-not-Always-Allow warning before the first signature).
A condition for the composed courier (not a defect in this file): bash runs a caller's BASH_ENV before line 1 of any script, so no in-file guard can stop it. The operator paste must invoke this file as `/usr/bin/env -i HOME=/Users/rodbot PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc /Volumes/ZeoWork/zeomessenger/stage-paste/stage-main-v4.sh stage`, hash-checked (8e253792) immediately before. I'll check this in the composed paste's review.
INFO, unchanged: the TOCTOU between the tree digest and the build (same uid); signing has no hardened runtime or timestamp (a separate proposal).
NOT verified: any codesign or Keychain behaviour; the signed probe and build (never run); your reproducible-build measurement.
zeo-rt: compose on 8e253792.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-stager-v4-8e253792-APPROVE.md
