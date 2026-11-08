# The unattended continuous-deploy runner (runner packet v0.1, DRAFT for the council)

**For:** the operator (two pastes) with the Architect; the council for the design. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 (coordinates ZEO-RT-SOW-707). The operator's priority: **every merge to gold main deploys itself.**
**Status: DRAFT for the council.** Nothing here is pasted until the council has approved it. It needs the CD packet (CD0, CD1, CD1b, a first release by CD3) and, for the deployer's pinned server key, nothing else.

## What runs, and as whom

A LaunchDaemon on matormini runs `zmsg-cd-runner` as root every 5 minutes. Root does almost nothing itself: each phase runs as its own dedicated user holding only the secret that phase needs.

| Phase | User | Secret it holds | What it can do |
|---|---|---|---|
| fetch + build | `_zs-zmsg-build` (458, new here) | a READ-ONLY deploy key for gold | read gold main, compile one commit. No signing key, no server key |
| sign | `_zs-zmsg-builder` (455, CD0) | the RELEASE SIGNING key | run the root-owned sign script on the tar it is handed; refuses a tar whose commit or version differs from what the runner verified |
| push | `_zs-zmsg-deployer` (456, CD0) | the server DEPLOY ssh key | speak to the server's forced-command gate and nothing else |

The server (CD1) verifies the signature, the sequence and every hash itself and proves the running binary equals the signed one. **A compromised runner can withhold a release; it cannot install one the signing key did not sign.** The merged code is only COMPILED by the build user (no repository script is run: the assembler is a pinned copy installed from a reviewed commit and pointed at the checkout; `GOPROXY=off`, `-mod=readonly`). The build user cannot read the signing key.

## Policy (tested)

