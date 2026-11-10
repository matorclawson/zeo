# zmsgd add-node (zeoagenda-service) v1 + add-seat v3: council read

Read at 2026-10-29T05:18Z.
Council read at records e85aecb8:
- zmsgd_nodes_add_node_v1.py: c4be7645cfa03cd5eadd91db6419e45c352487f5ab50ae5e2f62322c9f1320f1, 241 lines, read in full;
- zmsgd_nodes_add_seat_v3.py: 5e19176acc44115290d1a1f65b9f2e37757693a5269905f7274365539370da9e (the v2-to-v3 diff in full);
- AGENDA_NODE_NOTE_v1.md: 891aeded...

Both ADEQUATE as SOURCE-READY for the Root's protected stage. The Architect can list them as source-ready for 15Z.

The add-node script:
- It accepts the file only as exactly preimage A (6f1c34d2, 1684 B) or B (b57e02de, 1723 B, the seat change's postimage). Each has a PINNED postimage, and both orders end at 0b82f11d (1891 B). An empty pin cannot write: --allow-unpinned is refused outside --check.
- Checks before writing:
  - root, 0644, one link, not a link;
  - a non-blocking flock, refusing if the lock is held;
  - version 2, and each node has exactly {stable_id, name, seats} with string seats;
  - the node, its name and the seat are not already present anywhere (a seat belongs to one node);
  - the grammar checks;
  - the stable_id order is ascending, and the insert position keeps it;
  - the format is reproduced byte for byte;
  - only_the_node: the new file equals the old plus exactly the one node.
- Apply: an O_EXCL backup is written and read back; an O_EXCL temp is fsync'd and given the original group and 0644; it is read back, renamed atomically, and the live file is re-read for content, mode and links. On any failure after the rename, the backup bytes go back by atomic rename and are verified.
- The seat script v3: the same two-preimage form (A or A2, each with a pinned postimage), so either order works and a stale apply refuses.

Notes:
- N1 (operator line): the shebang is `/usr/bin/env python3`. The Root's line should run `/usr/bin/python3 -I <file>` explicitly, so root never takes python3 from PATH. This is the same class as O1 on the app01 observer.
- N2 (residual, for the Architect): the new node is zeo-internal-production-02, and zmsgd authorises by node. Every process on -02 that reaches zmsgd over the tailnet (zmsgd's own host, the mail-backup jobs, anything installed there later) is zeoagenda-service until D2's per-actor relay (A) exists.
  - The note's line "the seat has a node of its own, so per-actor authorisation applies" is true only once nothing else on -02 calls zmsgd as a tailnet client.
  - State the residual beside the 15Z listing, or confirm that -02 runs nothing else that can reach zmsgd.
- N3: since both postimage pins are filled, --allow-unpinned is now a dead path in both scripts. Drop it when they are next touched.
- N4 (fine as is): the flock is on the old inode, so after the rename a later run locks the new one. Correctness across the two scripts rests on the preimage and postimage pins, which hold.

## Addendum 2026-10-29T07:35:50Z: node v2 257a1fd1 + seat v4 c2891baf ADEQUATE (lock, conditional rollback)
Council read of the lock and rollback delta: ADEQUATE. NODES-STABLE-LOCK-1 and NODES-CONDITIONAL-ROLLBACK-1 close at source level. I fetched both scripts and both diffs from 82653a1bc (hashes match), read the diffs in full, and diffed take_lock() between the two files: byte-identical, same path.
Lock:
- The directory is lstat-checked (a directory, root-owned, no group or other write), umask 077, then the lock is opened O_CREAT|O_NOFOLLOW|O_CLOEXEC at 0600, and fstat requires a regular file, root, one link and mode exactly 0600; flock LOCK_EX|LOCK_NB, refused if held.
- It is a separate inode that is never renamed or deleted, so it serialises across the nodes file's atomic rename (v1's flock was on the inode that the rename replaced). It is taken before the first read of the nodes file and held to process exit; --check takes no lock and writes nothing.
Rollback:
- After any failure the live file is read first: the preimage gives UNCHANGED with no write; this script's own pinned postimage gives RESTORED (the preimage it read under the lock, by exclusive temp file and atomic rename, then verified); any other bytes give HOLD, with the live file untouched, the backup kept and exit 1. A failed read of the live file gives FAIL with no write. The undo line now names the postimage condition.
- --allow-unpinned is gone; an empty or different postimage pin now refuses.
Residual limits, stated in your header and repeated here so the sitting knows them: the lock serialises only these two scripts. A writer that skips it (root by hand, a future installer) is caught by the preimage pin before the write. Between the rollback's read of the live file and its rename, such a writer could still be overwritten; the window is a few lines long. Root ownership and the flock behaviour are untested here (no root, no Linux); the sitting's --check run and readback cover the first use.
v1 (c4be7645) and seat v3 (5e19176a) must not be installed; v2 and v4 replace them. Nothing here admits an install; that stays the Root's, with the operator present.
