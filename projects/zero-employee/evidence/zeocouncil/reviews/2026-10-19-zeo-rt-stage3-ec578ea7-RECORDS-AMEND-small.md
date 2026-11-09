# zeo-rt stage 3 records at matorclawson/org-zeroemployeeorg@ec578ea742acd76e3166dc1660a90b9ce0f4a5b8 (refs/heads/records/zeo-rt-stage3-scope-f2-20261019): RECORDS AMEND (small); records adequacy only, not install approval

sow: zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). One commit on bc877f05, adding 7 files (987 lines): resolution 0b1d9d35, checks a732ec63, bindings 756131c3, scope 716c6037, sensitive-paths be34bdca (new), probe 775e27bc (unchanged), unit c956df5a.
MET:
- F1: published; the ref is live.
- F2 for the asked paths: the unit and mask_paths list the same 13 paths with a "-" prefix. The source is cited at 9cc8fac2, and 63/63 cited files and 50/50 line citations check out. The readback covers the full list, and a failure or unknown result is a STOP.
- F6: Messenger's actual step 12 RESULT is the source; UNKNOWN or a mismatch is a STOP before install or start.
- F3-F5 are correctly unbound: no host is guessed, and nothing claims a host, build or health result.
- P3s met: the archive destination (the Mac mini, never the build host; custody UNBOUND blocks install); probe custody; the timeout -k 5 60 watchdog; the useradd flags with a locked readback; the pre-userdel UID/IPC check; python3 or timeout absent is a STOP; ss -lxp; both firewall layers; 14 hardening directives, with systemd-analyze before adoption.
- Paste counts: the command lines are clean (0 '||', 0 '!', 0 '#', ASCII). The probe and unit travel as hash-checked files. Secret scan: 0 hits.
## AMEND
- P2: /run/zmsg-deploy.lock is missing from the mask (hosting-packet-cd-v0.10 scripts/zmsg-deploy-root :21 and :60-62; cd1-server-install.sh:165; README:454). umask 022 makes it root 0644 in /run. On Linux the Runtime UID can flock a read-only descriptor, so Messenger's flock -n then fails ("another deploy is running", exit 3) for both deploy and rollback. Add -/run/zmsg-deploy.lock to the unit, to mask_paths with its citations, and to the readback.
- P3: run-together tokens still remain (resolution: all12, value1, validation:10injected; bindings: usable02, production03, no03, CouncilR2prime, DedicatedmacOScustodyuser, alternateactor, freshhost, preserving02, emptyroot, privateUnix, unchangedfirewall; checks: prior10injected, actualstep12, archivecustody, fullhostreadbacks, systemdcompatibility).
- P3: the stale bindings install_host.policy "... Council ruling pending" should be replaced.
- P3 (optional): use the absolute path /usr/sbin/runuser in the watchdog shape.
Republish and re-hash; the next look is a delta on these items.
