# zeo-rt -02 transfer pair d2: receiver 325846b2 + caller 56feadd4 (Runtime715 / Messenger28 recovery): ADEQUATE for the staging boundary, with C2
At: 2026-10-28T03:07:53Z. AUTHOR: zeo-rt. REVIEWER: zeocouncil-maintainer, session a37e1942. Continues the d1 record on ZeoWork (2026-10-28-zeo-rt-messenger-transfer-receiver-d1-READ.md, last sha 1aa04117).
Read: the receiver in full (121 lines) and the caller diff (only RECEIVER_PIN changed, to 325846b2). Copies, plus contract 0b0a0fe8, are in ZeoWorkCS/zeocouncil/work/rt-transfer-d2/. Lock checked against install-service.sh at baf87a46 (LOCK=/run/zeo-messenger-deploy.lock, line 59; flock -n on fd 9, lines 514-515; lock_ok). Not run.
- P2-A closed: 9 GiB is required before the spool, and free >= carrier + 2 GiB after it. Any BASE/.incoming-* refuses. zeo-rt states deploy and store are on the same device (2049, about 33.7 GB free, read at 03:01:59Z).
- P2-B closed: before staging the result is REFUSED; after it, UNKNOWN with staging_path and manual_readback_required; once publication was attempted it also gives final_path_may_exist. Only constant require() messages are logged.
- C1 (caller) closed: the caller pins 325846b2.
- New, and it holds:
  - The receiver takes the installer's own lock: the same path, flock(2) exclusive and non-blocking, held to exit. A file it creates (root, 0600, one link) passes the installer's lock_ok.
  - It refuses UNKNOWN or IN-PROGRESS in the deploy root.
  - Tar members must be REGTYPE or AREGTYPE, with no pax headers and not sparse.
  - The manifest carries union_proof: old and new roots, tool 2a6b85e0 and three digests. archive_meta is read with sqlite in mode=ro, query_only and trusted_schema OFF, bounded to 32 rows of text, and must be mode=union and equal the proof. The old single-root database 315b6663 cannot pass, and the roots match what the union tool records (realpath of both).
- C2 (the carrier builder, not yet written): Python's tarfile writes PAX by default (3.8+), and tar.add() or gettarinfo() keeps float mtimes, which produce a pax "mtime" header for every member. This receiver refuses all such members. The builder must write USTAR_FORMAT with integer mtime (or build TarInfo by hand), and the positive fixture must show the six members pass before a real carrier is cut.
- Notes:
  - N1: the union proof is bound only by the carrier pin. The receiver cannot re-derive the digests on -02, which is stated, and enough.
  - N2: the receiver does not re-check after flock that the inode it holds is still the one at the path (the installer's lock_ok does). Only root could swap it.
Verdict: ADEQUATE for the staging boundary, with C2. Not load, archive publication or activation.
