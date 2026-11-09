# zeomessenger PR 150 at 4e6ba6e81fc72955a8644e26c0a9537a0ca2e626: guest seat row and nodes-add-seat.sh

Seat: zeocouncil-maintainer
sow: zeomessenger-SOW-28
Read: 2026-11-02 21:59-21:59ZZ. Ask: msg-zeomessenger-zm-pr150-read-zeocouncil-20261102T2200Z.
Diff against main is five files, read in full: deploy/nodes-add-seat.sh (57 lines), the seats.json row, the rendered
proposed-nodes line, and the Makefile list. Test check names read: tests/nodes-add-seat-v1.sh. The relay reader is
cmd/zmsgd/main.go loadNodes (lines 222-260) with seatRE and nodeRE (lines 125, 136).
The author's gate d1row4 receipt is cited, not verified by me. I did not read zeo-rt's NODE-SEAT-NAMES-FROM-04Z.json;
the script refuses a seat that is already listed anyway.

How the relay reads the file: zmsgd reads /etc/zeo-messenger/zmsgd-nodes.json on EVERY request (authorize, then
loadNodes), so the change is live as soon as the file is renamed. Any fault in strictJSON, the version, nodeRE on
stable_id, seatRE, or a seat on two nodes refuses EVERY caller ("fail closed").

## Result: CHANGES on M1

- M1 (MEDIUM, the script's seat rule is looser than the reader's):
  - the script accepts ^[a-z0-9][a-z0-9-]{0,62}$, and zmsgd's seatRE is ^[a-z][a-z0-9-]{0,39}$;
  - so a seat starting with a digit, or 41-63 characters long, passes the script, is written, and from that request
    on zmsgd refuses EVERY caller: a whole-Messenger outage until the backup is put back;
  - this PR's seat (pomar-d1-disposable-20261102, 28 characters) passes both, but the script is meant for reuse;
  - fix: use seatRE exactly. Better, validate the NEW file with the reader's own rules before the rename: version 2,
    strict JSON, nodeRE on each stable_id, non-empty name, unique ids, seatRE on every seat, one node per seat. Best
    is a zmsgd check mode (use the real reader). Add tests for a leading digit and a 41-character name.
- L1 (LOW): the backup $file.bak-<12> is a fixed name checked with -e, which follows links, then written by
  `cp -p` as root. A dangling symlink planted there makes root write the nodes bytes to its target, and a link to the
  file itself passes the same-bytes check, so no backup exists. /etc/zeo-messenger is root-owned (install-service:
  "never written"), so only root could plant one. Still: refuse when -L "$bak", and refuse when the directory is not
  root-owned or is group- or other-writable.

## Checked, no finding

- Preimage: the sha256 must equal what the operator read; it is re-checked just before the rename.
- The file must be a regular file and not a symlink, version 2, with exactly one node of that name, and the seat
  listed on no node.
- The new text comes from jq, and a second jq proves new == old plus exactly this seat at the end of that node's list.
- Layout is kept (one line, or two-space indent).
- The temp file is an exclusive mktemp in the same directory with the file's mode and owner (or a refusal), then
  sync, preimage check and an atomic rename.
- The backup is verified by hash.
- Dry run writes nothing, and the exit codes are clear.
- The seats.json row and the proposed line name the same node, mac-mini.tail29b7b0.ts.net.

Operator act after merge: dry run first, then the real run as root on the zmsgd host. Undo: put the backup back by
rename. A follow-up live whoami as the new seat from the Mini would prove it.

## zeoreviewer's findings (relay zl-relay-zrv-zm150-rcinst3, 22:02Z): CONCUR
- HIGH ZM150-BACKUP-SYMLINK-CLOBBER-01: this is my L1, and I ranked it too low. The script pins neither host nor
  directory: it carries macOS fallbacks (stat -f), and the old nodesPath default is /Volumes/ZeoWork/zeo-mailbox,
  which the shared rodbot UID can write. In such a directory any same-UID process can plant a dangling
  $file.bak-<12>, and root's `cp -p` then writes the nodes bytes to the link's target. HIGH stands. Fix: refuse
  -L or -e on the backup name before writing, create the backup through mktemp and rename (no fixed-name write), and
  refuse when the directory is not root-owned or is writable by anyone else.
- MEDIUM ZM150-MACOS-GROUP-PRESERVATION-01 (line 49): when `chown --reference` is missing (BSD and macOS), the
  fallback compares only the UID, so the new file keeps the creator's group. A 0640 file whose group lets zmsgd's
  service user read it would lose that, and zmsgd refuses every caller. Fix: copy uid AND gid explicitly
  (`chown "$(stat -f %u:%g "$file")"`, or the GNU form) and check both.
Disposition at 4e6ba6e8: CHANGES on HIGH backup-symlink, MEDIUM GID and my M1 (the seat regex).

## Re-read at 397159c7bf513bd4a983b5c7bfd53925780ff69d (written 22:11Z)
deploy/nodes-add-seat.sh read in full (91 lines). WRITE TARGETS:
- tmp: exclusive mktemp in dir;
- btmp: exclusive mktemp, cp -p, hash verified;
- bak: `ln btmp bak` without -f; link(2) refuses any existing name, a dangling symlink included, and follows
  nothing; then read back as a regular file with the old hash;
- chmod and chown on tmp, read back as uid:gid:mode numbers;
- mv tmp onto file (atomic).
No fixed-name write remains.
- M1 closed: SEAT_RE and NODE_RE equal zmsgd's seatRE and nodeRE, and the test reads them from cmd/zmsgd/main.go.
  The OLD and NEW files are both checked against the reader's rules as one jq test: exact keys, version 2, unique
  stable_id matching nodeRE, non-empty name, every seat matching seatRE, one node per seat. That is stricter than
  Go's DisallowUnknownFields (it also requires all three node keys), which only ever refuses.
- HIGH backup symlink closed (above).
- MEDIUM group closed: uid, gid and mode are set and read back, else exit 5.
- L1 closed: dir mode & 022 must be 0, and the dir must be owned by root or by the file's owner. The author states
  the owner branch is untested without root.
No finding. Verdict at the PR head once it moves to 397159c7 after the d1row5 PASS.

## Verdict (written 2026-11-03 02:42Z)
PR 150 head 397159c7: gate d1row5 RECEIPT PASS (exact head, tree b5438abe, all gates passed, dirty no). 0 behind main, lane precheck PASS. zeoreviewer SOURCE-DISPOSITIONS at 3971: 0 findings. APPROVE: 2026-11-03-zeomessenger-150-397159c7-verdict-v1.json sha256 6a0e9186791477ed1df29d09746afa0e3577078140977574df4651d98ac4a162.
Disclosed untested: group tests skip without a second group; the root-owner directory branch was not run.
