# Encrypted off-host backup of the Messenger (backup packet v0.8, DRAFT for the council)

**For:** the operator (beginner) for the few one-time steps; the Architect and council for the design. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 section 7 (coordinates ZEO-RT-SOW-707). Council D-7 (the pull credential has the deploy key's constraints).
**Status: DRAFT for the council. v0.2 answers its verdict zc-zmsg-backup-v01-4925-v1 (see "What changed since v0.1").** Nothing here is pasted until the council has approved it and the Architect puts it on the operator's page. It runs AFTER the CD packet (CD1 must have run: it creates the service user and the AllowUsers line this packet extends).

## What changed since v0.7 (the council's verdict zc-zmsg-v07-2c4f-v1: one mechanical P2, the same in every packet; the erratum itself CLOSED)

- **BK5 also says when the volume root has a non-root OWNER** (an external disk is usually owned by the ENG-UK user; that user could rename the vault folder aside; the receiver then refuses and the 9-day alarm fires, but it is not prevented).
- **The pin check no longer fails open if its own pipe is damaged.** Every block checked its script with `echo "<sha>  $d/NAME" | shasum -a 256 -c -`: if the operator's copy ever deleted that one `|`, the line became an `echo` that always succeeds and the rebuilt script ran UNVERIFIED (several run as root). The check is now **pipe-free and compares exact bytes**: `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]`, so ANY change to the line or to the file refuses. `tests/paste-test.sh` now asserts the check line has no pipe, runs each block under bash, zsh and an INTERACTIVE zsh, and carries its own mutations (a deleted `=` in the check line, a changed digit in a pinned sha256, a damaged marker, a deleted `&&` between two checks, an injected `||`): every one must be refused. It is pure shell and awk now (no python). If the Architect rules that a single `|` is also stripped, the pipes inside the scripts need a marker too; they already fail closed (the rebuilt hash would differ), and the council asked him.
- Code-side P3s from the same verdict, in the release branch (75186aa): the pin file is type-checked before it is read (a FIFO exits 6 instead of hanging every remote-mode call; a link is not followed); the runner clears its scratch variable after the signer removed the folder, so its exit trap never runs `rm -rf` inside a tree the signer owns.

## What changed since v0.6 (the council's ERRATUM to zc-zmsg-v05-1996-v1: the operator's copy strips "||")

- **No "||" in anything you paste.** Your copy deletes "||" (the Architect's rule of 2026-10-16), which silently changes what a script does. Every script is now pasted with its "||" written as the marker `@OR@`, and the block rebuilds the real file with `sed "s/@OR@/$(printf '\174\174')/g"` (the bar is octal 174, so the block itself has no "||") BEFORE the sha256 check; the pin is on the REAL bytes, so a damaged marker or a stripped bar is refused with "does not match its pinned sha256; nothing was run". The scripts themselves are unchanged. `tests/paste-test.sh` asserts, for every fenced block of this README: zero "||", pure ASCII, no carriage return; an A/A test (the copy filter changes nothing, byte for byte); every block rebuilds and passes its own hash under bash AND zsh; and teeth (stripping "||" from the real scripts changes their sha256). Mutations: an injected "||" and a damaged marker both fail it.

## What changed since v0.5 (the council's verdict zc-zmsg-v05-1996-v1: ADEQUATE; P3s)

- **A suspect archive is never advertised.** The nightly job used to advance `LATEST` before it checked the file count, so an archive of a truncated store was announced as the newest, pulled and vaulted (nothing lost, and the status said FAILED). The check now runs right after the archive is moved into place and BEFORE its `.sha256` and `LATEST` are written: the archive stays as evidence, the status says FAILED, and `LATEST` still names the last good one. Tested.
- **BK5:** the vault folder's ACL entries are removed (`chmod -N`), and when the volume root is writable by other ENG-UK users BK5 SAYS so (such a user could rename the vault folder aside; the receiver then refuses "not owned" and the 9-day alarm fires, but it is not prevented).
- **BK6:** a third cross-check, the truly independent record: the server's own `<name>.sha256` read with the admin key (both the vault's and matormini's `SHA256SUMS` are written by accounts that touch the archive).

## What changed since v0.4 (the council's verdict zc-zmsg-v04-cde7-v1: one P2 on the vault, P3s)

- **P2-V1, the 85% floor used the wrong denominator.** On APFS `df`'s "1024-blocks" is the CONTAINER while "Used" is this volume's own usage, so a vault sharing its container could fill the container far past 85% while the projection stayed under it. The receiver now uses `(used + this file) / (used + available)` (what `Capacity` reports) for both the refusal and STATUS. Tested with a container 100 times larger than the volume's own share.
- **Receiver P3s:** a file is linked into place with `ln` (it fails if the name appeared meanwhile; `mv` would have replaced it silently), and a killed upload's `.in-*` file older than a day is removed on the next upload (archives are never touched).
- **BK5 P3s:** the sshd drop-in ends with `Match all`; `systemsetup -getremotelogin` can say Off without Full Disk Access, so a TCP connection to the local sshd settles it (said in the output); `chown -h` / `chmod -h` on the vault folder, and a pre-existing vault folder that is not owned by the vault user and is not empty is REFUSED, untouched.
- **BK3b/BK5b schedule:** the daily pull moved to **05:30 local** (the server's job starts 03:17 UTC; on British Summer Time 04:30 was 13 minutes after it began, so a slow job meant the previous archive), and the weekly vault send to **Sundays 07:00**, after the pull.
- **BK6:** the sha256 taken from the vault's own `SHA256SUMS` is cross-checked against matormini's puller `SHA256SUMS` line (an independent record), so an archive swapped in at the vault, encrypted to the operator's public key, cannot pass on the vault's word alone.
- **Hardening carried over from the code (the council's v0.3 P3s):** the nightly job takes lock folders out of the snapshot copy, reports FAILED when the store has FEWER files than the last good run (mail is never removed; the archive is kept as evidence), and never overwrites an archive name; the pull gate identifies the file before and after one open; BK1 checks `dpkg --verify age` and that `age` on PATH is `/usr/bin/age`.

## What changed since v0.3 (the operator's ruling of 2026-10-17, relayed by the Architect: "the backup goes to zeowork2")

- **The weekly second copy is built.** It goes to `/Volumes/ZeoWork02` on ENG-UK-0006 (APFS, ownership enabled, mounted at boot), a different machine from the first copy on the Mac mini. Its own folder `/Volumes/ZeoWork02/zmsg-vault` owned by a **dedicated hidden service user** `_zs-zmsg-vault` (the Architect allowed `rodbot` or a service account "if the council prefers"; a service account is the safer default and is what is built).
- **Encrypted (age) before it leaves the server:** the archive that is sent is the same ciphertext the server made; ENG-UK never sees plaintext or any key. **Verified by hash on arrival:** the sender announces name, byte count and sha256; the receiver recomputes the hash of what arrived and refuses a mismatch, a short stream, a name that already holds different bytes, and any name that is not `zmsg-<UTC>.tar.gz.age`; the sender compares the receiver's answer with its own hash and records the send only then. **The free-space floor:** the receiver refuses a file that would take the volume past **85% used** (I read "the same 85% maximum" as 85% of the volume; the Architect is asked to correct me if it means something else). It **never deletes** anything.
- **The path is matormini -> ENG-UK, not server -> ENG-UK:** the verified copy on matormini is what is sent (it was checked against the server's claim by the pull), so the server's ssh surface and the ACL fragment (port 22 only for the admin device and matormini) do not change, and ENG-UK needs no route to the server.
- **The restore test from that copy** is BK6: the same `zmsg-restore-test`, run against the vault's file with the sha256 taken from the vault's own `SHA256SUMS` by your `sudo` read on ENG-UK.
- **The scheduled pull is built (BK3b):** a daily 05:30 LaunchDaemon as `_zs-zmsg-puller`. That closes the standing note that the watch's 36-hour pull limit would alert unless somebody pulled daily.
- **The alarm:** the watch gets a `vault` check (VAULT_STATE must say OK and be newer than 9 days); BK5b adds it to the watch config.
- **Council P3 (key files in service-user homes):** BK0 refuses a key file that is a link and `chown -h`.

## What changed since v0.2 (the council's verdict zc-zmsg-backup-v02-5047-v1)

- **P1 closed: the nightly job could never take its lock.** The lock was under `/run` but the unit runs as `zmsg` with `ProtectSystem=strict`, where `/run` is read-only, so no backup was ever made. The unit now has `RuntimeDirectory=zmsg-backup` and the lock is `flock` on `/run/zmsg-backup/lock` (the kernel drops it with the process: no stale lock). A lock file that cannot be opened is a FAILED status the alarm sees. The test for it opens a folder in the lock's place.
- **P2 closed:** the `age` version pin is checked in BK1 again; `/Users/Shared/zeo-backups` is made `root:wheel` and a pre-existing one that is a symlink or owned by someone else is REFUSED (a seat could have created it first and planted a SHA256SUMS); BK4 names where `ARCHIVE_SHA` comes from (your own `sudo` read, never a seat); the hostname check is case-insensitive (`hostname -s` prints `Mac-mini` on the real machine).
- **Operational note:** the scheduled pull is not built, so the watch's 36-hour pull limit will alert unless somebody pulls daily (or the pull LaunchDaemon is written).

## What changed since v0.1 (the council's verdict zc-zmsg-backup-v01-4925-v1)

- **P1 closed: there was no network path.** Packet v0.9's ACL denied matormini port 22, so BK1b and BK3 could not connect. The CD packet now carries the ACL fragment v2 (`acl/`) that opens port 22 from matormini explicitly, and **each non-root user is bound to matormini's address in sshd**: BK1 extends `AllowUsers root zmsg-deploy@IP` to `AllowUsers root zmsg-deploy@IP zmsg-pull@IP` and reads it back with `sshd -T` (exactly three entries). IPv6 is deliberately not allowed (D-7 item 2 asked for an IPv6 /128 too): every client forces `ssh -4`, so the key line and AllowUsers carry the IPv4 address only; recorded as a deviation.
- **P2-a closed: the archive always equals its own manifest.** The job now COPIES `org` into its private work folder first, makes the manifest FROM THE COPY and tars the copy (the old order let a write between manifest and tar break BK4 on a sound backup; tested with a manifest tool that writes to the live store right after running).
- **P2-b closed:** the lock lives in `/run` with a pid; a stale one is taken over and said aloud (a SIGKILL or reboot no longer stops the nightly backup behind an old green status); the pull client saves the server's own `status` as `SERVER-STATUS`, and the alarm (watch packet) fails when it says FAILED or is older than 30 hours.
- **P2-c closed:** `zmsg-restore-test` now REQUIRES the archive's sha256 as recorded by the server (`LATEST`) and the puller (`SHA256SUMS`) and checks it BEFORE decrypting: age does not authenticate the sender and the recipient key is public, so a seat could otherwise build a self-consistent archive that passes. BK4 shows how to take the sha from the archive folder as root.
- **P2-d closed:** revocation and rotation are written below.
- **P3 closed:** the pipeline `tar | gzip | age` is now three checked steps; the status reason is JSON-escaped; stale `.work.*` folders are cleaned; the "as if power failed" sentence is gone (it overstated); the puller's home is in its own group (`_zs-zmsg-cd`) and excluded from Time Machine (BK0, read back). The pull key has NO passphrase (an unattended service user; the separate uid and 0700 home are the control): recorded as a deviation. The age identity on the operator's iMac is unencrypted at 0600 plus the offline copy; a passphrase-protected identity is an option for the operator.
- **Cross-packet note (council):** packet v0.9's step V (the `/bin/sh` shell check and the sshd drop-in whitelist) will fail after CD1 and BK1 (zmsg-deploy and zmsg-pull have `/bin/sh`; the 10- and 11- drop-ins exist). Any V or P run after the CD packet needs a re-pin; V_end and P are meant to run BEFORE CD1.
- `scripts/zmsg-manifest` is `bin/zmsg-manifest` of branch `hosting-manifest-20261017`, NOT MERGED yet.

## Revocation and rotation of the backup-pull credential (D-7 item 6)

- **Revoke:** delete the line from `/etc/ssh/authorized_keys/zmsg-pull` on the server (as root), or re-run BK1 with a new key; the old key then fails at once. Also delete `/private/var/db/zeo-service-users/_zs-zmsg-puller/backup-pull-key*` on matormini. The archive already pulled is ciphertext and stays.
- **Rotate every 90 days** (the Architect schedules it): BK0 with a new key name, BK1 with the new public key and fingerprint, then remove the old line. The age recipient key is rotated separately and only by the operator: a new key pair (BK0b with a new folder), a new `/etc/zmsg/backup.recipient`; old archives stay readable with the OLD identity, which the operator keeps offline.

## The design in one paragraph

Every night at 03:17 UTC the server makes a **snapshot copy** of the store (a tar with a count-and-hash manifest, the receipts chain, the logs and the attention folder, locks left out), gzips it and encrypts it with **age to the operator's PUBLIC key**. The **private key never touches the server**: only the operator has it. The server keeps the encrypted file in a staging folder it alone can write. **Matormini pulls** it over the tailnet with a key of its own (`restrict`, `from=` matormini, a forced **read-only** command that can print the newest backup's name and hash, print the job's status, and stream one already-encrypted backup file; no shell, logged). The server holds no credential to write anywhere else. The operator proves a restore with his private key on his own Mac: decrypt, extract, `zmsg-manifest verify` (count and hash against the archive's own manifest), and `sha256sum -c` of the extras. Retention on the server: the newest 14 and 8 Sundays. Nothing on matormini is ever deleted by the pull.

## Who does what

| Step | Where | Who |
|---|---|---|
| BK0 the pull user and its key | matormini, `sudo` | operator |
| BK0b the age key pair | your iMac | operator (copy the private key to an offline medium yourself) |
| BK1 install on the server | iMac, over the tailnet | operator pastes two PUBLIC lines |
| BK1b pin the server's host key for the puller | matormini, `sudo` | operator |
| BK2 first backup now | iMac, over the tailnet | operator, AFTER the cutover |
| BK3 first pull | matormini | operator or Architect |
| BK3b schedule the pull (daily 05:30) | matormini, `sudo` | operator |
| BK5 the vault receiver | ENG-UK, `sudo` | operator |
| BK5b the weekly send (Sundays 07:00) | matormini, `sudo` | operator |
| BK6 tested restore from the vault copy | your iMac or ENG-UK (needs the private key) | operator |
| BK4 tested restore | your iMac | operator (needs the private key) |

## Decided by the Architect (2026-10-17) and pinned here

1. **age is approved**, from exactly two sources. **Server:** Ubuntu 26.04 (resolute) archive package `age` **1.2.1-1build1**, arm64, `.deb` sha256 `51b8f2008cb57eddd57ce8038dbdd9409ea9b6ee08459d35c3752e8c87dca7cd` (1,724,588 bytes); BK1 stops unless `dpkg-query` reports exactly that version (install it with `apt-get install age=1.2.1-1build1`; v0.2 had lost this check, v0.3 has it back). **Your iMac:** Homebrew `age` **1.3.2**, arm64 bottle sha256 `48bbd797cd00ab11ec496717f51205ba07f4f7fdc7c8a939c5f4b7b6a11d5287`; BK0b stops unless `age-keygen --version` says 1.3.2. The two versions differ but read and write the same age v1 format. Installing it on the iMac is your step; no other source.
2. **The archive folder** on matormini is `/Users/Shared/zeo-backups/zmsg/`, owned by `_zs-zmsg-puller`, mode 0700 (BK0 makes it; not ZeoWork, that USB drive drops off). `ARCHIVE_DIR` below is that path.
3. **The weekly second copy** (decided by the operator, 2026-10-17): `/Volumes/ZeoWork02` on ENG-UK-0006. Built as BK5, BK5b and BK6 below.

Replace in every block: `TAILNET_IP` (the server's tailnet address), `MATORMINI_TAILNET_IP`, `PULL_KEY_FINGERPRINT` (BK0 prints it), `TAILNET_NAME` (the server's tailnet name), `EXPECTED_HOSTKEY_FP` (read on your iMac with `ssh-keygen -lf "$RR_KH"`); `ARCHIVE_DIR` is `/Users/Shared/zeo-backups/zmsg`; `ENGUK_NAME` is ENG-UK's tailnet name; `ENGUK_HOSTKEY_FP` is the fingerprint BK5 prints on ENG-UK's own screen; `PUBLIC_KEY_LINE` is the vault public key BK0 prints.

## BK0. The backup-pull user and key (matormini)

**Where:** matormini, Terminal, `sudo`. **What it does:** creates the user `_zs-zmsg-puller` (uid 457, hidden, no login shell, home 0700 under `/private/var/db/zeo-service-users`, like the other `_zs-*` users) and TWO ssh keys for it, made AS that user: the backup-pull key (read-only, to the server) and the vault key (the weekly send to the ENG-UK vault, BK5/BK5b). It proves the seats' user (`rodbot`) cannot read the private key and prints the PUBLIC key and fingerprint. Send both to the Architect.

```
d=$(mktemp -d)
cat > "$d/bk0-puller-user.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step BK0. Runs on: matormini (the Mac mini), in the OPERATOR'S Terminal, as root:  sudo sh bk0-puller-user.sh
# What it does: creates the dedicated user of the BACKUP PULL (council D-7), following the existing _zs-* pattern (hidden, no login shell,
# home under /private/var/db/zeo-service-users, mode 0700) and ONE ssh key for it, made AS that user:
#   _zs-zmsg-puller (uid 457) holds the BACKUP-PULL key and the VAULT key (the weekly send to ENG-UK). The server lets that key do exactly one thing: stream the newest already-encrypted
#   backup (a forced read-only command, from matormini's address only). It cannot deploy, sign or log in.
# The key is not readable by any seat (homes 0700, key 0600). It prints the PUBLIC key and its fingerprint for the Architect; never a private key.
# Safe to run twice. Nothing else on this Mac is changed. No LaunchDaemon is installed here.
STEP="bk0"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run with sudo (you are $(id -un))"; fi
if [ "$(uname -s)" != Darwin ]; then fail "this runs on the Mac mini"; fi
if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
base=/private/var/db/zeo-service-users
mkgroup() { # the dedicated group of the zmsg-cd users (not staff, which every seat is in)
  if dscl . -read /Groups/_zs-zmsg-cd PrimaryGroupID >/dev/null 2>&1; then
    [ "$(dscl . -read /Groups/_zs-zmsg-cd PrimaryGroupID | awk '{print $2}')" = 459 ] @OR@ fail "_zs-zmsg-cd exists with another gid; nothing changed"
  else
    if dscl . -list /Groups PrimaryGroupID | awk '$2 == 459 { found = 1 } END { exit found ? 0 : 1 }'; then fail "gid 459 is already used by another group; nothing changed"; fi
    dscl . -create /Groups/_zs-zmsg-cd
    dscl . -create /Groups/_zs-zmsg-cd PrimaryGroupID 459
    dscl . -create /Groups/_zs-zmsg-cd RealName _zs-zmsg-cd
    echo "created group _zs-zmsg-cd (gid 459)"
  fi
}
mkuser() { # name uid
  n=$1; u=$2
  if dscl . -read "/Users/$n" UniqueID >/dev/null 2>&1; then
    got="$(dscl . -read "/Users/$n" UniqueID | awk '{print $2}')"
    if [ "$got" != "$u" ]; then fail "$n exists with uid $got, not $u; nothing changed"; fi
    echo "$n already exists with uid $u"
  else
    if dscl . -list /Users UniqueID | awk -v u="$u" '$2 == u { found = 1 } END { exit found ? 0 : 1 }'; then fail "uid $u is already used by another user; nothing changed"; fi
    dscl . -create "/Users/$n"
    dscl . -create "/Users/$n" UniqueID "$u"
    dscl . -create "/Users/$n" PrimaryGroupID 459
    dscl . -create "/Users/$n" UserShell /usr/bin/false
    dscl . -create "/Users/$n" RealName "$n"
    dscl . -create "/Users/$n" NFSHomeDirectory "$base/$n"
    dscl . -create "/Users/$n" IsHidden 1
    echo "created $n (uid $u)"
  fi
  mkdir -p "$base/$n"
  chown "$u:459" "$base/$n"
  chmod 0700 "$base/$n"
  if command -v tmutil >/dev/null 2>&1; then
    tmutil addexclusion -p "$base/$n" >/dev/null 2>&1 @OR@ true
    case "$(tmutil isexcluded "$base/$n" 2>/dev/null)" in *Excluded*) ;; *) fail "$base/$n is not excluded from Time Machine; its keys must never be copied by a backup";; esac
  fi
}
STAGE="users"
mkgroup
mkuser _zs-zmsg-puller 457
STAGE="keys"
mkkey() { # name keyfile comment
  n=$1; f="$base/$n/$2"
  if [ -e "$f" ]; then
    echo "$n already has $2"
  else
    sudo -u "$n" /usr/bin/ssh-keygen -q -t ed25519 -N '' -C "$3" -f "$f" </dev/null
  fi
  [ ! -L "$f" ] @OR@ fail "$f is a symlink"
  chmod -h 0600 "$f"; chown -h "$n" "$f"
  mode="$(stat -f %Lp "$f")"
  if [ "$mode" != 600 ]; then fail "$f has mode $mode, not 600"; fi
  echo "$n key $2: $(/usr/bin/ssh-keygen -lf "$f.pub" | awk '{print $2}')"
}
mkkey _zs-zmsg-puller backup-pull-key "zmsg-backup-pull"
mkkey _zs-zmsg-puller vault-key "zmsg-vault-send"   # the weekly send to the ENG-UK vault (BK5/BK5b); it can only run zmsg-vault-recv there
STAGE="the archive folder (the Architect: not ZeoWork, that USB drive drops off)"
arch=/Users/Shared/zeo-backups/zmsg
# /Users/Shared is world-writable (sticky): a seat could create /Users/Shared/zeo-backups first and own it. So the parent is made root:wheel, and a
# parent that already exists must be a real folder owned by root (a symlink or a foreign owner is refused, nothing is changed).
parent=/Users/Shared/zeo-backups
if [ -L "$parent" ]; then fail "$parent is a symlink; refused"; fi
if [ -e "$parent" ]; then
  [ -d "$parent" ] @OR@ fail "$parent exists and is not a folder"
  [ "$(stat -f %Su "$parent")" = root ] @OR@ fail "$parent is owned by $(stat -f %Su "$parent"), not root: someone else created it; look before going on (nothing was changed)"
else
  mkdir "$parent"
fi
chown root:wheel "$parent"; chmod 0755 "$parent"
[ "$(stat -f %Su "$parent")" = root ] && [ "$(stat -f %Lp "$parent")" = 755 ] @OR@ fail "$parent does not read back as root-owned 0755"
mkdir -p "$arch"
chown _zs-zmsg-puller "$arch"
chmod 0700 "$arch"
if [ "$(stat -f %Lp "$arch")" != 700 ]; then fail "$arch has the wrong mode"; fi
echo "archive folder: $arch (owner _zs-zmsg-puller, mode 700)"
STAGE="proof that no seat can read them"
for pair in "_zs-zmsg-puller backup-pull-key" "_zs-zmsg-puller vault-key"; do
  set -- $pair
  if sudo -u rodbot /bin/cat "$base/$1/$2" >/dev/null 2>&1; then fail "rodbot (the seats) can read $1/$2; it must not"; fi
done
if sudo -u rodbot /bin/ls "$arch" >/dev/null 2>&1; then fail "rodbot (the seats) can list the archive folder; it must not"; fi
echo "--- PUBLIC keys for the Architect (the private halves never leave this Mac) ---"
echo "backup-pull public key: $(cat "$base/_zs-zmsg-puller/backup-pull-key.pub")"
echo "vault public key (give it to BK5 on ENG-UK): $(cat "$base/_zs-zmsg-puller/vault-key.pub")"
DONE=1
echo "RESULT: PASS user _zs-zmsg-puller (457) exists; backup-pull key $(/usr/bin/ssh-keygen -lf "$base/_zs-zmsg-puller/backup-pull-key.pub" | awk '{print $2}'); no seat can read the private key"
ZMSG_PACKET_EOF
for n in bk0-puller-user.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/bk0-puller-user.sh")" = "aac641720f4e588b70ffdd3a1255ef83d934d3e1d601388e5c787a4335d343f5  -" ]; then
  sudo sh "$d/bk0-puller-user.sh"
else
  echo "RESULT: FAIL bk0: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK0b. The age key pair (your iMac)

**Where:** your iMac, Terminal, as yourself (no `sudo`). **What it does:** makes the age key pair. The PRIVATE key goes to `~/.zeo-backup/zmsg-backup.key` (mode 600, folder 700, never overwritten, never printed). **Copy it to an offline medium yourself now: without it no backup can ever be opened.** It prints the PUBLIC key (`age1...`); send it to the Architect. Needs `age-keygen` (see "Needs").

```
d=$(mktemp -d)
cat > "$d/bk0b-age-key.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step BK0b. Runs on: YOUR iMac, in Terminal, as yourself (NOT with sudo, NOT on the server, NOT on matormini).
# What it does: makes the age key pair that protects the backups. The PRIVATE key stays on this Mac, in a folder only you can read, and you
# copy it to an offline medium yourself: without it no backup can ever be opened (and nobody else, including the server, can open them).
# It prints the PUBLIC key (age1...), which is safe to share: give it to the Architect. It refuses to overwrite an existing key.
# Needs: the `age` tools installed on this Mac (age-keygen); the Architect approves the package.
STEP="bk0b"; DONE=0
on_exit() { rc=$?; if [ "$DONE" = 0 ]; then echo "RESULT: FAIL $STEP: stopped (exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { echo "RESULT: FAIL $STEP: $1"; DONE=2; exit 1; }
if [ "$(id -u)" = 0 ]; then fail "do not run this as root; run it as yourself"; fi
if [ "$(uname -s)" != Darwin ]; then fail "this runs on your Mac"; fi
if ! command -v age-keygen >/dev/null 2>&1; then fail "age-keygen is not installed on this Mac; ask the Architect to approve and install the age package first"; fi
want_ver="${ZMSG_AGE_VERSION:-1.3.2}"
got_ver="$(age-keygen --version 2>&1 | head -n 1 | sed 's/^v//')"
if [ "$got_ver" != "$want_ver" ]; then fail "age-keygen is version '$got_ver', the Architect pinned $want_ver (Homebrew bottle arm64 sha256 48bbd797cd00ab11ec496717f51205ba07f4f7fdc7c8a939c5f4b7b6a11d5287)"; fi
dir="${ZMSG_BACKUP_KEYDIR:-$HOME/.zeo-backup}"
key="$dir/zmsg-backup.key"
if [ -e "$key" ]; then fail "$key already exists; not overwritten. Its public key is: $(age-keygen -y "$key")"; fi
mkdir -p "$dir"; chmod 700 "$dir"
umask 077
age-keygen -o "$key" 2>"$dir/.keygen.err" @OR@ { cat "$dir/.keygen.err"; rm -f "$dir/.keygen.err" "$key"; fail "age-keygen failed"; }
rm -f "$dir/.keygen.err"
chmod 600 "$key"
mode="$(stat -f %Lp "$key")"
if [ "$mode" != 600 ]; then fail "$key has mode $mode, not 600"; fi
pub="$(age-keygen -y "$key")"
case "$pub" in age1*) ;; *) fail "age-keygen -y did not print an age1... public key";; esac
DONE=1
echo "PUBLIC key (give this to the Architect): $pub"
echo "The PRIVATE key is in $key (mode 600). COPY IT TO AN OFFLINE MEDIUM NOW; without it the backups cannot be opened."
echo "RESULT: PASS age key pair made; public key $pub; private key $key (not printed)"
ZMSG_PACKET_EOF
for n in bk0b-age-key.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/bk0b-age-key.sh")" = "a81da729d3ac642d165561a9e79c15ba02e79c71b4b6619afb28540c2b517ba4  -" ]; then
  sh "$d/bk0b-age-key.sh"
else
  echo "RESULT: FAIL bk0b: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK1. The server side (your iMac, over the tailnet)

**Where:** your iMac, through `remote-run.sh` over the tailnet. **What it does:** installs the nightly job and its timer, the age recipient file (the operator's PUBLIC key), the user `zmsg-pull` with ITS OWN key forced to the read-only pull gate from matormini's address only, and extends the ssh `AllowUsers` line to list `zmsg-pull` (read back with `sshd -T`, undone if anything differs). It asks you to paste the pull PUBLIC key (from BK0) and the age PUBLIC key (from BK0b); it checks the fingerprint of the first against `EXPECT_FP`. It prints the recipient file's sha256 for the Architect to compare. It does NOT run a backup and installs no package.

```
d=$(mktemp -d)
cat > "$d/remote-run.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Remote runner. Runs on: matormini (as rodbot, the rehearsal) or on the operator's Mac (RR_KEY set to his admin key).
# What it does: copies one pinned script to the server, runs it there as root over ssh (checking the server's pinned
# host key first), then removes the copy. The script prints its own RESULT line; if none comes back, this prints one.
# Usage: sh remote-run.sh IP LOCAL_SCRIPT EXPECTED_SHA256 [NAME=VALUE ...]
STEP="remote-run"; STAGE="start"; DONE=0; REASON="not finished"; work=""
on_exit() { rc=$?; set +e; rm -rf "${work:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
if [ "$(uname -s)" != Darwin ]; then fail "this block is for a Mac"; fi
if [ "$#" -lt 3 ]; then fail "usage: sh remote-run.sh IP LOCAL_SCRIPT EXPECTED_SHA256 [NAME=VALUE ...]"; fi
ip="$1"; script="$2"; want="$3"; shift 3
STAGE="checks"
case "$ip" in *[!0-9.]*|"") fail "IP must be an address";; esac
if [ ! -f "$script" ]; then fail "no such script: $script"; fi
# copy FIRST into a private folder, then hash and send the COPY. This protects against OTHER user accounts only: on matormini every seat
# runs as the same user and could still swap the copy, so matormini is for the REHEARSAL only; production runs on the operator's own Mac.
work="$(mktemp -d)"
chmod 700 "$work"
cp "$script" "$work/step.sh"
have="$(shasum -a 256 "$work/step.sh" | cut -d' ' -f1)"
if [ "$have" != "$want" ]; then fail "the script's sha256 is $have, expected $want; nothing was sent"; fi
envs=""
for kv in "$@"; do
  case "$kv" in
    EXPECT_HOST=*|EXPECT_IP=*|EXPECT_FP=*|EXPECT_FROM=*|EXPECT_FROM6=*|EXPECT_ADMIN_FP=*|EXPECT_OLD_FP=*|EXPECT_OLD_FROM=*|EXPECT_MODE=*|EXPECT_WIN_START=*|EXPECT_WIN_END=*|EXPECT_CREATED=*|EXPECT_ADMIN_FROM=*|EXPECT_OLD_COUNT=*|EXPECT_REVIEWED_SHA=*|EXPECT_PIN_VERSION=*|EXPECT_PIN_SHA=*|EXPECT_TS_IP=*|EXPECT_VERSION=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_IP, EXPECT_FP, EXPECT_FROM, EXPECT_FROM6, EXPECT_ADMIN_FP, EXPECT_OLD_FP, EXPECT_OLD_FROM, EXPECT_MODE, EXPECT_WIN_START, EXPECT_WIN_END, EXPECT_CREATED, EXPECT_ADMIN_FROM, EXPECT_OLD_COUNT, EXPECT_REVIEWED_SHA, EXPECT_PIN_VERSION, EXPECT_PIN_SHA, EXPECT_TS_IP, EXPECT_VERSION may be passed (got ${kv%%=*})";;
  esac
  val="${kv#*=}"
  case "$val" in ""|*[!A-Za-z0-9:+/=._-]*) fail "the value of ${kv%%=*} has characters that are not allowed";; esac
  envs="$envs $kv"
done
key="${RR_KEY:-$HOME/.ssh/id_ed25519_zeoconnect_hetzner}"
kh="${RR_KH:-$HOME/.ssh/known_hosts_zeo_internal}"
if [ ! -f "$key" ]; then fail "the key file $key is missing"; fi
if ! grep -qF "$ip " "$kh" 2>/dev/null; then fail "$ip is not pinned in $kh; run step A for this address first"; fi
echo "host: $(hostname)   user: $(id -un)   target: root@$ip   script sha256: $have"
jumpopt=""
if [ -n "${RR_JUMP:-}" ]; then
  case "$RR_JUMP" in -*|*[!A-Za-z0-9@._-]*|*@*@*) fail "RR_JUMP must look like user@host (no leading dash, one @)";; esac
  jumpopt="-J $RR_JUMP"
  echo "reaching the server through the jump host $RR_JUMP (it only forwards the connection; the login is end to end with your key)"
fi
SSHO="-F /dev/null -i $key -o IdentitiesOnly=yes -o UserKnownHostsFile=$kh -o StrictHostKeyChecking=yes -o ConnectTimeout=10 -o ForwardAgent=no -o ClearAllForwardings=yes $jumpopt"
STAGE="make remote scratch"
rd="$(ssh $SSHO "root@$ip" 'mktemp -d /root/zmsg-run.XXXXXX')"
case "$rd" in /root/zmsg-run.*) ;; *) fail "unexpected remote scratch path";; esac
STAGE="copy"
if ! scp -q $SSHO "$work/step.sh" "root@$ip:$rd/step.sh"; then fail "scp failed; nothing was run"; fi
STAGE="run on the server"
# The script, its exit code and the removal of its folder happen in ONE ssh session (step 3c removes the key this session used).
# The exit code is echoed as a marker so a dropped connection cannot pass as a success.
ssh -t $SSHO "root@$ip" "cd $rd && env$envs sh ./step.sh; rc=\$?; cd /; rm -rf $rd; echo ZMSG_RC=\$rc; exit \$rc" | tee "$work/out"
STAGE="check the outcome"
if ! grep -q '^ZMSG_RC=' "$work/out"; then fail "the connection ended without the script's exit marker; the server state is unknown, read it back before continuing"; fi
rc="$(grep '^ZMSG_RC=' "$work/out" | tail -n 1 | cut -d= -f2 | tr -d '\r')"
DONE=1
if ! grep -q '^RESULT:' "$work/out"; then
  DONE=0
  fail "the script on the server exited $rc and printed no RESULT line"
fi
if [ "$rc" != 0 ]; then
  echo "(the script on the server exited $rc; the RESULT line above is the server script's and says why)"
  exit "$rc"
fi
echo "(the RESULT line above is the server script's)"
ZMSG_PACKET_EOF
cat > "$d/bk1-server-install.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step BK1. Runs on: the server, as root, started by remote-run.sh over the TAILNET (after the CD packet's CD1; before or after the cutover).
# What it does: installs the server side of the encrypted off-host backup (SOW-26 section 7, council D-7):
#   the nightly job (zmsg-backup-run, as the service user) and its systemd timer (03:17 UTC), writing ONLY into /srv/zmsg/backup-staging;
#   /etc/zmsg/backup.recipient = the operator's age PUBLIC key (the private key is never on this server);
#   the user zmsg-pull and ITS OWN key, forced to the pull gate (restrict, from= matormini's tailnet address, command=gate): the gate can
#   only print the newest backup's name and hash, the job status, and stream one already-encrypted backup file. No shell, logged.
# It extends sshd's "AllowUsers root zmsg-deploy@<matormini ip>" to also list zmsg-pull@<the same address> (each non-root user may log in from matormini's address only; IPv6 is deliberately not allowed: every client here forces ssh -4) and undoes the ssh change if sshd -t / sshd -T disagree.
# It does NOT run a backup (the store may not be here yet; BK2 does), and it installs no package: `age` must already be installed
# (the script stops and says so). Safe to run twice.
# Needs: EXPECT_HOST, EXPECT_FROM (matormini's tailnet IPv4), EXPECT_FP (the backup-pull key's fingerprint). You paste the pull PUBLIC
# key line and the age recipient PUBLIC key line when asked.
STEP="bk1"; STAGE="start"; DONE=0; REASON="not finished"; tmpd=""
on_exit() { rc=$?; set +e; stty echo 2>/dev/null < /dev/tty; rm -rf "${tmpd:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; from="${EXPECT_FROM:-}"; fpwant="${EXPECT_FP:-}"
for v in want from fpwant; do eval "val=\$$v"; if [ -z "$val" ]; then fail "$v is not set (see the README for this block's settings)"; fi; done
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$from" | grep -Eq '^100[.]([6-9][0-9]|1[01][0-9]|12[0-7])[.][0-9]{1,3}[.][0-9]{1,3}$'; then fail "EXPECT_FROM must be a tailnet address (100.64.0.0/10)"; fi
command -v flock >/dev/null 2>&1 @OR@ fail "flock (util-linux) is missing; the backup job needs it"
if ! command -v age >/dev/null 2>&1; then fail "age is not installed on this server; install the pinned package first: apt-get install age=1.2.1-1build1 (Ubuntu 26.04 resolute arm64; the .deb sha256 is 51b8f2008cb57eddd57ce8038dbdd9409ea9b6ee08459d35c3752e8c87dca7cd, size 1724588)"; fi
agever="$(dpkg-query -W -f='${Version}' age 2>/dev/null @OR@ true)"
if [ "$agever" != "1.2.1-1build1" ]; then fail "the age package is '$agever', the Architect pinned 1.2.1-1build1 from the Ubuntu 26.04 archive"; fi
# the pinned VERSION is not the pinned BYTES: the binary on PATH must be the package's own file and dpkg must find it unchanged
[ "$(command -v age)" = /usr/bin/age ] @OR@ fail "age on PATH is $(command -v age), not the package's /usr/bin/age"
if [ -n "$(dpkg --verify age 2>&1)" ]; then fail "dpkg --verify age reports a change to the installed package files: $(dpkg --verify age 2>&1 | head -n 3)"; fi
for f in /srv/zmsg/releases/current/zmsg-manifest; do if [ ! -x "$f" ]; then fail "$f is missing: the first release (CD3) must be live"; fi; done
if ! id zmsg >/dev/null 2>&1 @OR@ [ ! -f /etc/ssh/sshd_config.d/10-zmsg-deploy.conf ]; then fail "the CD packet's CD1 has not been run"; fi
echo "host: $(hostname)   user: root   age: $(age --version 2>&1 | head -n 1)"
tmpd=$(mktemp -d)
chmod 700 "$tmpd"

STAGE="the two public keys"
printf "Paste the BACKUP-PULL public key (one line: ssh-ed25519 AAAA... comment) and press Enter: "
read -r pullpub < /dev/tty
printf "Paste the age RECIPIENT public key (one line: age1...) and press Enter: "
read -r recip < /dev/tty
printf '%s\n' "$pullpub" > "$tmpd/k"
if ! grep -Eq '^ssh-ed25519 [A-Za-z0-9+/]+=*( [A-Za-z0-9._@-]*)?$' "$tmpd/k"; then fail "the pull key is not a single ssh-ed25519 public key line"; fi
got="$(ssh-keygen -lf "$tmpd/k" | head -n 1 | cut -d' ' -f2)"
if [ "$got" != "$fpwant" ]; then fail "the pull key has fingerprint $got, expected $fpwant; nothing was installed"; fi
if ! printf '%s' "$recip" | grep -Eq '^age1[a-z0-9]{58}$'; then fail "that is not an age public key (age1 followed by 58 characters)"; fi

STAGE="users and folders"
if ! id zmsg-pull >/dev/null 2>&1; then useradd --system --create-home --home-dir /home/zmsg-pull --shell /bin/sh zmsg-pull; fi
usermod -L zmsg-pull
install -d -m 2750 -o zmsg -g zmsg-pull /srv/zmsg/backup-staging
install -d -m 0755 -o root -g root /etc/zmsg
install -d -m 0755 -o root -g root /usr/local/libexec

STAGE="the job, the gate and the units"
cat > "$tmpd/run" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-backup-run: the server's nightly backup of the Messenger store (sow: ZEO-RT-SOW-707, SOW-26 section 7, council D-7).
# Runs as the service user (zmsg) from zmsg-backup.service/.timer. It READS the store and writes ONLY into the staging folder.
#   1. a SNAPSHOT: org is copied to a private work folder (each file is replaced atomically by the single writer, so each copied file is whole), the
#      manifest (count and hash) is made FROM THAT COPY, and the tar is made from the copy: the archive therefore always equals its own manifest;
#   2. a tar of the copy + that manifest + the receipts chain, logs and attention folder + their sha256 list, gzipped;
#   3. encrypted with age to the PUBLIC recipient in /etc/zmsg/backup.recipient (the private key is never on this server);
#   4. the encrypted file is written under a .part name, hashed, and only then given its final name, with a .sha256, a LATEST pointer and
#      status.json (the health readback reads it);
#   5. retention: the newest 14 files and the newest 8 Sunday files are kept; older ones are removed (only files named by this script).
# It never touches the receipts chain except to read and copy it, and never writes outside the staging folder.
# The snapshot is NOT a point-in-time view: files are copied one after another over a minute or so, so mail that arrives meanwhile may be in some
# files and not in others (a message record without its post, for example). The restore test proves the archive equals ITS OWN manifest; it does
# not prove cross-file consistency with the live store at one instant.
# --- PATHS (begin) ---
PATH=/usr/sbin:/usr/bin:/sbin:/bin; export PATH
STORE=/srv/zmsg/store
STAGING=/srv/zmsg/backup-staging
RECIPIENT=/etc/zmsg/backup.recipient
LOCKFILE=/run/zmsg-backup/lock
FLOCK="flock -n"
MANIFEST_TOOL=/srv/zmsg/releases/current/zmsg-manifest
KEEP_DAILY=14
KEEP_WEEKLY=8
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
set -u
umask 027
ts="$(date -u +%Y%m%dT%H%M%SZ)"
w=""
jesc() { printf '%s' "$1" | tr -c '[:print:]' '?' | sed 's/\\/\\\\/g; s/"/\\"/g' | cut -c1-300; }
status() { # $1 result $2 reason
  printf '{"schema":"zeomessenger.backup-status/v1","time":"%s","result":"%s","reason":"%s","name":"%s","bytes":%s,"sha256":"%s","store_files":%s,"manifest_hash":"%s"}\n' "$ts" "$1" "$(jesc "$2")" "${name:-}" "${bytes:-0}" "${sum:-}" "${nfiles:-0}" "${mhash:-}" > "$STAGING/status.json.new" && mv -f "$STAGING/status.json.new" "$STAGING/status.json"
}
fail() { echo "zmsg-backup-run: $1" >&2; status FAILED "$1"; exit 1; }
cleanup() { rc=$?; rm -rf "${w:-/nonexistent}"; exit $rc; }
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
[ -d "$STAGING" ] @OR@ { echo "zmsg-backup-run: no staging folder $STAGING" >&2; exit 1; }
# one run at a time: flock on a file in /run/zmsg-backup (the unit has RuntimeDirectory=zmsg-backup, so the service user can create it even under
# ProtectSystem=strict). The kernel drops the lock when the process dies: no stale lock to take over. If the lock FILE cannot even be opened the
# job says so in status.json (a FAILED the alarm sees) instead of silently never backing up.
name=""; bytes=0; sum=""; nfiles=0; mhash=""
( exec 9>"$LOCKFILE" ) 2>/dev/null @OR@ fail "could not open the lock file $LOCKFILE (is the unit's RuntimeDirectory=zmsg-backup there?)"
exec 9>"$LOCKFILE"
$FLOCK 9 @OR@ { echo "zmsg-backup-run: another run is in progress" >&2; exit 3; }
# leftovers of a killed run
rm -rf "$STAGING"/.work.* 2>/dev/null
[ -d "$STORE/org" ] @OR@ fail "no store at $STORE/org"
[ -x "$MANIFEST_TOOL" ] @OR@ fail "no zmsg-manifest at $MANIFEST_TOOL"
[ -s "$RECIPIENT" ] @OR@ fail "no recipient file $RECIPIENT (the operator sets the age PUBLIC key there)"
recip="$(head -n 1 "$RECIPIENT")"
case "$recip" in age1[a-z0-9]*) ;; *) fail "the recipient file does not hold an age public key (age1...)";; esac
case "$recip" in *[!a-z0-9]*) fail "the recipient has characters that do not belong in an age public key";; esac
w="$(mktemp -d "$STAGING/.work.XXXXXX")" @OR@ fail "mktemp failed"
[ -d "$w" ] @OR@ fail "no work folder"
mkdir "$w/tree" "$w/tree/extras" @OR@ fail "could not make the work tree"
cp -Rp "$STORE/org" "$w/tree/org" @OR@ fail "could not copy the store (snapshot)"
# the lock folders are not mail and are excluded from the manifest and the archive: take them out of the copy now, not only at tar time
find "$w/tree/org" -maxdepth 1 \( -name '*-locks' -o -name principal.lock \) -exec rm -rf {} + 2>/dev/null
"$MANIFEST_TOOL" create "$w/tree/org" --out "$w/MANIFEST" > "$w/man.out" 2>&1 @OR@ fail "zmsg-manifest create failed: $(head -c 200 "$w/man.out")"
nfiles="$(sed -n 's/^# files //p' "$w/MANIFEST" | head -n 1)"
mhash="$(sed -n 's/.* sha256 \([0-9a-f]\{64\}\) .*/\1/p' "$w/man.out" | head -n 1)"
case "$mhash" in "") fail "could not read the manifest hash from zmsg-manifest's output";; esac
cp "$w/MANIFEST" "$w/tree/MANIFEST" @OR@ fail "could not place the manifest"
for f in zmsg-cli-receipts.jsonl zmsgd-receipts.jsonl zmail-calls.tsv zmsgd-requests.tsv; do
  if [ -f "$STORE/$f" ]; then cp -p "$STORE/$f" "$w/tree/extras/$f"; fi
done
if [ -f /etc/zmsgd/nodes.json ]; then cp -p /etc/zmsgd/nodes.json "$w/tree/extras/zmsgd-nodes.json" 2>/dev/null @OR@ true; fi
if [ -d "$STORE/attention" ]; then cp -Rp "$STORE/attention" "$w/tree/extras/attention"; fi
( cd "$w/tree/extras" && for f in *; do
    [ -e "$f" ] @OR@ continue
    if [ -d "$f" ]; then ( cd "$f" && find . -type f -print0 | sort -z | xargs -0 sha256sum | sed "s#  \\./#  $f/#" ); else sha256sum "$f"; fi
  done ) > "$w/tree/extras.sha256"
name="zmsg-$ts.tar.gz.age"
[ ! -e "$STAGING/$name" ] @OR@ fail "an archive named $name exists already (two runs in one second); nothing was overwritten"
# excluded exactly as zmsg-manifest excludes: every top-level name ending in -locks, and principal.lock
excl=""
for d in $(ls "$w/tree/org" | grep -- '-locks$'); do excl="$excl --exclude org/$d"; done
tar -cf "$w/tree.tar" -C "$w/tree" $excl --exclude principal.lock org MANIFEST extras extras.sha256 @OR@ fail "tar failed"
gzip -9 < "$w/tree.tar" > "$w/tree.tar.gz" @OR@ fail "gzip failed"
rm -f "$w/tree.tar"
age -r "$recip" -o "$w/out.age" < "$w/tree.tar.gz" @OR@ fail "age failed"
rm -f "$w/tree.tar.gz"
[ -s "$w/out.age" ] @OR@ fail "the encrypted file is empty"
bytes="$(wc -c < "$w/out.age" | tr -d ' ')"
sum="$(sha256sum "$w/out.age" | cut -c1-64)"
mv "$w/out.age" "$STAGING/$name.part" @OR@ fail "could not place the encrypted file"
mv "$STAGING/$name.part" "$STAGING/$name"
# Mail is never removed (nothing is deleted by age), so a store with FEWER files than the last good run is not a quiet day: it is a lost or
# truncated store. The archive is kept as evidence, but the run is reported FAILED, the remembered count does not move down, and NEITHER its .sha256
# NOR LATEST is written, so the pull and the vault never take it for the newest good archive.
lastf="$STAGING/last-store-files"; prev=""
[ -s "$lastf" ] && prev="$(head -n 1 "$lastf")"
case "$prev" in ""|*[!0-9]*) prev="";; esac
if [ -n "$prev" ] && [ "$nfiles" -lt "$prev" ]; then
  echo "zmsg-backup-run: the store has $nfiles files, the last good run had $prev" >&2
  status FAILED "the store has $nfiles files; the last good run had $prev. Mail is never removed: look before trusting this archive ($name)"
  exit 1
fi
printf '%s\n' "$nfiles" > "$lastf.new" && mv -f "$lastf.new" "$lastf"
printf '%s  %s\n' "$sum" "$name" > "$STAGING/$name.sha256"
printf '%s  %s\n' "$sum" "$name" > "$STAGING/LATEST.new" && mv -f "$STAGING/LATEST.new" "$STAGING/LATEST"
status OK ""
# retention: only files named zmsg-<ts>.tar.gz.age
list="$(ls "$STAGING" 2>/dev/null | grep -E '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' | sort -r)"
keep=""; n=0; wk=0
for f in $list; do
  n=$((n + 1))
  if [ "$n" -le "$KEEP_DAILY" ]; then keep="$keep $f"; continue; fi
  d="$(printf '%s' "$f" | cut -c6-13)"
  dow="$(date -u -d "$(printf '%s' "$d" | sed 's/\(....\)\(..\)\(..\)/\1-\2-\3/')" +%u 2>/dev/null)"
  if [ "$dow" = 7 ] && [ "$wk" -lt "$KEEP_WEEKLY" ]; then keep="$keep $f"; wk=$((wk + 1)); fi
done
for f in $list; do
  case " $keep " in *" $f "*) ;; *) rm -f "$STAGING/$f" "$STAGING/$f.sha256";; esac
done
echo "zmsg-backup-run: OK $name $bytes bytes sha256 $sum store_files $nfiles"
ZMSG_PACKET_EOF
cat > "$tmpd/gate" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-pull-gate: the ONLY thing the backup-pull key can run (council D-7). authorized_keys: restrict,from="<matormini tailnet ip>",command=this.
# Runs as the user zmsg-pull, who can read the staging folder and nothing else. Verbs, no shell, no free text:
#   latest         print "<sha256>  <name>" of the newest encrypted backup
#   status         print status.json (the last run's result)
#   get NAME       stream exactly that already-encrypted file (NAME must be zmsg-<UTC>.tar.gz.age and exist as a regular file)
# It reads; it cannot write anything, and what it streams is ciphertext only the operator's private key can open.
# --- PATHS (begin) ---
PATH=/usr/sbin:/usr/bin:/sbin:/bin; export PATH
STAGING=/srv/zmsg/backup-staging
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
set -u
cmd="${SSH_ORIGINAL_COMMAND:-}"
log() { logger -t zmsg-pull-gate "from=${SSH_CLIENT%% *} cmd=[$cmd] $1" 2>/dev/null; }
bad() { log "REFUSED: $1"; echo "refused: $1" >&2; exit 2; }
case "$cmd" in
  "") bad "no command";;
  *[!A-Za-z0-9\ .-]*) bad "a character that is not allowed";;
esac
verb="${cmd%% *}"; arg=""
if [ "$cmd" != "$verb" ]; then arg="${cmd#* }"; fi
case "$verb" in
  latest)
    [ -z "$arg" ] @OR@ bad "latest takes no argument"
    [ -s "$STAGING/LATEST" ] @OR@ bad "no backup yet"
    cat "$STAGING/LATEST"; log ok; exit 0;;
  status)
    [ -z "$arg" ] @OR@ bad "status takes no argument"
    [ -s "$STAGING/status.json" ] @OR@ bad "no status yet"
    cat "$STAGING/status.json"; log ok; exit 0;;
  get)
    if ! printf '%s' "$arg" | grep -Eq '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$'; then bad "get needs a name like zmsg-20261017T031700Z.tar.gz.age"; fi
    # the file is identified (device:inode) BEFORE and AFTER one open and must be a regular, non-link file both times, with the same identity: a path swapped
    # to another file or a link around the open is refused, and what is streamed is the descriptor that was opened, not a second open of the path
    f="$STAGING/$arg"
    ident() { stat -c %d:%i -- "$1" 2>/dev/null @OR@ stat -f %d:%i "$1" 2>/dev/null; }
    [ -f "$f" ] && [ ! -L "$f" ] @OR@ bad "no such backup"
    before="$(ident "$f")"
    ( : < "$f" ) 2>/dev/null @OR@ bad "no such backup"   # probed in a subshell: a failing exec redirection would end this shell silently
    exec 3< "$f"
    after="$(ident "$f")"
    [ -f "$f" ] && [ ! -L "$f" ] && [ -n "$before" ] && [ "$before" = "$after" ] @OR@ bad "no such backup"
    log "streaming $arg"
    cat <&3; exit $?;;
  *) bad "the only verbs are latest, status and get NAME";;
esac
ZMSG_PACKET_EOF
if [ "$(sha256sum "$tmpd/run" | cut -d' ' -f1)" != "70eca692eca1a38461cdaa39dc769f464b37b20e4097467fa10936a113d08c08" ]; then fail "the backup job text was damaged in the paste"; fi
if [ "$(sha256sum "$tmpd/gate" | cut -d' ' -f1)" != "97fbef5cd4a5d5e383ea4b359a86ca3ec3ff63f1c856b5ca8b99771bc15e573f" ]; then fail "the pull gate text was damaged in the paste"; fi
install -m 0755 -o root -g root "$tmpd/run" /usr/local/libexec/zmsg-backup-run
install -m 0755 -o root -g root "$tmpd/gate" /usr/local/libexec/zmsg-pull-gate
printf '%s\n' "$recip" > "$tmpd/recipient"
install -m 0644 -o root -g root "$tmpd/recipient" /etc/zmsg/backup.recipient
cat > /etc/systemd/system/zmsg-backup.service <<'UNIT'
[Unit]
Description=Zeo Messenger encrypted backup (snapshot, age, staging)
After=zmsgd.service

[Service]
Type=oneshot
User=zmsg
Group=zmsg-pull
RuntimeDirectory=zmsg-backup
ExecStart=/usr/local/libexec/zmsg-backup-run
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
NoNewPrivileges=true
ReadWritePaths=/srv/zmsg/backup-staging
ReadOnlyPaths=/srv/zmsg/store /srv/zmsg/releases /etc/zmsg /etc/zmsgd
MemoryMax=768M
CPUQuota=60%
TimeoutStartSec=3600
UNIT
cat > /etc/systemd/system/zmsg-backup.timer <<'UNIT'
[Unit]
Description=Nightly Zeo Messenger backup

[Timer]
OnCalendar=*-*-* 03:17:00 UTC
Persistent=true
RandomizedDelaySec=0

[Install]
WantedBy=timers.target
UNIT
chmod 0644 /etc/systemd/system/zmsg-backup.service /etc/systemd/system/zmsg-backup.timer
systemctl daemon-reload
if ! systemd-analyze verify /etc/systemd/system/zmsg-backup.service /etc/systemd/system/zmsg-backup.timer; then fail "systemd-analyze verify rejects the units (printed above); nothing was enabled"; fi
systemctl enable --now zmsg-backup.timer

STAGE="the pull key and its ssh scope"
kf=/etc/ssh/authorized_keys/zmsg-pull
printf 'restrict,from="%s",command="/usr/local/libexec/zmsg-pull-gate" %s\n' "$from" "$(printf '%s' "$pullpub" | cut -d' ' -f1,2)" > "$tmpd/ak"
install -m 0644 -o root -g root "$tmpd/ak" "$kf"
dropin=/etc/ssh/sshd_config.d/11-zmsg-pull.conf
rootd=/etc/ssh/sshd_config.d/00-zeo-root.conf
cp -p "$rootd" "$tmpd/root.before"
cat > "$tmpd/sshd.conf" <<'SSHD'
# the backup-pull user only; "Match all" ends the block so nothing after it is scoped to this user
Match User zmsg-pull
    AuthorizedKeysFile /etc/ssh/authorized_keys/%u
    PasswordAuthentication no
    AllowTcpForwarding no
    X11Forwarding no
    PermitTTY no
Match all
SSHD
install -m 0644 -o root -g root "$tmpd/sshd.conf" "$dropin"
if grep -q "^AllowUsers root zmsg-deploy@$from zmsg-pull@$from\$" "$tmpd/root.before"; then cp "$tmpd/root.before" "$tmpd/root.after"
else sed "s/^AllowUsers root zmsg-deploy@$from\$/AllowUsers root zmsg-deploy@$from zmsg-pull@$from/" "$tmpd/root.before" > "$tmpd/root.after"; fi
if ! grep -q "^AllowUsers root zmsg-deploy@$from zmsg-pull@$from\$" "$tmpd/root.after"; then rm -f "$dropin"; fail "$rootd has no 'AllowUsers root zmsg-deploy@$from' line to extend (is the CD packet's CD1 current, and is EXPECT_FROM the same address?); nothing changed"; fi
install -m 0644 -o root -g root "$tmpd/root.after" "$rootd"
undo_ssh() { rm -f "$dropin"; install -m 0644 -o root -g root "$tmpd/root.before" "$rootd"; }
if ! sshd -t; then undo_ssh; fail "sshd -t rejects the configuration; the ssh change was undone"; fi
if ! pull="$(sshd -T -C user=zmsg-pull,host=localhost,addr=127.0.0.1)"; then undo_ssh; fail "sshd -T failed for zmsg-pull; undone"; fi
if ! rootc="$(sshd -T -C user=root,host=localhost,addr=127.0.0.1)"; then undo_ssh; fail "sshd -T failed for root; undone"; fi
case "$pull" in *"authorizedkeysfile /etc/ssh/authorized_keys/%u"*) ;; *) undo_ssh; fail "sshd does not use the pull key file for zmsg-pull; undone";; esac
for want_line in "passwordauthentication no" "allowtcpforwarding no" "permittty no"; do
  if ! printf '%s\n' "$pull" | grep -q -x "$want_line"; then undo_ssh; fail "zmsg-pull lacks '$want_line'; undone"; fi
done
if [ "$(printf '%s\n' "$rootc" | grep -c '^allowusers ')" != 3 ] @OR@ ! printf '%s\n' "$rootc" | grep -q -x "allowusers root" @OR@ ! printf '%s\n' "$rootc" | grep -q -x "allowusers zmsg-deploy@$from" @OR@ ! printf '%s\n' "$rootc" | grep -q -x "allowusers zmsg-pull@$from"; then undo_ssh; fail "sshd must list exactly root, zmsg-deploy@$from and zmsg-pull@$from in AllowUsers; undone"; fi
case "$rootc" in *"authorizedkeysfile /etc/ssh/authorized_keys/%u"*) undo_ssh; fail "the pull scope leaked onto root; undone";; esac
if systemctl cat ssh.service >/dev/null 2>&1; then sshunit=ssh; else sshunit=sshd; fi
systemctl reload "$sshunit"

STAGE="readback"
echo "--- readback ---"
ls -ld /srv/zmsg/backup-staging /etc/zmsg/backup.recipient /usr/local/libexec/zmsg-backup-run /usr/local/libexec/zmsg-pull-gate
echo "recipient sha256: $(sha256sum /etc/zmsg/backup.recipient | cut -d' ' -f1)   (compare with the Architect's value)"
cut -c1-150 "$kf"
systemctl list-timers zmsg-backup.timer --no-pager | head -n 3
if su -s /bin/sh -c "touch /srv/zmsg/backup-staging/.probe" zmsg-pull >/dev/null 2>&1; then rm -f /srv/zmsg/backup-staging/.probe; fail "zmsg-pull can WRITE the staging folder; it must only read"; fi
if su -s /bin/sh -c "ls /srv/zmsg/store" zmsg-pull >/dev/null 2>&1; then fail "zmsg-pull can read the store; it must not"; fi
st="$(su -s /bin/sh -c 'SSH_ORIGINAL_COMMAND=latest /usr/local/libexec/zmsg-pull-gate' zmsg-pull 2>&1 @OR@ true)"
echo "gate latest as zmsg-pull: $st"
DONE=1
echo "RESULT: PASS backup installed: nightly timer 03:17 UTC, recipient set (the private key is not here), pull key $fpwant forced to the read-only gate from $from"
ZMSG_OUTER_EOF
for n in remote-run.sh bk1-server-install.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-run.sh")" = "e053007c17c5bf8fd3a2baf3babc7235256abfa47e53b09aff701362be62f32e  -" ] && [ "$(shasum -a 256 < "$d/bk1-server-install.sh")" = "7f0233ee064d64fecd91d4891d4611eccb1626b5cae396326e2dade1632f80c0  -" ]; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/bk1-server-install.sh" 7f0233ee064d64fecd91d4891d4611eccb1626b5cae396326e2dade1632f80c0 EXPECT_HOST=zeo-internal-production-03 EXPECT_FROM=MATORMINI_TAILNET_IP EXPECT_FP=PULL_KEY_FINGERPRINT
else
  echo "RESULT: FAIL bk1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK1b. Pin the server's host key for the puller (matormini)

**Where:** matormini, Terminal, `sudo`. **What it does:** pins the server's ssh host key for the puller exactly as CD1b did for the deployer: it writes the key only if its fingerprint equals `EXPECTED_HOSTKEY_FP`.

```
d=$(mktemp -d)
cat > "$d/bk1b-hostkey.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step BK1b. Runs on: matormini, in the operator's Terminal:  sudo sh bk1b-hostkey.sh DEPLOY_HOST EXPECTED_HOSTKEY_FP
# What it does: pins the server's ssh host key for the backup puller user. It asks the server for its ed25519 host key over the tailnet, compares
# the fingerprint with the one YOU read from your own iMac (ssh-keygen -lf "$RR_KH"), and only if they are identical writes the key to
# _zs-zmsg-puller's known_hosts (0600). A mismatch writes nothing.
STEP="bk1b"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "$#" != 2 ]; then fail "usage: sudo sh bk1b-hostkey.sh DEPLOY_HOST EXPECTED_HOSTKEY_FP"; fi
host="$1"; want="$2"
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) fail "DEPLOY_HOST has characters that do not belong in a host name";; esac
case "$want" in SHA256:*) ;; *) fail "EXPECTED_HOSTKEY_FP must look like SHA256:...";; esac
dir=/private/var/db/zeo-service-users/_zs-zmsg-puller
if [ ! -d "$dir" ]; then fail "$dir is missing: run step BK0 first"; fi
w="$(mktemp -d)"
STAGE="ask the server"
ssh-keyscan -T 10 -t ed25519 "$host" > "$w/kh" 2>/dev/null </dev/null @OR@ true
if [ "$(grep -c . "$w/kh")" != 1 ]; then fail "the server did not give exactly one ed25519 host key"; fi
got="$(ssh-keygen -lf "$w/kh" | awk '{print $2}')"
echo "the server's host key: $got   you expect: $want"
if [ "$got" != "$want" ]; then fail "the fingerprints differ; nothing was written. Do NOT continue: either the wrong server answers or you read the wrong value"; fi
install -m 0600 -o _zs-zmsg-puller "$w/kh" "$dir/known_hosts"
DONE=1
echo "RESULT: PASS the host key $got is pinned for _zs-zmsg-puller in $dir/known_hosts"
ZMSG_PACKET_EOF
for n in bk1b-hostkey.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/bk1b-hostkey.sh")" = "107f55b49d4917610c807cf5abe307902f6be3150929be0ee3cd6754b7936aeb  -" ]; then
  sudo sh "$d/bk1b-hostkey.sh" TAILNET_NAME EXPECTED_HOSTKEY_FP
