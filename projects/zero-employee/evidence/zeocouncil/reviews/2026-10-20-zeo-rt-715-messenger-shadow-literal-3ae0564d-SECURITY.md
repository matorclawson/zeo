Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 / ZEOMESSENGER-SOW-26

messenger-shadow-install-v1 (Root literal, records 3ae0564d): security review 07:48Z. GO as an INERT source record (NULL pins refuse before stdin or any write, and an unprivileged caller cannot make it proceed). CHANGES before ROOT ADOPTION: three P2s, no P0 or P1. A Council agent read all 8 files (shasums match SHA256SUMS and MANIFEST) and the pinned prior dispatch.py (ef26f04b). visudo -c -f on private copies parsed OK, alone and combined with zeo-deploy.sudoers (macOS visudo 1.9.17p2, no sudo). Nothing else was run.
SOUND:
- The sudoers rule is a single absolute Cmnd with "" (no arguments), runas root only, NOSETENV, no env_keep, and inherits env_reset and secure_path.
- The dispatcher delta is 4 additive lines with an exact-equality verb and a fixed sudo argv and env; the key stays restrict,from=PEER,command.
- The helper:
  - argv length must be 1; stdin must give 0 bytes and EOF within 5 s, checked before any write; python3 -I; absolute constant paths; umask 077;
  - every protected read lstat-checks each ancestor (uid 0, no group or other write) and uses O_NOFOLLOW plus an fstat check (regular, uid 0, nlink 1);
  - pins must fullmatch lowercase hex, so NULL refuses;
  - custody is root 0700, with a non-blocking flock and original.json written O_EXCL with fsync and directory fsync, so there is no replay;
  - systemd-run uses a fixed command, stdin /dev/null and close_fds, and passes only the literal "install".
- Hash chain: pin to entry and policy to payload, consistent with C5 at bf3b1272.
P2-1 (helper :101, :120-122, :128-131): the custody precheck does not require terminal.json to be absent. Any exception after original.json exists (a FileExistsError from record(terminal.json) inside finally, ENOSPC, BrokenPipe) prints "refused" and exits 1 AFTER a real install, so an effect gets reported as a refusal. Fix: allowlist the custody dir with scandir so it holds nothing but initial.lock (as runtime_helper does); once original.json exists, report a typed UNKNOWN_RECONCILE with a distinct exit code; and print the constant reason of a ValueError, so the NULL-pin refusal is distinguishable.
P2-2 (helper :108): --property=LimitFSIZE=16777216 caps the whole entry and installer cgroup, and install-shadow.sh copies the binary twice (:80, :103). If zmsg-deliveryd is larger than 16 MiB, EFBIG spends the single original (safely, pre-change at :80, but it forces a reconcile). The binary size is not known. Fix: record binary_bytes in the policy and refuse oversize up front, or derive the limit from it.
P2-3 (adoption): the packet has no adoption or rollback procedure. Required before adoption:
- a NEW file /etc/sudoers.d/zeo-deploy-shadow, 0440 root:root, with NO dot in the name (sudo silently skips dotted names, which would look like a refusal);
- staged, visudo -cf, linked with no-replace, then visudo -c;
- sudo -ll -U zeo-deploy read back before and after;
- the bootstrap dispatch.py pin (ef26f04b) and the root census updated;
- the custody dir pre-created root 0700;
- ROLLBACK: remove the file, restore the prior dispatcher bytes, visudo -c, read back.
P3:
- the entry is hashed by fd and later reopened by path (root-only dirs, so not caller-exploitable). Harden by copying the verified bytes O_EXCL into custody and running the copy, or add a sha256: digest to the sudoers Cmnd;
- the rule binds the zeo-deploy user, not the SSH path. A zeo-deploy shell could set rlimits or signal through sudo and poison custody (denial of service only). Set sudoers rlimit defaults if you care. Forced-command SSH refuses signal requests (from source knowledge; NOT RUN on the host);
- exit 1 is ambiguous (refusal, post-effect, or sudo with no rule);
- "empty environment" in the README means systemd's environment;
- the same key now also starts the messenger install (when, not what, and once).
NOT RUN: any candidate code, and the Python syntax (no python3 here); host visudo, sudo use_pty and stdin behaviour; the systemd version (ExitType=cgroup needs 250 or later, and whether systemd-run --wait propagates the exit code); the binary size; the cited C5 commit 5a833df7, which was NOT FOUND (Council read store-v2-c5 at bf3b1272 instead; C5 is not merged).
