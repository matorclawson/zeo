# Continuous deploy of the Messenger to zeo-internal-production-03 (CD packet v0.8, DRAFT for the council)

**For:** the operator (beginner) for the few one-time steps; **the Architect and council for the design.** **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 (coordinates ZEO-RT-SOW-707). Replaces K3 and step 4 of packet v0.9.
**Status: DRAFT for the council. v0.2 answers its verdict zc-zmsg-cd-v01-be4d-v1 point by point (see "What changed since v0.1").** Nothing here is to be pasted until the council has approved it and the Architect puts it on the operator's page. It starts AFTER packet v0.9 has run through step R (the server is joined, hardened and V_end/P passed).

## What changed since v0.7 (the council's verdict zc-zmsg-v07-2c4f-v1: one mechanical P2, the same in every packet; the erratum itself CLOSED)

- **The pin check no longer fails open if its own pipe is damaged.** Every block checked its script with `echo "<sha>  $d/NAME" | shasum -a 256 -c -`: if the operator's copy ever deleted that one `|`, the line became an `echo` that always succeeds and the rebuilt script ran UNVERIFIED (several run as root). The check is now **pipe-free and compares exact bytes**: `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]`, so ANY change to the line or to the file refuses. `tests/paste-test.sh` now asserts the check line has no pipe, runs each block under bash, zsh and an INTERACTIVE zsh, and carries its own mutations (a deleted `=` in the check line, a changed digit in a pinned sha256, a damaged marker, a deleted `&&` between two checks, an injected `||`): every one must be refused. It is pure shell and awk now (no python). If the Architect rules that a single `|` is also stripped, the pipes inside the scripts need a marker too; they already fail closed (the rebuilt hash would differ), and the council asked him.
- Code-side P3s from the same verdict, in the release branch (75186aa): the pin file is type-checked before it is read (a FIFO exits 6 instead of hanging every remote-mode call; a link is not followed); the runner clears its scratch variable after the signer removed the folder, so its exit trap never runs `rm -rf` inside a tree the signer owns.

## What changed since v0.6 (the council's ERRATUM to zc-zmsg-v05-1996-v1: the operator's copy strips "||")

