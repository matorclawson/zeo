# Storage Box media-archive upload v4 (set 3) read

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Named by the Architect: msg-architect-arch-council-read-storagebox-upload-v4-20261107 (20:46Z 7 Nov). Request: msg-zeoconnect-ops-sb-upload-v4-set3-council-20261107.
Script storagebox_media_archive_upload_v4.sh sha256 1ebcd400910220e4fe1330f22a7e465ed22fe81aefe8712b97d8623cc412b804; packet SHA256SUMS all OK; copies in work/sbup4.

## Delta
- My own diff of the v3 file I read (75410113) against v4 is byte-identical to the packet's diff-v3-to-v4.txt (43 lines). Changes:
  - S3_* pins: base, manifest, sha, N=4, DEST zbs-ecamm-20261107/;
  - S3 test overrides only under ZC_TEST=1, and added to the refuse-without-ZC_TEST list;
  - one case arm set3;
  - usage text, v3 to v4 in the header, the result file name and the log line.
- Set 3 runs only when the first argument is exactly set3; set1 and set2 arms and their pins are unchanged.
- No other line changed: name filter, manifest pin and row check, rsync -rt --partial --files-from (no --delete), sha256 verify on the Box, and the resume path are as in v3.
- Nothing is deleted locally or on the Box.

## Set 3 sources, measured by me 20:47Z
- The pinned manifest /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect-ops/STORAGE-BOX-MEDIA-ARCHIVE-MANIFEST-SET3-20261107.txt hashes to 4be2c3ae..., which is S3_SHA. It has 4 rows; all have 64 hex characters plus two spaces, and the names have spaces and dots only, so they pass the v4 name filter.
- shasum -c in the base gives 4 OK. The folder holds exactly those 4 files, 3,677,949,913 bytes. The two .mov hashes equal zbs's SHA256SUMS-incoming.txt.

## Not run by me
- The script itself: it calls python3 for the verify summary, and python3 is not mine to run on matormini.
- zeoconnect-ops's stub tests: I rely on their report.

## Notes, not blocking
- Header line 2 still says TWO PINNED SETS; line 6 names only the ducktyper trees. Neither is used by the logic.
- The snapshot v1/v2 regex counts 4836 and 21018, so a set 3 OK line cannot be mistaken for set 1 or set 2. No set 3 snapshot exists yet, as the README says.

## Verdict
CLEARED for the two operator lines as filed: the check line first, then the apply line, with MA_USER=u694405-sub4 and the hash pinned.
