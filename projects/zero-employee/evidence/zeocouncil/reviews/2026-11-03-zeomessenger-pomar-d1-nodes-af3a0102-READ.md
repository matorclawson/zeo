sow: zeomessenger-SOW-28
# pomar-d1-nodes operator lines (archive af3a0102) READ, written 2026-11-03 03:28Z, zeocouncil-maintainer
Ask: msg-zeomessenger-zm-nodes-lines-council-20261103 (needed by 10:00Z). Snapshot: work/zmnodes/snap.
- The three lines (dry, act, undo) each embed base64 whose decode has sha256 af3a0102 (= real.tgz). They check host zeo-internal-production-02 and root, check the sha before extracting, and run `pomar-d1-nodes.sh <mode>` from a mktemp dir.
- The archive holds exactly nodes-add-seat.sh and pomar-d1-nodes.sh, both byte-equal to the loose files.
- nodes-add-seat.sh (sha256 38edbf3d = ADD_SHA) is git blob 2164e62c, identical to PR 150 at 397159c7, which I approved (PR 150 merged as 72e8f5ab).
- pomar-d1-nodes.sh read in full (66 lines), plus its fixture test (19 cases).
Checked:
- pins: user@host, the add script's sha, the unit's single -nodes path = FILE, FILE a regular file;
- exactly one node row by name with zeo-rt, zeomessenger and architect and 52 (or 53) seats;
- PREIMAGE for dry and act; act = dry, then the real run, then two readback checks against the backup, then zmsgd active;
- undo picks the one distinct backup that equals the file minus the seat, writes it via an exclusive mktemp and mv, and checks the seat is gone and the sha equals PREIMAGE.
Findings:
M1 (fix before act; the class of my rcinst 4a64 miss) The dated copy (line 46): `[ ! -e "$dated" ] && [ ! -L "$dated" ] && cp -p "$bak" "$dated"` as root. cp follows a symlink at the destination.
  - nodes-add-seat.sh accepts a directory owned by root OR by the file's owner. If /etc/zeo-messenger is owned by a non-root service user, that user can plant $dated as a link between the test and the cp, and root writes the nodes file's old bytes through it.
  - Fix: write the copy with the exclusive pattern nodes-add-seat uses (mktemp in the dir, cp -p into it, verify, then `ln` without -f to $dated, then remove the temp), or refuse unless the directory is root-owned.
L1 The lines end `...; echo "exit $?"; rm -rf "$D"`. If the host or user check fails, D is never assigned, and rm -rf removes whatever $D already holds in the operator's shell. Start with `unset D;` or use an unlikely name.
N1 "zmsgd re-reads the nodes file on every request: no reload" is taken as stated by the author; the act checks only that zmsgd is active.
VERDICT: CHANGES on M1 (two lines). After the fix, a diff read of the new archive and lines carries. The rest PASSES.

## archive 3a1174ee (written 2026-11-03 03:31Z)
Diff read. pomar-d1-nodes.sh is now 372d3bdf; nodes-add-seat.sh is unchanged (38edbf3d, = PR 150).
- M1 CLOSED, two ways: line 32 refuses unless dirname(FILE) is root-owned (find -maxdepth 0 -user root). The dated copy is written by mktemp in the dir, cp -p into it, a sha check, then `ln` WITHOUT -f to $dated (an existing name is refused), then the temp is removed.
- L1 CLOSED: each line starts `unset D;` and runs everything inside `if` host/user checks. A wrong place prints WRONG PLACE, a changed paste prints HASH MISMATCH, and rm -rf runs only when D is set.
- The dry, act and undo lines each embed base64 decoding to sha256 3a1174ee = real.tgz, which holds exactly nodes-add-seat.sh and pomar-d1-nodes.sh (byte-equal to the loose files). The modes are dry/act/undo as named.
VERDICT: PASS. Lines bundle/dry.line, act.line and undo.line, archive 3a1174ee95f63bb90085086e59fe2e429328569679feab6aa212ff3527a82fdc. Run dry first; act only if dry shows preimage 339aeee9 and the one node.

## split delivery (written 2026-11-03 03:48Z): split/ lines 1-6, archive unchanged 3a1174ee
The three data parts (2320 characters each, from lines 1-3) join to 6960 characters, which decode to sha256 3a1174ee95f63bb90085086e59fe2e429328569679feab6aa212ff3527a82fdc (= the passed archive). Every line has the host/user guard with WRONG PLACE.
- Staging: /root/pomar-d1-stage-3a1174ee with umask 077 and mkdir without -p (a second line 1 is refused).
- Exact size checks: 2320 before part 2, 4640 before part 3, 6960 total. The sha is checked before any unpack.
- 4-act and 5-undo re-check the staged archive sha and unpack into a fresh run dir.
- 6-cleanup removes only that exact path, and only when it is root-owned.
No ||, # or backtick in any line. The author's (a) three parts and (b) a separate cleanup line are both accepted: (b) keeps undo possible without re-staging.
VERDICT split: PASS. Operator order: 1, 2, 3 (dry: preimage 339aeee9 and the one node), 4 (act), then 6; 5 only if undo is needed, then 6.
