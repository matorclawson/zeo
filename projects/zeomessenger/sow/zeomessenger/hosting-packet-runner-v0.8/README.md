# The unattended continuous-deploy runner (runner packet v0.8, DRAFT for the council)

**For:** the operator (two pastes) with the Architect; the council for the design. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 (coordinates ZEO-RT-SOW-707). The operator's priority: **every merge to gold main deploys itself.**
**Status: DRAFT for the council. v0.2 answers its verdict zc-zmsg-runner-v01-be4d-v1 (see "What changed since v0.1").** Nothing here is pasted until the council has approved it. It needs the CD packet (CD0, CD1, CD1b, a first release by CD3) and, for the deployer's pinned server key, nothing else.

## What changed since v0.7 (the council's verdict zc-zmsg-v07-2c4f-v1: one mechanical P2, the same in every packet; the erratum itself CLOSED)

- **The pin check no longer fails open if its own pipe is damaged.** Every block checked its script with `echo "<sha>  $d/NAME" | shasum -a 256 -c -`: if the operator's copy ever deleted that one `|`, the line became an `echo` that always succeeds and the rebuilt script ran UNVERIFIED (several run as root). The check is now **pipe-free and compares exact bytes**: `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]`, so ANY change to the line or to the file refuses. `tests/paste-test.sh` now asserts the check line has no pipe, runs each block under bash, zsh and an INTERACTIVE zsh, and carries its own mutations (a deleted `=` in the check line, a changed digit in a pinned sha256, a damaged marker, a deleted `&&` between two checks, an injected `||`): every one must be refused. It is pure shell and awk now (no python). If the Architect rules that a single `|` is also stripped, the pipes inside the scripts need a marker too; they already fail closed (the rebuilt hash would differ), and the council asked him.
- Code-side P3s from the same verdict, in the release branch (75186aa): the pin file is type-checked before it is read (a FIFO exits 6 instead of hanging every remote-mode call; a link is not followed); the runner clears its scratch variable after the signer removed the folder, so its exit trap never runs `rm -rf` inside a tree the signer owns.

## What changed since v0.6 (the council's ERRATUM to zc-zmsg-v05-1996-v1: the operator's copy strips "||")