else
  echo "RESULT: FAIL bk1b: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK2. The first backup now (your iMac, AFTER the cutover)

**Where:** your iMac, through `remote-run.sh`. **After the cutover.** **What it does:** starts the backup service once, waits, prints the job's status and the newest archive, and checks the pull gate shows the same newest backup. Fails if the job failed.

```
d=$(mktemp -d)
cat > "$d/remote-run.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Remote runner. Runs on: matormini (as rodbot, the rehearsal) or on the operator's Mac (RR_KEY set to his admin key).
# What it does: copies one pinned script to the server, runs it there as root over ssh (checking the server's pinned
# host key first), then removes the copy. The script prints its own RESULT line; if none comes back, this prints one.
# Usage: sh remote-run.sh IP LOCAL_SCRIPT EXPECTED_SHA256 [NAME=VALUE ...]
STEP="remote-run"; STAGE="start"; DONE=0; REASON="not finished"; work=""
on_exit() { rc=$?; set +e; rm -rf "${work:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
if [ "$(uname -s)" != Darwin ]; then fail "this block is for a Mac"; fi
if [ "$#" -lt 3 ]; then fail "usage: sh remote-run.sh IP LOCAL_SCRIPT EXPECTED_SHA256 [NAME=VALUE ...]"; fi
ip="$1"; script="$2"; want="$3"; shift 3
STAGE="checks"
case "$ip" in *[!0-9.]*|"") fail "IP must be an address";; esac
if [ ! -f "$script" ]; then fail "no such script: $script"; fi
# copy FIRST into a private folder, then hash and send the COPY. This protects against OTHER user accounts only: on matormini every seat
# runs as the same user and could still swap the copy, so matormini is for the REHEARSAL only; production runs on the operator's own Mac.
work="$(mktemp -d)"
chmod 700 "$work"
cp "$script" "$work/step.sh"
have="$(shasum -a 256 "$work/step.sh" | cut -d' ' -f1)"
if [ "$have" != "$want" ]; then fail "the script's sha256 is $have, expected $want; nothing was sent"; fi
envs=""
for kv in "$@"; do
  case "$kv" in
    EXPECT_HOST=*|EXPECT_IP=*|EXPECT_FP=*|EXPECT_FROM=*|EXPECT_FROM6=*|EXPECT_ADMIN_FP=*|EXPECT_OLD_FP=*|EXPECT_OLD_FROM=*|EXPECT_MODE=*|EXPECT_WIN_START=*|EXPECT_WIN_END=*|EXPECT_CREATED=*|EXPECT_ADMIN_FROM=*|EXPECT_OLD_COUNT=*|EXPECT_REVIEWED_SHA=*|EXPECT_PIN_VERSION=*|EXPECT_PIN_SHA=*|EXPECT_TS_IP=*|EXPECT_VERSION=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_IP, EXPECT_FP, EXPECT_FROM, EXPECT_FROM6, EXPECT_ADMIN_FP, EXPECT_OLD_FP, EXPECT_OLD_FROM, EXPECT_MODE, EXPECT_WIN_START, EXPECT_WIN_END, EXPECT_CREATED, EXPECT_ADMIN_FROM, EXPECT_OLD_COUNT, EXPECT_REVIEWED_SHA, EXPECT_PIN_VERSION, EXPECT_PIN_SHA, EXPECT_TS_IP, EXPECT_VERSION may be passed (got ${kv%%=*})";;
  esac
  val="${kv#*=}"
  case "$val" in ""|*[!A-Za-z0-9:+/=._-]*) fail "the value of ${kv%%=*} has characters that are not allowed";; esac
  envs="$envs $kv"
done
key="${RR_KEY:-$HOME/.ssh/id_ed25519_zeoconnect_hetzner}"
kh="${RR_KH:-$HOME/.ssh/known_hosts_zeo_internal}"
if [ ! -f "$key" ]; then fail "the key file $key is missing"; fi
if ! grep -qF "$ip " "$kh" 2>/dev/null; then fail "$ip is not pinned in $kh; run step A for this address first"; fi
echo "host: $(hostname)   user: $(id -un)   target: root@$ip   script sha256: $have"
jumpopt=""
if [ -n "${RR_JUMP:-}" ]; then
  case "$RR_JUMP" in -*|*[!A-Za-z0-9@._-]*|*@*@*) fail "RR_JUMP must look like user@host (no leading dash, one @)";; esac
  jumpopt="-J $RR_JUMP"
  echo "reaching the server through the jump host $RR_JUMP (it only forwards the connection; the login is end to end with your key)"
fi
SSHO="-F /dev/null -i $key -o IdentitiesOnly=yes -o UserKnownHostsFile=$kh -o StrictHostKeyChecking=yes -o ConnectTimeout=10 -o ForwardAgent=no -o ClearAllForwardings=yes $jumpopt"
STAGE="make remote scratch"
rd="$(ssh $SSHO "root@$ip" 'mktemp -d /root/zmsg-run.XXXXXX')"
case "$rd" in /root/zmsg-run.*) ;; *) fail "unexpected remote scratch path";; esac
STAGE="copy"
if ! scp -q $SSHO "$work/step.sh" "root@$ip:$rd/step.sh"; then fail "scp failed; nothing was run"; fi
STAGE="run on the server"
# The script, its exit code and the removal of its folder happen in ONE ssh session (step 3c removes the key this session used).
# The exit code is echoed as a marker so a dropped connection cannot pass as a success.
ssh -t $SSHO "root@$ip" "cd $rd && env$envs sh ./step.sh; rc=\$?; cd /; rm -rf $rd; echo ZMSG_RC=\$rc; exit \$rc" | tee "$work/out"
STAGE="check the outcome"
if ! grep -q '^ZMSG_RC=' "$work/out"; then fail "the connection ended without the script's exit marker; the server state is unknown, read it back before continuing"; fi
rc="$(grep '^ZMSG_RC=' "$work/out" | tail -n 1 | cut -d= -f2 | tr -d '\r')"
DONE=1
if ! grep -q '^RESULT:' "$work/out"; then
  DONE=0
  fail "the script on the server exited $rc and printed no RESULT line"
fi
if [ "$rc" != 0 ]; then
  echo "(the script on the server exited $rc; the RESULT line above is the server script's and says why)"
  exit "$rc"
fi
echo "(the RESULT line above is the server script's)"
ZMSG_PACKET_EOF
cat > "$d/bk2-run-once.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step BK2. Runs on: the server, as root, started by remote-run.sh over the tailnet. AFTER the cutover (the store must be there).
# What it does: runs the backup service once now, waits for it to finish, and shows the result: the status the job wrote, the newest
# archive's name, size and sha256, and that the pull gate can see it. It fails if the job failed. The timer keeps running every night.
# Needs: EXPECT_HOST.
STEP="bk2"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
if [ "$(id -u)" != 0 ]; then fail "run as root"; fi
want="${EXPECT_HOST:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if [ ! -d /srv/zmsg/store/org ]; then fail "no store at /srv/zmsg/store/org: run the cutover first"; fi
STAGE="run the backup"
if ! systemctl start zmsg-backup.service; then journalctl -u zmsg-backup.service -n 20 --no-pager; fail "the backup service failed (its log is above)"; fi
STAGE="read back"
st=/srv/zmsg/backup-staging/status.json
if [ ! -s "$st" ]; then fail "no status.json after the run"; fi
cat "$st"
if ! grep -q '"result":"OK"' "$st"; then fail "status.json does not say OK"; fi
latest="$(cat /srv/zmsg/backup-staging/LATEST)"
echo "latest: $latest"
name="${latest##* }"
ls -l "/srv/zmsg/backup-staging/$name"
got="$(su -s /bin/sh -c 'SSH_ORIGINAL_COMMAND=latest /usr/local/libexec/zmsg-pull-gate' zmsg-pull)"
if [ "$got" != "$latest" ]; then fail "the pull gate does not show the same newest backup"; fi
DONE=1
echo "RESULT: PASS a backup was made and is visible to the pull gate: $latest"
ZMSG_PACKET_EOF
for n in remote-run.sh bk2-run-once.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-run.sh")" = "e053007c17c5bf8fd3a2baf3babc7235256abfa47e53b09aff701362be62f32e  -" ] && [ "$(shasum -a 256 < "$d/bk2-run-once.sh")" = "1af8a2b450dc922deb410f6c7daf0177abce0229b13a1752e560883542e88315  -" ]; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/bk2-run-once.sh" 1af8a2b450dc922deb410f6c7daf0177abce0229b13a1752e560883542e88315 EXPECT_HOST=zeo-internal-production-03
else
  echo "RESULT: FAIL bk2: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK3. The first pull (matormini)

**Where:** matormini, Terminal, `sudo`. **What it does:** as `_zs-zmsg-puller`, asks the server for the newest backup, downloads the encrypted file, checks its sha256 against what the server claimed, and keeps it in `/Users/Shared/zeo-backups/zmsg` (never overwriting, never deleting). Run it again and it says it already has it. `KNOWN_HOSTS` is the file BK1b wrote.

```
d=$(mktemp -d)
cat > "$d/zmsg-backup-pull.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-backup-pull: runs on matormini (as a dedicated service user), pulls the newest ENCRYPTED backup from the server over the tailnet
# with the backup-pull key and keeps it. It never deletes anything (the Architect's rule for backups), verifies the sha256 the server
# claims, and writes a one-line state file. The private age key is not here and not on the server: only the operator holds it.
#   sh zmsg-backup-pull SERVER DEST_DIR KEY KNOWN_HOSTS
set -u
[ "$#" = 4 ] @OR@ { echo "usage: zmsg-backup-pull SERVER DEST_DIR KEY KNOWN_HOSTS" >&2; exit 2; }
host=$1; dest=$2; key=$3; kh=$4
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) echo "zmsg-backup-pull: bad host" >&2; exit 2;; esac
[ -d "$dest" ] && [ -f "$key" ] && [ -s "$kh" ] @OR@ { echo "zmsg-backup-pull: DEST_DIR, KEY and KNOWN_HOSTS must exist" >&2; exit 2; }
SSH="${ZMSG_PULL_SSH:-ssh}"
sshc() { "$SSH" -4 -i "$key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$kh" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-pull@$host" "$@"; }
hash() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -c1-64; else shasum -a 256 "$1" | cut -c1-64; fi; }
state() { printf '%s %s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" > "$dest/PULL-STATE"; }
line="$(sshc latest </dev/null)" @OR@ { state FAILED "could not ask the server for the latest backup"; echo "zmsg-backup-pull: FAILED: latest" >&2; exit 1; }
sum="${line%% *}"; name="${line##* }"
printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$' @OR@ { state FAILED "the server's sha256 is malformed"; echo "zmsg-backup-pull: FAILED: malformed sha256" >&2; exit 1; }
printf '%s' "$name" | grep -Eq '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' @OR@ { state FAILED "the server's file name is malformed"; echo "zmsg-backup-pull: FAILED: malformed name" >&2; exit 1; }
if [ -f "$dest/$name" ] && [ "$(hash "$dest/$name")" = "$sum" ]; then state OK "already have $name"; sshc status </dev/null > "$dest/SERVER-STATUS.new" 2>/dev/null && mv -f "$dest/SERVER-STATUS.new" "$dest/SERVER-STATUS" @OR@ rm -f "$dest/SERVER-STATUS.new"; echo "zmsg-backup-pull: OK already have $name"; exit 0; fi
if [ -e "$dest/$name" ]; then state FAILED "$name exists here with a different hash; not overwritten"; echo "zmsg-backup-pull: FAILED: $name exists with a different hash; not overwritten" >&2; exit 1; fi
sshc "get $name" > "$dest/$name.part" </dev/null @OR@ { rm -f "$dest/$name.part"; state FAILED "download of $name failed"; echo "zmsg-backup-pull: FAILED: download" >&2; exit 1; }
if [ "$(hash "$dest/$name.part")" != "$sum" ]; then rm -f "$dest/$name.part"; state FAILED "$name arrived with a hash different from the server's claim"; echo "zmsg-backup-pull: FAILED: hash mismatch" >&2; exit 1; fi
mv "$dest/$name.part" "$dest/$name"
printf '%s  %s\n' "$sum" "$name" >> "$dest/SHA256SUMS"
state OK "pulled $name"
# the SERVER's own account of its last run, for the alarm (a stale lock or a failing job must not stay green)
sshc status </dev/null > "$dest/SERVER-STATUS.new" 2>/dev/null && mv -f "$dest/SERVER-STATUS.new" "$dest/SERVER-STATUS" @OR@ rm -f "$dest/SERVER-STATUS.new"
echo "zmsg-backup-pull: OK pulled $name sha256 $sum"
ZMSG_PACKET_EOF
for n in zmsg-backup-pull; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/zmsg-backup-pull")" = "98043f8f4f2bac1929e3309e9e0387b452dbf4385184e3b7bdc707b18fe29331  -" ]; then
  chmod 755 "$d" && chmod 644 "$d/zmsg-backup-pull" && sudo -u _zs-zmsg-puller sh "$d/zmsg-backup-pull" TAILNET_NAME /Users/Shared/zeo-backups/zmsg /private/var/db/zeo-service-users/_zs-zmsg-puller/backup-pull-key /private/var/db/zeo-service-users/_zs-zmsg-puller/known_hosts
