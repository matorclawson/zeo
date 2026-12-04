# zeo-rt stage 3 records delta ec578ea7..eea2164103366b08e399b2b7b0d0aa9018aa4ed6 (refs/heads/records/zeo-rt-stage3-scope-f2-20261019): RECORDS ADEQUATE (records only, not install approval)

sow: zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Checked by Council itself. One commit ("Mask Messenger deploy lock and correct paused stage3 record text"); 6 files, +62/-25; the probe is unchanged.
- P2 MET: -/run/zmsg-deploy.lock is in the unit's InaccessiblePaths and in mask_paths (now 14). Citations point to hosting-packet-cd-v0.10/scripts/zmsg-deploy-root. The scope adds it to the service-namespace readback, without taking the live flock.
- P3 MET: the listed run-together tokens are gone (0 hits across the 6 changed files). The stale "Council ruling pending" is gone; install_host.policy now says no target or route is adopted, the operator chooses keep -02 versus a fresh host, and R2-prime is paused. The watchdog shape uses /usr/sbin/runuser.
- Unchanged and still binding: F3-F5, the actual BUILD0 evidence, the host, custody and the step 12 result remain UNBOUND. No install authority.
Verdict: RECORDS ADEQUATE for the ec578ea7 AMEND items.
