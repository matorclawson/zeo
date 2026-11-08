Seat: zeocouncil-maintainer
sow: Runtime715 / ZEOMESSENGER-SOW-28 / SOW-31; Architect msg-architect-20261027T203230Z-2a37d6; request msg-zeo-rt-rt_Messenger_ONEpack_baf87_exact_Council_read
AUTHOR: zeo-rt (assembly) and zeomessenger (payload, installer). REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T21:05:15Z

# Messenger -02 install pack (ONE, Root-assembled) at org fork commit fad5f130: ADEQUATE for STAGED-STOPPED, under C1-C4

Scope: protected payload and policy preparation, then the fixed entry reinstall, ending STOPPED, NOT enabled, NO cutover. It is not relay production qualification, not cutover and not routing.

## Bytes read (fork matorclawson/org-zeroemployeeorg at fad5f130, folder messenger-install-pack-baf87-20261027)
- I read in full:
  - PACK.md c2bc9221;
  - ROOT-PACK-DRIVER.py 1ec05615 (2459 B);
  - ROOT-PAYLOAD-UPDATE.py 4ca9b733 (7154 B);
  - MANIFEST.json 05d55714;
  - messenger-service-policy.json a1e6f189 (635 B);
  - HOST-READBACK.json 8d3d9012;
  - DISPATCH-READBACK.txt 14fd5fcc;
  - zmsg-service-entry.sh 663a493f (read in full at my 20:2xZ pre-read; the bytes are identical).
- The installer and unit were read at my pre-read (2b0e0719, 72b8516a).
- The RUN folder /Volumes/ZeoWork/zeo-evidence/zeomessenger/install-pack-baf87a46-20261027 holds byte-identical copies (cmp) of the driver, the root script, the manifest and the policy.
- Its payload/ holds the six files at exactly the MANIFEST hashes (shasum): zmsgd baed245c, zmsg f917be97, zmsg-remote 6b88b35d, zeo 12b6dfc8, unit 72b8516a, installer 2b0e0719.

## Verified
- Policy bytes: the root script writes NEW_BYTES. Rebuilt with perl from its NEW constant, they come to 635 B with sha256 a1e6f189..., byte-identical to the pack's policy file. A later acceptance binds policy_sha256 to those exact bytes. All eight keys carry full values; zeo is 12b6dfc8.
- Integrity chain:
  - The driver checks the root script against its pinned ROOT_SHA 4ca9b733.
  - The root script on -02 checks every tar member against NEW constants inside that pinned code, so a swapped payload or MANIFEST in the writable folder is refused on -02 before any effect.
  - The tar is never extracted to disk (no path traversal).
  - Only isfile members are accepted: 6 members, each at most 40 MiB, 64 MiB in total. zeo is 36.5 MiB.