else
  echo "RESULT: FAIL bk3: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK3b. Schedule the pull (matormini)

**Where:** matormini, Terminal, `sudo`. **What it does:** makes the pull automatic. It installs `zmsg-backup-pull` (hash-checked, embedded) where only root can change it, and a LaunchDaemon (`ac.zeo.zmsg-backup-pull`) that runs it as `_zs-zmsg-puller` every day at 05:30 local time (the server's job runs at 03:17 UTC, so the new archive is there). It runs the job once now and requires the pull state to say OK. **Needs:** BK0, BK1b and a first pull by hand (BK3) that said OK. **Replace** `TAILNET_NAME`. **Rollback:** `sudo launchctl bootout system/ac.zeo.zmsg-backup-pull && sudo rm /Library/LaunchDaemons/ac.zeo.zmsg-backup-pull.plist`.

```
d=$(mktemp -d)
cat > "$d/bk3b-schedule.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step BK3b. Runs on: matormini, in the operator's Terminal:  sudo sh bk3b-schedule.sh SERVER_NAME
# What it does: makes the pull of the server's nightly encrypted backup AUTOMATIC. It installs zmsg-backup-pull (hash-checked, embedded below) where only root can
# change it, and a LaunchDaemon that runs it as _zs-zmsg-puller every day at 05:30 local time (the server's job runs at 03:17 UTC, so even on British Summer Time, which is UTC+1, the archive has more than an hour to finish). It runs it once now and
# shows the pull state. Before this step the pull was run by hand, and the watch's 36-hour limit would alert unless somebody pulled daily.
# Needs: BK0 (the user, the pull key, the archive folder), BK1b (the server's host key pinned), BK3 (the first pull worked by hand).
STEP="bk3b"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "$(uname -s)" != Darwin ]; then fail "this runs on the Mac mini"; fi
if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
[ "$#" = 1 ] @OR@ fail "usage: sudo sh bk3b-schedule.sh SERVER_NAME"
server="$1"; case "$server" in ""|-*|*[!A-Za-z0-9._-]*) fail "SERVER_NAME has characters that do not belong in a host name";; esac
home=/private/var/db/zeo-service-users/_zs-zmsg-puller; dest=/Users/Shared/zeo-backups/zmsg
libexec=/usr/local/libexec/zmsg-backup; plist=/Library/LaunchDaemons/ac.zeo.zmsg-backup-pull.plist; label=ac.zeo.zmsg-backup-pull
for f in "$home/backup-pull-key" "$home/known_hosts"; do [ -f "$f" ] && [ ! -L "$f" ] @OR@ fail "$f is missing: run BK0 and BK1b first"; done
[ -d "$dest" ] && [ ! -L "$dest" ] @OR@ fail "$dest is missing: run BK0 first"
[ -f "$dest/PULL-STATE" ] @OR@ fail "no first pull yet ($dest/PULL-STATE): run BK3 by hand first and see it say OK"
w="$(mktemp -d)"
STAGE="the program"
cat > "$w/pull" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-backup-pull: runs on matormini (as a dedicated service user), pulls the newest ENCRYPTED backup from the server over the tailnet
# with the backup-pull key and keeps it. It never deletes anything (the Architect's rule for backups), verifies the sha256 the server
# claims, and writes a one-line state file. The private age key is not here and not on the server: only the operator holds it.
#   sh zmsg-backup-pull SERVER DEST_DIR KEY KNOWN_HOSTS
set -u
[ "$#" = 4 ] @OR@ { echo "usage: zmsg-backup-pull SERVER DEST_DIR KEY KNOWN_HOSTS" >&2; exit 2; }
host=$1; dest=$2; key=$3; kh=$4
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) echo "zmsg-backup-pull: bad host" >&2; exit 2;; esac
[ -d "$dest" ] && [ -f "$key" ] && [ -s "$kh" ] @OR@ { echo "zmsg-backup-pull: DEST_DIR, KEY and KNOWN_HOSTS must exist" >&2; exit 2; }
SSH="${ZMSG_PULL_SSH:-ssh}"
sshc() { "$SSH" -4 -i "$key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$kh" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-pull@$host" "$@"; }
hash() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -c1-64; else shasum -a 256 "$1" | cut -c1-64; fi; }
state() { printf '%s %s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" > "$dest/PULL-STATE"; }
line="$(sshc latest </dev/null)" @OR@ { state FAILED "could not ask the server for the latest backup"; echo "zmsg-backup-pull: FAILED: latest" >&2; exit 1; }
sum="${line%% *}"; name="${line##* }"
printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$' @OR@ { state FAILED "the server's sha256 is malformed"; echo "zmsg-backup-pull: FAILED: malformed sha256" >&2; exit 1; }
printf '%s' "$name" | grep -Eq '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' @OR@ { state FAILED "the server's file name is malformed"; echo "zmsg-backup-pull: FAILED: malformed name" >&2; exit 1; }
if [ -f "$dest/$name" ] && [ "$(hash "$dest/$name")" = "$sum" ]; then state OK "already have $name"; sshc status </dev/null > "$dest/SERVER-STATUS.new" 2>/dev/null && mv -f "$dest/SERVER-STATUS.new" "$dest/SERVER-STATUS" @OR@ rm -f "$dest/SERVER-STATUS.new"; echo "zmsg-backup-pull: OK already have $name"; exit 0; fi
if [ -e "$dest/$name" ]; then state FAILED "$name exists here with a different hash; not overwritten"; echo "zmsg-backup-pull: FAILED: $name exists with a different hash; not overwritten" >&2; exit 1; fi
sshc "get $name" > "$dest/$name.part" </dev/null @OR@ { rm -f "$dest/$name.part"; state FAILED "download of $name failed"; echo "zmsg-backup-pull: FAILED: download" >&2; exit 1; }
if [ "$(hash "$dest/$name.part")" != "$sum" ]; then rm -f "$dest/$name.part"; state FAILED "$name arrived with a hash different from the server's claim"; echo "zmsg-backup-pull: FAILED: hash mismatch" >&2; exit 1; fi
mv "$dest/$name.part" "$dest/$name"
printf '%s  %s\n' "$sum" "$name" >> "$dest/SHA256SUMS"
state OK "pulled $name"
# the SERVER's own account of its last run, for the alarm (a stale lock or a failing job must not stay green)
sshc status </dev/null > "$dest/SERVER-STATUS.new" 2>/dev/null && mv -f "$dest/SERVER-STATUS.new" "$dest/SERVER-STATUS" @OR@ rm -f "$dest/SERVER-STATUS.new"
echo "zmsg-backup-pull: OK pulled $name sha256 $sum"
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/pull" | cut -c1-64)" = "98043f8f4f2bac1929e3309e9e0387b452dbf4385184e3b7bdc707b18fe29331" ] @OR@ fail "the zmsg-backup-pull text was damaged in the paste"
mkdir -p "$libexec"; chown root:wheel "$libexec"; chmod 0755 "$libexec"
install -m 0755 -o root -g wheel "$w/pull" "$libexec/zmsg-backup-pull"
[ "$(stat -f %Su "$libexec/zmsg-backup-pull")" = root ] && [ "$(stat -f %Lp "$libexec/zmsg-backup-pull")" = 755 ] @OR@ fail "the installed program does not read back as root-owned 755"
STAGE="the launchd job"
cat > "$w/plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$label</string>
  <key>UserName</key><string>_zs-zmsg-puller</string>
  <key>GroupName</key><string>_zs-zmsg-cd</string>
  <key>ProgramArguments</key><array><string>/bin/sh</string><string>$libexec/zmsg-backup-pull</string><string>$server</string><string>$dest</string><string>$home/backup-pull-key</string><string>$home/known_hosts</string></array>
  <key>StartCalendarInterval</key><dict><key>Hour</key><integer>5</integer><key>Minute</key><integer>30</integer></dict>
  <key>StandardOutPath</key><string>$dest/pull.log</string>
  <key>StandardErrorPath</key><string>$dest/pull.log</string>
</dict>
</plist>
PLIST
plutil -lint "$w/plist" >/dev/null @OR@ fail "the plist is not valid"
install -m 0644 -o root -g wheel "$w/plist" "$plist"
if launchctl print "system/$label" >/dev/null 2>&1; then launchctl bootout "system/$label" @OR@ true; fi
launchctl bootstrap system "$plist" @OR@ fail "launchctl could not load $plist"
STAGE="run it once now"
before="$(cat "$dest/PULL-STATE" 2>/dev/null @OR@ true)"
launchctl kickstart -k "system/$label" @OR@ fail "could not start the job"
i=0; while [ "$i" -lt 60 ]; do sleep 2; now="$(cat "$dest/PULL-STATE" 2>/dev/null @OR@ true)"; [ "$now" != "$before" ] && break; i=$((i+1)); done
echo "pull state now: $(cat "$dest/PULL-STATE" 2>/dev/null @OR@ echo none)"
case "$(awk '{print $2}' "$dest/PULL-STATE" 2>/dev/null)" in OK) ;; *) fail "the scheduled pull did not end OK (see $dest/pull.log)";; esac
DONE=1
echo "RESULT: PASS the pull runs every day at 05:30 as _zs-zmsg-puller ($label); first scheduled run ended OK"
ZMSG_OUTER_EOF
for n in bk3b-schedule.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/bk3b-schedule.sh")" = "8a9f7f0caed0d863fa2b0c4616ae75842d9d6a50cd57d10b7f418092d85bf33d  -" ]; then
  sudo sh "$d/bk3b-schedule.sh" TAILNET_NAME
else
  echo "RESULT: FAIL bk3b: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK4. The tested restore (your iMac, with the private key)

**Where:** your iMac. **The archive's sha256 must come from YOU, never from a seat.** In the Terminal of matormini, as yourself with `sudo` (a seat cannot read this folder): `sudo grep '<the archive's file name>' /Users/Shared/zeo-backups/zmsg/SHA256SUMS` prints the line the puller wrote after checking the file against the server's claim; the first field is `ARCHIVE_SHA`. (Or ask the server over your admin key: `ssh -i $RR_KEY root@SERVER cat /srv/zmsg/backup-staging/LATEST`, which works only for the newest.) Then get the encrypted archive to your Mac: on matormini `sudo cp /Users/Shared/zeo-backups/zmsg/<file> /tmp/ && sudo chown $(id -un) /tmp/<file>`, then on your iMac `scp <you>@mac-mini.tail29b7b0.ts.net:/tmp/<file> .` (it is ciphertext; the copy in /tmp may be replaced by a seat, which is exactly why the test checks the sha256 you took above BEFORE it decrypts anything). Run the block with `ARCHIVE` set to that file and `ARCHIVE_SHA` set to that value. What it does: decrypts with your private key, extracts into a NEW scratch folder, runs `zmsg-manifest verify` against the archive's own manifest (count and hash of every store file) and checks the extras' sha256 list. Prints `RESULT: PASS` or one `RESULT: FAIL` line. Do it once before the cutover (a rehearsal backup), once after, and monthly; delete the plaintext restore folder afterwards.

```
ARCHIVE=PATH_TO_THE_COPIED_ARCHIVE
ARCHIVE_SHA=SHA256_FROM_THE_ARCHIVE_FOLDER
d=$(mktemp -d)
cat > "$d/zmsg-restore-test.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-restore-test: proves a backup can be restored. Runs where the operator's PRIVATE age key is (never on the server).
#   sh zmsg-restore-test ARCHIVE.age AGE_KEY_FILE SCRATCH_DIR ZMSG_MANIFEST EXPECT_SHA256
# EXPECT_SHA256 is the archive's sha256 as the SERVER and the puller recorded it (LATEST on the server, SHA256SUMS in the archive folder): the archive
# is checked against it BEFORE it is decrypted, so a file swapped on the way (age does not authenticate its sender: the recipient key is public)
# cannot pass. Decrypts, extracts into SCRATCH_DIR (must be empty or new), runs zmsg-manifest verify of org against the MANIFEST inside the archive
# (count and hash of every file) and checks the extras' sha256 list. Prints "count N = M", "hash H = K" and one RESULT line.
set -u
STEP="restore-test"; DONE=0
on_exit() { rc=$?; if [ "$DONE" = 0 ]; then echo "RESULT: FAIL $STEP: stopped (exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
bad() { echo "RESULT: FAIL $STEP: $1"; DONE=2; exit 1; }
[ "$#" = 5 ] @OR@ bad "usage: zmsg-restore-test ARCHIVE.age AGE_KEY_FILE SCRATCH_DIR ZMSG_MANIFEST EXPECT_SHA256"
arc=$1; key=$2; scratch=$3; man=$4; want_sha=$5
printf '%s' "$want_sha" | grep -Eq '^[0-9a-f]{64}$' @OR@ bad "EXPECT_SHA256 must be 64 hex"
[ -f "$arc" ] && [ -f "$key" ] @OR@ bad "the archive and the key file must exist"
if command -v sha256sum >/dev/null 2>&1; then got_sha="$(sha256sum "$arc" | cut -c1-64)"; else got_sha="$(shasum -a 256 "$arc" | cut -c1-64)"; fi
[ "$got_sha" = "$want_sha" ] @OR@ bad "the archive has sha256 $got_sha, not the $want_sha the server and the puller recorded: it is not the file that was made; nothing was decrypted"
mkdir -p "$scratch" @OR@ bad "cannot create $scratch"
[ -z "$(ls -A "$scratch" 2>/dev/null)" ] @OR@ bad "$scratch is not empty; use a fresh folder"
age -d -i "$key" "$arc" > "$scratch/.plain.gz" 2>"$scratch/.age.err" @OR@ { rm -rf "$scratch/.plain.gz"; bad "decrypt failed (wrong key or damaged file): $(head -c 150 "$scratch/.age.err")"; }
gzip -dc < "$scratch/.plain.gz" > "$scratch/.plain.tar" @OR@ { rm -f "$scratch/.plain.gz" "$scratch/.plain.tar"; bad "the decrypted data is not a gzip stream"; }
tar -xf "$scratch/.plain.tar" -C "$scratch" @OR@ { rm -f "$scratch/.plain.gz" "$scratch/.plain.tar"; bad "the archive did not extract"; }
rm -f "$scratch/.plain.gz" "$scratch/.plain.tar" "$scratch/.age.err"
for need in org MANIFEST extras extras.sha256; do [ -e "$scratch/$need" ] @OR@ bad "the archive has no $need"; done
out="$("$man" verify "$scratch/MANIFEST" "$scratch/org" 2>&1)"; rc=$?
echo "$out"
[ "$rc" = 0 ] @OR@ bad "zmsg-manifest verify says the restored store differs from its own manifest"
if command -v sha256sum >/dev/null 2>&1; then chk="sha256sum -c"; else chk="shasum -a 256 -c"; fi
( cd "$scratch/extras" && $chk ../extras.sha256 >/dev/null 2>&1 ) @OR@ bad "an extra file differs from the archive's sha256 list"
files="$(sed -n 's/^# files //p' "$scratch/MANIFEST" | head -n 1)"
DONE=1
echo "RESULT: PASS restored $arc into $scratch: $files store files, count and hash equal the archive's own manifest, extras verified"
ZMSG_PACKET_EOF
cat > "$d/zmsg-manifest.raw" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# zmsg-manifest: a READ-ONLY manifest of a mail store, and a check that two stores are the same, file for file.
# It exists for the move of the store to its own host (sow: ZEO-RT-SOW-707): "export, import, count and hash match, then cut over".
#   zmsg-manifest create ROOT [--out FILE] [--include-locks]   write one line per file: sha256, size, path (sorted, C locale)
#   zmsg-manifest verify MANIFEST ROOT [--include-locks]       recompute ROOT and compare with MANIFEST; say count and hash
# It only READS ROOT. It writes nothing under ROOT (a --out inside ROOT is refused) and follows no symlink. The lock
# directories (top-level names ending in -locks) and principal.lock are not mail and are left out unless --include-locks.
# Exit: 0 same / created, 2 usage, 5 the store could not be read completely (a symlink, a special file, an unreadable
# file, a newline in a name) -- it never reports a partial manifest as complete, 8 the two differ.
# Output of verify (fixed words, one per line): "count N = M", "hash H = K", then up to 20 lines "missing|extra|changed PATH".
set -uo pipefail
LC_ALL=C; export LC_ALL

die() { echo "zmsg-manifest: $2" >&2; exit "$1"; }
usage() { die 2 "usage: zmsg-manifest create ROOT [--out FILE] [--include-locks] | verify MANIFEST ROOT [--include-locks]"; }

if command -v sha256sum >/dev/null 2>&1; then SHA=(sha256sum); else SHA=(shasum -a 256); fi
if [ "$(uname -s)" = Darwin ]; then SZ=(stat -f '%z %N'); else SZ=(stat -c '%s %n'); fi

abspath() { (cd "$1" 2>/dev/null && pwd -P); }

# body ROOT INCLUDE_LOCKS OUTFILE: the sorted "sha256  size  path" lines
body() {
  local root=$1 inc=$2 out=$3 tmp odd n
  tmp=$(mktemp -d "${TMPDIR:-/tmp}/zmsg-manifest.XXXXXX") @OR@ die 5 "no scratch space"
  cd "$root" @OR@ die 5 "cannot enter $root"
  # anything that is not a plain file or directory (a symlink, a socket, a fifo, a device) is an error, never skipped
  odd=$(find . ! -type f ! -type d -print 2>/dev/null | head -n 5)
  if [ -n "$odd" ]; then rm -rf "$tmp"; die 5 "not a plain file or directory (first: ${odd%%$'\n'*}); refusing to write a manifest that skips it"; fi
  if [ "$inc" = 1 ]; then
    find . -type f -print0 2>"$tmp/err" | sort -z > "$tmp/list"
  else
    find . \( -path './*-locks' -prune \) -o \( -type f ! -name principal.lock -print0 \) 2>"$tmp/err" | sort -z > "$tmp/list"
  fi
  if [ -s "$tmp/err" ]; then rm -rf "$tmp"; die 5 "find could not read part of $root"; fi
  n=$(tr -cd '\n' < "$tmp/list" | wc -c | tr -d ' ')
  if [ "$n" != 0 ]; then rm -rf "$tmp"; die 5 "a file name contains a newline; refusing"; fi
  : > "$tmp/h"; : > "$tmp/s"
  if [ -s "$tmp/list" ]; then
    xargs -0 "${SHA[@]}" < "$tmp/list" > "$tmp/h" 2>"$tmp/err" @OR@ { rm -rf "$tmp"; die 5 "cannot read every file in $root (a permission or a full disk); no manifest written"; }
    xargs -0 "${SZ[@]}" < "$tmp/list" > "$tmp/s" 2>>"$tmp/err" @OR@ { rm -rf "$tmp"; die 5 "cannot stat every file in $root"; }
  fi
  : > "$out"
  local h s hh pp ss sp
  while IFS= read -r h <&3 && IFS= read -r s <&4; do
    hh=${h%%  *}; pp=${h#*  }; ss=${s%% *}; sp=${s#* }
    if [ "$pp" != "$sp" ]; then rm -rf "$tmp"; die 5 "internal: the hash list and the size list disagree at $pp"; fi
    printf '%s  %s  %s\n' "$hh" "$ss" "${pp#./}" >> "$out"
  done 3< "$tmp/h" 4< "$tmp/s"
  rm -rf "$tmp"
}

digest() { "${SHA[@]}" < "$1" | cut -d' ' -f1; }
count() { wc -l < "$1" | tr -d ' '; }

cmd=${1:-}; [ -n "$cmd" ] @OR@ usage; shift
case "$cmd" in
  create)
    root=${1:-}; [ -n "$root" ] @OR@ usage; shift
    out=""; inc=0
    while [ $# -gt 0 ]; do case "$1" in
      --out) out=${2:-}; [ -n "$out" ] @OR@ usage; shift 2;;
      --include-locks) inc=1; shift;;
      *) usage;; esac; done
    r=$(abspath "$root") @OR@ die 2 "no such directory: $root"
    if [ -n "$out" ]; then
      od=$(abspath "$(dirname "$out")") @OR@ die 2 "the directory for --out does not exist"
      out="$od/$(basename "$out")"
      case "$od/" in "$r"/*|"$r"/) die 2 "--out is inside the store; this tool never writes under the store";; esac
    fi
    t=$(mktemp "${TMPDIR:-/tmp}/zmsg-manifest-body.XXXXXX") @OR@ die 5 "no scratch space"
    ( body "$r" "$inc" "$t" ) @OR@ { rc=$?; rm -f "$t"; exit "$rc"; }
    n=$(count "$t"); bytes=$(cut -d' ' -f3 "$t" | paste -sd+ - | bc 2>/dev/null); [ -n "$bytes" ] @OR@ bytes=0
    h=$(digest "$t")
    if [ -n "$out" ]; then dest=$out; else dest=/dev/stdout; fi
    { echo "# zmsg-manifest/v1"; cat "$t"; echo "# files $n"; echo "# bytes $bytes"; echo "# manifest-sha256 $h"; } > "$dest" @OR@ { rm -f "$t"; die 5 "cannot write $dest"; }
    rm -f "$t"
    [ -n "$out" ] && echo "manifest: $n files, $bytes bytes, sha256 $h -> $out" >&2
    exit 0;;
  verify)
    man=${1:-}; root=${2:-}; [ -n "$man" ] && [ -n "$root" ] @OR@ usage; shift 2
    inc=0
    while [ $# -gt 0 ]; do case "$1" in --include-locks) inc=1; shift;; *) usage;; esac; done
    [ -r "$man" ] @OR@ die 2 "cannot read the manifest $man"
    r=$(abspath "$root") @OR@ die 2 "no such directory: $root"
    want=$(mktemp "${TMPDIR:-/tmp}/zmsg-manifest-want.XXXXXX") @OR@ die 5 "no scratch space"
    have=$(mktemp "${TMPDIR:-/tmp}/zmsg-manifest-have.XXXXXX") @OR@ die 5 "no scratch space"
    grep -v '^#' "$man" > "$want"
    declared=$(sed -n 's/^# manifest-sha256 //p' "$man")
    if [ "$(digest "$want")" != "$declared" ]; then rm -f "$want" "$have"; die 5 "the manifest file itself is damaged (its own hash does not match)"; fi
    ( body "$r" "$inc" "$have" ) @OR@ { rc=$?; rm -f "$want" "$have"; exit "$rc"; }
    wn=$(count "$want"); hn=$(count "$have"); wh=$(digest "$want"); hh=$(digest "$have")
    echo "count $wn = $hn"
    echo "hash $wh = $hh"
    if [ "$wh" = "$hh" ]; then rm -f "$want" "$have"; echo "RESULT: SAME"; exit 0; fi
    # which paths differ: compare path columns, then the hash for common paths
    cut -d" " -f5- "$want" | sort > "$want.p"; cut -d" " -f5- "$have" | sort > "$have.p"
    { comm -23 "$want.p" "$have.p" | sed 's/^/missing /'; comm -13 "$want.p" "$have.p" | sed 's/^/extra /'; } | head -n 20
    comm -12 "$want.p" "$have.p" > "$want.c"
    while IFS= read -r p; do
      a=$(grep -F -- "  $p" "$want" | head -n 1 | cut -d' ' -f1); b=$(grep -F -- "  $p" "$have" | head -n 1 | cut -d' ' -f1)
      [ "$a" = "$b" ] @OR@ echo "changed $p"
    done < "$want.c" | head -n 20
    rm -f "$want" "$have" "$want.p" "$have.p" "$want.c"
    echo "RESULT: DIFFERENT"; exit 8;;
  *) usage;;
esac
ZMSG_PACKET_EOF
for n in zmsg-restore-test zmsg-manifest; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/zmsg-restore-test")" = "3031b7126446b53e1aae4242797c270441eb823da6f7999116e9ec2d0c6912f7  -" ] && [ "$(shasum -a 256 < "$d/zmsg-manifest")" = "ecd70bfe6e02aaee010ead0d4a00ab5b60047769997dc87a66fff6369303a014  -" ]; then
  chmod +x "$d/zmsg-manifest" && sh "$d/zmsg-restore-test" "$ARCHIVE" "$HOME/.zeo-backup/zmsg-backup.key" "$(mktemp -d)/restore" "$d/zmsg-manifest" "$ARCHIVE_SHA"
else
  echo "RESULT: FAIL bk4: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK5. The vault receiver (ENG-UK)

**Where:** ENG-UK-0006, Terminal, `sudo`. **What it does** (the operator ruled the second weekly copy goes to `/Volumes/ZeoWork02` on ENG-UK): makes ENG-UK ready to RECEIVE, and nothing else. A dedicated hidden user `_zs-zmsg-vault` (uid 458, no login, home under `/private/var/db/zeo-service-users`); the folder `/Volumes/ZeoWork02/zmsg-vault` owned by it, mode 700; the receiver `zmsg-vault-recv` (hash-checked, embedded) installed root-owned; ONE authorized key `restrict,from="<matormini's tailnet IP>",command="...zmsg-vault-recv"` with the public key BK0 printed; an sshd drop-in (`/etc/ssh/sshd_config.d/200-zmsg-vault.conf`, ended with `Match all`) giving that user key authentication only, no tty, no forwarding, and forcing the receiver. It checks BEFORE changing anything: the volume is really mounted at `/Volumes/ZeoWork02` (an unmounted one is just a folder on the boot disk), ownership is enabled on it, Remote Login is already on (**it will not turn Remote Login on for you; that is your decision on your machine**), and sshd includes `sshd_config.d`. If `sshd -t` rejects the drop-in it removes it again. It ends with a STATUS call as the vault user and prints **ENG-UK's ssh host key fingerprint, which BK5b needs**.

**Replace** `MATORMINI_TAILNET_IP` (100.x.y.z) and `PUBLIC_KEY_LINE` (the whole `ssh-ed25519 AAAA... zmsg-vault-send` line BK0 printed, in quotes). **The receiver's rules:** it takes one command on stdin, either `STATUS` or `PUT <name> <bytes> <sha256>` followed by the bytes; the name must be `zmsg-<UTC>.tar.gz.age`; it refuses an existing name with different bytes, a byte count over 8 GiB, a volume whose own share (used / (used + available)) would pass 85% after the file, a short or damaged stream; it never deletes; it writes `SHA256SUMS` and `VAULT-STATE` beside the files. **Rollback:** remove `/etc/ssh/sshd_config.d/200-zmsg-vault.conf` and the user (`sudo dscl . -delete /Users/_zs-zmsg-vault`); the copies in the vault folder stay.

```
d=$(mktemp -d)
cat > "$d/bk5-vault-receiver.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step BK5. Runs on: ENG-UK-0006, in the operator's Terminal:  sudo sh bk5-vault-receiver.sh MATORMINI_TAILNET_IP "PUBLIC_KEY_LINE"
# The operator's ruling (2026-10-17): the second weekly copy of the Messenger server backups goes to /Volumes/ZeoWork02 on ENG-UK, a different machine
# from the first copy on the Mac mini. This step makes ENG-UK ready to RECEIVE it, and nothing else:
#   - a dedicated hidden user _zs-zmsg-vault (uid 458, no login shell, home under /private/var/db/zeo-service-users), the folder
#     /Volumes/ZeoWork02/zmsg-vault owned by it (mode 700), on the volume that is really mounted there (an unmounted ZeoWork02 is a folder on the boot disk);
#   - zmsg-vault-recv (hash-checked, embedded below) installed root-owned; the ONLY thing the vault key can run;
#   - one authorized key: restrict,from="MATORMINI_TAILNET_IP",command="...zmsg-vault-recv" followed by the public key matormini printed in BK0;
#   - an sshd drop-in that gives that user no shell, no tty, no forwarding, key authentication only.
# It does NOT turn Remote Login on or change any other user's access: if Remote Login is off it stops and tells you (your decision on your machine).
# Needs: the volume /Volumes/ZeoWork02 mounted, APFS with ownership enabled; Remote Login on. Prints ENG-UK's ssh host key fingerprint for BK5b.
STEP="bk5"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "$(uname -s)" != Darwin ]; then fail "this runs on ENG-UK (macOS)"; fi
if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-eng-uk-0006}" ]; then fail "this machine is $(hostname -s), not ENG-UK-0006"; fi
[ "$#" = 2 ] @OR@ fail "usage: sudo sh bk5-vault-receiver.sh MATORMINI_TAILNET_IP \"ssh-ed25519 AAAA... comment\""
ip="$1"; pub="$2"
printf '%s' "$ip" | grep -Eq '^100\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$' @OR@ fail "MATORMINI_TAILNET_IP must be a tailnet IPv4 address (100.x.y.z)"
printf '%s' "$pub" | grep -Eq '^ssh-ed25519 [A-Za-z0-9+/]+=* [A-Za-z0-9._@-]*$' @OR@ fail "the public key must be one ssh-ed25519 line (type, key, comment), nothing else"
VOL="${EXPECT_VOLUME:-/Volumes/ZeoWork02}"
[ -d "$VOL" ] && [ ! -L "$VOL" ] @OR@ fail "$VOL is missing or a link"
[ "$(df -P "$VOL" | awk 'NR==2 {print $NF}')" = "$VOL" ] @OR@ fail "$VOL is not a mounted volume (the drive is not attached): nothing was changed"
diskutil info "$VOL" 2>/dev/null | grep -qi 'Owners:[[:space:]]*Enabled' @OR@ fail "ownership is not enabled on $VOL (Get Info -> Ignore ownership must be OFF): the vault's mode 700 would mean nothing"
case "$(systemsetup -getremotelogin 2>/dev/null)" in
  *[Oo]n) ;;
  *) # systemsetup needs Full Disk Access on recent macOS and can say Off when it is On: a TCP connection to the local sshd settles it
     if nc -z -w 3 127.0.0.1 22 >/dev/null 2>&1; then echo "note: systemsetup did not say On (it can misreport without Full Disk Access) but sshd answers on port 22 here: going on"
     else fail "Remote Login is off. Turn it on yourself (System Settings -> General -> Sharing -> Remote Login) and run this again; this script does not change it"; fi;;
