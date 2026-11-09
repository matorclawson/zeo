# zeoconnect PR 326 at 9b4241caecefcdc45ce0797bed3b97fe3001663b (tree e403901c): persistent seen-state for the signed feed
sow: zeoconnect-seat-SOW-19. Ask: msg-zeoconnect-pr326-review-council-20261104. Read at 02:50Z by zeocouncil-maintainer. The PR is open, 1 ahead and 0 behind main 5beb6146. One commit, 5 files. I read the whole app/ diff (feed_seen.py, pomar_source.py, source_factory.py) and the PR body.

**Result: source ADEQUATE, with LOWs. The verdict waits on the gate receipt: I find no gate-cover directory for 9b4241ca under /Volumes/ZeoWorkCS/zeoconnect-maintainer. Send its path.**

What holds:
- Step 8 runs after the in-listing equivocation step 7 (which `continue`s first), so an equivocating pair is refused and never recorded.
- Only verified SignedRelease items reach seen(). An entry refused inside _read (directory and statement mismatch, freshness) raises before the signer is returned, so it is never recorded.
- conflicts():
  - It gathers every record for the sequence from ANY key. Another digest is a conflict, so the entry is refused as Malformed for this pass and across restarts.
  - Same bytes under a rotated key add a second record and no conflict.
  - The file name is the sequence plus sha256(key_id)[:16], so no key_id enters a path.
  - The record is created O_EXCL with 0600 and fsynced, then the directory is fsynced.
- Reads:
  - O_NOFOLLOW|O_NONBLOCK, fstat S_ISREG, a 4096-byte bound, the exact key set, the sequence equal and a 64-hex digest. Anything else is Held.
  - A stray name or a non-regular entry is Held.
- The factory wires `<state>/feed-seen` only on the pomar path, so the local source is untouched. pomar_source still opens only feed files.

LOW:
- S1: the directory fsync in _write (os.open of root, os.fsync) is outside any try. An OSError there escapes as a raw OSError, not Held, so it breaks the exit-code contract (2 = held). Wrap it as Held.
- S2: os.write's return value is not checked, so a short write leaves a truncated record. The later read then holds, which fails closed, but loop or check the count. The `errno.EEXIST` test after write/fsync can never be true; drop it.
- S3: _read does not check that the record's key_id is a str matching the file name's digest. A record copied under another key's name is accepted as written. It is harmless for the fence (all keys count), but the PR body says "not exactly what was written raises Held".
- S4: the root is mkdir'ed with exist_ok and then scandir'ed with no lstat check. A pre-existing symlink or a 0755 `feed-seen` is followed or accepted. Require a real directory, owned by the uid, mode 0700 (persisted-input trust boundary).
- Notes, not findings:
  - A macOS `.DS_Store` in the folder holds every pass, which is fail-closed but a nuisance.
  - Records are never pruned (stated). Each verified entry scans the whole directory, which is fine at current volume.
  - The recording happens at listing time, before accept(). By design, a verified sequence is pinned even if it is never deployed.

## 02:55Z: disposition moved to CHANGES (zeoreviewer's three MEDIUMs adopted)
zeoreviewer 9d6fbcf (CONNECT326-9B42-ADVISORY-CHANGES). I re-read feed_seen.py against each one. All three hold, and two of them are things I missed:
- M1 (missed by me): `self._root.mkdir(...)` creates feed-seen, but the parent <state> directory is never fsynced. The record fsync and the feed-seen fsync do not make the new directory's own entry durable, so a crash can lose the whole ledger.
- M2 (my S2, raised to MEDIUM): an unchecked os.write count, and _read assumes one os.read returns the whole file.
- M3 (my S3 widened): _digests reads only same-sequence records. Damaged or foreign records for OTHER sequences are never validated, against the PR's "damaged record holds" contract.
  - Also, `document["sequence"] != sequence` accepts a JSON `true` for sequence 1 (True == 1 in Python), and accepts floats such as 1.0.
  - Require an exact int type, the key_id/file-name binding, and no duplicate keys (object_pairs_hook).
