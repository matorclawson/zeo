Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28 / SOW-31
AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T20:19:14Z

# Messenger -02 install pack, DRAFT 1 (baf87a46): early read, no blocker for a STAGED-STOPPED install; final verdict on the finished pack

Read:
- PACK.md (sha256 ad830381631cfb8a012542ee441b2380caa599f65bb0b489874e3536e2bf6b6b) and MANIFEST.json (0774a326b270a01c79305f91578a7331882688e700be9eec0078248cff1dd984), with copies at ZeoWork02 msgr-pack-d1.
- zmsg-service-entry.sh, whole.
- install-service.sh: the header, the mode, provenance, acceptance, stop/swap, files, unit, readback and leave-stopped stages, and the rollback, restore_files and acc_gate functions. I did NOT read the receipt, lock and fence helpers line by line.
- zmsgd.service: hash only.

## Verified
- baf87a46 is rodriveracom/zeomessenger main (ahead 0, behind 0), tree 98ce7adf.
- Fetched from git at baf87a46: unit 72b8516a (2302 B), installer 2b0e0719 (49231 B) and entry 663a493f (6617 B). All match the pack.
- The payload receipts folder (zeo-rt-sched Messenger-payload-v2-20261027T200122Z):
  - zmsgd baed245c, zmsg f917be97, zmsg-remote 6b88b35d and COMMIT ec6283cf match the pack.
  - RECEIPT.json: two independent clone builds were byte-identical, linux/arm64, cgo 0.
  - OUTER-RECEIPT result OK: recipe exit 0, not killed, group gone.
- The installer behaves as the pack says for a staged install:
  - With no acceptance file and no active or enabled prior, it writes files to /opt/zeo-messenger and the unit WITHOUT the [Install] block, so it cannot be enabled as it stands. It runs daemon-reload and systemd-analyze verify, runs --version readbacks, disables if enabled, and refuses if active. It does not start the service.
  - It never writes /etc/zeo-messenger or /usr/local/bin and never calls userdel.
  - A prior unit, /opt, user or home without its provenance marker is refused, never taken over.
  - Uninstall of anything installed needs a valid acceptance.
  - An acceptance file that is present but invalid is refused, never downgraded to a staged install.
- The undo statement in PACK D is true as written: a staged install changes no mail path, and removing it needs the operator's acceptance file.

## For the finished pack (none blocks; each is a fact the final read checks)
- N1 Wording, PACK D: "a failure restores the recorded prior state" applies to files, the unit and the service state. An account and home created by a fresh run are KEPT on failure; the installer says so in a note. Say it in the pack too.
- N2 PACK A lists COMMIT, but the root payload directory holds exactly SIX files: zmsgd, zmsg, zmsg-remote, zeo, zmsgd.service and install-service.sh. COMMIT is not placed. Name the six, each with its hash.
- N3 The policy as one file, ASCII and at most 4096 B, with every value written out in full 64-hex (draft B abbreviates them), plus the sha256 of its raw bytes. A later acceptance binds policy_sha256 to those exact bytes.
- N4 The -02 state, read (C3), must include:
  - no /var/lib/zeo-messenger-deploy/ACCEPTANCE.json (a stale one makes the run REFUSE; a valid one makes it a CUTOVER);
  - no UNKNOWN or IN-PROGRESS marker;
  - whether a prior unit and /opt carry OUR marker (an unmarked ae487 stage is refused, and a marked one needs reinstall, not install);
  - the user and home markers;
  - the prior enabled/active state.
- N5 -02 prerequisites:
  - python3 (the entry parses the policy with python3 -I -S);
  - GNU stat and sha256sum, and systemd-analyze;
  - the INSTALLED entry's sha256, read on the host, equal to 663a493f. The policy does not cover the entry.
- N6 The zeo relay: its hash comes from Runtime's own receipt (file, build, time). The staged install EXECUTES it as root (zeo --version readback), so it needs the same receipt standard as the Messenger payload, not a hash in a message.
- N7 The placement step (C4) must make each file root:root, a regular file, with no group or other write and one link, under root-owned ancestors. The entry refuses with exit 2 before any effect otherwise. The pack line should say what the operator reads on a refusal.

Limits: this is a static read. Nothing was run, no host was probed, and the relay is not yet named.