esac
grep -Eq '^[[:space:]]*Include[[:space:]]+/etc/ssh/sshd_config.d/' /etc/ssh/sshd_config @OR@ fail "/etc/ssh/sshd_config does not Include /etc/ssh/sshd_config.d/*: the drop-in would be ignored"
base=/private/var/db/zeo-service-users; user=_zs-zmsg-vault; uid=458; libexec=/usr/local/libexec/zmsg-vault
STAGE="the user"
if dscl . -read "/Users/$user" UniqueID >/dev/null 2>&1; then
  got="$(dscl . -read "/Users/$user" UniqueID | awk '{print $2}')"; [ "$got" = "$uid" ] @OR@ fail "$user exists with uid $got, not $uid; nothing changed"
else
  if dscl . -list /Users UniqueID | awk -v u="$uid" '$2 == u { found = 1 } END { exit found ? 0 : 1 }'; then fail "uid $uid is already used by another user; nothing changed"; fi
  if dscl . -list /Groups PrimaryGroupID | awk -v u="$uid" '$2 == u { found = 1 } END { exit found ? 0 : 1 }'; then fail "gid $uid is already used by another group; nothing changed"; fi
  dscl . -create "/Groups/$user"; dscl . -create "/Groups/$user" PrimaryGroupID "$uid"; dscl . -create "/Groups/$user" RealName "$user"
  dscl . -create "/Users/$user"; dscl . -create "/Users/$user" UniqueID "$uid"; dscl . -create "/Users/$user" PrimaryGroupID "$uid"
  dscl . -create "/Users/$user" UserShell /bin/sh; dscl . -create "/Users/$user" RealName "$user"
  dscl . -create "/Users/$user" NFSHomeDirectory "$base/$user"; dscl . -create "/Users/$user" IsHidden 1
  echo "created $user (uid $uid)"
