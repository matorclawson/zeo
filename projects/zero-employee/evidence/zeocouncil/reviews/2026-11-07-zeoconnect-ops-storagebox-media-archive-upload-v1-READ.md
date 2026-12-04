# Storage Box media-archive upload and verify script v1 (written 17:15Z, 7 Nov 2026)
Asked by msg-zeoconnect-ops-zc-ops-sb-ma-upload-council-20261107. Named to me under the cleanup order by msg-architect-arch-council-read-storagebox-upload-20261107.
storagebox_media_archive_upload_v1.sh sha256 56fdf45dbad98b130fb238bfbd81df94b0aa254ad846693c2393061807640733. The folder passes SHA256SUMS, and the three files in ~/zeo-sitting are byte-equal to the folder's. The manifest at its pinned path hashes to 30eec930ae5240fceb243cd71539a729cdd356238d46afa5255f2ec9910f66d2 and has 4836 rows.
Read: the whole script, the README and both line templates. bash -n ok, ASCII only. The lines have no double pipe and no double space.
Ran (local only, scratch dirs, no network): /usr/bin/rsync is openrsync, protocol 29. It honours --files-from with -rt --partial, both plain and with -e ssh set, and copies only the listed files, including one with spaces and parentheses. Not run: the script itself (python3; no Box).

## Result: CLEARED for the sitting
- Only the manifest's files: the name list is the manifest's name column, and the manifest is pinned by sha256 and row count. Unsafe names are refused. Every name must be a regular file and not a link. rsync gets that list through --files-from; a listed directory would recurse, but none can be listed. Manifest checks: no duplicate names, none starting with - or ./, 95 with spaces.
- No delete: there is no --delete and no remote rm; the only remote command is sha256sum. The only local removal is the script's own mktemp dir. rsync -t over an existing remote file replaces it, which is how a second apply heals a bad copy.
- Key only, to the media-archive sub-account, host key pinned: ssh runs with -F /dev/null, IdentitiesOnly, BatchMode, publickey only and no password, StrictHostKeyChecking yes, and a known_hosts holding only the pinned ED25519 key. The key fingerprint and mode 600 are checked. Login is proved by authorized_keys hashing to the public key line. A wrong MA_USER cannot log in, because this key is installed only on media-archive.
- Verify cannot print OK on a mismatch or a missing file. OK needs nmatch equal to 4836. Every manifest row needs a remote line for exactly its name whose hash equals the manifest's. A missing line counts as missing, and a batch error is logged and counted the same way.
- A changed source stops it: apply runs shasum -c on the manifest from the source folder before rsync, and any non-OK line or nonzero status stops it. A change after that check shows as a mismatch in the verify.

## The two questions
1. Fail-safe enough: yes. A quoting failure on the Box gives no line for that exact name, so it counts as missing and the run FAILs. It can never be counted as a match.
2. --check probing quoting: worth adding, but not required. A name with a space cannot be probed before upload, because no such file exists on the Box yet. The probe can still quote its name: R "sha256sum '.ssh/authorized_keys'". That proves the Box's shell handles single quotes before hours of upload, instead of finding out at the verify. If added, I read that one-line delta.

## LOW, no change needed
- Line 156 also accepts substr($0,68)==n. That would let a.jpg take the line of xa.jpg; the manifest has no such pair (checked: 0). Dropping it is cleaner.
- The symlink check is on the last part of each name only; there are 0 symlinks under the source folder today.
- The header's "No double pipes" holds for the lines. The script body has two awk ORs, which are fine because the file is copied, not pasted.

## Not shown
Real openrsync against the Box's rsync, the Box's sha256sum through its restricted shell, and timing. --check proves login and sha256sum on a plain name before anything is uploaded.