- Deploys only the head of gold `main`. A new head must descend from the last deployed one; otherwise the runner goes on **HOLD** (history rewritten or main moved sideways).
- **One attempt per head.** A head that fails (build, signing, an unhealthy start with the server's automatic rollback) is not retried until a NEWER merge arrives. A server **refusal** (it does not accept our signature, sequence or names) puts the runner on HOLD.
- The sequence is **the server's floor plus one**, read from the gate; the runner never invents one. The version is `1.<seq/1000>.<seq%1000>`.
- A HOLD is a file in a root-only folder (`/private/var/db/zeo-service-users/zmsg-cd-state/HOLD`); only root removes it, after looking at `runs.log` in the same folder. The config is read, never sourced; an unknown key is a HOLD.
- Gold is trusted to carry only merged, approved commits (branch protection and the Architect's merge route). **The runner does not re-run `make verify`.** It does not update the server's gate or root helper: those change only through a reviewed CD1 re-run.

## Order for the operator

1. CD0, CD1, CD1b, then the first release by CD3 and CD2 (the CD packet).
2. **RN1** (matormini, one paste, `sudo`): installs everything below **without starting it** and prints the build user's PUBLIC key.
3. **The Architect registers that public key as a READ-ONLY deploy key** on `rodriveracom/zeomessenger` (title `zmsg-cd-gold-readonly`). Nothing in this packet touches GitHub.
4. **RN2** (matormini, one paste, `sudo`, with `EXPECT_CONFIRM=every-merge-deploys` typed on the line): proves the build user can read gold and the deployer can reach the gate, then loads the daemon. **From this moment every merge deploys itself.** To stop it later: `sudo launchctl bootout system/ac.zeo.zmsg-cd-runner` (or create a HOLD file).

`SERVER_NAME` is the server's tailnet name. `LINUX_ZEO_PATH` and `LINUX_ZEO_SHA256` are Runtime's Linux writer (the Architect gives the file and the sha256; the runner builds with exactly that file and nothing else). `PIN` is the TLS pin CD2 printed (optional; with it the runner also reads `/v1/health` over the pinned TLS after each deploy and logs a mismatch).

## RN1. Install the runner (not started)

**Where:** matormini Terminal, `sudo`. **What it does:** creates the build user and its git key, pins GitHub's ssh host key (only if its fingerprint equals GitHub's published `SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU`), installs the runner, the build script, the signer and the assembler under `/usr/local/libexec/zmsg-cd` (root-owned, hash-checked), writes the root-owned config, and installs the LaunchDaemon plist **without loading it**. It prints the build user's PUBLIC key for the Architect. Safe to run twice.

```
d=$(mktemp -d)
cat > "$d/rn1-runner-install.sh" <<'ZMSG_OUTER_EOF'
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
if [ "$(hostname -s)" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
if [ "$#" -lt 3 ] || [ "$#" -gt 4 ]; then fail "usage: sudo sh rn1-runner-install.sh SERVER_HOST ZEO_LINUX_PATH ZEO_LINUX_SHA256 [PIN]"; fi
server="$1"; zeo="$2"; zsha="$3"; pin="${4:-}"
case "$server" in ""|-*|*[!A-Za-z0-9._-]*) fail "SERVER_HOST is not a host name";; esac
case "$zeo" in /*) ;; *) fail "ZEO_LINUX_PATH must be an absolute path";; esac
case "$zeo" in *[!A-Za-z0-9_./-]*) fail "ZEO_LINUX_PATH has a character that is not allowed";; esac
printf '%s' "$zsha" | grep -Eq '^[0-9a-f]{64}$' || fail "ZEO_LINUX_SHA256 must be 64 hex"
if [ -n "$pin" ]; then case "$pin" in sha256//*) ;; *) fail "PIN must look like sha256//BASE64";; esac; case "$pin" in *[!A-Za-z0-9+/=_/-]*) fail "PIN has a character that is not allowed";; esac; fi
[ -f "$zeo" ] || fail "the Linux writer $zeo does not exist"
[ "$(shasum -a 256 "$zeo" | cut -c1-64)" = "$zsha" ] || fail "the Linux writer's sha256 is not $zsha"
base=/private/var/db/zeo-service-users
for u in _zs-zmsg-builder _zs-zmsg-deployer; do dscl . -read "/Users/$u" UniqueID >/dev/null 2>&1 || fail "$u does not exist: run step CD0 first"; done
[ -f "$base/_zs-zmsg-builder/release-signing-key" ] || fail "the signing key is missing: run step CD0 first"
[ -s "$base/_zs-zmsg-deployer/known_hosts" ] || fail "the deployer has no pinned server host key: run step CD1b first"
command -v go >/dev/null 2>&1 || fail "go is not installed for the build"
w="$(mktemp -d)"

STAGE="the build user"
n=_zs-zmsg-build; u=458
if dscl . -read "/Users/$n" UniqueID >/dev/null 2>&1; then
  got="$(dscl . -read "/Users/$n" UniqueID | awk '{print $2}')"
  [ "$got" = "$u" ] || fail "$n exists with uid $got, not $u; nothing changed"
else
  if dscl . -list /Users UniqueID | awk -v u="$u" '$2 == u { found = 1 } END { exit found ? 0 : 1 }'; then fail "uid $u is already used by another user; nothing changed"; fi
  dscl . -create "/Users/$n"
  dscl . -create "/Users/$n" UniqueID "$u"
  dscl . -create "/Users/$n" PrimaryGroupID 20
  dscl . -create "/Users/$n" UserShell /usr/bin/false
  dscl . -create "/Users/$n" RealName "$n"
  dscl . -create "/Users/$n" NFSHomeDirectory "$base/$n"
  dscl . -create "/Users/$n" IsHidden 1
  echo "created $n (uid $u)"
fi
mkdir -p "$base/$n"; chown "$u:20" "$base/$n"; chmod 0700 "$base/$n"
if [ ! -e "$base/$n/git-key" ]; then sudo -u "$n" /usr/bin/ssh-keygen -q -t ed25519 -N '' -C "zmsg-cd-gold-readonly" -f "$base/$n/git-key" </dev/null; fi
chmod 0600 "$base/$n/git-key"; chown "$n" "$base/$n/git-key"
if sudo -u rodbot /bin/cat "$base/$n/git-key" >/dev/null 2>&1; then fail "rodbot (the seats) can read the git key; it must not"; fi

STAGE="GitHub's host key"
ssh-keyscan -T 10 -t ed25519 github.com > "$w/gh" 2>/dev/null </dev/null || true
[ "$(grep -c . "$w/gh")" = 1 ] || fail "github.com did not give exactly one ed25519 host key"
ghfp="$(ssh-keygen -lf "$w/gh" | awk '{print $2}')"
[ "$ghfp" = "SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU" ] || fail "github.com's host key is $ghfp, not the published SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU; nothing written"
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
#   - the sequence is the server's floor plus one, read from the gate (never invented here);
#   - a hold is a file only root can remove.
# This script, its sibling scripts and the config are root-owned and installed from a reviewed commit; nothing in the repository being
# deployed is executed here (the build user runs a pinned copy of the assembler against the checkout).
# --- PATHS (begin) ---
PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin; export PATH
CONF=/usr/local/etc/zmsg-cd/runner.conf
STATE=/private/var/db/zeo-service-users/zmsg-cd-state
LIBEXEC=/usr/local/libexec/zmsg-cd
HOMEBASE=/private/var/db/zeo-service-users
SUDO=sudo
IS_ROOT="id -u"
# --- PATHS (end) ---
LC_ALL=C; export LC_ALL
set -u
umask 077
BUILD=_zs-zmsg-build; SIGN=_zs-zmsg-builder; PUSH=_zs-zmsg-deployer
log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >> "$STATE/runs.log"; echo "zmsg-cd-runner: $*"; }
if [ "$($IS_ROOT)" != 0 ]; then echo "zmsg-cd-runner: must run as root" >&2; exit 2; fi
mkdir -p "$STATE"; chmod 700 "$STATE"
if ! mkdir "$STATE/lock" 2>/dev/null; then echo "zmsg-cd-runner: another run is in progress"; exit 0; fi
w=""
cleanup() { rc=$?; rm -rf "${w:-/nonexistent}"; rmdir "$STATE/lock" 2>/dev/null; exit $rc; }
trap cleanup EXIT
trap 'exit 130' INT HUP TERM
hold() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" > "$STATE/HOLD"; log "HOLD: $1"; exit 1; }
[ ! -e "$STATE/HOLD" ] || { echo "zmsg-cd-runner: ON HOLD since $(cat "$STATE/HOLD")"; exit 0; }
# ---- config: strict KEY=VALUE, never sourced ----
GOLD_URL=; SERVER_HOST=; ZEO_LINUX=; ZEO_LINUX_SHA256=; PIN=; BRANCH=main
[ -r "$CONF" ] || hold "no runner config $CONF"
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
for k in GOLD_URL SERVER_HOST ZEO_LINUX ZEO_LINUX_SHA256; do eval "val=\$$k"; [ -n "$val" ] || hold "$k is not set in the runner config"; done
case "$SERVER_HOST" in -*|*[!A-Za-z0-9._-]*) hold "SERVER_HOST is not a host name";; esac
BH="$HOMEBASE/$BUILD"; DH="$HOMEBASE/$PUSH"; SH="$HOMEBASE/$SIGN"
mirror="$BH/mirror.git"
# ---- fetch (as the build user) ----
$SUDO -u "$BUILD" mkdir -p "$BH/work" "$BH/out"
[ -d "$mirror" ] || $SUDO -u "$BUILD" git init -q --bare "$mirror" || hold "could not create the mirror"
$SUDO -u "$BUILD" env GIT_SSH_COMMAND="ssh -i $BH/git-key -o IdentitiesOnly=yes -o UserKnownHostsFile=$BH/known_hosts -o StrictHostKeyChecking=yes -o BatchMode=yes -o ConnectTimeout=20" git -C "$mirror" fetch -q --no-tags "$GOLD_URL" "+refs/heads/$BRANCH:refs/heads/$BRANCH" </dev/null || { log "fetch failed (network or key); will retry"; exit 0; }
head="$($SUDO -u "$BUILD" git -C "$mirror" rev-parse "refs/heads/$BRANCH")"
printf '%s' "$head" | grep -Eq '^[0-9a-f]{40}$' || hold "the mirror's $BRANCH is not a commit"
last=""; [ -s "$STATE/last-deployed" ] && last="$(cat "$STATE/last-deployed")"
tried=""; [ -s "$STATE/last-attempted" ] && tried="$(cat "$STATE/last-attempted")"
[ "$head" != "$last" ] || { echo "zmsg-cd-runner: $head is already deployed"; exit 0; }
[ "$head" != "$tried" ] || { echo "zmsg-cd-runner: $head was already attempted and failed; waiting for a newer merge"; exit 0; }
if [ -n "$last" ]; then
  $SUDO -u "$BUILD" git -C "$mirror" merge-base --is-ancestor "$last" "$head" || hold "gold $BRANCH ($head) does not descend from the last deployed commit ($last): history was rewritten or main moved sideways"
fi
# ---- the sequence: the server's floor plus one ----
ssh_gate() { $SUDO -u "$PUSH" ssh -i "$DH/deploy-key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$DH/known_hosts" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-deploy@$SERVER_HOST" "$@"; }
st="$(ssh_gate status </dev/null 2>&1)" || { log "the server's gate did not answer status; will retry: $(printf '%s' "$st" | head -c 160)"; exit 0; }
floor="$(printf '%s\n' "$st" | sed -n 's/^floor: //p' | head -n 1)"
case "$floor" in ""|*[!0-9]*) hold "the gate's status has no numeric floor";; esac
seq=$((floor + 1))
ver="1.$((seq / 1000)).$((seq % 1000))"
log "new head $head; server floor $floor; building version $ver sequence $seq"
printf '%s\n' "$head" > "$STATE/last-attempted"
# ---- build ----
tarf="$($SUDO -u "$BUILD" sh "$LIBEXEC/zmsg-cd-build" "$head" "$ver" "$ZEO_LINUX" "$ZEO_LINUX_SHA256")" || { log "BUILD FAILED for $head"; exit 1; }
tarf="$(printf '%s\n' "$tarf" | tail -n 1)"
case "$tarf" in "$BH"/out/"$head"/release-*.tar) ;; *) hold "the build reported an unexpected path: $tarf";; esac
# ---- sign (as the signer): the tar is copied to the signer's own folder, then only the root-owned sign script runs ----
w="$(mktemp -d "$SH/cd.XXXXXX")"; chown "$SIGN" "$w"; chmod 700 "$w"
cp "$tarf" "$w/in.tar"; chown "$SIGN" "$w/in.tar"
$SUDO -u "$SIGN" sh "$LIBEXEC/sign-release.sh" "$w/in.tar" "$seq" "$SH/release-signing-key" "$w/up.tar" "$head" "$ver" </dev/null || { log "SIGNING REFUSED for $head"; exit 1; }
[ -s "$w/up.tar" ] || { log "signing produced nothing"; exit 1; }
# ---- push ----
cp "$w/up.tar" "$STATE/up.tar"; chmod 644 "$STATE/up.tar"
out="$(ssh_gate deploy < "$STATE/up.tar" 2>&1)"; rc=$?
rm -f "$STATE/up.tar"
printf '%s\n' "$out" | tail -n 3 | while IFS= read -r l; do log "server: $l"; done
if [ "$rc" = 0 ]; then
  printf '%s\n' "$head" > "$STATE/last-deployed"
  if [ -n "$PIN" ]; then
    code="$(curl -sS -o /dev/null -w '%{http_code}' --max-time 10 --insecure --pinnedpubkey "$PIN" "https://$SERVER_HOST:7743/v1/health" 2>/dev/null)"
    [ "$code" = 200 ] || log "READBACK: /v1/health answered '$code' (the server's own proof passed; look at it)"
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
PATH=/usr/local/go/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin; export PATH
MIRROR=/private/var/db/zeo-service-users/_zs-zmsg-build/mirror.git
WORK=/private/var/db/zeo-service-users/_zs-zmsg-build/work
OUT=/private/var/db/zeo-service-users/_zs-zmsg-build/out
LIBEXEC=/usr/local/libexec/zmsg-cd
# --- PATHS (end) ---
set -u
umask 022
commit=${1:-}; ver=${2:-}; ZEO_LINUX=${3:-}; ZEO_LINUX_SHA256=${4:-}
printf '%s' "$commit" | grep -Eq '^[0-9a-f]{40}$' || { echo "zmsg-cd-build: COMMIT must be 40 hex" >&2; exit 2; }
printf '%s' "$ver" | grep -Eq '^[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,3}$' || { echo "zmsg-cd-build: VERSION must look like 1.2.3" >&2; exit 2; }
[ -n "$ZEO_LINUX" ] && [ -f "$ZEO_LINUX" ] || { echo "zmsg-cd-build: no Linux writer at '$ZEO_LINUX' (the runner config names it)" >&2; exit 2; }
sum="$(shasum -a 256 "$ZEO_LINUX" | cut -c1-64)"
[ "$sum" = "$ZEO_LINUX_SHA256" ] || { echo "zmsg-cd-build: the Linux writer's sha256 is $sum, the runner config pins $ZEO_LINUX_SHA256" >&2; exit 2; }
w="$WORK/$commit"
rm -rf "$w" "$OUT/$commit"
mkdir -p "$WORK" "$OUT/$commit"
git clone -q --no-hardlinks --no-checkout "$MIRROR" "$w" || { echo "zmsg-cd-build: clone failed" >&2; exit 1; }
git -C "$w" checkout -q --detach "$commit" || { echo "zmsg-cd-build: that commit is not in the mirror" >&2; exit 1; }
[ "$(git -C "$w" rev-parse HEAD)" = "$commit" ] || { echo "zmsg-cd-build: checkout is not at $commit" >&2; exit 1; }
GOPROXY=off GOFLAGS=-mod=readonly GOTOOLCHAIN=local CGO_ENABLED=0 ZMSG_RELEASE_VERSION="$ver" sh "$LIBEXEC/linux-release.sh" --repo "$w" --zeo "$ZEO_LINUX" --out "$OUT/$commit" >&2 || { echo "zmsg-cd-build: the release assembler failed" >&2; exit 1; }
tarf="$(ls "$OUT/$commit"/release-*.tar 2>/dev/null | head -n 1)"
[ -f "$tarf" ] || { echo "zmsg-cd-build: no release tar was produced" >&2; exit 1; }
rm -rf "$w"
echo "$tarf"
ZMSG_PACKET_EOF
cat > "$w/sign" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# sign-release.sh - run by CI/the builder, NEVER on the server. Turns the Linux release tar (deploy/linux-release.sh) into the upload
# the gate accepts: a signed statement binding service, repo, commit, version, sequence and the sha256 of every artifact.
#   sh deploy/cd/sign-release.sh RELEASE_TAR SEQUENCE SIGNING_KEY OUT_TAR [COMMIT VERSION]
# With COMMIT and VERSION (the runner passes the values IT verified) the tar's own release.json must say the same, or nothing is signed:
# whoever built the tar cannot choose what gets attested.
# The signing key is the release key held only by CI; this script never prints or copies it. Namespace zmsg-release.
set -eu
{ [ "$#" = 4 ] || [ "$#" = 6 ]; } || { echo "usage: sign-release.sh RELEASE_TAR SEQUENCE SIGNING_KEY OUT_TAR [COMMIT VERSION]" >&2; exit 2; }
tarf=$1; seq=$2; key=$3; out=$4; want_commit=${5:-}; want_ver=${6:-}
case "$seq" in ""|0*|*[!0-9]*) echo "sequence must be a positive number" >&2; exit 2;; esac
w="$(mktemp -d "${TMPDIR:-/tmp}/zmsg-sign.XXXXXX")"; trap 'rm -rf "${w:?}"' EXIT
mkdir "$w/x"; tar -xf "$tarf" -C "$w/x"
for f in zeo zmsg zmsg-manifest zmsg-remote zmsgd release.json; do [ -f "$w/x/$f" ] || { echo "the release tar has no $f" >&2; exit 2; }; done
commit="$(sed -n 's/.*"commit":"\([0-9a-f]\{40\}\)".*/\1/p' "$w/x/release.json")"
ver="$(sed -n 's/.*"version":"\([0-9.]*\)".*/\1/p' "$w/x/release.json")"
[ -n "$commit" ] && [ -n "$ver" ] || { echo "release.json has no commit or version" >&2; exit 2; }
if [ -n "$want_commit" ] && [ "$commit" != "$want_commit" ]; then echo "the tar says commit $commit, the runner verified $want_commit: not signed" >&2; exit 2; fi
if [ -n "$want_ver" ] && [ "$ver" != "$want_ver" ]; then echo "the tar says version $ver, the runner asked for $want_ver: not signed" >&2; exit 2; fi
hash() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -c1-64; else shasum -a 256 "$1" | cut -c1-64; fi; }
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
( cd "$w/x" && COPYFILE_DISABLE=1 tar -cf "$out" statement statement.sig zeo zmsg zmsg-manifest zmsg-remote zmsgd )
echo "signed: version $ver commit $commit sequence $seq -> $out"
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
  --repo) here=$(cd "${2:-/nonexistent}" 2>/dev/null && pwd) || { echo "linux-release: --repo must name a checkout" >&2; exit 2; }; shift 2;;
  *) echo "usage: linux-release.sh --zeo PATH --out DIR" >&2; exit 2;; esac; done
[ -n "$zeo" ] && [ -f "$zeo" ] || { echo "linux-release: --zeo must name the Linux writer file" >&2; exit 2; }
[ -n "$out" ] || { echo "linux-release: --out DIR is required" >&2; exit 2; }
if [ -n "$(git -C "$here" status --porcelain --untracked-files=no 2>/dev/null)" ]; then echo "linux-release: the working tree has uncommitted changes; a release is built from a commit" >&2; exit 2; fi
head=$(git -C "$here" rev-parse HEAD) || exit 2
short=${head:0:12}
ver=${ZMSG_RELEASE_VERSION:-}
[ -n "$ver" ] || { echo "linux-release: set ZMSG_RELEASE_VERSION to a version like 1.2.3 (the release is <version>-<12 hex of the commit>)" >&2; exit 2; }
[[ "$ver" =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]] || { echo "linux-release: the version must look like 1.2.3" >&2; exit 2; }
rel="$ver-$short"
zeosha=$(shasum -a 256 "$zeo" | cut -c1-64)
case "$(file -b "$zeo")" in *ELF*aarch64*|*ELF*ARM\ aarch64*) ;; *) echo "linux-release: $zeo is not a Linux arm64 (ELF aarch64) executable: $(file -b "$zeo")" >&2; exit 2;; esac
mkdir -p "$out"; out=$(cd "$out" && pwd -P)
stage=$(mktemp -d "${TMPDIR:-/tmp}/zmsg-linux-release.XXXXXX"); trap 'rm -rf "${stage:?}"' EXIT
r=$stage/$rel; mkdir -p "$r"
( cd "$here" && CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -trimpath -buildvcs=false -ldflags "-s -w -buildid= -X main.buildHead=$short" -o "$r/zmsgd" ./cmd/zmsgd ) || { echo "linux-release: go build failed" >&2; exit 1; }
cp "$zeo" "$r/zeo"
grep -q '^ZEO_SHA256=[0-9a-f]\{64\}$' "$here/bin/zmsg" || { echo "linux-release: bin/zmsg has no ZEO_SHA256= line to repin" >&2; exit 1; }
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
chk() { [ "$(shasum -a 256 "$w/$1" | cut -c1-64)" = "$2" ] || fail "the $1 script text was damaged in the paste"; }
chk runner "dbc4af013afddc2d17eb9811a61111847103b9f592c82304bece776dd81a3824"; chk build "19f7532a50190e5693060059139fb4775580ecea5317fa9a3a43463eaf343a22"; chk sign "e8f1bfb24e7aff04e64d13e05344b22f386b10a0d641660f6a1da8588e95e398"; chk assemble "45231a5867ea576492e453ee7e2a05959695ac76d3618d062e1f7a733677473f"
install -m 0755 -o root -g wheel "$w/runner" "$lib/zmsg-cd-runner"
install -m 0755 -o root -g wheel "$w/build" "$lib/zmsg-cd-build"
install -m 0755 -o root -g wheel "$w/sign" "$lib/sign-release.sh"
install -m 0755 -o root -g wheel "$w/assemble" "$lib/linux-release.sh"
{
  echo "# written by RN1; root-owned; read by zmsg-cd-runner (never sourced)"
  echo "GOLD_URL=git@github.com:rodriveracom/zeomessenger.git"
  echo "SERVER_HOST=$server"
  echo "ZEO_LINUX=$zeo"
  echo "ZEO_LINUX_SHA256=$zsha"
  if [ -n "$pin" ]; then echo "PIN=$pin"; fi
  echo "BRANCH=main"
} > "$w/conf"
install -m 0644 -o root -g wheel "$w/conf" /usr/local/etc/zmsg-cd/runner.conf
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
plutil -lint "$w/plist" >/dev/null || fail "the plist is not valid"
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
if echo "d8cd5ce387fd81be407eccb21c5594e0daf5610f6155c3b1fc65fcd1fe466f75  $d/rn1-runner-install.sh" | shasum -a 256 -c - >/dev/null; then
  sudo sh "$d/rn1-runner-install.sh" SERVER_NAME LINUX_ZEO_PATH LINUX_ZEO_SHA256 PIN
else
  echo "RESULT: FAIL rn1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## RN2. Start it: every merge deploys itself

**Where:** matormini Terminal, `sudo`. **What it does:** refuses unless you type the confirmation; checks the installed files are root-owned, that the build user can read gold (so the key was registered), that the deployer reaches the gate and the gate reports a sequence floor; then loads the daemon and starts one run now and shows the log. Refuses while a HOLD file exists.

```
d=$(mktemp -d)
cat > "$d/rn2-runner-enable.sh" <<'ZMSG_PACKET_EOF'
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
  [ -f "$f" ] || fail "$f is missing: run RN1 first"
  [ "$(stat -f %Su "$f")" = root ] || fail "$f is not owned by root"
  m="$(stat -f %Lp "$f")"; case "$m" in 755|644) ;; *) fail "$f has mode $m";; esac