fi
mkdir -p "$base/$user/.ssh"; chown "$uid:$uid" "$base/$user" ; chmod 0700 "$base/$user"
# macOS limits ssh to the members of com.apple.access_ssh when that group exists
if dscl . -read /Groups/com.apple.access_ssh >/dev/null 2>&1; then dseditgroup -o edit -a "$user" -t user com.apple.access_ssh @OR@ fail "could not add $user to com.apple.access_ssh"; fi
STAGE="the program"
w="$(mktemp -d)"
cat > "$w/recv" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-vault-recv: the ONLY thing the vault key can run on ENG-UK (sow: ZEO-RT-SOW-707, the operator's ruling of 2026-10-17: the second weekly
# copy of the Messenger backups goes to /Volumes/ZeoWork02 on ENG-UK-0006). authorized_keys: restrict,from="<matormini tailnet ip>",command=this.
# Runs as the dedicated user _zs-zmsg-vault. The command comes on stdin, one line, no shell, no free text:
#   PUT <name> <bytes> <sha256>     then exactly <bytes> bytes of an ALREADY-ENCRYPTED archive (age; this side never sees plaintext or a key)
#   STATUS                          prints "<used percent> <number of archives> <newest name>"
# PUT stores the file ONLY if: the name is zmsg-<UTC>.tar.gz.age; the vault folder is a real folder owned by this user on a MOUNTED volume (not the
# boot disk: an unmounted /Volumes/ZeoWork02 is just a folder on the boot volume, so the folder must be on the volume mounted at VOLUME); the name does not exist (a different hash is refused, never
# overwritten); the volume would stay at or below MAX_PERCENT used AFTER the file; and the bytes that arrived hash to the sha256 the sender gave
# (the sender also compares what this side reports). It NEVER deletes anything. It writes SHA256SUMS and VAULT-STATE next to the files.
# Exits: 0 stored (or already held, same hash); 2 refused (usage); 3 exists with a different hash; 4 would pass MAX_PERCENT; 5 bytes damaged;
# 6 the vault folder is not safe.
# --- PATHS (begin) ---
PATH=/usr/sbin:/usr/bin:/sbin:/bin; export PATH
VOLUME=/Volumes/ZeoWork02
VAULT=/Volumes/ZeoWork02/zmsg-vault
MAX_PERCENT=85
MAX_BYTES=8589934592
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
set -u
umask 077
log() { logger -t zmsg-vault-recv "from=${SSH_CLIENT%% *} $1" 2>/dev/null; }
bad() { log "REFUSED: $1"; echo "refused: $1" >&2; exit "${2:-2}"; }
hash() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -c1-64; else shasum -a 256 "$1" | cut -c1-64; fi; }
IFS= read -r line @OR@ bad "no command"
case "$line" in *[!A-Za-z0-9\ .-]*) bad "a character that is not allowed";; esac
set -- $line
verb="${1:-}"
# the vault folder must be safe before anything is read or written
[ -d "$VAULT" ] && [ ! -L "$VAULT" ] @OR@ bad "the vault folder $VAULT is missing or a link" 6
[ "$(stat -f %u "$VAULT" 2>/dev/null @OR@ stat -c %u "$VAULT")" = "$(id -u)" ] @OR@ bad "the vault folder is not owned by $(id -un)" 6
# an unmounted /Volumes/ZeoWork02 is just a folder on the boot volume: the folder must live on the volume mounted AT $VOLUME
[ "$(df -P "$VAULT" | awk 'NR==2 {print $NF}')" = "$VOLUME" ] @OR@ bad "the vault folder is not on the volume mounted at $VOLUME (is it mounted?)" 6
# APFS: "1024-blocks" is the CONTAINER, "Used" is this volume only; used/(used+avail) is the share of what this volume can still have (what Capacity reports)
used() { df -k "$VAULT" | awk 'NR==2 {if ($3+$4 > 0) print int($3*100/($3+$4)); else print 100}'; }
case "$verb" in
  STATUS)
    [ "$#" = 1 ] @OR@ bad "STATUS takes no argument"
    n=$(ls "$VAULT" | grep -Ec '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' @OR@ true)
    newest=$(ls "$VAULT" | grep -E '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' | sort | tail -n 1)
    echo "$(used) $n ${newest:-none}"; exit 0;;
  PUT)
    [ "$#" = 4 ] @OR@ bad "PUT needs a name, a byte count and a sha256"
    name=$2; size=$3; sum=$4
    printf '%s' "$name" | grep -Eq '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' @OR@ bad "the name must look like zmsg-20261017T031700Z.tar.gz.age"
    printf '%s' "$size" | grep -Eq '^[1-9][0-9]{0,12}$' @OR@ bad "the byte count must be a positive number"
    [ "$size" -le "$MAX_BYTES" ] @OR@ bad "$size bytes is more than the $MAX_BYTES this vault accepts"
    printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$' @OR@ bad "the sha256 must be 64 lowercase hex characters"
    if [ -e "$VAULT/$name" ] @OR@ [ -L "$VAULT/$name" ]; then
      [ -f "$VAULT/$name" ] && [ ! -L "$VAULT/$name" ] && [ "$(hash "$VAULT/$name")" = "$sum" ] && { echo "OK $name $sum $size (already held)"; log "already held $name"; exit 0; }
      bad "$name exists here with a different hash; never overwritten" 3
    fi
    # the floor: the volume must stay at or below MAX_PERCENT used AFTER this file
    usedk=$(df -k "$VAULT" | awk 'NR==2 {print $3}'); availk=$(df -k "$VAULT" | awk 'NR==2 {print $4}')
    tot=$(( usedk + availk ))
    [ "$tot" -gt 0 ] 2>/dev/null @OR@ bad "cannot read the volume's size" 6
    proj=$(( (usedk + (size + 1023) / 1024) * 100 / tot ))
    [ "$proj" -le "$MAX_PERCENT" ] @OR@ bad "the volume would be $proj% used after this file; the maximum is $MAX_PERCENT%" 4
    # an upload that was killed leaves an .in-* file nobody else creates: older than a day is removed (archives are never touched)
    find "$VAULT" -maxdepth 1 -name '.in-*' -type f -mtime +1 -exec rm -f {} + 2>/dev/null
    part="$VAULT/.in-$$"; trap 'rm -f "$part"' EXIT
    head -c "$size" > "$part"
    got=$(wc -c < "$part" | tr -d ' ')
    [ "$got" = "$size" ] @OR@ { log "REFUSED: $name arrived as $got bytes, not $size"; echo "refused: $name arrived as $got bytes, not $size" >&2; exit 5; }
    [ "$(hash "$part")" = "$sum" ] @OR@ { log "REFUSED: $name hash mismatch"; echo "refused: the bytes of $name do not hash to the sha256 given" >&2; exit 5; }
    # no-clobber: ln fails if the name appeared meanwhile (two uploads of one name), where mv would silently replace it
    ln "$part" "$VAULT/$name" 2>/dev/null @OR@ { log "REFUSED: $name appeared while it was being received"; echo "refused: $name appeared while it was being received; not replaced" >&2; exit 3; }
    rm -f "$part"; trap - EXIT
    printf '%s  %s\n' "$sum" "$name" >> "$VAULT/SHA256SUMS"
    printf '%s OK stored %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$name" > "$VAULT/VAULT-STATE"
    log "stored $name $size $sum"
    echo "OK $name $sum $size"; exit 0;;
  *) bad "the only verbs are PUT and STATUS";;
