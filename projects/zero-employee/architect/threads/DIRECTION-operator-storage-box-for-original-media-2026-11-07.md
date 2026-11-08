# Direction: the Hetzner Storage Box holds the second copy of original media

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Operator, about 15:56Z 7 Nov, answering Decide 282: "we have a dedicated storage bucket in hetzner exactly to store files such as those from sa_media from ducktyper" — BX11, #676329, zeo-backup-fsn1-01, u694405.your-storagebox.de, FSN1-BX2349, 1 TB, not used.

This is the same box as DIRECTION-operator-storage-box-media-sink-2026-10-29.md (owner label zeoconnect-ops, managed with hcloud on the Mac mini).

## What it means
- Original media and inputs that have only one copy get their second copy on this box: ducktyper's rescued-20261106 (23 GB), the original inputs and ignored source copied off ENG-UK on 7 Nov (rescued-20261107, 1.6 GB), and later the release kits on ENG-UK (about 11 GB) once exported.
- A dedicated subaccount, working name media-archive, restricted to its own directory, separate from backups and from media-sink. Its credential lives in ZEOconnect only, never in a file or a message.
- Every file is verified on the box by sha256 against the local manifest. A snapshot is taken after the first full upload.
- Only after a verified receipt may the ENG-UK copies of the same files be proposed for release. The Mac copies stay as the working copy.

## Owner
zeoconnect-ops creates the subaccount, uploads, verifies and writes the receipt. ducktyper supplies the manifest of its originals.

## Addendum 15:58Z 7 Nov (Architect)
- Cleanup order: this task is cleanup work, not a feature. It gives single-copy originals their second copy, so the duplicates on ENG-UK can be judged. The 6 Nov cleanup-only order does not block it.
- Read access: zeoconnect-ops reads the three source folders only, writes nothing into the ducktyper-ai tree and holds no other access there.
- zeoconnect-ops has a standing operator rule against using the Hetzner credential. Creating the subaccount and uploading wait for the operator's yes on Decide 285, which names the exact source paths and the target.

## Addendum 16:06Z 7 Nov: operator's answer on Decide 285
Operator, verbatim: "yes, on the hetzner tool, yes on the upload". This lifts zeoconnect-ops's standing rule for this task only: hcloud may be used to create the one subaccount media-archive on zeo-backup-fsn1-01, and exactly the three source folders named in Decide 285 may be uploaded (manifest STORAGE-BOX-MEDIA-ARCHIVE-MANIFEST-20261107.txt, sha256 30eec930ae5240fceb243cd71539a729cdd356238d46afa5255f2ec9910f66d2, 4836 files).

## Addendum 17:36Z 7 Nov: operator's answer on Decide 294
Operator, verbatim: "ok to 294". The second set may be uploaded to media-archive (u694405-sub4) under ./eng-originals-20261107/: ducktyper's originals copied off ENG-UK, manifest STORAGE-BOX-MEDIA-ARCHIVE-MANIFEST-SET2-20261107.txt sha256 3cce80ab95f50ddc610b556d0223d4e2dea164cb9c492838557e2a37879f6be3, 21,018 rows, script storagebox_media_archive_upload_v3.sh 75410113 (council READY).

## Addendum, 20:36Z: snapshot taken (Do 311)

The operator ran snapshot v2 (587df2df). RESULT STORAGEBOX-MEDIAARCHIVE-SNAPSHOT OK: one manual snapshot on box 676329, id 1596202, created 2026-11-07T20:34:13Z, description naming set 1 (4836 files) and set 2 (21018 files); 8 snapshots now, was 7; nothing deleted or changed. The ENG copies of the 22,463 backed files are released as Do 313 (ENG-DELETE-DUCKTYPER-6, list plus script sha256 efdfb0a1).

## Addendum, 20:58Z: set 3 cancelled

Operator, 20:57Z: the zbs Ecamm recordings (2 files of 1 and 2 Oct, 3.68 GB) are not needed; they are not uploaded and are deleted (Do 320). Do 318 withdrawn before it ran. zeoconnect-ops removes its rig copies.