done
[ ! -e "$base/zmsg-cd-state/HOLD" ] || fail "the runner is on HOLD ($(cat "$base/zmsg-cd-state/HOLD")); a person must look and remove the file"
gold="$(sed -n 's/^GOLD_URL=//p' "$conf")"; server="$(sed -n 's/^SERVER_HOST=//p' "$conf")"
[ -n "$gold" ] && [ -n "$server" ] || fail "the config has no GOLD_URL or SERVER_HOST"
STAGE="the build user reads gold"
head="$(sudo -u _zs-zmsg-build env GIT_SSH_COMMAND="ssh -i $base/_zs-zmsg-build/git-key -o IdentitiesOnly=yes -o UserKnownHostsFile=$base/_zs-zmsg-build/known_hosts -o StrictHostKeyChecking=yes -o BatchMode=yes -o ConnectTimeout=20" git ls-remote "$gold" refs/heads/main </dev/null 2>&1)" || fail "the build user cannot read gold ($(printf '%s' "$head" | head -c 160)); has the Architect registered the read-only deploy key?"
echo "gold main: $head"
STAGE="the deployer reaches the gate"
st="$(sudo -u _zs-zmsg-deployer ssh -i "$base/_zs-zmsg-deployer/deploy-key" -o IdentitiesOnly=yes -o UserKnownHostsFile="$base/_zs-zmsg-deployer/known_hosts" -o StrictHostKeyChecking=yes -o BatchMode=yes -o ForwardAgent=no -o ClearAllForwardings=yes -o ConnectTimeout=15 "zmsg-deploy@$server" status </dev/null 2>&1)" || fail "the deployer cannot reach the server's gate ($(printf '%s' "$st" | head -c 160))"
echo "$st"
case "$st" in *"floor: "[0-9]*) ;; *) fail "the gate's status has no sequence floor (is the CD packet's gate current?)";; esac
STAGE="load the daemon"
if launchctl print system/ac.zeo.zmsg-cd-runner >/dev/null 2>&1; then echo "the daemon is already loaded"; else launchctl bootstrap system "$plist"; fi
launchctl kickstart -k system/ac.zeo.zmsg-cd-runner
sleep 20
echo "--- runner log (last lines) ---"
tail -n 8 "$base/zmsg-cd-state/runs.log" 2>/dev/null || echo "(no runs.log yet: the first run may still be building; look again in a minute)"
DONE=1
echo "RESULT: PASS the runner is loaded: every merge to gold main now deploys itself (checked every 5 minutes; a HOLD file stops it)"
ZMSG_PACKET_EOF
if echo "a965ead414343242343fd4c41970fdbd39837afa620425858e7d1a5085084cc1  $d/rn2-runner-enable.sh" | shasum -a 256 -c - >/dev/null; then
  sudo env EXPECT_CONFIRM=every-merge-deploys sh "$d/rn2-runner-enable.sh"