esac
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/recv" | cut -c1-64)" = "9382c12399f4a0002abce46688e06ea282772415118c972464d836159050b49f" ] @OR@ fail "the zmsg-vault-recv text was damaged in the paste"
mkdir -p "$libexec"; chown root:wheel "$libexec"; chmod 0755 "$libexec"
sed "s|^VOLUME=.*|VOLUME=$VOL|; s|^VAULT=.*|VAULT=$VOL/zmsg-vault|" "$w/recv" > "$w/recv.set"
[ "$VOL" = /Volumes/ZeoWork02 ] && cp "$w/recv" "$w/recv.set"
install -m 0755 -o root -g wheel "$w/recv.set" "$libexec/zmsg-vault-recv"
STAGE="the vault folder"
vault="$VOL/zmsg-vault"
if [ -L "$vault" ]; then fail "$vault is a link; refused"; fi
if [ -e "$vault" ]; then
  [ -d "$vault" ] @OR@ fail "$vault exists and is not a folder"
  if [ "$(stat -f %Su "$vault")" != "$user" ] && [ -n "$(ls -A "$vault")" ]; then fail "$vault already exists, is not owned by $user and is not empty: someone else made it; look before going on (nothing was changed there)"; fi
else
  mkdir "$vault"
fi
[ ! -L "$vault" ] @OR@ fail "$vault became a link; refused"
chown -h "$uid:$uid" "$vault"; chmod -h 0700 "$vault"
chmod -N "$vault" 2>/dev/null @OR@ true   # a pre-existing folder may carry ACL entries; mode 700 alone would not remove them
# the volume root decides who could rename the vault folder aside (the receiver would then refuse, fail-closed, and the 9-day alarm would fire)
if [ "$(stat -f %Su "$VOL")" != root ]; then echo "NOTE: $VOL is owned by $(stat -f %Su "$VOL") (an external disk usually is): that user can rename $vault aside. The receiver then refuses (not owned by $user) and the vault check alerts after 9 days, but it is not prevented. Make the volume root root-owned if you want it prevented."; fi
case "$(stat -f %Lp "$VOL")" in *[2367][0-7]|*[0-7][2367]) echo "NOTE: $VOL is writable by users other than root/its owner (mode $(stat -f %Lp "$VOL")): any such ENG-UK user could rename $vault aside. The receiver refuses then (not owned by $user) and the vault check alerts after 9 days, but it is not prevented. Tighten the volume root if you want it prevented.";; esac
[ "$(stat -f %Su "$vault")" = "$user" ] && [ "$(stat -f %Lp "$vault")" = 700 ] @OR@ fail "$vault does not read back as owned by $user, mode 700"
STAGE="the key"
printf 'restrict,from="%s",command="%s/zmsg-vault-recv" %s\n' "$ip" "$libexec" "$pub" > "$w/ak"
install -m 0644 -o root -g wheel "$w/ak" "$base/$user/.ssh/authorized_keys"; chown root:wheel "$base/$user/.ssh"; chmod 0755 "$base/$user/.ssh"
cat > "$w/sshd.conf" <<CONF
# written by BK5: the vault user may only run zmsg-vault-recv, with its key, from matormini
Match User $user
  AuthenticationMethods publickey
  PasswordAuthentication no
  KbdInteractiveAuthentication no
  PermitTTY no
  AllowTcpForwarding no
  AllowAgentForwarding no
  X11Forwarding no
  PermitTunnel no
  PermitUserRC no
  ForceCommand $libexec/zmsg-vault-recv