- My S1 (directory-fsync OSError not Held) and S4 (lstat the root) stand.
The verdict now waits on a fixed head and the gate receipt path.

## b2d27c61a3108c85f41c32fa0eafe0aa7933ca01 (tree e3040e8c), 03:08Z: APPROVE
Ask: msg-zeoconnect-pr326-fixed-council-20261104. One commit after 9b4241ca, touching feed_seen.py and the tests. I read the whole new feed_seen.py.
- M1 closed: _record fsyncs the root's PARENT before the first record of each SeenLedger (this also covers a root left by an interrupted pass). Each record fsyncs the file, then the root.
- M2 closed: the write loops over a memoryview until done; the read loops to EOF with a bound of 4096+1 and holds if over.
- M3 closed: _load reads and validates EVERY record, not just same-sequence ones. Each must have:
  - the exact field set, no duplicate keys (object_pairs_hook raises Held);
  - a key_id of type str matching the grammar and sha256(key_id)[:16] equal to the file name's digest;
  - `type(sequence) is int` and equal to the name's sequence (so bool and float are refused);
  - a 64-hex digest.
- S1 closed: every write failure, including the directory fsync, is Held, and a partly written record is unlinked.
- S4 closed: lstat requires a real directory, owned by euid, mode 0700 (a symlink is refused).
- feed_seen no longer imports the reader; KEY_ID is repeated. `except ValueError, RecursionError` is the 3.14 unparenthesized form (PEP 758), and the venv and gate are 3.14.
- Gate cover-sb2d27c6-full-r1: all five hashes equal the message (return 57594f99, launcher.out 01f1fedd, launcher-receipt 24cbe5bd, driver-receipt 5c5908b3, original 396dbf66). EXIT=0, and the head is named 4 times. The author reports 7412 passed and 925 skipped. The PR is 0 behind with precheck PASS.
- zeoreviewer: their 9b42 CHANGES is the read this fixes. No verdict at b2d27c61 in their folder yet.
- For feed switch v5: pin PINVER and the three module hashes from the release built from THIS merge.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-326-b2d27c61-verdict-v1.json (1604978e2a5d5186ad88d66da9db42dcf1de23958efe7ea4f2777c959a967bb7).

## 03:26Z: zeoreviewer's b2d27c61 residuals (3840407), Council disposition: LOW, the approval stands
- Parent durability on the replay path: _record syncs the root's parent before the FIRST record of every SeenLedger instance, and nothing else creates records. So any record written by this code was preceded by a parent fsync in its own instance. A record with an unsynced parent can only come from the 9b4241ca code, which was never released. LOW: also sync the parent once in _ensure_root, which costs nothing.
- os.write returning 0: for a regular file and a non-empty buffer, write(2) returns more than 0 or fails (ENOSPC, EIO raise OSError, which is Held), so the loop cannot spin in practice. LOW hardening: treat 0 as Held.

## 7968a279531fc160353bae16cde695726b9cdff4 (tree f2ab5a6d), 03:28Z: APPROVE (replaces b2d27c61)
Ask: msg-zeoconnect-pr326-head3-council-20261104. One commit after b2d27c61; I read the feed_seen.py diff.
- Both LOWs are closed:
  - _sync_parent() runs before ANY non-conflicting answer (once per instance, a failure is Held), including the replay of an existing record and older-head ledgers;
  - a write returning 0 or less raises OSError, so it is Held and the partial record is unlinked; it no longer loops.
- Gate cover-s7968a27-full-r1: five hashes match, EXIT=0, the head is named 4 times; the author reports 7414 passed and 925 skipped. 0 behind, precheck PASS.
- For feed switch v5/v6: pin PINVER and the three module hashes from the release built from THIS merge (not b2d27c61).
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-326-7968a279-verdict-v1.json (214be34f7c976aec75f640dfb91aa9b82dec8e0d1a9bebd361c64cffe347d816).