- **No "||" in anything you paste.** Your copy deletes "||" (the Architect's rule of 2026-10-16), which silently changes what a script does. Every script is now pasted with its "||" written as the marker `@OR@`, and the block rebuilds the real file with `sed "s/@OR@/$(printf '\174\174')/g"` (the bar is octal 174, so the block itself has no "||") BEFORE the sha256 check; the pin is on the REAL bytes, so a damaged marker or a stripped bar is refused with "does not match its pinned sha256; nothing was run". The scripts themselves are unchanged. `tests/paste-test.sh` asserts, for every fenced block of this README: zero "||", pure ASCII, no carriage return; an A/A test (the copy filter changes nothing, byte for byte); every block rebuilds and passes its own hash under bash AND zsh; and teeth (stripping "||" from the real scripts changes their sha256). Mutations: an injected "||" and a damaged marker both fail it.

## What changed since v0.5 (the council's verdict zc-zmsg-v05-1996-v1: ADEQUATE; P3s)

- **The signer can write the upload to stdout** (`OUT_TAR` = `-`; the `signed:` line goes to stderr). The runner uses it so that root opens its OWN file in its root-only state folder for the result and never reads a path inside a folder the signer owns; the signer removes its own scratch folder (root no longer runs `rm -rf` inside a tree the signer controls). The emergency CD3 signing still writes a file. Tested (`cd-actuator-v1` 46, `cd-runner-v1` 31).

## What changed since v0.4 (the council's verdict zc-zmsg-v04-cde7-v1: ADEQUATE; one P3)

- `chmod` follows a link swapped in between the link check and the chmod: CD0 now uses `chmod -h` on the signing key, the deploy key and the sequence counter (and the same in BK0 and RN1). The scripts embedded in CD1 are unchanged from v0.4.

## What changed since v0.3 (the council's verdict zc-zmsg-v03-7ece-v1: ADEQUATE; its P3s closed in code and here)

- **Signer:** one signing at a time per key (`lockf -k -t 0` on a lock file beside the key, `flock -n` where there is no lockf; busy exits 75 or 1 and signs nothing), so an emergency CD3 signing cannot interleave with the runner's; the sequence counter is `sync`ed to disk before and after the rename. Tested with a real lock holder, a leftover lock file, and a repeated sequence.
- **Root inside service-user homes:** CD0 refuses a key file or the counter that is a symlink and uses `chown -h`; the same in BK0 and RN1 (a service user could otherwise point the path at a file and have root hand it over). A planted symlink test exists for CD0.
- **Still open, stated:** the gate's check-to-use window, `dpkg --verify age` (backup).

## What changed since v0.2 (the council's verdict zc-zmsg-cd-v02-5047-v1)

- **Locks (the two operational P2s):** the helper, the gate and the runner no longer use `mkdir` plus a pid file (a racy takeover, and the gate's and the runner's persisted across a reboot so a reused pid could HOLD or silence the runner). They use `flock -n` on a file in `/run` (helper, and the gate's file in its own folder) and `lockf -t 0` on macOS (runner): the kernel drops the lock with the process, so there is nothing stale and no pid to reuse. Tested with a real holder process, and with a leftover lock FILE that must not block. CD1 now stops if `flock` is missing.
- **ACL fragment:** the stale first note (it said matormini has no ssh path) and the contradictory iMac tests are fixed: the iMac alias has no port-22 test at all (it is both a client and the admin device), and `acl-check.sh` now also refuses a test that accepts and denies the same destination, a stale note, a missing matormini accept, and port 22 opened to a third alias (`tests/acl-test.sh`, 7 cases).
- **Signer:** only the six- and seven-argument forms remain; the monotonic counter must EXIST (CD0 creates it at 0) and the sequence is reserved BEFORE signing, so a crash between signing and recording cannot leave a signed number unrecorded.
- **P3:** the health stability window is 30 seconds (was 5); `.failed-*` and `.withdrawn-*` are pruned (`ls -At`); the rollback's `csha` is validated; the stale README lines (exactly one path, listening) are corrected; CD0 and WT1 compare the host name case-insensitively (`hostname -s` prints `Mac-mini`).

## What changed since v0.1 (the council's verdict zc-zmsg-cd-v01-be4d-v1)

- **P1 closed: the release is validated AFTER it is copied.** The gate refuses a tar with any member that is not a regular file (`tar -tvf` types, not only names) and takes its own session lock. The root helper copies the upload with `cp -RP` (links never followed), removes the upload, and checks ONLY THE COPY (not a link, only regular files, exact names) before anything is chowned, chmoded or read. Tested with a link inside the upload (the target's mode stays untouched) and with `pending` itself a link.
- **P2 closed:** every write that matters is checked (`mktemp`, the floor, the predecessor, `switch_to`); **two fixed sudo entry points** (`zmsg-deploy-root-deploy`, `zmsg-deploy-root-rollback`, each with `""` so no argument is allowed) replace the intent file; **a rollback WITHDRAWS the release it leaves** (no predecessor is kept and the left release is set aside, so a second rollback cannot re-activate it without a new signature); a failed rollback switches back; the failed-release rename is checked; **health is read twice over the pinned TLS thirty seconds apart with the same process** (a binary that dies after two seconds, or a 500, is not healthy); **the three locks are `flock` (the helper and the gate on the server, `lockf` for the runner on macOS): the kernel drops a lock with its process, so a crash or reboot leaves nothing stale and a reused pid cannot hold one**; a refusal's reason goes into the hash-chained log; old releases are pruned (newest 5 plus current plus predecessor).
- **CD3 signs nothing you did not pin:** it needs the tar's sha256, the commit and the version, copies the tar into the signer's own folder first and checks it THERE; the signer also refuses a tar whose `release.json` differs.
- **CD2 no longer makes `zmsg` the Tailscale operator** (that would let the network-facing service user control tailscaled): it proves read-only `tailscale whois` works for the service user and stops otherwise.
- **P3 closed:** AllowUsers binds `zmsg-deploy` to matormini's address (`zmsg-deploy@IP`); readbacks of `fs.protected_hardlinks` and of `lsattr` (append-only log); the gate logs only printable characters; the cd2 header; release retention; CD0 users get a dedicated group (`_zs-zmsg-cd`, gid 459) and a Time Machine exclusion (read back). Not changed: the CD0 keys have no passphrase (an unattended service user; the separate uid and the 0700 home are the control; recorded as a deviation).
- **The backup scripts are no longer in this folder**; they live only in `hosting-packet-backup-v0.2` (canonical).
- **ACL:** the packet now carries the ACL fragment v2 (`acl/`), with a check, that opens port 22 from matormini explicitly. The v0.1 text about a narrower tag was wrong: a Tailscale tag applies to a whole node, so no tag on matormini can exclude the seats; only a separate node would narrow it. The control is the key file's protection plus the server's `from=` and `AllowUsers zmsg-deploy@IP`.
- **The sow line** of my commits is now one id per line.

## What the operator ruled, and what this packet is

The operator does not deploy by hand. Every merge to gold main deploys itself. This packet builds the trust chain that makes that safe, on the council's requirements R1 to R8 (verdict zc-zcops-cd-packet-684a-v1) and zeoconnect-ops' packet v2. After the one-time steps below, **no step is manual**: the runner builds a release from a merged commit, signs it, pushes it; the server verifies the signature itself, switches, reads back and rolls back on failure.

## The trust chain in one picture

```
gold main (merged, council-approved)  -->  RUNNER on matormini (dedicated macOS users, NOT the seats' user 501)
   _zs-zmsg-build   : fetches and compiles the commit (no keys but a read-only git key)
   _zs-zmsg-builder : SIGNS a statement with the release key (can't reach the server)
   _zs-zmsg-deployer: pushes the signed upload over ssh (can't sign)
        |  tailnet only, ssh key forced to ONE program, from matormini's tailnet address only
        v
SERVER zeo-internal-production-03
   zmsg-deploy (no shell use, no write to releases) --runs--> the GATE (receives the upload, nothing else)
        --sudo, exactly two fixed paths (deploy, rollback), no arguments--> the ROOT HELPER:
           verifies the statement with ssh-keygen -Y verify against /etc/zmsg-deploy/allowed_signers (root-owned: the ONLY trust anchor),
           checks service, repo, the sha256 of every artifact, a sequence above the root-held floor,
           WRITES release.json and SHA256SUMS itself, installs under a root-owned folder the service user cannot write,
           switches atomically, restarts, and reads back: active, the RUNNING zmsgd's sha256 equals the signed one, and /v1/health answers twice over the pinned TLS thirty seconds apart.
           Any failure: back to the recorded predecessor. Every event goes to a hash-chained, append-only log.
```

## Council R1 to R8: where each stands

| Req | What the council asked | State in this packet |
|---|---|---|
| R1 | Server is the trust anchor: ssh-keygen -Y verify against a root-owned allowed_signers; fixed namespace and identity; statement binds service, repo, commit, version, sequence and every artifact sha256; release.json written FROM the verified statement; root-owned sequence floor | **Built and tested in a sandbox** (`deploy/cd/zmsg-deploy-root` and the gate; `tests/cd-actuator-v1.sh`, 42 cases with REAL `ssh-keygen -Y` signatures, 15 mutations). Not run on Ubuntu with real sudo, systemd, `cp -P`, `chattr` |
| R2 | Release key held only by CI, never UID-501 readable; builder separate from deployer | **Built for the matormini runner**: CD0 makes the signing key as `_zs-zmsg-builder` (home 0700, key 0600, proof that rodbot cannot read it, Time Machine exclusion read back). Not the gold-main workflow or Pomar: the builder-on-matormini option the council allowed. The unattended runner is `hosting-packet-runner-v0.2`; its compiler is now a root-owned pinned Go (RN0) |
| R3 | Per-service deploy user, not root; restrict,command=,from=; the unit's user cannot write the releases; sudo exactly one line | **Built** (CD1): `zmsg-deploy`, forced gate, `from=` plus `AllowUsers zmsg-deploy@<matormini ip>`, TWO sudo entry points that take no arguments (the council's fixed-entry-point form), releases folder root-owned. No venv build (a static Go binary) |
| R4 | Fence and rollback: rollback only to the recorded predecessor; no env overrides in the installed actuator | **Built**: rollback goes only to the root-recorded predecessor and withdraws what it leaves; the helper reads no environment for its paths (a test checks the file) |
| R5 | Append-only, hash-chained root-owned deploy log; clearance needs an Architect-signed record | **Log built** (`chattr +a`, read back with `lsattr`; each line carries the sha256 of the line before; refusal reasons included). **Holds: the runner (separate packet) has a HOLD file that only root removes, with NO signed clearance: not built** |
| R6 | Runner tagged with tcp:22 only to the deploy host; public SSH closed; destination is the tailnet name | **Server side built** (`from=` plus the 22 rule of packet v0.9). **ACL tag for matormini: the operator/zeoconnect's file; I only propose it** (below) |
| R7 | Readback: header plus the statement sha256; state the chain | **Built**: the helper proves the RUNNING binary equals the signed artifact (`/proc/PID/exe`) AND that `/v1/health` answers twice over the pinned TLS with the same process thirty seconds apart; release.json carries the statement's sha256. The byte proof is not a health proof by itself: that is why both are required. Public-origin readback by the runner: UNBUILT |
| R8 | Stateful cutover with count and hash, no double delivery | `hosting-packet-cutover-v0.2` (reviewed separately) |

## What is NOT built (honest list)

1. **A Linux `zeo` writer.** Runtime's D1 candidate is UNSIGNED and not executed on Linux; a release needs it. The runner pins it by sha256.
2. **Nothing here has run on Ubuntu 26.04 or with real systemd, sudo, `cp -P`, `mv -T`, `chattr +a` or `/proc`.** The actuator is tested on this Mac with stubs for systemctl, ss, curl, tailscale and /proc; signatures, hashes, sequence, names, links, locks, the log chain and the rollback logic are real.
3. **Signed hold clearance** (R5), **public-origin readback by the runner** (R7), and **per-user source binding of root** (`AllowUsers root@IP` needs the admin device's tailnet address, which the packet does not have).
4. The **spool** (zmsg must queue writes when the service is down; deferred).

## The operator's one-time steps (the whole list, in order)

1. Finish packet v0.9 through step R (the Architect tells you when).
2. **CD0** on matormini (one paste, `sudo`): makes the two users and keys. Send the two PUBLIC lines it prints to the Architect.
3. **ACL**: merge the fragment in `acl/zmsg-host-acl-fragment.json` into the tailnet policy (the policy is the operator's and zeoconnect's; the check `acl/acl-check.sh` passes on it). It opens port 22 from matormini; see "What changed" for what that does and does not mean.
4. **CD1** from your iMac (one paste): paste the two public keys when asked.
5. **CD1b** on matormini (one paste): pin the server's host key for the deployer.
6. **The runner packet** (RN0 Go toolchain, RN1, the Architect registers the read-only key, RN2): the runner deploys the FIRST release itself. CD3 below is only the emergency path.
   **Dated note (2026-10-19), council ruling ans_52ef0428fbd7bb57:** for the FIRST release on the new production host `zeo-internal-production-03` the council accepted CD3 (the emergency push, signed by the Architect, input exactly the attested BUILD0 artifacts by sha256) INSTEAD of the runner packet; the runner packet (RN0 to RN2) comes before any SECOND release. This note does not change step 6 for later releases.
7. **CD2** from your iMac: installs the service units (needs a live release).
8. Then the cutover packet, then DNS. After that nothing is manual.

## Setup for the Terminal windows

CD0 and CD1b (and CD3 in an emergency) run in a Terminal on **matormini** (the operator's access to it is the Architect's/operator's; they need `sudo`). CD1 and CD2 run from the **iMac** with the same exports as packet v0.9 (`ADMIN_KEY`, `RR_KEY`, `RR_KH`; `unset RR_JUMP` because the server is on the tailnet now).

## Step CD0. The two service users on matormini (their keys are made there and never leave)

**Where:** matormini, Terminal, with `sudo`. **What it does:** creates `_zs-zmsg-builder` (uid 455) and `_zs-zmsg-deployer` (uid 456) like the existing `_zs-*` users (hidden, no login shell, home under `/private/var/db/zeo-service-users`, mode 0700), and one key for each, made AS that user. It proves that the seats' user (rodbot) cannot read either private key, prints the two PUBLIC keys and their fingerprints, and never prints a private key. Safe to run twice. **Send the two public lines to the Architect.**

```
d=$(mktemp -d)
cat > "$d/cd0-runner-users.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step CD0. Runs on: matormini (the Mac mini), in the OPERATOR'S Terminal, as root:  sudo sh cd0-runner-users.sh
# What it does: creates the two dedicated service users of the messenger's continuous deploy, following the existing _zs-* pattern
# (hidden, no login shell, home under /private/var/db/zeo-service-users, mode 0700) and makes ONE key for each, as that user:
#   _zs-zmsg-builder   (uid 455) holds the RELEASE SIGNING key. It can sign; it cannot reach the server.
#   _zs-zmsg-deployer  (uid 456) holds the DEPLOY ssh key. It can reach the server's deploy gate; it cannot sign.
# Neither key is readable by any seat (the seats run as rodbot, uid 501): the homes are 0700 and the key files 0600.
# It prints the two PUBLIC keys and their fingerprints; you give them to the Architect. It never prints a private key.
# Safe to run twice: existing users and keys are kept and only re-checked. Nothing else on this Mac is changed. No LaunchDaemon is
# installed here (the runner comes with its own reviewed packet).
STEP="cd0"; STAGE="start"; DONE=0; REASON="not finished"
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
mkuser _zs-zmsg-builder 455
mkuser _zs-zmsg-deployer 456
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
mkkey _zs-zmsg-builder release-signing-key "zmsg-release-ci"
# the signer's monotonic sequence counter (the signer refuses to sign without it); created once at 0, never reset
[ ! -L "$base/_zs-zmsg-builder/last-sequence" ] @OR@ fail "the sequence counter is a symlink"
if [ ! -e "$base/_zs-zmsg-builder/last-sequence" ]; then echo 0 > "$base/_zs-zmsg-builder/last-sequence"; fi
chown -h _zs-zmsg-builder "$base/_zs-zmsg-builder/last-sequence"; chmod -h 0600 "$base/_zs-zmsg-builder/last-sequence"
mkkey _zs-zmsg-deployer deploy-key "zmsg-deploy-runner"
STAGE="proof that no seat can read them"
for pair in "_zs-zmsg-builder release-signing-key" "_zs-zmsg-deployer deploy-key"; do
  set -- $pair
  if sudo -u rodbot /bin/cat "$base/$1/$2" >/dev/null 2>&1; then fail "rodbot (the seats) can read $1/$2; it must not"; fi
done
echo "--- PUBLIC keys for the Architect (the private halves never leave this Mac) ---"
echo "release signing public key: $(cat "$base/_zs-zmsg-builder/release-signing-key.pub")"
echo "deploy public key:          $(cat "$base/_zs-zmsg-deployer/deploy-key.pub")"
DONE=1
echo "RESULT: PASS users _zs-zmsg-builder (455) and _zs-zmsg-deployer (456) exist; signing key $(/usr/bin/ssh-keygen -lf "$base/_zs-zmsg-builder/release-signing-key.pub" | awk '{print $2}'); deploy key $(/usr/bin/ssh-keygen -lf "$base/_zs-zmsg-deployer/deploy-key.pub" | awk '{print $2}'); no seat can read either private key"
ZMSG_PACKET_EOF
for n in cd0-runner-users.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/cd0-runner-users.sh")" = "32ff79586e60070c6dbf050b7427f8b0592a03f81f587147c1168d363b07a90e  -" ]; then
  sudo sh "$d/cd0-runner-users.sh"
else
  echo "RESULT: FAIL cd0: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Step CD1. The trust chain on the server (users, gate, one root helper, the signer, the deploy key)

**Where:** your iMac, through `remote-run.sh` over the tailnet. **What it does:** creates the users `zmsg` (the service) and `zmsg-deploy`, installs the gate and the root helper (hash-checked after writing), one sudo line for exactly that helper, `allowed_signers` with ONLY the release public key, the deploy key line `restrict,from="<matormini tailnet ip>",command="<gate>"`, an ssh scope for `zmsg-deploy`, and the messenger's firewall rule (7743 on the tailnet only). It changes `AllowUsers root` (step 3p) to `AllowUsers root zmsg-deploy`, reads everything back with `sshd -T`, and undoes the ssh change if anything differs (the layout was checked with a real `sshd -T`: `tests/sshd-layout-test.sh`). Fill in: `TAILNET_IP` (the server's), `MATORMINI_TAILNET_IP`, `DEPLOY_KEY_FINGERPRINT` and `SIGNING_KEY_FINGERPRINT` (CD0 printed them; the Architect confirms). The script asks you to paste the two public lines.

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
    EXPECT_HOST=*|EXPECT_IP=*|EXPECT_FP=*|EXPECT_FROM=*|EXPECT_FROM6=*|EXPECT_ADMIN_FP=*|EXPECT_OLD_FP=*|EXPECT_OLD_FROM=*|EXPECT_MODE=*|EXPECT_WIN_START=*|EXPECT_WIN_END=*|EXPECT_CREATED=*|EXPECT_ADMIN_FROM=*|EXPECT_OLD_COUNT=*|EXPECT_REVIEWED_SHA=*|EXPECT_PIN_VERSION=*|EXPECT_PIN_SHA=*|EXPECT_TS_IP=*|EXPECT_VERSION=*|EXPECT_DEPLOY_FP=*|EXPECT_SIGN_FP=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_IP, EXPECT_FP, EXPECT_FROM, EXPECT_FROM6, EXPECT_ADMIN_FP, EXPECT_OLD_FP, EXPECT_OLD_FROM, EXPECT_MODE, EXPECT_WIN_START, EXPECT_WIN_END, EXPECT_CREATED, EXPECT_ADMIN_FROM, EXPECT_OLD_COUNT, EXPECT_REVIEWED_SHA, EXPECT_PIN_VERSION, EXPECT_PIN_SHA, EXPECT_TS_IP, EXPECT_VERSION, EXPECT_DEPLOY_FP, EXPECT_SIGN_FP may be passed (got ${kv%%=*})";;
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
cat > "$d/cd1-server-install.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step CD1. Runs on: the server, as root, started by remote-run.sh over the TAILNET (after V_end, P and R: the host is hardened).
# What it does: installs the messenger's continuous-deploy trust chain on the server (council R1 to R8):
#   users zmsg (the service, cannot log in) and zmsg-deploy (cannot do anything but run the gate);
#   the deploy gate and the one root helper (embedded below, hash-checked after writing), the sudoers lines for exactly its two entry points (deploy and rollback; no arguments);
#   /etc/zmsg-deploy/allowed_signers holding ONLY the release PUBLIC key (the server verifies every release; it trusts no one else);
#   the deploy key line  restrict,from="<matormini's tailnet ip>",command="<gate>"  and an sshd scope for zmsg-deploy only;
#   the messenger's firewall rule (tcp 7743, tailnet only).
# It changes the ssh rule "AllowUsers root" (step 3p) to "AllowUsers root zmsg-deploy@<matormini ip>" (the deploy user may log in from the runner's address only), reads it back, and undoes everything of
# that change if sshd -t / sshd -T disagree. Root's own door is not touched. Safe to run twice.
# Needs: EXPECT_HOST, EXPECT_FROM (matormini's tailnet IPv4), EXPECT_DEPLOY_FP (the deploy key's fingerprint), EXPECT_SIGN_FP (the
# release signing key's fingerprint). You are asked to paste the two PUBLIC key lines (CD0 printed them).
STEP="cd1"; STAGE="start"; DONE=0; REASON="not finished"; tmpd=""
on_exit() { rc=$?; set +e; stty echo 2>/dev/null < /dev/tty; rm -rf "${tmpd:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; from="${EXPECT_FROM:-}"; depfp="${EXPECT_DEPLOY_FP:-}"; signfp="${EXPECT_SIGN_FP:-}"
for v in want from depfp signfp; do eval "val=\$$v"; if [ -z "$val" ]; then fail "$v is not set (see the README for this block's settings)"; fi; done
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$from" | grep -Eq '^100[.]([6-9][0-9]|1[01][0-9]|12[0-7])[.][0-9]{1,3}[.][0-9]{1,3}$'; then fail "EXPECT_FROM must be a tailnet address (100.64.0.0/10)"; fi
command -v flock >/dev/null 2>&1 @OR@ fail "flock (util-linux) is missing; the gate and the root helper need it"
if ! command -v tailscale >/dev/null 2>&1; then fail "Tailscale is not installed (steps 3a and 3d first)"; fi
if [ ! -f /etc/ssh/sshd_config.d/00-zeo-root.conf ]; then fail "step 3p has not been run (no 00-zeo-root.conf)"; fi
if [ ! -f /root/.zmsg-baseline ]; then fail "step V has not been run (no baseline)"; fi
echo "host: $(hostname)   user: root"
tmpd=$(mktemp -d)
chmod 700 "$tmpd"

STAGE="the two public keys"
printf "Paste the RELEASE SIGNING public key (one line: ssh-ed25519 AAAA... comment) and press Enter: "
read -r signpub < /dev/tty
printf "Paste the DEPLOY public key (one line: ssh-ed25519 AAAA... comment) and press Enter: "
read -r deppub < /dev/tty
checkkey() { # $1 name $2 line $3 expected fp
  printf '%s\n' "$2" > "$tmpd/k"
  if ! grep -Eq '^ssh-ed25519 [A-Za-z0-9+/]+=*( [A-Za-z0-9._@-]*)?$' "$tmpd/k"; then fail "$1 is not a single ssh-ed25519 public key line"; fi
  g="$(ssh-keygen -lf "$tmpd/k" | head -n 1 | cut -d' ' -f2)"
  if [ "$g" != "$3" ]; then fail "$1 has fingerprint $g, expected $3; nothing was installed"; fi
}
checkkey "the signing key" "$signpub" "$signfp"
checkkey "the deploy key" "$deppub" "$depfp"
if [ "$signfp" = "$depfp" ]; then fail "the signing key and the deploy key must be different keys"; fi

STAGE="users"
if ! id zmsg >/dev/null 2>&1; then useradd --system --home-dir /srv/zmsg --no-create-home --shell /usr/sbin/nologin zmsg; fi
if ! id zmsg-deploy >/dev/null 2>&1; then useradd --system --create-home --home-dir /home/zmsg-deploy --shell /bin/sh zmsg-deploy; fi
usermod -L zmsg-deploy
usermod -L zmsg

STAGE="folders"
install -d -m 0755 -o root -g root /srv/zmsg
install -d -m 0755 -o root -g root /srv/zmsg/releases
install -d -m 0700 -o zmsg-deploy -g zmsg-deploy /srv/zmsg/incoming
install -d -m 0700 -o zmsg -g zmsg /srv/zmsg/store
install -d -m 0700 -o zmsg -g zmsg /srv/zmsg/backup-staging
install -d -m 0750 -o root -g zmsg /etc/zmsgd
install -d -m 0755 -o root -g root /etc/zmsg-deploy
install -d -m 0755 -o root -g root /var/lib/zmsg-deploy
install -d -m 0755 -o root -g root /var/log/zmsg-deploy
install -d -m 0755 -o root -g root /usr/local/libexec
install -d -m 0755 -o root -g root /etc/ssh/authorized_keys

STAGE="firewall rule for the messenger"
install -d -m 0755 /etc/nftables.d
cat > /etc/nftables.d/10-zmsg.nft <<'NFT'
# the messenger: tcp 7743, only on the tailnet interface (added to the host-owned chain by step 3d)
add rule inet zeo_host services iifname "tailscale0" tcp dport 7743 accept
NFT
chmod 0644 /etc/nftables.d/10-zmsg.nft
nft -c -f /etc/nftables.conf
nft -f /etc/nftables.conf

STAGE="the gate and the root helper"
cat > "$tmpd/gate" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-deploy-gate: the ONLY thing the messenger deploy key can run (authorized_keys: restrict,from="<runner tailnet ip>",command=this).
# Installed by root at /usr/local/libexec/zmsg-deploy-gate; zmsg-deploy cannot change it. Runs as zmsg-deploy, never as root.
# Verbs (no shell, no free text):
#   status      print the current release, whether zmsgd is active, and the sequence floor
#   deploy      a tar of the signed release on stdin: statement, statement.sig, zeo, zmsg, zmsg-manifest, zmsg-remote, zmsgd
#   rollback    go back to the recorded predecessor
# The gate only RECEIVES the upload and asks the root helper (no arguments, one fixed sudo path per verb) to verify and switch. It verifies
# nothing itself: the trust anchor is the root helper and /etc/zmsg-deploy/allowed_signers. It refuses a tar with any member that is not a
# regular file, serialises sessions with its own lock (a second session waits no longer than it takes to be refused), and logs only
# printable characters.
# --- PATHS (begin) ---
PATH=/usr/sbin:/usr/bin:/sbin:/bin; export PATH
INC=/srv/zmsg/incoming
RELS=/srv/zmsg/releases
STATE=/var/lib/zmsg-deploy
HELPER_DEPLOY="sudo /usr/local/libexec/zmsg-deploy-root-deploy"
HELPER_ROLLBACK="sudo /usr/local/libexec/zmsg-deploy-root-rollback"
SYSTEMCTL=systemctl
FLOCK="flock -n"
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
set -u
umask 077
cmd="${SSH_ORIGINAL_COMMAND:-}"
safe="$(printf '%s' "$cmd" | tr -c '[:print:]' '?' | cut -c1-120)"
bad() { logger -t zmsg-deploy-gate "from=${SSH_CLIENT%% *} cmd=[$safe] REFUSED: $1" 2>/dev/null; echo "refused: $1" >&2; exit 2; }
case "$cmd" in
  status|deploy|rollback) ;;
  "") bad "no command";;
  *) bad "the only verbs are status, deploy and rollback";;
esac
if [ "$cmd" = status ]; then
  echo "current: $(readlink "$RELS/current" 2>/dev/null)"
  echo "zmsgd: $("$SYSTEMCTL" is-active zmsgd.service 2>/dev/null)"
  echo "floor: $(cat "$STATE/floor" 2>/dev/null @OR@ echo 0)"
  exit 0
fi
# ---- one session at a time: flock on a file (the kernel drops it when this process dies: no stale lock, no pid reuse after a reboot) ----
( exec 9>"$INC/.gate.lock" ) 2>/dev/null @OR@ bad "could not open the gate lock"
exec 9>"$INC/.gate.lock"
$FLOCK 9 @OR@ bad "another deploy session is running"
cleanup() { rc=$?; rm -f "$INC/upload.tar"; exit $rc; }
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
case "$cmd" in
rollback)
  rm -rf "$INC/pending"
  $HELPER_ROLLBACK; exit $?;;
deploy)
  rm -rf "$INC/pending" "$INC/upload.tar"
  # the upload is capped at 200 MB and written to a file first; tar then lists it (names AND types) before anything is extracted
  head -c 209715201 > "$INC/upload.tar"
  sz="$(wc -c < "$INC/upload.tar" | tr -d ' ')"
  if [ "$sz" -gt 209715200 ]; then bad "the upload is larger than 200 MB"; fi
  names="$(tar -tf "$INC/upload.tar" 2>/dev/null | sort | tr '\n' ' ')"
  if [ "$names" != "statement statement.sig zeo zmsg zmsg-manifest zmsg-remote zmsgd " ]; then bad "the tar must hold exactly statement, statement.sig, zeo, zmsg, zmsg-manifest, zmsg-remote, zmsgd (it holds: $(printf '%s' "$names" | tr -c '[:print:]' '?' | cut -c1-200))"; fi
  types="$(tar -tvf "$INC/upload.tar" 2>/dev/null | cut -c1 | sort -u | tr -d '\n')"
  if [ "$types" != "-" ]; then bad "the tar holds a member that is not a regular file (types: $(printf '%s' "$types" | tr -c '[:print:]' '?'))"; fi
  mkdir "$INC/pending" @OR@ bad "could not make the pending folder"
  tar -xf "$INC/upload.tar" -C "$INC/pending" --no-same-owner --no-same-permissions @OR@ bad "the tar did not extract"
  rm -f "$INC/upload.tar"
  $HELPER_DEPLOY; exit $?;;
esac
ZMSG_PACKET_EOF
cat > "$tmpd/helper" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-deploy-root: the root helper of the messenger's continuous deploy (sow: ZEO-RT-SOW-707, council R1 to R8).
# Installed by root TWICE, byte for byte, under two names; the deploy user may run exactly these two paths with NO arguments (sudoers):
#   /usr/local/libexec/zmsg-deploy-root-deploy      verify the uploaded release, switch to it, read back, roll back on failure
#   /usr/local/libexec/zmsg-deploy-root-rollback    go back to the root-recorded predecessor
# The mode comes from the name this file was started as. No argument, no environment, no intent file: the deploy user influences only the
# files in INC (the release it uploaded). It can NOT install anything not signed by the release key (allowed_signers is root-owned), a
# release whose sequence is not above the root-held floor, or a roll back to anything but the recorded predecessor.
# Order of a deploy: lock; COPY the upload to a root-owned scratch with links never followed (cp -RP), remove the upload, and validate ONLY
# THE COPY (not a link, only regular files, exact names) before anything is read, chowned or chmoded; ssh-keygen -Y verify of the
# statement; fields; every artifact's sha256; sequence above the floor; release.json and SHA256SUMS WRITTEN HERE from the statement; install
# under root-owned RELS; switch atomically; restart; read back (active, the RUNNING binary's sha256 equals the signed one, and /v1/health
# answers twice over the pinned TLS thirty seconds apart); on any failure back to the predecessor; every event goes to a hash-chained log.
# The block between the two PATHS lines is rewritten by the test suite and nowhere else.
# --- PATHS (begin) ---
PATH=/usr/sbin:/usr/bin:/sbin:/bin; export PATH
RELS=/srv/zmsg/releases
INC=/srv/zmsg/incoming
STATE=/var/lib/zmsg-deploy
LOGDIR=/var/log/zmsg-deploy
LOCKFILE=/run/zmsg-deploy.lock
FLOCK="flock -n"
ALLOWED=/etc/zmsg-deploy/allowed_signers
LISTEN_PORT=7743
SERVICE_UNIT=zmsgd.service
SIGNER_ID=zmsg-release-ci
NAMESPACE=zmsg-release
SERVICE=zmsg
REPO=rodriveracom/zeomessenger
SYSTEMCTL=systemctl
ENVFILE=/etc/zmsgd/release.env
TLS_CERT=/etc/zmsgd/tls/cert.pem
PROC=/proc
IS_ROOT="id -u"
MVT="mv -T -f"
KEEP_RELEASES=5
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
umask 022
set -u
clean() { printf '%s' "$1" | tr -c '[:print:]' '?' | cut -c1-200; }
log_event() { # $1 event, $2 release, $3 sequence, $4 statement sha, $5 reason (optional)
  prev=0000000000000000000000000000000000000000000000000000000000000000
  if [ -s "$LOGDIR/deploy.log" ]; then prev="$(tail -n 1 "$LOGDIR/deploy.log" | sha256sum | cut -c1-64)"; fi
  printf '%s %s %s seq=%s stmt=%s prev=%s%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" "$3" "$4" "$prev" "${5:+ reason=$(clean "$5" | tr ' ' '_')}" >> "$LOGDIR/deploy.log"
  logger -t zmsg-deploy-root "$1 $2 seq=$3" 2>/dev/null
}
refuse() { echo "refused: $1" >&2; log_event REFUSED "-" "-" "-" "$1"; exit 2; }
die() { echo "failed: $1" >&2; log_event ERROR "-" "-" "-" "$1"; exit 1; }
if [ "$($IS_ROOT)" != 0 ]; then echo "must run as root through sudo" >&2; exit 2; fi
if [ "$#" != 0 ]; then echo "takes no arguments" >&2; exit 2; fi
case "$(basename "$0")" in
  zmsg-deploy-root-deploy) mode=deploy;;
  zmsg-deploy-root-rollback) mode=rollback;;
  *) echo "started under a name that is not one of the two sudo entry points" >&2; exit 2;;
esac
mkdir -p "$STATE" "$LOGDIR" @OR@ exit 1; chmod 755 "$STATE" "$LOGDIR"
touch "$LOGDIR/deploy.log" @OR@ exit 1; chattr +a "$LOGDIR/deploy.log" 2>/dev/null
# ---- one deploy at a time: flock on a file in /run. The kernel drops the lock when the process dies, so there is no stale lock and no pid reuse ----
( exec 9>"$LOCKFILE" ) 2>/dev/null @OR@ { echo "could not open the lock file $LOCKFILE" >&2; exit 3; }
exec 9>"$LOCKFILE"
$FLOCK 9 @OR@ { echo "another deploy is running" >&2; exit 3; }
scratch="$(mktemp -d "$STATE/scratch.XXXXXX")" @OR@ die "mktemp failed"
[ -d "$scratch" ] && [ "$scratch" != "/" ] @OR@ die "no scratch folder"
cleanup() { rc=$?; rm -rf "${scratch:-/nonexistent}"; exit $rc; }
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
cur=""
if [ -L "$RELS/current" ]; then cur="$(readlink "$RELS/current")"; fi
floor=0
if [ -s "$STATE/floor" ]; then floor="$(cat "$STATE/floor")"; fi
case "$floor" in ""|*[!0-9]*) refuse "the sequence floor file is damaged";; esac

switch_to() { # $1 release dir name; also writes the env file the unit reads, so zmsgd's pinned zmsg hash follows the release
  zs="$(sed -n 's/^\([0-9a-f]\{64\}\)  zmsg$/\1/p' "$RELS/$1/SHA256SUMS" | head -n 1)"
  [ -n "$zs" ] @OR@ { echo "release $1 has no zmsg hash" >&2; return 1; }
  printf 'ZMSG_SHA256=%s\n' "$zs" > "$ENVFILE.new" @OR@ return 1
  chmod 0640 "$ENVFILE.new" @OR@ return 1
  chgrp zmsg "$ENVFILE.new" 2>/dev/null
  mv -f "$ENVFILE.new" "$ENVFILE" @OR@ return 1
  rm -f "$RELS/.current.new"
  ln -s "$1" "$RELS/.current.new" @OR@ return 1
  $MVT "$RELS/.current.new" "$RELS/current" @OR@ return 1
  [ "$(readlink "$RELS/current")" = "$1" ] @OR@ return 1
}
pin_of_cert() { # the pin zmsg-remote and the runner use, computed from the certificate (no release binary is executed)
  openssl x509 -in "$TLS_CERT" -pubkey -noout 2>/dev/null | openssl pkey -pubin -outform der 2>/dev/null | openssl dgst -sha256 -binary 2>/dev/null | openssl enc -base64 2>/dev/null | sed 's/^/sha256\/\//'
}
health_ok() {
  ip="$(tailscale ip -4 2>/dev/null | head -n 1)"
  [ -n "$ip" ] @OR@ return 1
  pin="$(pin_of_cert)"
  case "$pin" in sha256//?*) ;; *) return 1;; esac
  code="$(curl -sS -o /dev/null -w '%{http_code}' --max-time 8 --insecure --pinnedpubkey "$pin" "https://$ip:$LISTEN_PORT/v1/health" 2>/dev/null)"
  [ "$code" = 200 ]
}
running_ok() { # $1 expected zmsgd sha256 ; the right bytes run, and health answers twice, thirty seconds apart, with the same process
  n=0
  while [ "$n" -lt 20 ]; do
    if [ "$("$SYSTEMCTL" is-active "$SERVICE_UNIT" 2>/dev/null)" = active ]; then
      pid="$("$SYSTEMCTL" show -p MainPID --value "$SERVICE_UNIT" 2>/dev/null)"
      case "$pid" in ""|0|*[!0-9]*) ;; *)
        got="$(sha256sum "$PROC/$pid/exe" 2>/dev/null | cut -c1-64)"
        if [ "$got" = "$1" ] && health_ok; then
          sleep 30
          pid2="$("$SYSTEMCTL" show -p MainPID --value "$SERVICE_UNIT" 2>/dev/null)"
          if [ "$pid2" = "$pid" ] && health_ok; then return 0; fi
        fi;;
      esac
    fi
    n=$((n + 1)); sleep 1
  done
  return 1
}
prune() { # keep the newest KEEP_RELEASES releases, the current and the predecessor; keep the newest 3 failed ones
  keep=" $cur $(cat "$STATE/predecessor" 2>/dev/null) "
  i=0
  for r in $(ls -At "$RELS" 2>/dev/null | grep -E '^[0-9]+[.][0-9]+[.][0-9]+-[0-9a-f]{12}$'); do
    i=$((i + 1))
    case "$keep" in *" $r "*) continue;; esac
    if [ "$i" -gt "$KEEP_RELEASES" ]; then rm -rf "${RELS:?}/$r"; fi
  done
  i=0
  for r in $(ls -At "$RELS" 2>/dev/null | grep -E '^[.](failed|withdrawn)-'); do
    i=$((i + 1)); if [ "$i" -gt 3 ]; then rm -rf "${RELS:?}/$r"; fi
  done
}

if [ "$mode" = rollback ]; then
  pred=""
  if [ -s "$STATE/predecessor" ]; then pred="$(cat "$STATE/predecessor")"; fi
  printf '%s' "$pred" | grep -Eq '^[0-9]+[.][0-9]+[.][0-9]+-[0-9a-f]{12}$' @OR@ refuse "there is no recorded predecessor to roll back to"
  [ -d "$RELS/$pred" ] @OR@ refuse "the recorded predecessor $pred is not on disk"
  [ "$pred" != "$cur" ] @OR@ refuse "the predecessor is already current"
  psha="$(sed -n 's/^zmsgd_sha256=//p' "$RELS/$pred/.zmsgd_sha256" 2>/dev/null | head -n 1)"
  printf '%s' "$psha" | grep -Eq '^[0-9a-f]{64}$' @OR@ refuse "the predecessor has no recorded zmsgd hash"
  switch_to "$pred" @OR@ die "could not switch to $pred"
  "$SYSTEMCTL" restart "$SERVICE_UNIT"
  if running_ok "$psha"; then
    # the release just left is WITHDRAWN: no predecessor is kept, so a second rollback cannot re-activate it without a new signature
    : > "$STATE/predecessor" @OR@ die "could not clear the predecessor"
    if [ -n "$cur" ]; then mv "$RELS/$cur" "$RELS/.withdrawn-$cur-$(date +%s)" 2>/dev/null @OR@ log_event WARN "$cur" "-" "-" "could not set the withdrawn release aside"; fi
    log_event ROLLBACK "$pred" "-" "-"; echo "rolled back to $pred (the release left is withdrawn; going forward needs a new signed sequence)"; exit 0
  fi
  log_event ROLLBACK-FAILED "$pred" "-" "-"
  if [ -n "$cur" ] && [ -d "$RELS/$cur" ]; then
    csha="$(sed -n 's/^zmsgd_sha256=//p' "$RELS/$cur/.zmsgd_sha256" 2>/dev/null | head -n 1)"
  printf '%s' "$csha" | grep -Eq '^[0-9a-f]{64}$' @OR@ csha=none
    printf '%s' "$csha" | grep -Eq '^[0-9a-f]{64}$' @OR@ csha=none
    switch_to "$cur" && "$SYSTEMCTL" restart "$SERVICE_UNIT"
    if running_ok "$csha"; then log_event ROLLBACK-UNDONE "$cur" "-" "-"; echo "rollback to $pred did not come up healthy; $cur is running again" >&2; exit 1; fi
    log_event ROLLBACK-UNDO-FAILED "$cur" "-" "-"
  fi
  echo "rollback to $pred did not come up healthy and nothing healthy is running" >&2; exit 1
fi

# ---- deploy ----
[ ! -L "$INC" ] && [ -d "$INC" ] @OR@ refuse "the incoming folder is missing"
[ ! -L "$INC/pending" ] && [ -d "$INC/pending" ] @OR@ refuse "nothing uploaded"
sz="$(du -sk "$INC/pending" | cut -f1)"
if [ "$sz" -gt 200000 ]; then refuse "the upload is larger than 200 MB"; fi
cp -RP "$INC/pending" "$scratch/rel" @OR@ refuse "could not copy the upload"
rm -rf "${INC:?}/pending"
# from here on ONLY the copy is looked at
[ -d "$scratch/rel" ] && [ ! -L "$scratch/rel" ] @OR@ refuse "the upload is not a plain folder"
if [ -n "$(find "$scratch/rel" -mindepth 1 ! -type f 2>/dev/null)" ]; then refuse "the upload holds something that is not a regular file (a link, a folder, a device)"; fi
names="$(ls -A "$scratch/rel" | sort | tr '\n' ' ')"
if [ "$names" != "statement statement.sig zeo zmsg zmsg-manifest zmsg-remote zmsgd " ]; then refuse "the upload does not hold exactly statement, statement.sig, zeo, zmsg, zmsg-manifest, zmsg-remote, zmsgd (it holds: $names)"; fi
chown -R root:root "$scratch/rel" @OR@ die "chown of the copy failed"
chmod -R go-w "$scratch/rel" @OR@ die "chmod of the copy failed"
[ -s "$ALLOWED" ] @OR@ refuse "no allowed_signers on this server"
if ! ssh-keygen -Y verify -f "$ALLOWED" -I "$SIGNER_ID" -n "$NAMESPACE" -s "$scratch/rel/statement.sig" < "$scratch/rel/statement" > "$scratch/verify.out" 2>&1; then
  refuse "the statement's signature does not verify against allowed_signers ($SIGNER_ID, namespace $NAMESPACE)"
fi
stmt="$scratch/rel/statement"
stsha="$(sha256sum "$stmt" | cut -c1-64)"
[ "$(head -n 1 "$stmt")" = "zmsg-release-statement/v1" ] @OR@ refuse "the statement is not zmsg-release-statement/v1"
lines="$(wc -l < "$stmt" | tr -d ' ')"
[ "$lines" = 11 ] @OR@ refuse "the statement must have 11 lines (it has $lines)"
get() { sed -n "s/^$1=//p" "$stmt"; }
svc="$(get service)"; repo="$(get repo)"; commit="$(get commit)"; ver="$(get version)"; seq="$(get sequence)"
[ "$svc" = "$SERVICE" ] @OR@ refuse "the statement is for service '$svc', not $SERVICE"
[ "$repo" = "$REPO" ] @OR@ refuse "the statement is for repo '$repo', not $REPO"
printf '%s' "$commit" | grep -Eq '^[0-9a-f]{40}$' @OR@ refuse "the commit is not 40 hex"
printf '%s' "$ver" | grep -Eq '^[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,3}$' @OR@ refuse "the version is not 1.2.3-shaped"
printf '%s' "$seq" | grep -Eq '^[1-9][0-9]{0,8}$' @OR@ refuse "the sequence is not a positive number"
if [ "$seq" -le "$floor" ]; then refuse "sequence $seq is not above the floor $floor (a replay or a downgrade)"; fi
rel="$ver-$(printf '%s' "$commit" | cut -c1-12)"
[ ! -e "$RELS/$rel" ] @OR@ refuse "release $rel already exists"
zsum=""
for a in zeo zmsg zmsg-manifest zmsg-remote zmsgd; do
  want="$(sed -n "s/^artifact=\\([0-9a-f]\\{64\\}\\) $a\$/\\1/p" "$stmt")"
  [ "$(printf '%s\n' "$want" | grep -c .)" = 1 ] @OR@ refuse "the statement must list artifact $a exactly once with a sha256"
  got="$(sha256sum "$scratch/rel/$a" | cut -c1-64)"
  [ "$got" = "$want" ] @OR@ refuse "artifact $a does not match the signed sha256"
  if [ "$a" = zmsgd ]; then zsum="$want"; fi
done
chmod 0755 "$scratch/rel/zeo" "$scratch/rel/zmsg" "$scratch/rel/zmsg-manifest" "$scratch/rel/zmsg-remote" "$scratch/rel/zmsgd" @OR@ die "chmod failed"
printf '{"schema":"zeomessenger.linux-release/v1","service":"%s","repo":"%s","version":"%s","commit":"%s","sequence":%s,"statement_sha256":"%s","zmsgd_sha256":"%s"}\n' "$svc" "$repo" "$ver" "$commit" "$seq" "$stsha" "$zsum" > "$scratch/rel/release.json" @OR@ die "could not write release.json"
printf 'zmsgd_sha256=%s\n' "$zsum" > "$scratch/rel/.zmsgd_sha256" @OR@ die "could not write the zmsgd hash"
sed -n 's/^artifact=\([0-9a-f]\{64\}\) \(.*\)$/\1  \2/p' "$stmt" > "$scratch/rel/SHA256SUMS" @OR@ die "could not write SHA256SUMS"
chmod 0755 "$scratch/rel" @OR@ die "chmod failed"
mv "$scratch/rel" "$RELS/$rel" @OR@ die "could not install the release"
log_event VERIFIED "$rel" "$seq" "$stsha"
# ---- raise the floor FIRST (a failed release burns its sequence), then switch, restart, read back ----
echo "$seq" > "$STATE/floor.new" && mv -f "$STATE/floor.new" "$STATE/floor" @OR@ die "could not raise the sequence floor; nothing was switched"
[ "$(cat "$STATE/floor")" = "$seq" ] @OR@ die "the sequence floor does not read back; nothing was switched"
back_out() {
  mv "$RELS/$rel" "$RELS/.failed-$rel-$seq" 2>/dev/null @OR@ { rm -rf "${RELS:?}/$rel"; log_event WARN "$rel" "$seq" "$stsha" "could not rename the failed release; it was removed"; }
}
if ! switch_to "$rel"; then
  log_event FAILED "$rel" "$seq" "$stsha" "could not switch"
  back_out
  if [ -n "$cur" ] && [ -d "$RELS/$cur" ]; then switch_to "$cur"; fi
  die "could not switch to $rel"
fi
"$SYSTEMCTL" restart "$SERVICE_UNIT"
if running_ok "$zsum"; then
  if [ -n "$cur" ]; then echo "$cur" > "$STATE/predecessor" @OR@ log_event WARN "$rel" "$seq" "$stsha" "could not record the predecessor"; fi
  log_event ACTIVATED "$rel" "$seq" "$stsha"
  prune
  echo "activated $rel (sequence $seq, statement $stsha); the running zmsgd is byte-identical to the signed artifact and /v1/health answered twice"
  exit 0
fi
log_event FAILED "$rel" "$seq" "$stsha"
back_out
if [ -n "$cur" ] && [ -d "$RELS/$cur" ]; then
  csha="$(sed -n 's/^zmsgd_sha256=//p' "$RELS/$cur/.zmsgd_sha256" 2>/dev/null | head -n 1)"
  switch_to "$cur" && "$SYSTEMCTL" restart "$SERVICE_UNIT"
  if running_ok "$csha"; then log_event AUTO-ROLLBACK "$cur" "-" "-"; echo "release $rel did not come up; went back to $cur" >&2; exit 1; fi
  log_event AUTO-ROLLBACK-FAILED "$cur" "-" "-"
fi
echo "release $rel did not come up healthy and no good predecessor is running" >&2
exit 1
ZMSG_PACKET_EOF
if [ "$(sha256sum "$tmpd/gate" | cut -d' ' -f1)" != "5f0ca32ebde860b342d3a6e1c638629b89987e23dc90f9fa1b6af54a75cac585" ]; then fail "the gate text was damaged in the paste"; fi
if [ "$(sha256sum "$tmpd/helper" | cut -d' ' -f1)" != "5ccc968832f24ccf8556ac53c24faa939bb0dc5b343fb38629e5c48db416e588" ]; then fail "the helper text was damaged in the paste"; fi
install -m 0755 -o root -g root "$tmpd/gate" /usr/local/libexec/zmsg-deploy-gate
install -m 0755 -o root -g root "$tmpd/helper" /usr/local/libexec/zmsg-deploy-root-deploy
install -m 0755 -o root -g root "$tmpd/helper" /usr/local/libexec/zmsg-deploy-root-rollback
rm -f /usr/local/libexec/zmsg-deploy-root

STAGE="sudo"
printf 'zmsg-deploy ALL=(root) NOPASSWD: /usr/local/libexec/zmsg-deploy-root-deploy "", /usr/local/libexec/zmsg-deploy-root-rollback ""\n' > "$tmpd/sudoers"
visudo -cf "$tmpd/sudoers" >/dev/null
install -m 0440 -o root -g root "$tmpd/sudoers" /etc/sudoers.d/zmsg-deploy

STAGE="allowed signers (the server's trust anchor)"
printf 'zmsg-release-ci namespaces="zmsg-release" %s\n' "$(printf '%s' "$signpub" | cut -d' ' -f1,2)" > "$tmpd/allowed"
install -m 0644 -o root -g root "$tmpd/allowed" /etc/zmsg-deploy/allowed_signers

STAGE="ssh key"
kf=/etc/ssh/authorized_keys/zmsg-deploy
expected="restrict,from=\"$from\",command=\"/usr/local/libexec/zmsg-deploy-gate\" $(printf '%s' "$deppub" | cut -d' ' -f1,2)"
printf '%s\n' "$expected" > "$tmpd/ak"
install -m 0644 -o root -g root "$tmpd/ak" "$kf"

STAGE="sshd scope"
dropin=/etc/ssh/sshd_config.d/10-zmsg-deploy.conf
rootd=/etc/ssh/sshd_config.d/00-zeo-root.conf
cp -p "$rootd" "$tmpd/root.before"
cat > "$tmpd/sshd.conf" <<'SSHD'
# the messenger deploy user only; "Match all" ends the block so nothing after it is scoped to this user
Match User zmsg-deploy
    AuthorizedKeysFile /etc/ssh/authorized_keys/%u
    PasswordAuthentication no
    AllowTcpForwarding no
    X11Forwarding no
    PermitTTY no
Match all
SSHD
install -m 0644 -o root -g root "$tmpd/sshd.conf" "$dropin"
sed "s/^AllowUsers root\$/AllowUsers root zmsg-deploy@$from/" "$tmpd/root.before" > "$tmpd/root.after"
if ! grep -q "^AllowUsers root zmsg-deploy@$from\$" "$tmpd/root.after"; then rm -f "$dropin"; fail "$rootd has no 'AllowUsers root' line to extend (is step 3p current?); nothing changed"; fi
install -m 0644 -o root -g root "$tmpd/root.after" "$rootd"
undo_ssh() { rm -f "$dropin"; install -m 0644 -o root -g root "$tmpd/root.before" "$rootd"; }
if ! sshd -t; then undo_ssh; fail "sshd -t rejects the configuration; everything of the ssh change was undone"; fi
if ! dep="$(sshd -T -C user=zmsg-deploy,host=localhost,addr=127.0.0.1)"; then undo_ssh; fail "sshd -T failed for zmsg-deploy; undone"; fi
if ! rootc="$(sshd -T -C user=root,host=localhost,addr=127.0.0.1)"; then undo_ssh; fail "sshd -T failed for root; undone"; fi
case "$dep" in *"authorizedkeysfile /etc/ssh/authorized_keys/%u"*) ;; *) undo_ssh; fail "sshd does not use the deploy key file for zmsg-deploy; undone";; esac
case "$dep" in *"passwordauthentication no"*) ;; *) undo_ssh; fail "password authentication is not off for zmsg-deploy; undone";; esac
case "$dep" in *"allowtcpforwarding no"*) ;; *) undo_ssh; fail "forwarding is not off for zmsg-deploy; undone";; esac
if [ "$(printf '%s\n' "$rootc" | grep -c '^allowusers ')" != 2 ]; then undo_ssh; fail "sshd has other AllowUsers entries than root and zmsg-deploy; undone"; fi
if ! printf '%s\n' "$rootc" | grep -q -x "allowusers root" @OR@ ! printf '%s\n' "$rootc" | grep -q -x "allowusers zmsg-deploy@$from"; then undo_ssh; fail "sshd's AllowUsers does not list exactly root and zmsg-deploy@$from; undone"; fi
case "$rootc" in *"authorizedkeysfile /etc/ssh/authorized_keys/%u"*) undo_ssh; fail "the deploy scope leaked onto root; undone";; esac
for want_line in "passwordauthentication no" "permitrootlogin prohibit-password" "kbdinteractiveauthentication no"; do
  if ! printf '%s\n' "$rootc" | grep -q -x "$want_line"; then undo_ssh; fail "root's effective '$want_line' changed; undone"; fi
done
if systemctl cat ssh.service >/dev/null 2>&1; then sshunit=ssh; else sshunit=sshd; fi
systemctl reload "$sshunit"

STAGE="readback"
echo "--- readback ---"
id zmsg; id zmsg-deploy
ls -ld /srv/zmsg /srv/zmsg/releases /srv/zmsg/incoming /srv/zmsg/store /etc/zmsg-deploy /usr/local/libexec/zmsg-deploy-gate /usr/local/libexec/zmsg-deploy-root-deploy /usr/local/libexec/zmsg-deploy-root-rollback
cat /etc/zmsg-deploy/allowed_signers | cut -c1-110
cut -c1-150 "$kf"
sudo -l -U zmsg-deploy | sed -n '/may run/,$p'
if su -s /bin/sh -c "touch /srv/zmsg/releases/.probe" zmsg-deploy >/dev/null 2>&1; then rm -f /srv/zmsg/releases/.probe; fail "zmsg-deploy can write the releases folder; it must not"; fi
if su -s /bin/sh -c "touch /etc/zmsg-deploy/.probe" zmsg-deploy >/dev/null 2>&1; then rm -f /etc/zmsg-deploy/.probe; fail "zmsg-deploy can write /etc/zmsg-deploy; it must not"; fi
if su -s /bin/sh -c "touch /srv/zmsg/releases/.probe" zmsg >/dev/null 2>&1; then rm -f /srv/zmsg/releases/.probe; fail "zmsg (the service) can write the releases folder; it must not"; fi
if su -s /bin/sh -c "ls /srv/zmsg/store" zmsg-deploy >/dev/null 2>&1; then fail "zmsg-deploy can read the store; it must not"; fi
sl="$(sudo -l -U zmsg-deploy | grep -c 'NOPASSWD')"
if [ "$sl" != 1 ]; then fail "zmsg-deploy has $sl sudo rule lines; it must have exactly one"; fi
slx="$(sudo -l -U zmsg-deploy | grep 'NOPASSWD' | tr ',' '\n' | grep -c '/usr/local/libexec/zmsg-deploy-root-')"
if [ "$slx" != 2 ]; then fail "zmsg-deploy's sudo rule must name exactly the two entry points (found $slx)"; fi
if sudo -l -U zmsg-deploy | grep -q 'ALL$'; then fail "zmsg-deploy has a sudo rule that allows ALL"; fi
if [ "$(sysctl -n fs.protected_hardlinks 2>/dev/null)" != 1 ]; then fail "fs.protected_hardlinks is not 1 on this kernel (the council's condition for hardlinks in the upload)"; fi
touch /var/log/zmsg-deploy/deploy.log
chattr +a /var/log/zmsg-deploy/deploy.log @OR@ fail "chattr +a on the deploy log failed (the log must be append-only)"
case "$(lsattr /var/log/zmsg-deploy/deploy.log | cut -d' ' -f1)" in *a*) ;; *) fail "lsattr does not show the append-only flag on the deploy log";; esac
st="$(su -s /bin/sh -c 'SSH_ORIGINAL_COMMAND=status /usr/local/libexec/zmsg-deploy-gate' zmsg-deploy 2>&1 @OR@ true)"
echo "gate status as zmsg-deploy: $st"
nft list chain inet zeo_host services
DONE=1
echo "RESULT: PASS CD trust chain installed: signer $signfp (the only key the server will accept releases from), deploy key $depfp forced to the gate from $from, two sudo entry points (no arguments), an append-only log, 7743 open on tailscale0 only"
ZMSG_OUTER_EOF
for n in remote-run.sh cd1-server-install.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-run.sh")" = "690506aa4cf43684dda474c3eede096ef36f8edd0987994dc0ba93cce28154a4  -" ] && [ "$(shasum -a 256 < "$d/cd1-server-install.sh")" = "1600b9cd38cffbb25e71e7a8b9ad6eb2d04f4e8290ba9fd423979cad3ea6fae7  -" ]; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/cd1-server-install.sh" 1600b9cd38cffbb25e71e7a8b9ad6eb2d04f4e8290ba9fd423979cad3ea6fae7 EXPECT_HOST=zeo-internal-production-03 EXPECT_FROM=MATORMINI_TAILNET_IP EXPECT_DEPLOY_FP=DEPLOY_KEY_FINGERPRINT EXPECT_SIGN_FP=SIGNING_KEY_FINGERPRINT
else
  echo "RESULT: FAIL cd1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Step CD1b. Pin the server's host key for the deployer

**Where:** matormini, Terminal, with `sudo`. **What it does:** asks the server for its ed25519 host key over the tailnet and writes it for the deployer ONLY if its fingerprint equals `EXPECTED_HOSTKEY_FP`, which you read on your iMac with `ssh-keygen -lf "$RR_KH"` (the value you pinned in step K2). A mismatch writes nothing and stops. `TAILNET_NAME` is the server's tailnet name.

```
d=$(mktemp -d)
cat > "$d/cd1b-hostkey.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step CD1b. Runs on: matormini, in the operator's Terminal:  sudo sh cd1b-hostkey.sh DEPLOY_HOST EXPECTED_HOSTKEY_FP
# What it does: pins the server's ssh host key for the deployer user. It asks the server for its ed25519 host key over the tailnet, compares
# the fingerprint with the one YOU read from your own iMac (ssh-keygen -lf "$RR_KH"), and only if they are identical writes the key to
# _zs-zmsg-deployer's known_hosts (0600). A mismatch writes nothing.
STEP="cd1b"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "$#" != 2 ]; then fail "usage: sudo sh cd1b-hostkey.sh DEPLOY_HOST EXPECTED_HOSTKEY_FP"; fi
host="$1"; want="$2"
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) fail "DEPLOY_HOST has characters that do not belong in a host name";; esac
case "$want" in SHA256:*) ;; *) fail "EXPECTED_HOSTKEY_FP must look like SHA256:...";; esac
dir=/private/var/db/zeo-service-users/_zs-zmsg-deployer
if [ ! -d "$dir" ]; then fail "$dir is missing: run step CD0 first"; fi
w="$(mktemp -d)"
STAGE="ask the server"
ssh-keyscan -T 10 -t ed25519 "$host" > "$w/kh" 2>/dev/null </dev/null @OR@ true
if [ "$(grep -c . "$w/kh")" != 1 ]; then fail "the server did not give exactly one ed25519 host key"; fi
got="$(ssh-keygen -lf "$w/kh" | awk '{print $2}')"
echo "the server's host key: $got   you expect: $want"
if [ "$got" != "$want" ]; then fail "the fingerprints differ; nothing was written. Do NOT continue: either the wrong server answers or you read the wrong value"; fi
install -m 0600 -o _zs-zmsg-deployer "$w/kh" "$dir/known_hosts"
DONE=1
echo "RESULT: PASS the host key $got is pinned for _zs-zmsg-deployer in $dir/known_hosts"
ZMSG_PACKET_EOF
for n in cd1b-hostkey.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/cd1b-hostkey.sh")" = "f741fe4d45644b70faaac0d6ae6cba74b7418b23857d8ed1700bf1ecadbe2348  -" ]; then
  sudo sh "$d/cd1b-hostkey.sh" TAILNET_NAME EXPECTED_HOSTKEY_FP