# end of the vault user's block: nothing after this file is read under it
Match all
CONF
mkdir -p /etc/ssh/sshd_config.d
install -m 0644 -o root -g wheel "$w/sshd.conf" /etc/ssh/sshd_config.d/200-zmsg-vault.conf
sshd -t @OR@ { rm -f /etc/ssh/sshd_config.d/200-zmsg-vault.conf; fail "sshd rejects its configuration with the drop-in; the drop-in was removed again"; }
STAGE="read back"
got="$(printf 'STATUS\n' | sudo -u "$user" "$libexec/zmsg-vault-recv")" @OR@ fail "the receiver does not answer as $user: $got"
echo "the receiver answers STATUS as $user: $got (used percent, archives, newest)"
fp="$(ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub | awk '{print $2}')"
DONE=1
echo "RESULT: PASS ENG-UK receives into $vault (owner $user, 700) from $ip only. Give BK5b this host key fingerprint: $fp"
ZMSG_OUTER_EOF
for n in bk5-vault-receiver.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/bk5-vault-receiver.sh")" = "d8c6c5c3fe6c01dc1014048691b5b247b15de2311608d28c95f78f22b2425e44  -" ]; then
  sudo sh "$d/bk5-vault-receiver.sh" MATORMINI_TAILNET_IP "PUBLIC_KEY_LINE"