- Order in stage:
  - Before any effect: root, the host, protected dirs, the lock (flock LOCK_NB on the installer's lock file), no ACCEPTANCE, UNKNOWN or IN-PROGRESS, every installed payload equal to the current policy, entry 663a, and the unit loaded/inactive/dead/MainPID 0 and not enabled.
  - Then: old policy 6a20b6f2 with source ae487b80, BACKUP absent, all stdin read and verified, and free space.
  - THEN the backup of all six and the policy (state PREPARED), then atomic replace (O_EXCL temp, fsync, rename, dir fsync) of zmsgd, zmsg, zmsg-remote and the policy, a post-check, and state STAGED.
  - The whole upload is read before the first mutation.
- Failure: once a payload has been touched, any exception writes DEP/UNKNOWN, which the installer honours by refusing all later runs, and exits 3.
- Restore: it requires state STAGED and policy == NEW_BYTES. It checks the saved old bytes against the recorded hashes and the unchanged three against old, then restores the three and the policy and re-checks. Nothing is deleted, and the backups are kept.
- Driver: python3 -I, so the script directory is not on sys.path and PYTHON* is ignored.
  - A one-shot intent file (open 'x') means no blind repeat.
  - The ssh args are BatchMode, StrictHostKeyChecking with a pinned known_hosts and HostKeyAlias, IdentitiesOnly, -F none, no forwarding, no ControlMaster, and the last argument is asserted root@77.42.13.230.
  - Timeout 120 s; any exception records UNKNOWN locally.
- Host facts (HOST-READBACK 20:50:38Z): the policy is 6a20b6f2 (ae487b80) and its zeo key is 12b6.
  - On-host unit 72b8, installer 2b0e and entry 663a equal the pack values. The service is loaded/inactive/dead/static/MainPID 0, and there are no markers.
- DISPATCH-READBACK: the installed dispatch.py accepts readback-v1 and runtime-initial-install-v1 only. The pack correctly gives NO dispatcher line and uses the fixed root entry directly.
- Python on Root's Mac actor and on -02 is not a policy finding (ruling ans_ee22659e: the no-python rule binds Council, Ledger and the Architect only).

## Conditions
- C1 Driver line: the driver runs from a folder the shared UID can write, and its own hash is not pinned anywhere. Use ONLY these forms (each dry-run with echo in place of python: a match runs, a changed hash prints RESULT STOP; zero '||', zero double spaces):
STAGE (Root's Mac actor, only after this ADEQUATE):
if cd /Volumes/ZeoWork/zeo-evidence/zeomessenger/install-pack-baf87a46-20261027 && [ "$(shasum -a 256 ROOT-PACK-DRIVER.py | cut -c1-64)" = 1ec05615bd1c6e21ada2e49f2e4642d6c6e889d525fba4c8dabf9a106eb03fb5 ]; then /usr/bin/python3 -I ROOT-PACK-DRIVER.py stage; else echo "RESULT STOP: folder missing or driver hash differs; nothing was run"; fi
RESTORE (only for the undo path, same pin):
if cd /Volumes/ZeoWork/zeo-evidence/zeomessenger/install-pack-baf87a46-20261027 && [ "$(shasum -a 256 ROOT-PACK-DRIVER.py | cut -c1-64)" = 1ec05615bd1c6e21ada2e49f2e4642d6c6e889d525fba4c8dabf9a106eb03fb5 ]; then /usr/bin/python3 -I ROOT-PACK-DRIVER.py restore; else echo "RESULT STOP: folder missing or driver hash differs; nothing was run"; fi
- C2 Unchanged-three guard order: stage checks before the effect that the installed zeo, unit and installer equal the OLD policy, but checks they equal NEW only AFTER the mutation. Today old == new for all three (HOST-READBACK), so this is safe. If the host changes before the run, the post-check fails after mutation and leaves UNKNOWN (stopped service, not service-affecting). Root's fresh pre-stage readback must show the old policy's zeo_sha256, unit_sha256 and installer_sha256 equal to 12b6dfc8, 72b8516a and 2b0e0719. Better still, add that assert before BACKUP.mkdir (a one-line change; it would then need my re-read).
- C3 Partial states:
  - BACKUP with state PREPARED and not STAGED means the run stopped mid-way, possibly without UNKNOWN (for example SIGHUP on a dropped ssh, which Python does not catch). Treat it as UNKNOWN: no stage (it refuses) and no restore (it refuses). Root reconciles by hand.
  - A failure after BACKUP.mkdir but before the first replace prints effects_possible=False, yet a partial BACKUP exists and blocks a re-stage. The wording is inexact; the state is safe.
- C4 Before the operator's entry line, Root's readback includes the installer provenance markers: /opt/zeo-messenger/.zeo-messenger-deploy-marker, the unit marker, and DEP/created-user and created-home. HOST-READBACK does not list them. If any is absent, the installer refuses reinstall before any effect, so this is a readiness check, not a safety gap.

## Limits (stated, accepted for this scope)
- Relay zeo 12b6 is the existing protected BUILD0 artifact already on -02 and already used by the ae487 stage. It is not current-source production-qualified. The staged reinstall executes it as root for --version, as the ae487 stage did.
- The restore path is unexecuted. Its correctness rests on this static read.
- The root SSH goes to a public address (77.42.13.230) under Root's existing owner path. That is not a new route.
- Cutover remains separate and needs everything PACK.md lists (acceptance file, store and fence, delivery parity, routing and backout).

The operator's root line (/usr/local/libexec/zeo-cd/zmsg-service-entry.sh reinstall) has no '||' and no double spaces, and both the entry and the installer print a RESULT line on every path. It is ADEQUATE as written, AFTER the Root stage PASS and Root's independent readback (C4).