else
  echo "RESULT: FAIL rn2: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## What is NOT done (honest)

- **Never run on matormini or against the real gold and server.** The whole loop is tested in a sandbox on this Mac: a local bare repository plays gold, the real cross-compiled build, real `ssh-keygen -Y` signatures, the REAL gate and root helper (stubs only for systemctl, ss, /proc, sudo, chown and ssh itself). `tests/cd-runner-v1.sh` (19 cases): first deploy, nothing new, a merge deploys with the next sequence, an unhealthy head is rolled back by the server and NOT retried, a newer merge then deploys, a rewritten history = HOLD, a server refusal = HOLD, config problems = HOLD, a wrong Linux writer fails the build, the signer refuses a false commit or version. 11 mutations of the runner, build script and signer, all killed.
- RN1/RN2 are tested in a sandbox with stubs (`tests/rn-test.sh`, 13): `dscl`, `launchctl` and `sudo` are not the real ones.
- **Runtime's Linux `zeo` is not signed or executed on Linux yet**; the runner only pins and builds with it.
- **No alert yet** when the runner goes on HOLD or fails; the log is `runs.log`. The alert watch is the next item.
- The first run after RN2 deploys gold's current head even if CD3 already deployed it (the runner does not know that yet): harmless, a new sequence.
- Go for the build user is Homebrew's (`/opt/homebrew/bin`), `GOTOOLCHAIN=local`; its version is whatever is installed. No third-party Go modules exist in the repository today; adding one would make the offline build fail loudly (`GOPROXY=off`), which is the intent.
- Merged code is compiled, not executed, but a malicious `go:embed` or linker flag path could still try to read files the build user can read (its own folder only).

## Pinned scripts

`SHA256SUMS` beside this file; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block prints its own expected hashes and refuses to run on a mismatch. The four runner scripts are embedded in `rn1-runner-install.sh` and also kept as files, the same bytes as `deploy/cd/runner/`, `deploy/cd/sign-release.sh` and `deploy/linux-release.sh` in the code repository.
