# Messenger -02 cutover pack draft 1 and four tools (zeomessenger, Runtime715 / ZEOMESSENGER-SOW-28): CHANGES (three small)
At: 2026-10-28T02:25:48Z. AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session a37e1942. Read under the operator PAUSE because it is the Messenger recovery path; resumed by the user at about 02:15Z.
Read, as text, every line (hashes match the request; copies in cutover-pack-d1/): CUTOVER-PACK.md 146f1a7a, zmsg-store-load.py 79b558b9, make-store-tar.py 31148619, zmsg-archive.py 5959bfa3, make-acceptance.py 6345ff98. Compared against install-service.sh at baf87a46 (git show, sha256 2b0e0719c4443e76bf054d59dc86b0a249c563f6c6b0a13c0ccc8887efdc6d7e: unit_final, node_of, acc_obs, bind, policy_eval, acc_eval, MODE and EXPECT_HOST) and zmsg-service-entry.sh (msgr-pack-final copy, sha256 663a493f47912cd2f14cf95d57ae1a6df67db068c445db9cf33491031a0eea62: EXPECT_HOST, PAYLOAD, UNIT, values from the policy). Also checked against zeomessenger's own real-manifest-v3.json (evidence, not the store): 35843 hot rows, 0 ids or posts outside the tar name rule, 0 over 4 MiB, the largest 365636 bytes. Nothing run.
- Acceptance (the question asked): it holds. make-acceptance prints exactly the 16 keys acc_eval requires, all strings in the allowed shapes:
  - host = the entry's EXPECT_HOST, zeo-internal-production-02;
  - commit and hashes come from the same policy the entry passes as EXPECT_*, and policy_eval requires them to be equal;
  - relay_pin = zeo_sha256 (W_RELAY=EXPECT_ZEO_SHA);
  - final_unit_sha256 is computed over the same bytes as unit_final (the unit, then \n[Install]\nWantedBy=multi-user.target\n) on the same payload unit path;
  - policy_sha256 is the sha256 of the whole raw file, as POL_SHA;
  - operation reinstall matches `entry reinstall` (REINSTALL=1);
  - fence, store_generation, seat and node use the same files.
- Loader: it writes only under ORG, by default. Names are checked by regex with exactly two parts; members must be regular files; files are created O_EXCL|O_NOFOLLOW 0600 in its own .incoming-PID; the store is checked as plain directories with lstat; check mode writes nothing; the result is read back before and after the move; a part-way move is UNKNOWN.
- P2-1 (the loader can write outside the org dir): with ZSL_TEST=1 and ZSL_TEST_ORG set in the caller's environment, ORG is redirected and the user and zmsgd checks are skipped. `runuser -u` passes the environment through, and -I does not clear ZSL_*. Fix: take the test hook out of the shipped file (the tests patch a copy), and pin the caller line with `env -i`. make-acceptance has the same hook (ZMA_TEST root): there it would only print from a fake tree, but take it out too.
- P2-2: make-store-tar silently skips any entry that is a symlink, not a regular file, or outside the name rule. Today's hot set has none, but the final delta adds files. Count what was skipped and exit non-zero if anything under messages, posts or instances was.
- P2-3: the loader's zmsgd gate fails open. It refuses only active, activating and reloading, so deactivating, or a missing or failing systemctl (empty output), passes. Require exactly inactive or failed (the installer's isrun treats more states as running).
- Notes:
  - N1: make-acceptance strips the probe-seat and STORE_GENERATION lines, the installer does not. A trailing space or CR would print a value the installer then refuses (fail closed). Refuse instead when the line is not already clean.
  - N2: step D has no copy line or owner for moving the archive.db (about 1.5 GB). Give the line or label it UNSUPPORTED like the others.
  - N3: the loader holds the whole tar and every body in memory (an estimated 0.7 GB peak). Confirm -02 has the RAM.
  - N4: zmsg-archive check does not compare the instances count with the files table.
  - Pack H (the compiled fallback is the Mac, so the Mac zmsgd must be STOPPED, not only fenced) is right and important.
Verdict: CHANGES (P2-1, P2-2, P2-3); the acceptance tool is right as it is.

## Addendum 2026-10-28T02:40:36Z: draft 2: ADEQUATE
Read, as text: zmsg-store-load.py 71e6a170 (all 175 lines), make-store-tar.py fabe001c (all 39), and the full diffs of make-acceptance.py 163e802e, zmsg-archive.py fac4e4d3 and CUTOVER-PACK.md 9130933d against draft 1. Copies are in cutover-pack-d2/; the hashes match the request. Nothing run.
- P2-1 fixed. No shipped file reads os.environ (grep finds only the two comments saying so). ORG is a constant, and CHECK_HOST and ROOT_PREFIX are patched only in test copies. The caller line pins runuser -u zeo-messenger -- /usr/bin/env -i /usr/bin/python3 -I -S.
- P2-2 fixed. make-store-tar refuses before writing anything if an entry in messages, posts or instances is a link, a non-file, outside the name rule, or over 4 MiB.
- P2-3 fixed. The gate calls /usr/bin/systemctl with a 30 s timeout and accepts only exactly inactive or failed; an OSError or timeout is a refusal.
- zeo-rt's manifest cap: manifest.json has its own 64 MiB cap and must be the first member. It is parsed strictly: ASCII, no duplicate keys, path to 64 hex, at most 400000 entries. Every member is checked against it as it streams, and the member set must equal the manifest. Memory is now the gzip (at most 512 MiB) plus one member at a time.
- Notes fixed:
  - the seat and STORE_GENERATION are read without strip, so an unclean line refuses, as the installer would (head -n 1 | head -c 20; a line longer than 20 refuses in both);
  - the archive check counts instances;
  - step D's copy is labelled UNSUPPORTED, owner Root;
  - -02 RAM is labelled as a record for Root to confirm.
- Residual (not blocking): a fail() raised inside the second, write-time pass is a SystemExit and would skip the staging cleanup. It cannot fire, because the second pass reads the same pinned bytes the first pass verified.
Verdict: ADEQUATE (tools and pack text). The acceptance is still exact against acc_eval at baf87a46.