- **No "||" in anything you paste.** Your copy deletes "||" (the Architect's rule of 2026-10-16), which silently changes what a script does. Every script is now pasted with its "||" written as the marker `@OR@`, and the block rebuilds the real file with `sed "s/@OR@/$(printf '\174\174')/g"` (the bar is octal 174, so the block itself has no "||") BEFORE the sha256 check; the pin is on the REAL bytes, so a damaged marker or a stripped bar is refused with "does not match its pinned sha256; nothing was run". The scripts themselves are unchanged. `tests/paste-test.sh` asserts, for every fenced block of this README: zero "||", pure ASCII, no carriage return; an A/A test (the copy filter changes nothing, byte for byte); every block rebuilds and passes its own hash under bash AND zsh; and teeth (stripping "||" from the real scripts changes their sha256). Mutations: an injected "||" and a damaged marker both fail it.

## What changed since v0.5 (the council's verdict zc-zmsg-v05-1996-v1: ADEQUATE; P3s)

- **Root never reads or deletes inside the signer's folder.** The signer writes the upload to its stdout (root opened its own file for it), and the signer removes its own scratch folder; this closes the two races the council described (a swapped `up.tar` link, and `rm -rf` as root in a tree a compromised signer owns). Both needed a compromised signer; they no longer exist.

## What changed since v0.4 (the council's verdict zc-zmsg-v04-cde7-v1: ADEQUATE; two P3s)

- **Fix order in the runner.** It used to hand the scratch folder to the signer (`chown -h`) BEFORE root copied the tar into it, so the signer, now the owner, could plant `in.tar` as a symlink first and root's `cp` would write through it. Root now does all its writing while the folder is still its own (mode 700), then hands over the file and then the folder with `chown -h`, and refuses a link or a non-regular `up.tar` it reads back. Tested by the suite as before (31 cases).
- **A busy signer is a retry, not a refusal.** When an emergency CD3 signing holds the key's lock the signer exits 75: the runner now logs "will retry", does NOT mark the head attempted, and deploys it on the next run (new test with a real lock holder). Before, that merge waited for the next one.
- RN1's git key uses `chmod -h`.

## What changed since v0.3 (the council's verdict zc-zmsg-v03-7ece-v1: ADEQUATE)

- **The runner's lock** is `lockf -k -t 0` (the file is kept, so an exit 75 can only come from the lock; without `-k` lockf unlinks the file on exit).
- **Root never follows a link in the signer's folder:** the scratch folder and the copied tar are checked (plain folder, regular file) and handed over with `chown -h`; RN1's git key is refused if it is a link.
- The signer is the new one (a lock per key, a synced counter), see the CD packet.

## What changed since v0.2 (the council's verdict zc-zmsg-runner-v02-5047-v1: ADEQUATE; this re-pin fixes its lock P2 and P3s)

- **Lock:** the runner's lock is `lockf -t 0` on a file (see the CD packet): no persistent pid, no silent exit 0 after a reused pid. A leftover lock file does not block and a live holder makes the run stand aside (tested with a real holder).
- **Signer counter:** it must exist (CD0 creates it) and is reserved before signing; the 4-argument form is gone.
- **P3:** RN0 checks the tree's ownership BEFORE running the toolchain's `go version`; the stale "floor plus one" comments say what is true now; the build user's hostname guard is case-insensitive.

## What changed since v0.1 (the council's verdict zc-zmsg-runner-v01-be4d-v1)

- **P1 closed: the compiler is root-owned.** The runner used Homebrew's Go, which the seats' user (uid 501) owns, so any seat could have controlled the compiler whose output the release key signs. **RN0** installs the official `go1.27.0` tarball (size and sha256 pinned and independently recomputed, checked BEFORE unpacking) at `/usr/local/zmsg-go/go1.27.0`, root:wheel, no group or world write. The build script now refuses unless `go` resolves to exactly that path, every parent directory and every file in the tree is root-owned and not writable by others, and `go version` is the pinned string. `/opt/homebrew` is out of every runner PATH, including root's.
- **P1 closed: the Linux writer is checked where it is used.** RN1 copies `zeo` into a root-owned file (`/usr/local/share/zmsg-cd/zeo-linux-arm64`) and checks it there; the build copies it again into the build user's folder, checks THE COPY and builds with the copy; the signer re-checks the `zeo` inside the tar against the pin and refuses a mismatch. A seat that swaps the original changes nothing.
- **P2 closed:** the sequence is `max(server floor, last sequence this machine signed) + 1` and the signer keeps its own monotonic counter (a signed-but-undeployed sequence is never reused); the signer opens the build user's tar only after checking it holds exactly the seven members and every one is a regular file; the runner's lock holds a pid and a stale one is taken over and logged (a crash no longer stalls deploys with a silent exit 0); the runner's copy of the tar refuses a link and a failed `mktemp`.
- **P3 closed:** RN2 compares the installed scripts' sha256 with the reviewed ones (not only owner and mode), the pinned writer and the toolchain; the build user and the other CD homes are excluded from Time Machine (read back) and have a dedicated group; README wording: the build user holds ONE secret, the read-only git key.
- **Still open, stated:** nothing reads back that the git deploy key is registered read-only (the GitHub API's `read_only: true` needs a token this packet does not hold; the Architect records it when registering); a passphrase-less key per service user (the separate uid and 0700 home are the control, recorded as a deviation); alerts are the watch packet.
- **The ACL claim in v0.1 was wrong** (README:64): a Tailscale tag applies to a whole node; see the CD packet.

## What runs, and as whom

A LaunchDaemon on matormini runs `zmsg-cd-runner` as root every 5 minutes, one run at a time (a `lockf` lock the kernel drops with the process, so a crash or reboot leaves nothing stale). Root does almost nothing itself: each phase runs as its own dedicated user holding only the secret that phase needs.

| Phase | User | Secret it holds | What it can do |
|---|---|---|---|
| fetch + build | `_zs-zmsg-build` (458, new here) | ONE secret: a READ-ONLY deploy key for gold | read gold main, compile one commit with the root-owned Go. No signing key, no server key |
| sign | `_zs-zmsg-builder` (455, CD0) | the RELEASE SIGNING key | run the root-owned sign script on the tar it is handed; refuses a tar whose commit or version differs from what the runner verified |
| push | `_zs-zmsg-deployer` (456, CD0) | the server DEPLOY ssh key | speak to the server's forced-command gate and nothing else |

The server (CD1) verifies the signature, the sequence and every hash itself and proves the running binary equals the signed one. **A compromised runner can withhold a release; it cannot install one the signing key did not sign.** The merged code is only COMPILED by the build user (no repository script is run: the assembler is a pinned copy installed from a reviewed commit and pointed at the checkout; `GOPROXY=off`, `-mod=readonly`). The build user cannot read the signing key.

## Policy (tested)

- Deploys only the head of gold `main`. A new head must descend from the last deployed one; otherwise the runner goes on **HOLD** (history rewritten or main moved sideways).
- **One attempt per head.** A head that fails (build, signing, an unhealthy start with the server's automatic rollback) is not retried until a NEWER merge arrives. A server **refusal** (it does not accept our signature, sequence or names) puts the runner on HOLD.
- The sequence is **`max(the server's floor, the last sequence this machine signed) + 1`**; the runner never invents one and the signer refuses to sign a number it already signed. The version is `1.<seq/1000>.<seq%1000>`.
- A HOLD is a file in a root-only folder (`/private/var/db/zeo-service-users/zmsg-cd-state/HOLD`); only root removes it, after looking at `runs.log` in the same folder. The config is read, never sourced; an unknown key is a HOLD.
- Gold is trusted to carry only merged, approved commits (branch protection and the Architect's merge route). **The runner does not re-run `make verify`.** It does not update the server's gate or root helper: those change only through a reviewed CD1 re-run.

## Order for the operator

1. CD0, CD1, CD1b (the CD packet).
2. **RN0** (matormini, one paste, `sudo`): the root-owned Go toolchain.
3. **RN1** (matormini, one paste, `sudo`): installs everything below **without starting it** and prints the build user's PUBLIC key.
4. **The Architect registers that public key as a READ-ONLY deploy key** on `rodriveracom/zeomessenger` (title `zmsg-cd-gold-readonly`). Nothing in this packet touches GitHub.
5. **RN2** (matormini, one paste, `sudo`, with `EXPECT_CONFIRM=every-merge-deploys` typed on the line): proves the build user can read gold and the deployer can reach the gate, then loads the daemon. **From this moment every merge deploys itself.** The runner then deploys the first release itself; CD2 (the service units) follows once a release is live. To stop it later: `sudo launchctl bootout system/ac.zeo.zmsg-cd-runner` (or create a HOLD file).

`SERVER_NAME` is the server's tailnet name. `LINUX_ZEO_PATH` and `LINUX_ZEO_SHA256` are Runtime's Linux writer (the Architect gives the file and the sha256; the runner builds with exactly that file and nothing else). `PIN` is the TLS pin CD2 printed (optional; with it the runner also reads `/v1/health` over the pinned TLS after each deploy and logs a mismatch).

## RN0. The root-owned Go toolchain

**Where:** matormini Terminal, `sudo`. **What it does:** installs the Go compiler the runner builds with at `/usr/local/zmsg-go/go1.27.0`, root-owned, with no group or world write (the seats\' user owns Homebrew\'s Go, so Homebrew\'s cannot be trusted to sign what it builds). It downloads `https://go.dev/dl/go1.27.0.darwin-arm64.tar.gz` (68,303,667 bytes, sha256 `90493b3bbd5e10f91d12153198bf1994fd756399b4fec93b49b0c6e2acdeeb3e`, published by go.dev and independently recomputed on the downloaded file), checks size and sha256 BEFORE unpacking, then reads back owner, mode and `go version`. It touches nothing else. Safe to run twice.\n
```
d=$(mktemp -d)
cat > "$d/rn0-go-toolchain.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step RN0. Runs on: matormini, in the OPERATOR'S Terminal, as root:  sudo sh rn0-go-toolchain.sh
# What it does: installs the Go compiler the unattended runner builds with, at a ROOT-OWNED path nobody else can write
# (/usr/local/zmsg-go/go1.27.0). The council found that the runner's compiler was Homebrew's, which the seats' user (uid 501) owns, so any
# seat could have controlled the compiler whose output the release key signs. This installs the official release instead:
#   https://go.dev/dl/go1.27.0.darwin-arm64.tar.gz   size 68303667   sha256 90493b3bbd5e10f91d12153198bf1994fd756399b4fec93b49b0c6e2acdeeb3e
# (the sha256 was published by go.dev AND computed independently by the packet's author on the downloaded file). The download is checked
# against that sha256 BEFORE it is unpacked; the unpacked tree is made root:wheel with no group or world write; `go version` is read back.
# It touches nothing else (not /usr/local/go, not Homebrew). Safe to run twice.
STEP="rn0"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
ver=1.27.0
url="https://go.dev/dl/go$ver.darwin-arm64.tar.gz"
want_sha=90493b3bbd5e10f91d12153198bf1994fd756399b4fec93b49b0c6e2acdeeb3e
want_size=68303667
root=/usr/local/zmsg-go
dest="$root/go$ver"
if [ "$(id -u)" != 0 ]; then fail "run with sudo (you are $(id -un))"; fi
if [ "$(uname -s)" != Darwin ] @OR@ [ "$(uname -m)" != arm64 ]; then fail "this is for the Apple-silicon Mac mini"; fi
check_tree() {
  [ -x "$dest/bin/go" ] @OR@ return 1
  [ -z "$(find "$dest" \( ! -user root -o -perm -g+w -o -perm -o+w \) 2>/dev/null | head -n 1)" ] @OR@ return 1
  [ "$("$dest/bin/go" version 2>&1)" = "go version go$ver darwin/arm64" ] @OR@ return 1
  return 0
}
STAGE="already installed?"
if check_tree; then DONE=1; echo "go$ver is already installed at $dest and is root-owned"; echo "RESULT: PASS go$ver at $dest, root-owned, not writable by anyone else"; exit 0; fi
if [ -e "$dest" ]; then fail "$dest exists but is not a clean root-owned go$ver; look at it, nothing was changed"; fi
w="$(mktemp -d)"
STAGE="download"
curl -sSL --proto '=https' --tlsv1.2 --max-time 600 -o "$w/go.tar.gz" "$url" </dev/null @OR@ fail "the download failed"
[ "$(wc -c < "$w/go.tar.gz" | tr -d ' ')" = "$want_size" ] @OR@ fail "the downloaded file is not $want_size bytes; nothing was unpacked"
got="$(shasum -a 256 "$w/go.tar.gz" | cut -c1-64)"
[ "$got" = "$want_sha" ] @OR@ fail "the downloaded file has sha256 $got, not the pinned $want_sha; nothing was unpacked"
STAGE="unpack"
mkdir "$w/x"
tar -xzf "$w/go.tar.gz" -C "$w/x" @OR@ fail "the archive did not unpack"
[ -d "$w/x/go" ] && [ -x "$w/x/go/bin/go" ] @OR@ fail "the archive has no go/bin/go"
mkdir -p "$root"; chown root:wheel "$root"; chmod 0755 "$root"
mv "$w/x/go" "$dest" @OR@ fail "could not move the toolchain into place"
chown -R root:wheel "$dest"
chmod -R go-w "$dest"
STAGE="read back"
check_tree @OR@ fail "the installed tree failed the read-back (owner, mode or version)"
DONE=1
echo "RESULT: PASS go$ver installed at $dest: root-owned, no group or world write, sha256 $want_sha verified before unpacking"
ZMSG_PACKET_EOF
for n in rn0-go-toolchain.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/rn0-go-toolchain.sh")" = "75591097300c57e686c655e334e555e4490962eb9b4327658f7842d08bade6df  -" ]; then
  sudo sh "$d/rn0-go-toolchain.sh"
else
  echo "RESULT: FAIL rn0: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## RN1. Install the runner (not started)

**Where:** matormini Terminal, `sudo`. **What it does:** creates the build user and its git key, pins GitHub's ssh host key (only if its fingerprint equals GitHub's published `SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU`), installs the runner, the build script, the signer and the assembler under `/usr/local/libexec/zmsg-cd` (root-owned, hash-checked), writes the root-owned config, and installs the LaunchDaemon plist **without loading it**. It prints the build user's PUBLIC key for the Architect. Safe to run twice.

```
d=$(mktemp -d)
cat > "$d/rn1-runner-install.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step RN1. Runs on: matormini, in the OPERATOR'S Terminal, as root:  sudo sh rn1-runner-install.sh SERVER_HOST ZEO_LINUX_PATH ZEO_LINUX_SHA256 [PIN]
# What it does: installs the UNATTENDED continuous-deploy runner of the Messenger WITHOUT starting it:
#   - the build user _zs-zmsg-build (uid 458, same pattern as the other _zs-* users) and ITS key for reading gold: an ssh key that GitHub will
#     accept only as a READ-ONLY deploy key once the Architect registers its public half (printed at the end; nothing is registered by this script);
#   - GitHub's ssh host key pinned in that user's known_hosts, written only if its fingerprint equals GitHub's published SHA256:+DiY3wvvV6Tu...;
#   - the runner, its build script, the signer and the release assembler under /usr/local/libexec/zmsg-cd (root-owned, hash-checked after writing);
#   - the root-owned config /usr/local/etc/zmsg-cd/runner.conf (gold's address, the server, the pinned Linux writer);
#   - the LaunchDaemon plist (every 5 minutes) installed but NOT loaded: RN2 loads it, and that is the moment every merge starts deploying itself.
# It needs CD0 (the signer and deployer users and keys) and CD1b (the deployer's pinned server host key). Safe to run twice.
STEP="rn1"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run with sudo (you are $(id -un))"; fi
if [ "$(uname -s)" != Darwin ]; then fail "this runs on the Mac mini"; fi
if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
if [ "$#" -lt 3 ] @OR@ [ "$#" -gt 4 ]; then fail "usage: sudo sh rn1-runner-install.sh SERVER_HOST ZEO_LINUX_PATH ZEO_LINUX_SHA256 [PIN]"; fi
server="$1"; zeo="$2"; zsha="$3"; pin="${4:-}"
case "$server" in ""|-*|*[!A-Za-z0-9._-]*) fail "SERVER_HOST is not a host name";; esac
case "$zeo" in /*) ;; *) fail "ZEO_LINUX_PATH must be an absolute path";; esac
case "$zeo" in *[!A-Za-z0-9_./-]*) fail "ZEO_LINUX_PATH has a character that is not allowed";; esac
printf '%s' "$zsha" | grep -Eq '^[0-9a-f]{64}$' @OR@ fail "ZEO_LINUX_SHA256 must be 64 hex"
if [ -n "$pin" ]; then case "$pin" in sha256//*) ;; *) fail "PIN must look like sha256//BASE64";; esac; case "$pin" in *[!A-Za-z0-9+/=_/-]*) fail "PIN has a character that is not allowed";; esac; fi
[ -f "$zeo" ] && [ ! -L "$zeo" ] @OR@ fail "the Linux writer $zeo does not exist or is a link"
[ "$(shasum -a 256 "$zeo" | cut -c1-64)" = "$zsha" ] @OR@ fail "the Linux writer's sha256 is not $zsha"
base=/private/var/db/zeo-service-users
for u in _zs-zmsg-builder _zs-zmsg-deployer; do dscl . -read "/Users/$u" UniqueID >/dev/null 2>&1 @OR@ fail "$u does not exist: run step CD0 first"; done
[ -f "$base/_zs-zmsg-builder/release-signing-key" ] @OR@ fail "the signing key is missing: run step CD0 first"
[ -s "$base/_zs-zmsg-deployer/known_hosts" ] @OR@ fail "the deployer has no pinned server host key: run step CD1b first"
[ -x /usr/local/zmsg-go/go1.27.0/bin/go ] @OR@ fail "the root-owned Go toolchain is missing: run step RN0 first"
w="$(mktemp -d)"

STAGE="the build user"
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
mkgroup
n=_zs-zmsg-build; u=458
if dscl . -read "/Users/$n" UniqueID >/dev/null 2>&1; then
  got="$(dscl . -read "/Users/$n" UniqueID | awk '{print $2}')"
  [ "$got" = "$u" ] @OR@ fail "$n exists with uid $got, not $u; nothing changed"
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
mkdir -p "$base/$n"; chown "$u:459" "$base/$n"; chmod 0700 "$base/$n"
  if command -v tmutil >/dev/null 2>&1; then
    tmutil addexclusion -p "$base/$n" >/dev/null 2>&1 @OR@ true
    case "$(tmutil isexcluded "$base/$n" 2>/dev/null)" in *Excluded*) ;; *) fail "$base/$n is not excluded from Time Machine; its keys must never be copied by a backup";; esac
  fi
if [ ! -e "$base/$n/git-key" ]; then sudo -u "$n" /usr/bin/ssh-keygen -q -t ed25519 -N '' -C "zmsg-cd-gold-readonly" -f "$base/$n/git-key" </dev/null; fi
[ ! -L "$base/$n/git-key" ] @OR@ fail "the git key is a symlink"
chmod -h 0600 "$base/$n/git-key"; chown -h "$n" "$base/$n/git-key"
if sudo -u rodbot /bin/cat "$base/$n/git-key" >/dev/null 2>&1; then fail "rodbot (the seats) can read the git key; it must not"; fi

STAGE="GitHub's host key"
ssh-keyscan -T 10 -t ed25519 github.com > "$w/gh" 2>/dev/null </dev/null @OR@ true
[ "$(grep -c . "$w/gh")" = 1 ] @OR@ fail "github.com did not give exactly one ed25519 host key"
ghfp="$(ssh-keygen -lf "$w/gh" | awk '{print $2}')"
[ "$ghfp" = "SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU" ] @OR@ fail "github.com's host key is $ghfp, not the published SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU; nothing written"
install -m 0600 -o "$n" "$w/gh" "$base/$n/known_hosts"

STAGE="the runner files"
lib=/usr/local/libexec/zmsg-cd
mkdir -p "$lib" /usr/local/etc/zmsg-cd
chown root:wheel "$lib" /usr/local/etc/zmsg-cd; chmod 0755 "$lib" /usr/local/etc/zmsg-cd
cat > "$w/runner" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-cd-runner: the unattended continuous deploy of the Messenger (sow: ZEO-RT-SOW-707, council R1 to R8). Runs as ROOT from a LaunchDaemon
# every few minutes on matormini, and does as little as possible itself: each phase runs as its own dedicated user with only the secret it needs.
#   fetch   _zs-zmsg-build     reads gold main with a READ-ONLY deploy key (the only secret this user has)
#   build   _zs-zmsg-build     compiles the commit (no signing key, no server key, no network except the git fetch)
#   sign    _zs-zmsg-builder   holds the RELEASE SIGNING key; runs only the root-owned sign script on what it is handed
#   push    _zs-zmsg-deployer  holds the server DEPLOY key; speaks only to the forced-command gate
# The SERVER verifies the signature, the sequence and every hash itself and proves the running binary equals the signed one; a compromised
# runner can withhold a release but cannot install one the signing key did not sign. Policy here:
#   - only the head of gold main; a new head must descend from the last deployed head (a rewritten history puts the runner on HOLD);
#   - one attempt per head: a failed head is not retried until a newer head arrives; a server REFUSAL puts the runner on HOLD (a person looks);
#   - the sequence is max(the server's floor, the last sequence signed here) + 1, read from the gate and the signer's counter (never invented here);
#   - a hold is a file only root can remove.
# This script, its sibling scripts and the config are root-owned and installed from a reviewed commit; nothing in the repository being
# deployed is executed here (the build user runs a pinned copy of the assembler against the checkout).
# --- PATHS (begin) ---
PATH=/usr/bin:/bin:/usr/sbin:/sbin; export PATH
CONF=/usr/local/etc/zmsg-cd/runner.conf
STATE=/private/var/db/zeo-service-users/zmsg-cd-state
LIBEXEC=/usr/local/libexec/zmsg-cd
HOMEBASE=/private/var/db/zeo-service-users
SUDO=sudo
IS_ROOT="id -u"
LOCKFILE=/private/var/db/zeo-service-users/zmsg-cd-state/lock.file
LOCKF="lockf -k -t 0"
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
set -u
umask 077
BUILD=_zs-zmsg-build; SIGN=_zs-zmsg-builder; PUSH=_zs-zmsg-deployer
log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >> "$STATE/runs.log"; echo "zmsg-cd-runner: $*"; }
if [ "$($IS_ROOT)" != 0 ]; then echo "zmsg-cd-runner: must run as root" >&2; exit 2; fi
mkdir -p "$STATE"; chmod 700 "$STATE"
# one run at a time: lockf(1) holds a lock on a file for the life of the run (the kernel drops it when the process dies: no stale lock, no pid
# reuse after a reboot). The script re-executes itself under lockf once; 75 (EX_TEMPFAIL) means another run holds it.
if [ "${ZMSG_CD_LOCKED:-}" != 1 ]; then
  ZMSG_CD_LOCKED=1 $LOCKF "$LOCKFILE" /bin/sh "$0"; rc=$?
  if [ "$rc" = 75 ]; then echo "zmsg-cd-runner: another run is in progress"; exit 0; fi
  exit $rc
fi
w=""
# $w is the signer's scratch folder once it is handed over, and is then removed BY THE SIGNER (w is cleared after that): root never rm -rf's inside a tree the signer owns
cleanup() { rc=$?; rm -rf "${w:-/nonexistent}"; exit $rc; }
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
hold() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" > "$STATE/HOLD"; log "HOLD: $1"; exit 1; }
[ ! -e "$STATE/HOLD" ] @OR@ { echo "zmsg-cd-runner: ON HOLD since $(cat "$STATE/HOLD")"; exit 0; }
# ---- config: strict KEY=VALUE, never sourced ----
GOLD_URL=; SERVER_HOST=; ZEO_LINUX=; ZEO_LINUX_SHA256=; PIN=; BRANCH=main
[ -r "$CONF" ] @OR@ hold "no runner config $CONF"
while IFS= read -r line; do
  case "$line" in ""|"#"*) continue;; esac
  k="${line%%=*}"; v="${line#*=}"
  case "$k" in
    GOLD_URL|SERVER_HOST|ZEO_LINUX|ZEO_LINUX_SHA256|PIN|BRANCH) ;;
    *) hold "unknown key '$k' in the runner config";;
  esac
  case "$v" in *[!A-Za-z0-9_./:@%+=,-]*) hold "the value of $k has a character that is not allowed";; esac
  eval "$k=\$v"
done < "$CONF"
for k in GOLD_URL SERVER_HOST ZEO_LINUX ZEO_LINUX_SHA256; do eval "val=\$$k"; [ -n "$val" ] @OR@ hold "$k is not set in the runner config"; done
case "$SERVER_HOST" in -*|*[!A-Za-z0-9._-]*) hold "SERVER_HOST is not a host name";; esac
BH="$HOMEBASE/$BUILD"; DH="$HOMEBASE/$PUSH"; SH="$HOMEBASE/$SIGN"
mirror="$BH/mirror.git"
# ---- fetch (as the build user) ----
$SUDO -u "$BUILD" mkdir -p "$BH/work" "$BH/out"
[ -d "$mirror" ] @OR@ $SUDO -u "$BUILD" git init -q --bare "$mirror" @OR@ hold "could not create the mirror"
$SUDO -u "$BUILD" env GIT_SSH_COMMAND="ssh -i $BH/git-key -o IdentitiesOnly=yes -o UserKnownHostsFile=$BH/known_hosts -o StrictHostKeyChecking=yes -o BatchMode=yes -o ConnectTimeout=20" git -C "$mirror" fetch -q --no-tags "$GOLD_URL" "+refs/heads/$BRANCH:refs/heads/$BRANCH" </dev/null @OR@ { log "fetch failed (network or key); will retry"; exit 0; }
head="$($SUDO -u "$BUILD" git -C "$mirror" rev-parse "refs/heads/$BRANCH")"
printf '%s' "$head" | grep -Eq '^[0-9a-f]{40}$' @OR@ hold "the mirror's $BRANCH is not a commit"
last=""; [ -s "$STATE/last-deployed" ] && last="$(cat "$STATE/last-deployed")"
tried=""; [ -s "$STATE/last-attempted" ] && tried="$(cat "$STATE/last-attempted")"
[ "$head" != "$last" ] @OR@ { echo "zmsg-cd-runner: $head is already deployed"; exit 0; }
[ "$head" != "$tried" ] @OR@ { echo "zmsg-cd-runner: $head was already attempted and failed; waiting for a newer merge"; exit 0; }
if [ -n "$last" ]; then
  $SUDO -u "$BUILD" git -C "$mirror" merge-base --is-ancestor "$last" "$head" @OR@ hold "gold $BRANCH ($head) does not descend from the last deployed commit ($last): history was rewritten or main moved sideways"
fi
# ---- the sequence: above both the server's floor and anything this machine already signed ----
ssh_gate() { $SUDO -u "$PUSH" ssh -i "$DH/deploy-key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$DH/known_hosts" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-deploy@$SERVER_HOST" "$@"; }
st="$(ssh_gate status </dev/null 2>&1)" @OR@ { log "the server's gate did not answer status; will retry: $(printf '%s' "$st" | head -c 160)"; exit 0; }
floor="$(printf '%s\n' "$st" | sed -n 's/^floor: //p' | head -n 1)"
case "$floor" in ""|*[!0-9]*) hold "the gate's status has no numeric floor";; esac
# never reuse a sequence this machine already signed (a push that failed before the server saw it, or a manual signing): the signer keeps a counter
signed=0; [ -s "$SH/last-sequence" ] && signed="$(cat "$SH/last-sequence")"
case "$signed" in ""|*[!0-9]*) hold "the signer's sequence counter is damaged";; esac
base=$floor; [ "$signed" -gt "$base" ] && base=$signed
seq=$((base + 1))
ver="1.$((seq / 1000)).$((seq % 1000))"
log "new head $head; server floor $floor; building version $ver sequence $seq"
printf '%s\n' "$head" > "$STATE/last-attempted"
# ---- build ----
tarf="$($SUDO -u "$BUILD" sh "$LIBEXEC/zmsg-cd-build" "$head" "$ver" "$ZEO_LINUX" "$ZEO_LINUX_SHA256")" @OR@ { log "BUILD FAILED for $head"; exit 1; }
tarf="$(printf '%s\n' "$tarf" | tail -n 1)"
case "$tarf" in "$BH"/out/"$head"/release-*.tar) ;; *) hold "the build reported an unexpected path: $tarf";; esac
# ---- sign (as the signer): the tar is copied to the signer's own folder, then only the root-owned sign script runs ----
w="$(mktemp -d "$SH/cd.XXXXXX")" @OR@ hold "mktemp failed in the signer's folder"
# root works inside a folder the signer will own: it does ALL its writing there FIRST, while the folder is still root's (mode 700, nobody else can
# enter), and only then hands it over with chown -h, the file before the folder; it never follows a link there
[ -d "$w" ] && [ ! -L "$w" ] @OR@ hold "the signer's scratch folder is not a plain folder: $w"
chmod 700 "$w"
[ -f "$tarf" ] && [ ! -L "$tarf" ] @OR@ hold "the build's tar is not a regular file: $tarf"
cp "$tarf" "$w/in.tar" @OR@ hold "could not copy the build's tar"
[ -f "$w/in.tar" ] && [ ! -L "$w/in.tar" ] @OR@ hold "the copied tar is not a regular file"
chown -h "$SIGN" "$w/in.tar" && chown -h "$SIGN" "$w" @OR@ hold "could not hand the scratch folder to the signer"
# the signer writes the upload to its STDOUT, which root opened as ITS OWN file in the root-only state folder: root never reads a path in a folder the signer owns
rm -f "$STATE/up.tar" "$STATE/up.tar.new"
$SUDO -u "$SIGN" sh "$LIBEXEC/sign-release.sh" "$w/in.tar" "$seq" "$SH/release-signing-key" - "$head" "$ver" "$ZEO_LINUX_SHA256" </dev/null > "$STATE/up.tar.new"; src=$?
# the signer's folder is cleaned BY the signer (root running rm -rf inside a tree the signer owns could be walked into a link)
$SUDO -u "$SIGN" rm -rf "$w"; w=""
if [ "$src" = 75 ]; then
  # another signing (an emergency CD3 signing) holds the key's lock: this is not a refusal of the head; try again next run
  rm -f "$STATE/last-attempted" "$STATE/up.tar.new"; log "the signer is busy (another signing holds the key's lock); will retry $head on the next run"; exit 0
fi
[ "$src" = 0 ] @OR@ { rm -f "$STATE/up.tar.new"; log "SIGNING REFUSED for $head"; exit 1; }
[ -f "$STATE/up.tar.new" ] && [ ! -L "$STATE/up.tar.new" ] && [ -s "$STATE/up.tar.new" ] @OR@ { rm -f "$STATE/up.tar.new"; log "signing produced nothing usable"; exit 1; }
mv -f "$STATE/up.tar.new" "$STATE/up.tar"; chmod 644 "$STATE/up.tar"
# ---- push ----
out="$(ssh_gate deploy < "$STATE/up.tar" 2>&1)"; rc=$?
rm -f "$STATE/up.tar"
printf '%s\n' "$out" | tail -n 3 | while IFS= read -r l; do log "server: $l"; done
if [ "$rc" = 0 ]; then
  printf '%s\n' "$head" > "$STATE/last-deployed"
  if [ -n "$PIN" ]; then
    code="$(curl -sS -o /dev/null -w '%{http_code}' --max-time 10 --insecure --pinnedpubkey "$PIN" "https://$SERVER_HOST:7743/v1/health" 2>/dev/null)"
    [ "$code" = 200 ] @OR@ log "READBACK: /v1/health answered '$code' (the server's own proof passed; look at it)"
  fi
  log "DEPLOYED $head as $ver (sequence $seq)"
  exit 0
fi
case "$out" in
  *"refused:"*) hold "the server REFUSED $head: $(printf '%s' "$out" | grep refused | head -n 1 | head -c 200)";;
  *"went back to"*) log "FAILED: $head did not come up healthy; the server went back to the previous release"; exit 1;;
  *) log "FAILED: push of $head exited $rc"; exit 1;;
esac
ZMSG_PACKET_EOF
cat > "$w/build" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# zmsg-cd-build: runs as _zs-zmsg-build (NO signing key, NO deploy key, NO server access) from the runner. Builds the Linux release of ONE
# commit of the Messenger from the runner's mirror. Root-owned; the repository's own scripts are not executed except the compiler and
# `git`: deploy/linux-release.sh is the runner's PINNED COPY (installed from a reviewed commit), pointed at the checkout with --repo.
#   sh zmsg-cd-build COMMIT VERSION ZEO_LINUX_PATH ZEO_LINUX_SHA256   (the last two come from the root-owned runner config)
# Prints the release tar's path on its last line. Fails closed.
# --- PATHS (begin) ---
GOROOT_PINNED=/usr/local/zmsg-go/go1.27.0
GO_VERSION_PINNED="go version go1.27.0 darwin/arm64"
ROOT_USER=root
CHAIN_TOP=/
PATH=/usr/local/zmsg-go/go1.27.0/bin:/usr/bin:/bin:/usr/sbin:/sbin; export PATH
MIRROR=/private/var/db/zeo-service-users/_zs-zmsg-build/mirror.git
WORK=/private/var/db/zeo-service-users/_zs-zmsg-build/work
OUT=/private/var/db/zeo-service-users/_zs-zmsg-build/out
LIBEXEC=/usr/local/libexec/zmsg-cd
# --- PATHS (end) ---
set -u
umask 022
# ---- the compiler must be the root-owned, pinned one: nothing a seat (uid 501) can write may be in the toolchain's path or tree ----
gobin="$(command -v go 2>/dev/null)"
[ "$gobin" = "$GOROOT_PINNED/bin/go" ] @OR@ { echo "zmsg-cd-build: go resolves to '$gobin', not $GOROOT_PINNED/bin/go" >&2; exit 2; }
p="$GOROOT_PINNED"
while [ "$p" != "$CHAIN_TOP" ] && [ "$p" != "/" ]; do
  [ "$(stat -f %Su "$p" 2>/dev/null @OR@ stat -c %U "$p")" = "$ROOT_USER" ] @OR@ { echo "zmsg-cd-build: $p is not owned by root" >&2; exit 2; }
  m="$(stat -f %Lp "$p" 2>/dev/null @OR@ stat -c %a "$p")"
  case "$m" in *[2367]?|*[2367]) echo "zmsg-cd-build: $p is group or world writable (mode $m)" >&2; exit 2;; esac
  p="$(dirname "$p")"
done
bad="$(find "$GOROOT_PINNED" \( ! -user "$ROOT_USER" -o -perm -g+w -o -perm -o+w \) 2>/dev/null | head -n 1)"
[ -z "$bad" ] @OR@ { echo "zmsg-cd-build: the Go tree holds a file that is not root-owned or is writable by others: $bad" >&2; exit 2; }
[ "$(go version 2>&1)" = "$GO_VERSION_PINNED" ] @OR@ { echo "zmsg-cd-build: go says '$(go version 2>&1)', pinned '$GO_VERSION_PINNED'" >&2; exit 2; }
commit=${1:-}; ver=${2:-}; ZEO_LINUX=${3:-}; ZEO_LINUX_SHA256=${4:-}
printf '%s' "$commit" | grep -Eq '^[0-9a-f]{40}$' @OR@ { echo "zmsg-cd-build: COMMIT must be 40 hex" >&2; exit 2; }
printf '%s' "$ver" | grep -Eq '^[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,3}$' @OR@ { echo "zmsg-cd-build: VERSION must look like 1.2.3" >&2; exit 2; }
[ -n "$ZEO_LINUX" ] && [ -f "$ZEO_LINUX" ] && [ ! -L "$ZEO_LINUX" ] @OR@ { echo "zmsg-cd-build: no Linux writer at '$ZEO_LINUX' (the runner config names it)" >&2; exit 2; }
mkdir -p "$WORK" @OR@ exit 2
zcopy="$WORK/.zeo-linux-copy"
rm -f "$zcopy"; cp "$ZEO_LINUX" "$zcopy" @OR@ { echo "zmsg-cd-build: could not copy the Linux writer" >&2; exit 2; }
sum="$(shasum -a 256 "$zcopy" | cut -c1-64)"
[ "$sum" = "$ZEO_LINUX_SHA256" ] @OR@ { echo "zmsg-cd-build: the Linux writer's sha256 is $sum, the runner config pins $ZEO_LINUX_SHA256" >&2; rm -f "$zcopy"; exit 2; }
w="$WORK/$commit"
rm -rf "$w" "$OUT/$commit"
mkdir -p "$WORK" "$OUT/$commit"
git clone -q --no-hardlinks --no-checkout "$MIRROR" "$w" @OR@ { echo "zmsg-cd-build: clone failed" >&2; exit 1; }
git -C "$w" checkout -q --detach "$commit" @OR@ { echo "zmsg-cd-build: that commit is not in the mirror" >&2; exit 1; }
[ "$(git -C "$w" rev-parse HEAD)" = "$commit" ] @OR@ { echo "zmsg-cd-build: checkout is not at $commit" >&2; exit 1; }
GOPROXY=off GOFLAGS=-mod=readonly GOTOOLCHAIN=local CGO_ENABLED=0 ZMSG_RELEASE_VERSION="$ver" sh "$LIBEXEC/linux-release.sh" --repo "$w" --zeo "$zcopy" --out "$OUT/$commit" >&2 @OR@ { echo "zmsg-cd-build: the release assembler failed" >&2; exit 1; }
tarf="$(ls "$OUT/$commit"/release-*.tar 2>/dev/null | head -n 1)"
[ -f "$tarf" ] @OR@ { echo "zmsg-cd-build: no release tar was produced" >&2; exit 1; }
rm -rf "$w"
echo "$tarf"
ZMSG_PACKET_EOF
cat > "$w/sign" <<'ZMSG_PACKET_EOF'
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
cat > "$w/assemble" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# linux-release.sh - assemble the Linux (arm64) release of the messenger SERVER (sow: ZEO-RT-SOW-707). It does not sign, stage or
# install anything and touches no store: it builds one tarball and prints the two hashes a human then reviews.
#   bash deploy/linux-release.sh --zeo /path/to/linux-arm64/zeo --out DIR
# The tarball holds exactly: zmsgd (cross-built, static), zeo (the Linux writer you name), zmsg (the CLI with its writer pin set to
# THAT zeo's sha256: the only line that differs from bin/zmsg), zmsg-remote, zmsg-manifest, SHA256SUMS and release.json. The deploy
# gate on the server accepts only these names and only a release whose SHA256SUMS hashes to a pin the operator wrote by hand.
# Output: DIR/release-<version>.tar, DIR/SHA256SUMS, and on stdout the version, the sha256 of the tar and the sha256 of SHA256SUMS
# (THE PIN). Deterministic: the same inputs give the same bytes.
set -uo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
zeo=""; out=""
while [ $# -gt 0 ]; do case "$1" in
  --zeo) zeo=${2:-}; shift 2;;
  --out) out=${2:-}; shift 2;;
  --repo) here=$(cd "${2:-/nonexistent}" 2>/dev/null && pwd) @OR@ { echo "linux-release: --repo must name a checkout" >&2; exit 2; }; shift 2;;
  *) echo "usage: linux-release.sh --zeo PATH --out DIR" >&2; exit 2;; esac; done
[ -n "$zeo" ] && [ -f "$zeo" ] @OR@ { echo "linux-release: --zeo must name the Linux writer file" >&2; exit 2; }
[ -n "$out" ] @OR@ { echo "linux-release: --out DIR is required" >&2; exit 2; }
if [ -n "$(git -C "$here" status --porcelain --untracked-files=no 2>/dev/null)" ]; then echo "linux-release: the working tree has uncommitted changes; a release is built from a commit" >&2; exit 2; fi
head=$(git -C "$here" rev-parse HEAD) @OR@ exit 2
short=${head:0:12}
ver=${ZMSG_RELEASE_VERSION:-}
[ -n "$ver" ] @OR@ { echo "linux-release: set ZMSG_RELEASE_VERSION to a version like 1.2.3 (the release is <version>-<12 hex of the commit>)" >&2; exit 2; }
[[ "$ver" =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]] @OR@ { echo "linux-release: the version must look like 1.2.3" >&2; exit 2; }
rel="$ver-$short"
zeosha=$(shasum -a 256 "$zeo" | cut -c1-64)
case "$(file -b "$zeo")" in *ELF*aarch64*|*ELF*ARM\ aarch64*) ;; *) echo "linux-release: $zeo is not a Linux arm64 (ELF aarch64) executable: $(file -b "$zeo")" >&2; exit 2;; esac
mkdir -p "$out"; out=$(cd "$out" && pwd -P)
stage=$(mktemp -d "${TMPDIR:-/tmp}/zmsg-linux-release.XXXXXX"); trap 'rm -rf "${stage:?}"' EXIT
r=$stage/$rel; mkdir -p "$r"
( cd "$here" && CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -trimpath -buildvcs=false -ldflags "-s -w -buildid= -X main.buildHead=$short" -o "$r/zmsgd" ./cmd/zmsgd ) @OR@ { echo "linux-release: go build failed" >&2; exit 1; }
cp "$zeo" "$r/zeo"
grep -q '^ZEO_SHA256=[0-9a-f]\{64\}$' "$here/bin/zmsg" @OR@ { echo "linux-release: bin/zmsg has no ZEO_SHA256= line to repin" >&2; exit 1; }
sed "s/^ZEO_SHA256=[0-9a-f]\{64\}\$/ZEO_SHA256=$zeosha/" "$here/bin/zmsg" > "$r/zmsg"
cp "$here/bin/zmsg-remote" "$r/zmsg-remote"; cp "$here/bin/zmsg-manifest" "$r/zmsg-manifest"
chmod 0755 "$r/zmsgd" "$r/zeo" "$r/zmsg" "$r/zmsg-remote" "$r/zmsg-manifest"
cat > "$r/release.json" <<JSON
{"schema":"zeomessenger.linux-release/v1","version":"$ver","commit":"$head","target":"linux/arm64","writer_sha256":"$zeosha","files":["zmsgd","zeo","zmsg","zmsg-remote","zmsg-manifest"]}
JSON
( cd "$r" && shasum -a 256 zeo zmsg zmsg-remote zmsg-manifest zmsgd release.json > SHA256SUMS )
find "$r" -exec touch -t 202001010000 {} +
tarfile="$out/release-$rel.tar"
( cd "$r" && COPYFILE_DISABLE=1 tar --uid 0 --gid 0 --uname root --gname root -cf "$tarfile" release.json SHA256SUMS zeo zmsg zmsg-remote zmsg-manifest zmsgd )
cp "$r/SHA256SUMS" "$out/SHA256SUMS-$rel"
echo "version: $rel"
echo "writer: sha256 $zeosha"
echo "tar: $tarfile sha256 $(shasum -a 256 "$tarfile" | cut -c1-64)"
echo "PIN (the sha256 of SHA256SUMS; the operator writes: $rel <this>): $(shasum -a 256 "$r/SHA256SUMS" | cut -c1-64)"
ZMSG_PACKET_EOF
chk() { [ "$(shasum -a 256 "$w/$1" | cut -c1-64)" = "$2" ] @OR@ fail "the $1 script text was damaged in the paste"; }
chk runner "f9119efd9ad82d6238a554a36b8bff19dddd1fb80cf3b6ac5e997d0e9cdf0c92"; chk build "714722ded863440bef5b87d129899c144ebf78346444dbc153ce557a91533237"; chk sign "fb55647d270ad1e39718d88893669abc968aa3f88b3f5284de18529d6278a730"; chk assemble "45231a5867ea576492e453ee7e2a05959695ac76d3618d062e1f7a733677473f"
install -m 0755 -o root -g wheel "$w/runner" "$lib/zmsg-cd-runner"
install -m 0755 -o root -g wheel "$w/build" "$lib/zmsg-cd-build"
install -m 0755 -o root -g wheel "$w/sign" "$lib/sign-release.sh"
install -m 0755 -o root -g wheel "$w/assemble" "$lib/linux-release.sh"
{
  echo "# written by RN1; root-owned; read by zmsg-cd-runner (never sourced)"
  echo "GOLD_URL=git@github.com:rodriveracom/zeomessenger.git"
  echo "SERVER_HOST=$server"
  echo "ZEO_LINUX=/usr/local/share/zmsg-cd/zeo-linux-arm64"
  echo "ZEO_LINUX_SHA256=$zsha"
  if [ -n "$pin" ]; then echo "PIN=$pin"; fi
  echo "BRANCH=main"
} > "$w/conf"
install -m 0644 -o root -g wheel "$w/conf" /usr/local/etc/zmsg-cd/runner.conf
# the Linux writer is COPIED to a root-owned place and checked there: the runner never uses the seat-writable original
mkdir -p /usr/local/share/zmsg-cd; chown root:wheel /usr/local/share/zmsg-cd; chmod 0755 /usr/local/share/zmsg-cd
cp "$zeo" "$w/zeo-copy"
[ "$(shasum -a 256 "$w/zeo-copy" | cut -c1-64)" = "$zsha" ] @OR@ fail "the copy of the Linux writer does not have the pinned sha256"
install -m 0644 -o root -g wheel "$w/zeo-copy" /usr/local/share/zmsg-cd/zeo-linux-arm64
[ "$(shasum -a 256 /usr/local/share/zmsg-cd/zeo-linux-arm64 | cut -c1-64)" = "$zsha" ] @OR@ fail "the installed Linux writer does not read back with the pinned sha256"
mkdir -p "$base/zmsg-cd-state"; chown root:wheel "$base/zmsg-cd-state"; chmod 0700 "$base/zmsg-cd-state"
cat > "$w/plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>ac.zeo.zmsg-cd-runner</string>
  <key>ProgramArguments</key><array><string>/bin/sh</string><string>/usr/local/libexec/zmsg-cd/zmsg-cd-runner</string></array>
  <key>StartInterval</key><integer>300</integer>
  <key>RunAtLoad</key><false/>
  <key>UserName</key><string>root</string>
  <key>StandardOutPath</key><string>/private/var/db/zeo-service-users/zmsg-cd-state/launchd.log</string>
  <key>StandardErrorPath</key><string>/private/var/db/zeo-service-users/zmsg-cd-state/launchd.log</string>
  <key>ThrottleInterval</key><integer>60</integer>
  <key>Umask</key><integer>63</integer>
</dict>
</plist>
PLIST
plutil -lint "$w/plist" >/dev/null @OR@ fail "the plist is not valid"
install -m 0644 -o root -g wheel "$w/plist" /Library/LaunchDaemons/ac.zeo.zmsg-cd-runner.plist

STAGE="readback"
for f in zmsg-cd-runner zmsg-cd-build sign-release.sh linux-release.sh; do ls -l "$lib/$f"; done
ls -l /usr/local/etc/zmsg-cd/runner.conf /Library/LaunchDaemons/ac.zeo.zmsg-cd-runner.plist
cat /usr/local/etc/zmsg-cd/runner.conf
if launchctl print system/ac.zeo.zmsg-cd-runner >/dev/null 2>&1; then echo "NOTE: the runner is already loaded"; else echo "the runner is installed and NOT loaded (RN2 loads it)"; fi
gp="$(cat "$base/$n/git-key.pub")"
fp="$(ssh-keygen -lf "$base/$n/git-key.pub" | awk '{print $2}')"
DONE=1
echo "--- for the Architect: register this PUBLIC key as a READ-ONLY deploy key on rodriveracom/zeomessenger (title zmsg-cd-gold-readonly) ---"
echo "$gp"
echo "RESULT: PASS runner installed, not loaded; git read key $fp (register it read-only, then run RN2); Linux writer pinned $zsha; server $server"
ZMSG_OUTER_EOF
for n in rn1-runner-install.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/rn1-runner-install.sh")" = "38858dbcb5b794a89dcfbba7ef8839d33f21c9dff2cb4894131b0568f636b63d  -" ]; then
  sudo sh "$d/rn1-runner-install.sh" SERVER_NAME LINUX_ZEO_PATH LINUX_ZEO_SHA256 PIN
else
  echo "RESULT: FAIL rn1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## RN2. Start it: every merge deploys itself

**Where:** matormini Terminal, `sudo`. **What it does:** refuses unless you type the confirmation; checks the installed files are root-owned, that the build user can read gold (so the key was registered), that the deployer reaches the gate and the gate reports a sequence floor; then loads the daemon and starts one run now and shows the log. Refuses while a HOLD file exists.

```
d=$(mktemp -d)
cat > "$d/rn2-runner-enable.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step RN2. Runs on: matormini, in the OPERATOR'S Terminal, as root:  sudo env EXPECT_CONFIRM=every-merge-deploys sh rn2-runner-enable.sh
# THIS IS THE MOMENT EVERY MERGE TO GOLD MAIN STARTS DEPLOYING ITSELF. It first proves the pieces work, then loads the LaunchDaemon:
#   1. the build user can READ gold with its key (so the Architect registered the read-only deploy key);
#   2. the deployer can reach the server's gate over the tailnet with its pinned host key and read the sequence floor;
#   3. the config, the scripts and the plist are the root-owned ones RN1 installed.
# Then it loads the daemon (every 5 minutes), starts one run now, and shows the runner's log. A HOLD file stops the runner until root removes it.
# Refuses unless you type EXPECT_CONFIRM=every-merge-deploys: loading this is a decision, not a check.
STEP="rn2"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
if [ "$(id -u)" != 0 ]; then fail "run with sudo"; fi
if [ "${EXPECT_CONFIRM:-}" != every-merge-deploys ]; then fail "type EXPECT_CONFIRM=every-merge-deploys on the command line: this makes every merge to gold main deploy itself"; fi
base=/private/var/db/zeo-service-users
lib=/usr/local/libexec/zmsg-cd; conf=/usr/local/etc/zmsg-cd/runner.conf; plist=/Library/LaunchDaemons/ac.zeo.zmsg-cd-runner.plist
STAGE="installed files"
for f in "$lib/zmsg-cd-runner" "$lib/zmsg-cd-build" "$lib/sign-release.sh" "$lib/linux-release.sh" "$conf" "$plist"; do
  [ -f "$f" ] @OR@ fail "$f is missing: run RN1 first"
  [ "$(stat -f %Su "$f")" = root ] @OR@ fail "$f is not owned by root"
  m="$(stat -f %Lp "$f")"; case "$m" in 755|644) ;; *) fail "$f has mode $m";; esac
done
STAGE="the installed scripts are exactly the reviewed ones"
chkh() { [ "$(shasum -a 256 "$1" | cut -c1-64)" = "$2" ] @OR@ fail "$1 does not have the reviewed sha256 $2 (was it changed after RN1?)"; }
chkh "$lib/zmsg-cd-runner" "f9119efd9ad82d6238a554a36b8bff19dddd1fb80cf3b6ac5e997d0e9cdf0c92"; chkh "$lib/zmsg-cd-build" "714722ded863440bef5b87d129899c144ebf78346444dbc153ce557a91533237"; chkh "$lib/sign-release.sh" "fb55647d270ad1e39718d88893669abc968aa3f88b3f5284de18529d6278a730"; chkh "$lib/linux-release.sh" "45231a5867ea576492e453ee7e2a05959695ac76d3618d062e1f7a733677473f"
zeo_conf="$(sed -n 's/^ZEO_LINUX=//p' "$conf")"; zeo_sha="$(sed -n 's/^ZEO_LINUX_SHA256=//p' "$conf")"
[ "$(shasum -a 256 "$zeo_conf" | cut -c1-64)" = "$zeo_sha" ] @OR@ fail "the pinned Linux writer $zeo_conf does not match the config's sha256"
[ "$(stat -f %Su "$zeo_conf")" = root ] @OR@ fail "the pinned Linux writer is not owned by root"
[ "$(/usr/local/zmsg-go/go1.27.0/bin/go version 2>&1)" = "go version go1.27.0 darwin/arm64" ] @OR@ fail "the root-owned Go toolchain is missing or not go1.27.0 (RN0)"
[ ! -e "$base/zmsg-cd-state/HOLD" ] @OR@ fail "the runner is on HOLD ($(cat "$base/zmsg-cd-state/HOLD")); a person must look and remove the file"
gold="$(sed -n 's/^GOLD_URL=//p' "$conf")"; server="$(sed -n 's/^SERVER_HOST=//p' "$conf")"
[ -n "$gold" ] && [ -n "$server" ] @OR@ fail "the config has no GOLD_URL or SERVER_HOST"
STAGE="the build user reads gold"
head="$(sudo -u _zs-zmsg-build env GIT_SSH_COMMAND="ssh -i $base/_zs-zmsg-build/git-key -o IdentitiesOnly=yes -o UserKnownHostsFile=$base/_zs-zmsg-build/known_hosts -o StrictHostKeyChecking=yes -o BatchMode=yes -o ConnectTimeout=20" git ls-remote "$gold" refs/heads/main </dev/null 2>&1)" @OR@ fail "the build user cannot read gold ($(printf '%s' "$head" | head -c 160)); has the Architect registered the read-only deploy key?"
echo "gold main: $head"
STAGE="the deployer reaches the gate"
st="$(sudo -u _zs-zmsg-deployer ssh -i "$base/_zs-zmsg-deployer/deploy-key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$base/_zs-zmsg-deployer/known_hosts" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-deploy@$server" status </dev/null 2>&1)" @OR@ fail "the deployer cannot reach the server's gate ($(printf '%s' "$st" | head -c 160))"
echo "$st"
case "$st" in *"floor: "[0-9]*) ;; *) fail "the gate's status has no sequence floor (is the CD packet's gate current?)";; esac
STAGE="load the daemon"
if launchctl print system/ac.zeo.zmsg-cd-runner >/dev/null 2>&1; then echo "the daemon is already loaded"; else launchctl bootstrap system "$plist"; fi
launchctl kickstart -k system/ac.zeo.zmsg-cd-runner
sleep 20
echo "--- runner log (last lines) ---"
tail -n 8 "$base/zmsg-cd-state/runs.log" 2>/dev/null @OR@ echo "(no runs.log yet: the first run may still be building; look again in a minute)"
DONE=1
echo "RESULT: PASS the runner is loaded: every merge to gold main now deploys itself (checked every 5 minutes; a HOLD file stops it)"
ZMSG_PACKET_EOF
for n in rn2-runner-enable.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/rn2-runner-enable.sh")" = "1e041860ca6598a1c502219ebc64bd5fe0089e115bfbfeb57f1f05585bd7004e  -" ]; then
  sudo env EXPECT_CONFIRM=every-merge-deploys sh "$d/rn2-runner-enable.sh"
else
  echo "RESULT: FAIL rn2: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## What is NOT done (honest)

- **Never run on matormini or against the real gold and server.** The whole loop is tested in a sandbox on this Mac: a local bare repository plays gold, the real cross-compiled build, real `ssh-keygen -Y` signatures, the REAL gate and root helper (stubs only for systemctl, ss, /proc, sudo, chown and ssh itself). `tests/cd-runner-v1.sh` (29 cases): first deploy, nothing new, a merge deploys with the next sequence, an unhealthy head is rolled back by the server and NOT retried, a newer merge then deploys, a rewritten history = HOLD, a server refusal = HOLD, config problems = HOLD, a wrong Linux writer fails the build, the signer refuses a false commit or version. mutations of the runner, build script and signer, all killed (listed in the verdict reply).
- RN0, RN1 and RN2 are tested in a sandbox with stubs (`tests/rn0-test.sh` 6, `tests/rn-test.sh` 16): `dscl`, `launchctl` and `sudo` are not the real ones.
- **Runtime's Linux `zeo` is not signed or executed on Linux yet**; the runner only pins and builds with it.
- **No alert yet** when the runner goes on HOLD or fails; the log is `runs.log`. The alert watch is the next item.
- The first run after RN2 deploys gold's current head even if CD3 already deployed it (the runner does not know that yet): harmless, a new sequence.
- The Go toolchain is the official `go1.27.0` at a root-owned path (RN0). No third-party Go modules exist in the repository today; adding one would make the offline build fail loudly (`GOPROXY=off`), which is the intent.
- Merged code is compiled, not executed, but a malicious `go:embed` or linker flag path could still try to read files the build user can read (its own folder only).

## Pinned scripts

`SHA256SUMS` beside this file; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block prints its own expected hashes and refuses to run on a mismatch. The four runner scripts are embedded in `rn1-runner-install.sh` and also kept as files, the same bytes as `deploy/cd/runner/`, `deploy/cd/sign-release.sh` and `deploy/linux-release.sh` in the code repository.
