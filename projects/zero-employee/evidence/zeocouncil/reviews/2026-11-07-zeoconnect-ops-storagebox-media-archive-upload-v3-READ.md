# Storage Box media-archive upload v3, set 2 for readiness (written 17:30Z, 7 Nov 2026)
Asked by msg-zeoconnect-ops-zc-ops-sb-ma-upload-v3-council-20261107. Named by msg-architect-arch-council-read-storagebox-upload-v3-20261107: set 2 only, pending the operator's Decide 294; set 1 stays on v2 (Do 295).
storagebox_media_archive_upload_v3.sh sha256 75410113aa270bbb07750abf106df665da6bf7d96b73477d4bd512ae003b9b47. SHA256SUMS passes, and the ~/zeo-sitting copies of the script and all four lines are byte-equal. My own diff against v2 (b6ee3b1c) equals the supplied diff-v2-to-v3.txt. I read the whole script.

## Result: READY for set 2 when the operator says yes
- One set per run: the first argument must be exactly set1 or set2; anything else, an empty argument included, is refused before any work. Set 2 runs only when the line says set2. The two set2 lines say "set2 --check" and "set2", pinned to 75410113, with MA_USER=u694405-sub4, no double space and no double pipe. They have the same shape as v2's lines.
- Set 2 manifest: the script pins STORAGE-BOX-MEDIA-ARCHIVE-MANIFEST-SET2-20261107.txt, sha256 3cce80ab95f50ddc610b556d0223d4e2dea164cb9c492838557e2a37879f6be3, 21018 rows. The file at that path has that hash and row count and is byte-equal to the folder copy.
- It matches ducktyper's SOURCE-MANIFEST.json. That file hashes to 08a7eeea7e80209bc5fbcb3d4373fb2fbb00fc658c12a7b215ff3394f6a306fa and lists 21016 files with no errors. Its rows, written as "sha256  payload/relative_path", are identical to the manifest's 21016 payload rows after sorting. All 21016 JSON sizes equal the payload file sizes. The other two rows are SOURCE-MANIFEST.json (08a7eeea) and COPY-RESULT.json (efcdcc8f), at their own hashes.
- I ran shasum -c of the manifest from the payload folder: 21018 OK, rc 0. The payload is 2.26 GB.
- Destination ./eng-originals-20261107/: rsync's destination and every verified name carry the same fixed prefix. Local openrsync creates the missing folder and puts the listed files under it, a hidden file and a name with space, apostrophe, parentheses and ! included. An unlisted file is left behind.
- Hidden files included: 40 rows under a dot-directory or dot-file, none refused.
- No links: there are 0 symlinks in the payload. Every listed name must be a regular file and not a link. The JSON lists the source links only as names held back (SYMLINK_NO_FOLLOW), so they are not in the set.
- No deletes: there is no --delete and no remote rm. The only local removal is the script's own temp folder.
- Quote handling equals v2: the qn escape line is unchanged, and only the fixed prefix is added in front. I ran it verbatim under /bin/bash 3.2.57 over all 21018 set 2 names with the prefix: 526 batches of 40, each parsed by a fresh /bin/sh into exactly the expected words, 0 bad.
- The name filter is v2's, plus a refusal of any byte outside printable ASCII. Set 2 manifest: 0 rows refused.
- Verify: matching now happens in one python pass keyed by exact name and the destination prefix. OK still needs a match on all 21018 rows. A missing line, a line of another shape, or a batch error all count as missing, and a missing summary FAILs. A changed source still stops apply before rsync.

## LOW, no change needed
- The python pass keys expected rows by name, so a repeated name would show as missing and FAIL rather than pass. The set 2 manifest has 0 repeated names.
- v3 also carries set1 lines; per the Architect, set 1 runs on v2.

## Not shown
openrsync against the Box, the Box shell with the quoted names, and the folder created on the Box, as for v1 and v2. A failure there is missing and FAIL, never OK.