else
  echo "RESULT: FAIL cd1b: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Step CD3. Sign and push a release by hand (EMERGENCY path)

**Where:** matormini, Terminal, with `sudo`. **What it does:** the EMERGENCY path (the runner is the normal one): signs the Linux release tar as `_zs-zmsg-builder` (statement binding service, repo, commit, version, sequence and every artifact's sha256), pushes it as `_zs-zmsg-deployer` to the gate, asks for `status`. The SERVER verifies the signature; if it does not like it, nothing changes. `RELEASE_TAR` comes from `deploy/linux-release.sh`; you give its sha256 (`TAR_SHA256`), the `COMMIT` and the `VERSION` it was built from; the tar is copied into the signer's folder and checked THERE, and the signer refuses a tar whose `release.json` differs. `SEQUENCE` must be above the server's floor (`status` prints it). Output ends with the helper's line `activated ... the running zmsgd is byte-identical to the signed artifact`, or a `refused:` line saying why.

```
d=$(mktemp -d)
cat > "$d/cd3-push-release.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step CD3. Runs on: matormini, in the operator's (or the Architect's) Terminal:  sudo sh cd3-push-release.sh RELEASE_TAR TAR_SHA256 SEQUENCE DEPLOY_HOST COMMIT VERSION
# What it does: the EMERGENCY path of the continuous deploy (the normal path is the runner). It signs a Linux release tar
# (made by deploy/linux-release.sh from a merged commit) ONLY IF the tar is the one you pinned: you give its sha256, the commit and the
# version, the tar is copied into the signer's own folder first and checked THERE, and the signer refuses a tar whose release.json says
# anything else. A seat that swaps the file in between changes nothing. It signs as _zs-zmsg-builder, then pushes the signed upload to the server's deploy gate as
# _zs-zmsg-deployer, then asks the gate for status. The server verifies the signature itself; nothing here is trusted by the server.
# SEQUENCE must be above the last one the server accepted (ask `status` first: the log is /var/log/zmsg-deploy/deploy.log).
# DEPLOY_HOST is the server's tailnet name or address. It needs /private/var/db/zeo-service-users/_zs-zmsg-deployer/known_hosts to hold
# the server's host key (the first line of this script's output tells you if it does not).
STEP="cd3"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "$#" != 6 ]; then fail "usage: sudo sh cd3-push-release.sh RELEASE_TAR TAR_SHA256 SEQUENCE DEPLOY_HOST COMMIT VERSION"; fi
tarf="$1"; tsha="$2"; seq="$3"; host="$4"; commit="$5"; ver="$6"
printf '%s' "$tsha" | grep -Eq '^[0-9a-f]{64}$' @OR@ fail "TAR_SHA256 must be 64 hex"
printf '%s' "$commit" | grep -Eq '^[0-9a-f]{40}$' @OR@ fail "COMMIT must be 40 hex"
printf '%s' "$ver" | grep -Eq '^[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,3}$' @OR@ fail "VERSION must look like 1.2.3"
case "$seq" in ""|0*|*[!0-9]*) fail "SEQUENCE must be a positive number";; esac
case "$host" in ""|-*|*[!A-Za-z0-9._-]*) fail "DEPLOY_HOST has characters that do not belong in a host name";; esac
if [ ! -f "$tarf" ] @OR@ [ -L "$tarf" ]; then fail "no such release tar (or it is a link): $tarf"; fi
base=/private/var/db/zeo-service-users
signer="$base/_zs-zmsg-builder/release-signing-key"; dkey="$base/_zs-zmsg-deployer/deploy-key"; kh="$base/_zs-zmsg-deployer/known_hosts"
for f in "$signer" "$dkey"; do if [ ! -f "$f" ]; then fail "$f is missing: run step CD0 first"; fi; done
if [ ! -s "$kh" ]; then fail "$kh is empty: put the server's host key there first (the README says how)"; fi
here="$(cd "$(dirname "$0")" && pwd)"
if [ ! -f "$here/sign-release.sh" ]; then fail "sign-release.sh must be next to this script"; fi
w="$(mktemp -d /private/var/db/zeo-service-users/_zs-zmsg-builder/cd3.XXXXXX)"
chown _zs-zmsg-builder "$w"; chmod 700 "$w"
cp "$tarf" "$w/in.tar"; cp "$here/sign-release.sh" "$w/sign-release.sh"; chown _zs-zmsg-builder "$w/in.tar" "$w/sign-release.sh"
if [ "$(shasum -a 256 "$w/in.tar" | cut -c1-64)" != "$tsha" ]; then fail "the tar (copied into the signer's folder) does not have the sha256 you pinned; nothing was signed"; fi
STAGE="sign (as _zs-zmsg-builder)"
sudo -u _zs-zmsg-builder sh "$w/sign-release.sh" "$w/in.tar" "$seq" "$signer" "$w/up.tar" "$commit" "$ver" </dev/null
if [ ! -s "$w/up.tar" ]; then fail "signing produced nothing"; fi
chmod 644 "$w/up.tar"; chmod 711 "$w"
STAGE="push (as _zs-zmsg-deployer)"
sudo -u _zs-zmsg-deployer /usr/bin/ssh -i "$dkey" -o IdentitiesOnly=yes -o UserKnownHostsFile="$kh" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-deploy@$host" deploy < "$w/up.tar"
STAGE="status"
sudo -u _zs-zmsg-deployer /usr/bin/ssh -i "$dkey" -o IdentitiesOnly=yes -o UserKnownHostsFile="$kh" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-deploy@$host" status </dev/null
DONE=1
echo "RESULT: PASS signed as _zs-zmsg-builder (sequence $seq) and pushed as _zs-zmsg-deployer; the server verified the signature itself (see 'activated' above)"
ZMSG_PACKET_EOF
cat > "$d/sign-release.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# sign-release.sh - run by CI/the builder, NEVER on the server. Turns the Linux release tar (deploy/linux-release.sh) into the upload
# the gate accepts: a signed statement binding service, repo, commit, version, sequence and the sha256 of every artifact.
#   sh deploy/cd/sign-release.sh RELEASE_TAR SEQUENCE SIGNING_KEY OUT_TAR COMMIT VERSION [ZEO_SHA256]
# OUT_TAR may be - : the upload tar is then written to STDOUT (and the "signed:" line to stderr), so a caller that is root can open its OWN file for it and
# never has to read a path in a folder the signer owns.
# COMMIT and VERSION (the runner passes the values IT verified) the tar's own release.json must say the same, or nothing is signed:
# whoever built the tar cannot choose what gets attested.
# The signing key is the release key held only by CI; this script never prints or copies it. Namespace zmsg-release.
set -eu
{ [ "$#" = 6 ] @OR@ [ "$#" = 7 ]; } @OR@ { echo "usage: sign-release.sh RELEASE_TAR SEQUENCE SIGNING_KEY OUT_TAR COMMIT VERSION [ZEO_SHA256]" >&2; exit 2; }
tarf=$1; seq=$2; key=$3; out=$4; want_commit=${5:-}; want_ver=${6:-}; want_zeo=${7:-}
# one signing at a time per key (the runner and an emergency CD3 signing share the counter): the check and the reservation below happen under a
# lock the kernel drops with the process. 75 (lockf) or 1 (flock) with a message means another signing is running.
if [ "${ZMSG_SIGN_LOCKED:-}" != 1 ]; then
  lk="$(dirname "$key")/sign.lock"
  if command -v lockf >/dev/null 2>&1; then ZMSG_SIGN_LOCKED=1 exec lockf -k -t 0 "$lk" /bin/sh "$0" "$@"
  elif command -v flock >/dev/null 2>&1; then ZMSG_SIGN_LOCKED=1 exec flock -n "$lk" /bin/sh "$0" "$@"
  else echo "neither lockf nor flock exists: not signed" >&2; exit 2; fi
fi
[ -f "$tarf" ] && [ ! -L "$tarf" ] @OR@ { echo "the release tar must be a regular file" >&2; exit 2; }
# the tar comes from the build user: exactly seven members, every one a regular file, BEFORE anything is extracted or hashed
names="$(tar -tf "$tarf" 2>/dev/null | LC_ALL=C sort | tr '\n' ' ')"
[ "$names" = "SHA256SUMS release.json zeo zmsg zmsg-manifest zmsg-remote zmsgd " ] @OR@ { echo "the release tar must hold exactly SHA256SUMS release.json zeo zmsg zmsg-manifest zmsg-remote zmsgd (it holds: $(printf '%s' "$names" | tr -c '[:print:]' '?' | cut -c1-200))" >&2; exit 2; }
types="$(tar -tvf "$tarf" 2>/dev/null | cut -c1 | sort -u | tr -d '\n')"
[ "$types" = "-" ] @OR@ { echo "the release tar holds a member that is not a regular file" >&2; exit 2; }
case "$seq" in ""|0*|*[!0-9]*) echo "sequence must be a positive number" >&2; exit 2;; esac
# a monotonic counter in the signer's own folder: a sequence is signed once and never at or below one already signed
counter="$(dirname "$key")/last-sequence"
[ -f "$counter" ] @OR@ { echo "the signer's sequence counter $counter is missing (CD0 creates it at 0): not signed" >&2; exit 2; }
last="$(cat "$counter")"; case "$last" in ""|*[!0-9]*) echo "the signer's counter file is damaged: not signed" >&2; exit 2;; esac
if [ "$seq" -le "$last" ]; then echo "sequence $seq was already signed or is below the last signed ($last): not signed" >&2; exit 2; fi
w="$(mktemp -d "${TMPDIR:-/tmp}/zmsg-sign.XXXXXX")" @OR@ { echo "mktemp failed" >&2; exit 2; }; trap 'rm -rf "${w:?}"' EXIT
hash() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -c1-64; else shasum -a 256 "$1" | cut -c1-64; fi; }
mkdir "$w/x"; tar -xf "$tarf" -C "$w/x"
for f in zeo zmsg zmsg-manifest zmsg-remote zmsgd release.json; do [ -f "$w/x/$f" ] @OR@ { echo "the release tar has no $f" >&2; exit 2; }; done
commit="$(sed -n 's/.*"commit":"\([0-9a-f]\{40\}\)".*/\1/p' "$w/x/release.json")"
ver="$(sed -n 's/.*"version":"\([0-9.]*\)".*/\1/p' "$w/x/release.json")"
[ -n "$commit" ] && [ -n "$ver" ] @OR@ { echo "release.json has no commit or version" >&2; exit 2; }
if [ -n "$want_commit" ] && [ "$commit" != "$want_commit" ]; then echo "the tar says commit $commit, the runner verified $want_commit: not signed" >&2; exit 2; fi
if [ -n "$want_ver" ] && [ "$ver" != "$want_ver" ]; then echo "the tar says version $ver, the runner asked for $want_ver: not signed" >&2; exit 2; fi
if [ -n "$want_zeo" ] && [ "$(hash "$w/x/zeo")" != "$want_zeo" ]; then echo "the tar's zeo is not the pinned Linux writer: not signed" >&2; exit 2; fi
printf '%s\n' "$seq" > "$counter.new" && sync && mv -f "$counter.new" "$counter" && sync @OR@ { echo "could not reserve the sequence" >&2; exit 2; }
{
  echo "zmsg-release-statement/v1"
  echo "service=zmsg"
  echo "repo=rodriveracom/zeomessenger"
  echo "commit=$commit"
  echo "version=$ver"
  echo "sequence=$seq"
  for a in zeo zmsg zmsg-manifest zmsg-remote zmsgd; do echo "artifact=$(hash "$w/x/$a") $a"; done
} > "$w/x/statement"
ssh-keygen -Y sign -f "$key" -n zmsg-release "$w/x/statement" >/dev/null </dev/null
mv "$w/x/statement.sig" "$w/x/statement.sig"
rm -f "$w/x/release.json" "$w/x/SHA256SUMS"
( cd "$w/x" && COPYFILE_DISABLE=1 tar -cf "$out" statement statement.sig zeo zmsg zmsg-manifest zmsg-remote zmsgd ) @OR@ { echo "could not write the upload tar" >&2; exit 2; }
if [ "$out" = "-" ]; then echo "signed: version $ver commit $commit sequence $seq -> stdout" >&2; else echo "signed: version $ver commit $commit sequence $seq -> $out"; fi
ZMSG_PACKET_EOF
for n in cd3-push-release.sh sign-release.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/cd3-push-release.sh")" = "fcc4bc2f99f369f49f77c21076d879e96a3d6679db2aee50bf3e890cab0214d2  -" ] && [ "$(shasum -a 256 < "$d/sign-release.sh")" = "fb55647d270ad1e39718d88893669abc968aa3f88b3f5284de18529d6278a730  -" ]; then
  sudo sh "$d/cd3-push-release.sh" RELEASE_TAR TAR_SHA256 SEQUENCE TAILNET_NAME COMMIT VERSION
else
  echo "RESULT: FAIL cd3: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Step CD2. The messenger service (after the first release is live: the runner makes it)

**Where:** your iMac, through `remote-run.sh`. **What it does:** step 6 of packet v0.9 adapted for the continuous deploy: makes the server's TLS key (it never leaves), the systemd socket on the tailnet address and the service unit, which reads its pinned `zmsg` hash from `/etc/zmsgd/release.env` (the root helper rewrites that file at every switch and rollback, so the pin always follows the release). It starts nothing: the store arrives with the cutover. It prints the TLS PIN the clients use. Needs a live release (CD3 first).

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
    EXPECT_HOST=*|EXPECT_IP=*|EXPECT_FP=*|EXPECT_FROM=*|EXPECT_FROM6=*|EXPECT_ADMIN_FP=*|EXPECT_OLD_FP=*|EXPECT_OLD_FROM=*|EXPECT_MODE=*|EXPECT_WIN_START=*|EXPECT_WIN_END=*|EXPECT_CREATED=*|EXPECT_ADMIN_FROM=*|EXPECT_OLD_COUNT=*|EXPECT_REVIEWED_SHA=*|EXPECT_PIN_VERSION=*|EXPECT_PIN_SHA=*|EXPECT_TS_IP=*|EXPECT_VERSION=*|EXPECT_DEPLOY_FP=*|EXPECT_SIGN_FP=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_IP, EXPECT_FP, EXPECT_FROM, EXPECT_FROM6, EXPECT_ADMIN_FP, EXPECT_OLD_FP, EXPECT_OLD_FROM, EXPECT_MODE, EXPECT_WIN_START, EXPECT_WIN_END, EXPECT_CREATED, EXPECT_ADMIN_FROM, EXPECT_OLD_COUNT, EXPECT_REVIEWED_SHA, EXPECT_PIN_VERSION, EXPECT_PIN_SHA, EXPECT_TS_IP, EXPECT_VERSION, EXPECT_DEPLOY_FP, EXPECT_SIGN_FP may be passed (got ${kv%%=*})";;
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
cat > "$d/cd2-service.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step CD2 (step 6 of packet v0.9, adapted to the continuous deploy). Runs on: the server, as root, started by remote-run.sh over the tailnet from the operator's Mac.
# What it does: installs the messenger service from the staged and ACTIVATED release (/srv/zmsg/releases/current): makes the
# server's TLS key and certificate (the key is made HERE and never leaves), lets the service user read Tailscale's who-is, writes the
# two systemd units (a SOCKET that owns tcp 7743 on the tailnet address, and the service), and enables the socket. It does NOT
# start anything: the store is not here yet (the migration step starts it). It prints the PIN the clients must use.
# Safe to run twice: the key is kept, the units are rewritten identically.
# Needs: EXPECT_HOST, EXPECT_TS_IP (this server's tailnet IPv4).
STEP="cd2"; STAGE="start"; DONE=0; REASON="not finished"; tmpd=""
on_exit() { rc=$?; set +e; rm -rf "${tmpd:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; tsip="${EXPECT_TS_IP:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$tsip" | grep -Eq '^100[.]([6-9][0-9]|1[01][0-9]|12[0-7])[.][0-9]{1,3}[.][0-9]{1,3}$'; then fail "EXPECT_TS_IP must be a tailnet address (100.64.0.0/10)"; fi
if [ "$(tailscale ip -4 | head -n 1)" != "$tsip" ]; then fail "this server's tailnet address is not $tsip"; fi
R=/srv/zmsg/releases/current
for f in zmsgd zmsg zmsg-remote zeo SHA256SUMS release.json; do
  if [ ! -f "$R/$f" ]; then fail "$R/$f is missing: stage and activate a release first"; fi
done
zsum="$(grep ' zmsg$' "$R/SHA256SUMS" | head -n 1 | cut -d' ' -f1)"
if ! printf '%s' "$zsum" | grep -Eq '^[0-9a-f]{64}$'; then fail "SHA256SUMS has no line for zmsg"; fi
if [ "$(sha256sum "$R/zmsg" | cut -d' ' -f1)" != "$zsum" ]; then fail "zmsg does not match SHA256SUMS"; fi
echo "host: $(hostname)   user: root   release: $(readlink "$R")   zmsg sha256: $zsum"
if [ ! -f /etc/zmsgd/release.env ]; then printf 'ZMSG_SHA256=%s\n' "$zsum" > /etc/zmsgd/release.env; chgrp zmsg /etc/zmsgd/release.env; chmod 0640 /etc/zmsgd/release.env; fi
tmpd=$(mktemp -d)
chmod 700 "$tmpd"

STAGE="the server's TLS key (made here, never leaves)"
install -d -m 0750 -o root -g zmsg /etc/zmsgd/tls
if [ ! -s /etc/zmsgd/tls/key.pem ]; then
  openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout "$tmpd/key.pem" -out "$tmpd/cert.pem" \
    -subj "/CN=messenger.zeo.ac" -days 3650 -addext "subjectAltName=DNS:messenger.zeo.ac,IP:$tsip" >/dev/null 2>&1
  install -m 0640 -o root -g zmsg "$tmpd/key.pem" /etc/zmsgd/tls/key.pem
  install -m 0644 -o root -g root "$tmpd/cert.pem" /etc/zmsgd/tls/cert.pem
  echo "made a new key and certificate"
else
  echo "the key and certificate already exist (kept)"
fi
pin="$(runuser -u zmsg -- "$R/zmsgd" -tls-cert /etc/zmsgd/tls/cert.pem -tls-pin)"
case "$pin" in sha256//*) ;; *) fail "zmsgd -tls-pin did not print a pin";; esac

STAGE="tailscale: can the service user ask who-is WITHOUT being the Tailscale operator?"
# the council: tailscale set --operator=zmsg would give the network-facing service user control of tailscaled (down, set, serve...).
# Read-only queries (whois, status) need only the local socket; prove it, and stop if they do not.
if ! runuser -u zmsg -- tailscale whois "$tsip" >/dev/null 2>&1; then fail "the service user cannot run 'tailscale whois' as itself; the Architect decides how to grant read-only whois (do NOT use --operator)"; fi

STAGE="store folder"
install -d -m 0700 -o zmsg -g zmsg /srv/zmsg/store

STAGE="systemd units"
cat > /etc/systemd/system/zmsgd.socket <<UNIT
[Unit]
Description=Zeo Messenger socket (tcp 7743 on the tailnet address only; this unit owns the port across restarts)
After=tailscaled.service
Wants=tailscaled.service

[Socket]
ListenStream=$tsip:7743
FreeBind=true
Accept=no
SocketUser=zmsg
SocketGroup=zmsg
SocketMode=0660

[Install]
WantedBy=sockets.target
UNIT
cat > /etc/systemd/system/zmsgd.service <<UNIT
[Unit]
Description=Zeo Messenger server (zmsgd)
Requires=zmsgd.socket
After=zmsgd.socket tailscaled.service

[Service]
Type=simple
User=zmsg
Group=zmsg
EnvironmentFile=/etc/zmsgd/release.env
Environment=ZMAIL_ZEO=$R/zeo
Environment=ZMAIL_ROOT=/srv/zmsg/store/org
Environment=LANG=C.UTF-8
ExecStart=$R/zmsgd -zmsg $R/zmsg -zmsg-sha256 \${ZMSG_SHA256} -root /srv/zmsg/store/org -call-log /srv/zmsg/store/zmail-calls.tsv -nodes /etc/zmsgd/nodes.json -client $R/zmsg-remote -tailscale /usr/bin/tailscale -log /srv/zmsg/store/zmsgd-requests.tsv -host-names messenger.zeo.ac -cli-receipts /srv/zmsg/store/zmsg-cli-receipts.jsonl -cli-attention /srv/zmsg/store/attention -cli-state /srv/zmsg/store/state -receipts /srv/zmsg/store/zmsgd-receipts.jsonl -tls-cert /etc/zmsgd/tls/cert.pem -tls-key /etc/zmsgd/tls/key.pem
Restart=on-failure
RestartSec=2
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
NoNewPrivileges=true
ReadWritePaths=/srv/zmsg/store
ReadOnlyPaths=/etc/zmsgd /srv/zmsg/releases
MemoryMax=1G
CPUQuota=100%
TasksMax=256
UNIT
chmod 0644 /etc/systemd/system/zmsgd.socket /etc/systemd/system/zmsgd.service
systemctl daemon-reload
if ! systemd-analyze verify /etc/systemd/system/zmsgd.socket /etc/systemd/system/zmsgd.service; then fail "systemd-analyze verify rejects the units (printed above); nothing was enabled"; fi
systemctl enable zmsgd.socket

STAGE="readback"
echo "--- readback ---"
systemctl cat zmsgd.socket | head -n 20
if systemctl is-active --quiet zmsgd.socket; then act=active; else act=inactive; fi
echo "socket enabled: $(systemctl is-enabled zmsgd.socket)   socket state (it is not started yet): $act"
ls -l /etc/zmsgd/tls
echo "the store folder:"
ls -ld /srv/zmsg/store
DONE=1
echo "RESULT: PASS units installed and the socket enabled (not started: no store here yet). SERVER PIN for the clients: $pin"
ZMSG_PACKET_EOF
for n in remote-run.sh cd2-service.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-run.sh")" = "690506aa4cf43684dda474c3eede096ef36f8edd0987994dc0ba93cce28154a4  -" ] && [ "$(shasum -a 256 < "$d/cd2-service.sh")" = "fa97549231a97b6e9da2c2718db40231865363a928033b9a1d559bd3a0b88c7a  -" ]; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/cd2-service.sh" fa97549231a97b6e9da2c2718db40231865363a928033b9a1d559bd3a0b88c7a EXPECT_HOST=zeo-internal-production-03 EXPECT_TS_IP=SERVER_TAILNET_IP
else
  echo "RESULT: FAIL cd2: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Tests (in this folder and in the code repository)

In this folder: `tests/cd0-test.sh` (11), `tests/cd1b-test.sh` (4), `tests/cd3-test.sh` (10), `tests/sshd-layout-test.sh` (5, real `sshd -T`), `tests/embedded-equal-test.sh` (3), `tests/remote-run-test.sh` (10), and `acl/acl-check.sh`. In the code repository (branch `zeomessenger/cd-integration-20261017`): `tests/cd-actuator-v1.sh` (42, real `ssh-keygen -Y` signatures: valid, replay, lower sequence, other key, swapped artifact, edited statement, extra name, link members (gate and helper alone, target untouched), pending itself a link, wrong service/repo/namespace, failing health, a flapping process, health 500 with the right bytes, rollback then a refused second rollback, going forward with a new sequence, stale and live locks (helper and gate), the entry-name check, retention, the log chain with refusal reasons) and `tests/linux-release-v1.sh` (14).

## Pinned scripts

`SHA256SUMS` (beside this file) lists every script and test; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block above prints its own expected hashes and refuses to run on a mismatch. The gate and the root helper are embedded in `cd1-server-install.sh` and also kept as files (`scripts/zmsg-deploy-gate`, `scripts/zmsg-deploy-root`), which are the same bytes as `deploy/cd/` in the code repository.