else
  echo "RESULT: FAIL bk5: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK5b. The weekly send (matormini)

**Where:** matormini, Terminal, `sudo`. **What it does:** (1) asks ENG-UK for its ed25519 host key over the tailnet and compares the fingerprint with the one **BK5 printed on ENG-UK's own screen**; only an identical one is written to `vault_known_hosts` of `_zs-zmsg-puller` (a mismatch writes nothing); (2) installs `zmsg-vault-send` (hash-checked, embedded) root-owned and a LaunchDaemon `ac.zeo.zmsg-vault-send` that runs it as `_zs-zmsg-puller` every **Sunday at 07:00** local time with the vault key; (3) runs it once now: it sends the newest archive that the pull verified (listed in `SHA256SUMS` with a hash that still matches), the vault recomputes the hash and says it, matormini compares and only then records the send; (4) adds `vault` to the watch's `CHECKS` when the watch is installed, so a vault that stops receiving alerts within 9 days. **Needs:** BK0 (the vault key), BK3b (the pull state OK), BK5 done. **Replace** `ENGUK_NAME` (its tailnet name) and `ENGUK_HOSTKEY_FP`. **Rollback:** `sudo launchctl bootout system/ac.zeo.zmsg-vault-send && sudo rm /Library/LaunchDaemons/ac.zeo.zmsg-vault-send.plist`.

```
d=$(mktemp -d)
cat > "$d/bk5b-vault-sender.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step BK5b. Runs on: matormini, in the operator's Terminal:  sudo sh bk5b-vault-sender.sh ENGUK_NAME EXPECTED_HOSTKEY_FP
# What it does: connects matormini's weekly send to the vault on ENG-UK. (1) It asks ENG-UK for its ed25519 host key over the tailnet, compares the fingerprint with
# the one BK5 printed on ENG-UK's own screen, and only if they are identical writes it to the vault_known_hosts of _zs-zmsg-puller (a mismatch writes nothing).
# (2) It installs zmsg-vault-send (hash-checked, embedded below) root-owned, and a LaunchDaemon that runs it as _zs-zmsg-puller every Sunday at 07:00 local
# time with the vault key made in BK0. (3) It runs it once now and shows the state. The vault key can only run zmsg-vault-recv there (BK5).
# It also adds "vault" to the watch's CHECKS (when the watch is installed) so a vault that stops receiving alerts within 9 days.
# Needs: BK0 (the vault key), BK3b (the pull runs and its state is OK), BK5 done on ENG-UK.
STEP="bk5b"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "$(uname -s)" != Darwin ]; then fail "this runs on the Mac mini"; fi
if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
[ "$#" = 2 ] @OR@ fail "usage: sudo sh bk5b-vault-sender.sh ENGUK_NAME EXPECTED_HOSTKEY_FP"
host="$1"; want="$2"
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) fail "ENGUK_NAME has characters that do not belong in a host name";; esac
case "$want" in SHA256:*) ;; *) fail "EXPECTED_HOSTKEY_FP must look like SHA256:... (BK5 printed it on ENG-UK)";; esac
home=/private/var/db/zeo-service-users/_zs-zmsg-puller; dest=/Users/Shared/zeo-backups/zmsg
libexec=/usr/local/libexec/zmsg-backup; plist=/Library/LaunchDaemons/ac.zeo.zmsg-vault-send.plist; label=ac.zeo.zmsg-vault-send
[ -f "$home/vault-key" ] && [ ! -L "$home/vault-key" ] @OR@ fail "$home/vault-key is missing: run BK0 again (it makes the vault key)"
[ -d "$dest" ] && [ ! -L "$dest" ] @OR@ fail "$dest is missing: run BK0 first"
case "$(awk '{print $2}' "$dest/PULL-STATE" 2>/dev/null)" in OK) ;; *) fail "the last pull is not OK ($dest/PULL-STATE): run BK3b and see it say OK first";; esac
w="$(mktemp -d)"
STAGE="ask ENG-UK"
ssh-keyscan -T 10 -t ed25519 "$host" > "$w/kh" 2>/dev/null </dev/null @OR@ true
[ "$(grep -c . "$w/kh")" = 1 ] @OR@ fail "ENG-UK did not give exactly one ed25519 host key (is Remote Login on, and BK5 done?)"
got="$(ssh-keygen -lf "$w/kh" | awk '{print $2}')"
echo "ENG-UK's host key: $got   you expect: $want"
[ "$got" = "$want" ] @OR@ fail "the fingerprints differ; nothing was written. Do NOT continue: either the wrong machine answers or you read the wrong value"
install -m 0600 -o _zs-zmsg-puller "$w/kh" "$home/vault_known_hosts"
STAGE="the program"
cat > "$w/send" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-vault-send: runs weekly on matormini as the backup-pull service user. Sends the newest VERIFIED encrypted archive in DEST_DIR to the vault on
# ENG-UK (zmsg-vault-recv there) and records the result for the alarm. It never deletes anything, and a send that fails leaves the archive where it is.
#   sh zmsg-vault-send DEST_DIR HOST KEY KNOWN_HOSTS
# "Verified" means: the newest zmsg-<UTC>.tar.gz.age that is listed in DEST_DIR/SHA256SUMS (written only after the pull checked the server's claim)
# AND whose sha256 computed now equals that line, AND the last pull state is not FAILED. The receiver recomputes the hash of what arrived and says
# it; this side compares that to its own and writes VAULT-STATE: "<UTC> OK|FAILED <text>". A file already sent (VAULT-SENT) is not sent twice, but
# the state is refreshed so the alarm sees the job is alive.
set -u
[ "$#" = 4 ] @OR@ { echo "usage: zmsg-vault-send DEST_DIR HOST KEY KNOWN_HOSTS" >&2; exit 2; }
dest=$1; host=$2; key=$3; kh=$4
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) echo "zmsg-vault-send: bad host" >&2; exit 2;; esac
[ -d "$dest" ] && [ -f "$key" ] && [ -s "$kh" ] @OR@ { echo "zmsg-vault-send: DEST_DIR, KEY and KNOWN_HOSTS must exist" >&2; exit 2; }
SSH="${ZMSG_VAULT_SSH:-ssh}"; VUSER="${ZMSG_VAULT_USER:-_zs-zmsg-vault}"
sshc() { "$SSH" -4 -i "$key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$kh" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 -o ServerAliveInterval=30 -o ServerAliveCountMax=6 "$VUSER@$host" "$@"; }
hash() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -c1-64; else shasum -a 256 "$1" | cut -c1-64; fi; }
state() { printf '%s %s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" > "$dest/VAULT-STATE"; }
fail() { state FAILED "$1"; echo "zmsg-vault-send: FAILED: $1" >&2; exit 1; }
case "$(awk '{print $2}' "$dest/PULL-STATE" 2>/dev/null)" in OK) ;; *) fail "the last pull did not end OK, so there is nothing to trust yet";; esac
name="$(ls "$dest" | grep -E '^zmsg-[0-9]{8}T[0-9]{6}Z[.]tar[.]gz[.]age$' | sort | tail -n 1)"
[ -n "$name" ] @OR@ fail "no archive in $dest"
[ -f "$dest/$name" ] && [ ! -L "$dest/$name" ] @OR@ fail "$name is not a regular file"
listed="$(awk -v n="$name" '$2 == n {print $1}' "$dest/SHA256SUMS" 2>/dev/null | tail -n 1)"
printf '%s' "$listed" | grep -Eq '^[0-9a-f]{64}$' @OR@ fail "$name is not listed in SHA256SUMS (the pull never verified it)"
sum="$(hash "$dest/$name")"
[ "$sum" = "$listed" ] @OR@ fail "$name no longer hashes to its SHA256SUMS line; not sent"
if grep -q "^$sum  *$name\$" "$dest/VAULT-SENT" 2>/dev/null; then state OK "nothing new; $name is already in the vault"; echo "zmsg-vault-send: nothing new ($name already sent)"; exit 0; fi
size="$(wc -c < "$dest/$name" | tr -d ' ')"
reply="$( { printf 'PUT %s %s %s\n' "$name" "$size" "$sum"; cat "$dest/$name"; } | sshc 2>/dev/null )" @OR@ fail "the vault refused or could not be reached while sending $name"
case "$reply" in "OK $name $sum $size"*) ;; *) fail "the vault's reply does not match what was sent: $reply";; esac
printf '%s  %s\n' "$sum" "$name" >> "$dest/VAULT-SENT"
state OK "sent $name"
echo "zmsg-vault-send: OK sent $name sha256 $sum ($size bytes); the vault recomputed the same hash"
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/send" | cut -c1-64)" = "a682aa0a63634b6053d8e8d79d89c8f1d600c624139062a270eca048643c91e2" ] @OR@ fail "the zmsg-vault-send text was damaged in the paste"
mkdir -p "$libexec"; chown root:wheel "$libexec"; chmod 0755 "$libexec"
install -m 0755 -o root -g wheel "$w/send" "$libexec/zmsg-vault-send"
STAGE="the launchd job"
cat > "$w/plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$label</string>
  <key>UserName</key><string>_zs-zmsg-puller</string>
  <key>GroupName</key><string>_zs-zmsg-cd</string>
  <key>ProgramArguments</key><array><string>/bin/sh</string><string>$libexec/zmsg-vault-send</string><string>$dest</string><string>$host</string><string>$home/vault-key</string><string>$home/vault_known_hosts</string></array>
  <key>StartCalendarInterval</key><dict><key>Weekday</key><integer>0</integer><key>Hour</key><integer>7</integer><key>Minute</key><integer>0</integer></dict>
  <key>StandardOutPath</key><string>$dest/vault.log</string>
  <key>StandardErrorPath</key><string>$dest/vault.log</string>
</dict>
</plist>
PLIST
plutil -lint "$w/plist" >/dev/null @OR@ fail "the plist is not valid"
install -m 0644 -o root -g wheel "$w/plist" "$plist"
if launchctl print "system/$label" >/dev/null 2>&1; then launchctl bootout "system/$label" @OR@ true; fi
launchctl bootstrap system "$plist" @OR@ fail "launchctl could not load $plist"
STAGE="send the newest archive now"
before="$(cat "$dest/VAULT-STATE" 2>/dev/null @OR@ true)"
launchctl kickstart -k "system/$label" @OR@ fail "could not start the job"
i=0; while [ "$i" -lt 300 ]; do sleep 2; now="$(cat "$dest/VAULT-STATE" 2>/dev/null @OR@ true)"; [ "$now" != "$before" ] && break; i=$((i+1)); done
echo "vault state now: $(cat "$dest/VAULT-STATE" 2>/dev/null @OR@ echo none)"
case "$(awk '{print $2}' "$dest/VAULT-STATE" 2>/dev/null)" in OK) ;; *) fail "the first send did not end OK (see $dest/vault.log)";; esac
STAGE="the alarm"
wc=/usr/local/etc/zmsg-watch.conf
if [ -f "$wc" ] && grep -q '^CHECKS=' "$wc"; then
  if grep '^CHECKS=' "$wc" | grep -q 'vault'; then echo "the watch already checks the vault"
  else sed -i '' 's/^CHECKS=\(.*\)$/CHECKS=\1,vault/' "$wc"; echo "the watch now also checks the vault (VAULT_STATE newer than 9 days): $(grep '^CHECKS=' "$wc")"; fi
else echo "NOTE: no watch config at $wc yet; when WT1 is installed on this Mac, add vault to its CHECKS= line"; fi
DONE=1
echo "RESULT: PASS the newest verified archive is in the ENG-UK vault (the vault recomputed its hash); the weekly send runs on Sundays at 07:00 ($label)"
ZMSG_OUTER_EOF
for n in bk5b-vault-sender.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/bk5b-vault-sender.sh")" = "04845b5e323c177d7bc4f91997d5cb1d2bcb780d8863b820869dcec36d104eee  -" ]; then
  sudo sh "$d/bk5b-vault-sender.sh" ENGUK_NAME ENGUK_HOSTKEY_FP
else
  echo "RESULT: FAIL bk5b: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BK6. The tested restore from the vault copy

**Where:** your iMac or ENG-UK, wherever the age private key is (`~/.zeo-backup/zmsg-backup.key`, BK0b). **What it does:** the same tested restore as BK4, but from the **vault copy** on ENG-UK, so the second copy is proven to restore and not only to exist. **Where the sha256 comes from (never a seat):** on ENG-UK, `sudo grep '<the archive file name>' /Volumes/ZeoWork02/zmsg-vault/SHA256SUMS` (the receiver wrote that line after hashing what arrived); the first field is `ARCHIVE_SHA`. **Cross-check it** against the independent record on matormini: `sudo grep '<the same file name>' /Users/Shared/zeo-backups/zmsg/SHA256SUMS` (written by the puller from the server's own claim, a different machine and a different key than the vault) must give the SAME hash; if they differ, stop. **The truly independent record** is the server's own: with your admin key, `ssh -i $RR_KEY root@SERVER cat /srv/zmsg/backup-staging/<the same file name>.sha256` (written by the nightly job itself, before anything was pulled or sent); that hash must be the same too. Then `sudo cp /Volumes/ZeoWork02/zmsg-vault/<file> ~/ && sudo chown $(id -un) ~/<file>` and run the BK4 block with `ARCHIVE` set to that copy and `ARCHIVE_SHA` to the value (the test checks the sha256 BEFORE it decrypts). A PASS here, once now and monthly, is the evidence that the second copy works. Delete the plaintext restore folder afterwards.


## What is NOT done (honest)

- **The real `age` was never run**: it is not installed on the machine where this was built. The tests use a reversible stand-in with a recipient header, so they prove the PIPELINE (tar, gzip, naming, hashing, staging, retention, the gate, the pull, the restore check, the wrong-key refusal) and NOT the cryptography. The first real BK2 and BK4 are the true test.
- The **monthly restore test** shown in the health readback is not scheduled: BK4 and BK6 are run by you (they need the private key, which must never sit on a machine that runs unattended jobs).
- **Nothing in BK3b, BK5, BK5b has run on a real Mac or ENG-UK**: the tests use stubs for dscl, launchctl, sshd, diskutil, systemsetup, df, ssh-keyscan and install(1) ownership. The receiver and the sender are real code tested over a pipe, and the 85% floor, the mount check and the hash checks are mutation-tested; sshd's behaviour with the drop-in and `restrict,from=,command=` is the part only a real ENG-UK can prove (BK5 ends with a STATUS call as the vault user, and BK5b with a real send).
- The vault does not prune: with no deletion the free-space floor is what stops new copies, and the watch's `vault` check then alerts.
- The snapshot is **not a point-in-time view**: files are copied one after another, so mail that arrives meanwhile may be in some files and not in others. The restore test proves the archive equals ITS OWN manifest, not cross-file consistency with the live store at one instant.
- Nothing has run on Ubuntu 26.04 or with systemd.
- Tests: `tests/backup-server-v1.sh` (41, incl. the snapshot property, a swapped archive and the pid lock; mutations listed in the verdict reply), `tests/bk0-test.sh` (15), `tests/vault-v1.sh` (36, the receiver and the sender over a pipe), `tests/vault-install-test.sh` (33, BK3b/BK5/BK5b), `tests/bk0b-test.sh` (3), `tests/bk1b-test.sh` (4).

## Pinned scripts

`SHA256SUMS` beside this file; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block prints its own expected hashes and refuses to run on a mismatch. The job and the gate are embedded in `bk1-server-install.sh` and also kept as files (`scripts/zmsg-backup-run`, `scripts/zmsg-pull-gate`), the same bytes as `deploy/backup/` in the code repository.
