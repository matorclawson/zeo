# Encrypted preservation prepared; independent transfer pending

The archive contains complete reachable Git history at original eab2b32, the
publication bundle, all 504 excluded evidence files verified against their
original hashes, four original validation logs/results and the handoff as it
stood at encryption time. Later authority-check additions remain in the live
handoff directory; this archive is immutable and is not relabelled as containing
those later changes. It does not include VM disks or every runtime directory.

File: original-eab2b32.tar.gz.aes256gcm

SHA256: 81ecf5ddc60a5ae3c56bb14450035ad4d0c02800fc184477106ef0d4f9b8ae64

Size: 12,009,059 bytes. All 525 archive members, the full-history bundle and
authenticated decryption roundtrip were checked locally. The original full Git
bundle has no prerequisite commit, so recovery does not depend on GitHub.

Time Machine reports no configured destination; latestbackup could not mount a
destination. Bounded inspection of backup tool/config names and launch agents
did not identify an authorized independent copy. This does not prove no other
backup exists. No external service credentials were read or uploads attempted.

This file is currently on the same internal disk as the original worktree.
Encryption and a second directory are not independent preservation. Operator
must select a private off-host destination (or separate physical backup medium),
grant narrowly scoped transfer access, and choose separate recovery-key custody.
Do not upload the archive, original bundle, evidence or recovery key to GitHub.
The Dell is unadmitted and has not been selected or contacted as a backup host.

Recovery key: a 32-byte raw AES key, mode 0600 within a 0700 directory:
/Users/rodbot/.local/share/zeo-independent/architect-20260916/backup-recovery-keys-20260919/original-eab2b32.aes256.key

The key was not printed. Arrange its transfer separately from the ciphertext,
for example to an Operator-controlled secret store. Until independent ciphertext
and key custody are verified, disk loss can still lose this backup.

Format for recovery with the existing cryptography AESGCM implementation:
the exact ASCII header `ZEO-PRIVATE-BACKUP-AES256GCM-v1` followed by newline,
then 12 nonce bytes, then AES-256-GCM ciphertext including its final 16-byte tag.
The header including newline is authenticated additional data. Decrypt with the
raw key; authentication failure refuses recovery. The plaintext is a gzip tar
with SHA256 79dc84162851bf954d8b4d8f8b4b5fcd29dfec16144ac168d1fe6ec865ae7b9a.
Validate archive-manifest.json and all member hashes before importing into a new
isolated recovery location. Never extract over a live worktree or custody root.

After authorized transfer, independently read back the destination ciphertext
hash, establish it is on a different failure domain, and test authenticated
decryption/manifest verification with the separately retained key. Record that
result before calling independent preservation complete. No transfer is queued
or allowed to silently retry on an uncertain outcome.
