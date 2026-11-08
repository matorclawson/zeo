# Cutover of the Messenger store to zeo-internal-production-01 (cutover packet v0.1, DRAFT for the council)

**For:** the operator (beginner) with the Architect present. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 (coordinates ZEO-RT-SOW-707). Requirement R8 of the council: stateful cutover with count and hash, no double delivery, a rollback that loses nothing.
**Status: DRAFT for the council.** Nothing here is pasted until the council has approved it AND every precondition below is true. It runs AFTER packet v0.9 (host), the CD packet (trust chain, first release, service units).

## What it does, in one paragraph

The store (about 280 MB, 26k messages, 24.6k posts) is **frozen** on matormini (the server stops; the folder is MOVED aside, nothing deleted; two manifests ten seconds apart must be identical), **streamed** through your Mac into a NEW folder on the server, and **proved equal there** (`zmsg-manifest verify`: count and hash of every file; `sha256sum -c` of the receipts chain, logs, nodes file). Only then is it installed under the service user and started. You then move the DNS name. **Until you flip DNS and the clients switch, matormini's frozen store is the rollback source and loses nothing.** The window during which mail cannot be sent is from the freeze to the first successful read on the server: the freeze makes writers fail visibly (the CLI exits 5, hooks log and stay quiet), it does not lose mail.

## Preconditions (ALL must be true; the Architect confirms each)

1. Packet v0.9 has run through step R; the CD packet has run through CD3 (a signed release is live on the server) and CD2 (units installed, socket enabled, nothing started).
2. `zmsg-manifest` is installed on matormini (`~/.local/share/zeo/messenger/bin/zmsg-manifest`). **It ships in a release that is not merged yet** (the manifest PR is in my stack behind PRs 44 and 45).
3. The release on the server contains the same `zmsg-manifest` (the CD release tar does).
4. A recent backup of the live store exists and a restore was proved (the nightly `zmsg-backup`; the check is the Architect's).
5. **Matormini's own seats can talk to the new server.** After the cutover the local store is frozen/moved, so every seat on matormini must use `zmsg-remote` installed as `zmsg`, with the pin in `~/.config/zeo/messenger.pin` (`sha256//...`, printed by CD2). The mechanism exists for other hosts (remote hooks and waker installs); **matormini as a client of the new server has not been rehearsed. This is an open item (see the end).**
6. DNS: the name `messenger.zeo.ac` has a short TTL (60 s) at least a day before; the operator knows where the record is changed.
7. The Architect has announced a quiet window to the seats (a p0 at the start, a p0 at the end).

## Who does what

| Step | Where | Who |
|---|---|---|
| M1 freeze | matormini Terminal | operator, Architect present |
| M2 stream and receive | your iMac Terminal (one pipe) | operator |
| M3 activate | your iMac Terminal | operator |
| Check | your iMac | operator, Architect reads the numbers |
| DNS flip | the registrar / DNS panel | operator only |
| Rollback gate / unfreeze | iMac / matormini | operator, only on the Architect's word |

Replace in every block: `STAMP` (the UTC time you start, like `20261017T061500Z`; the same value in M2, M3 and the rollback), `TAILNET_IP` (the server's tailnet address), `SERVER_TAILNET_IP` the same.

## M1. The freeze (matormini)

**Where:** matormini Terminal, as `rodbot`, with the operator present. **THIS STARTS THE WINDOW.** It stops `zmsgd`, MOVES the store folder aside (`org` becomes `org.frozen-<time>`; nothing is deleted), and takes the manifest twice, ten seconds apart; they must be identical. Safe to run twice (it only re-checks).

```
d=$(mktemp -d)
cat > "$d/move1-freeze.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 1 (the FREEZE). Runs on: matormini, Terminal, as rodbot, with the operator present. THE START OF THE CUTOVER WINDOW.
# What it does: stops accepting writes to the live store, then proves nothing is moving. It stops the messenger server (zmsgd),
# then MOVES the store folder aside (org to org.frozen-<time>): every writer that starts after this finds no mailbox and fails
# visibly (hooks log and stay quiet, the CLI exits 5), and nothing is deleted. It then takes the manifest of the frozen store
# TWICE, ten seconds apart, and requires them to be identical. Everything stays on matormini; the old store is the ROLLBACK source.
# Safe to run twice: if the store is already frozen it only re-checks.
# Needs: EXPECT_ROOT (the live store folder, like /Volumes/ZeoWork/zeo-mailbox/org), EXPECT_LABEL (the zmsgd launchd label).
STEP="move1"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(uname -s)" != Darwin ]; then fail "this block is for matormini (macOS)"; fi
if [ "$(id -un)" != rodbot ]; then fail "run as rodbot (you are $(id -un))"; fi
root="${EXPECT_ROOT:-}"; label="${EXPECT_LABEL:-}"
case "$root" in /Volumes/ZeoWork/zeo-mailbox/org) ;; *) fail "EXPECT_ROOT must be /Volumes/ZeoWork/zeo-mailbox/org (got '$root')";; esac
case "$label" in ac.zeo.messenger.zmsgd|org.zeroemployee.zeo.messenger.zmsgd) ;; *) fail "EXPECT_LABEL must be the zmsgd launchd label (ac.zeo.messenger.zmsgd)";; esac
MAN="$HOME/.local/share/zeo/messenger/bin/zmsg-manifest"
if [ ! -x "$MAN" ]; then MAN="$(command -v zmsg-manifest)"; fi
if [ ! -x "$MAN" ]; then fail "zmsg-manifest is not installed on this machine (it ships in the release)"; fi
parent="$(dirname "$root")"
echo "host: $(hostname)   user: $(id -un)   live store: $root   local UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
frozen="$(ls -d "$parent"/org.frozen-* 2>/dev/null | head -n 1)"
if [ -n "$frozen" ] && [ -e "$root" ]; then fail "both $root and $frozen exist: someone else unfroze it, or this ran twice badly; look before going on"; fi
if [ -z "$frozen" ]; then
  if [ ! -d "$root" ]; then fail "no live store at $root"; fi
  STAGE="stop zmsgd"
  uid="$(id -u)"
  if launchctl print "gui/$uid/$label" >/dev/null 2>&1; then
    launchctl bootout "gui/$uid/$label"
    n=0
    while launchctl print "gui/$uid/$label" >/dev/null 2>&1; do
      n=$((n + 1))
      if [ "$n" -gt 50 ]; then fail "zmsgd is still loaded after 10 seconds"; fi
      sleep 0.2
    done
    echo "zmsgd stopped"
  else
    echo "zmsgd was not loaded"
  fi
  STAGE="move the store aside"
  frozen="$parent/org.frozen-$(date -u +%Y%m%dT%H%M%SZ)"
  mv "$root" "$frozen"
  echo "frozen: $root is now $frozen"
else
  echo "already frozen: $frozen"
fi
STAGE="two manifests, ten seconds apart"
m1="$(mktemp)"; m2="$(mktemp)"
"$MAN" create "$frozen" --out "$m1" 2>&1 | tail -n 1
sleep 10
"$MAN" create "$frozen" --out "$m2" 2>&1 | tail -n 1
if ! cmp -s "$m1" "$m2"; then rm -f "$m1" "$m2"; fail "the two manifests differ: something is still writing to the frozen store; do not continue"; fi
h="$(grep '^# manifest-sha256 ' "$m1" | cut -d' ' -f3)"
n="$(grep '^# files ' "$m1" | cut -d' ' -f3)"
mkdir -p "$HOME/.local/share/zeo/messenger/move"
cp "$m1" "$HOME/.local/share/zeo/messenger/move/frozen.manifest"
rm -f "$m1" "$m2"
DONE=1
echo "RESULT: PASS frozen at $frozen: $n files, manifest sha256 $h (taken twice, identical). The manifest is saved in ~/.local/share/zeo/messenger/move/frozen.manifest. Rollback source: this folder."
ZMSG_PACKET_EOF
if echo "7c34db90326027c44ff960fd4a4e6aad79439a3f8597910edd441b60a5eb7256  $d/move1-freeze.sh" | shasum -a 256 -c - >/dev/null; then
  EXPECT_ROOT=/Volumes/ZeoWork/zeo-mailbox/org EXPECT_LABEL=ac.zeo.messenger.zmsgd sh "$d/move1-freeze.sh"
else
  echo "RESULT: FAIL move1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## M2. Stream the frozen store to the server and prove it equal (your iMac)

**Where:** your iMac Terminal (with the exports from packet v0.9, and `unset RR_JUMP`). **What it does:** ONE pipe. `ssh` runs the produce script on matormini (read-only: it tars the frozen `org` without the lock folders, plus the freeze manifest and "extras": the receipts chain, the logs, the nodes file, the attention folder, with their sha256 list) and the output goes straight into the receive script on the server, which extracts into `/srv/zmsg/store-staging/STAMP` (a NEW folder; an existing one is refused) and proves it: `zmsg-manifest verify` (count and hash) and `sha256sum -c` of every extra. Nothing is installed yet. Your Mac only carries bytes. Copy the final `RESULT:` line and the `count` and `hash` lines to the Architect.

```
d=$(mktemp -d)
cat > "$d/remote-stream.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Stream runner. Runs on: the operator's Mac (RR_KEY set to his admin key; RR_JUMP only before the tailnet). Used by the store move.
# What it does: like remote-run.sh, but whatever arrives on THIS command's standard input is passed to the pinned script on the
# server (the script reads it with its own standard input). Used to carry the frozen store from matormini to the server through
# your Mac, in one pipe. The script prints its own RESULT line; if none comes back, this prints one.
# Usage:  <producer> | sh remote-stream.sh IP LOCAL_SCRIPT EXPECTED_SHA256 [NAME=VALUE ...]
STEP="remote-stream"; STAGE="start"; DONE=0; REASON="not finished"; work=""
on_exit() { rc=$?; set +e; rm -rf "${work:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
if [ "$(uname -s)" != Darwin ]; then fail "this block is for a Mac"; fi
if [ "$#" -lt 3 ]; then fail "usage: <producer> | sh remote-stream.sh IP LOCAL_SCRIPT EXPECTED_SHA256 [NAME=VALUE ...]"; fi
ip="$1"; script="$2"; want="$3"; shift 3
STAGE="checks"
case "$ip" in *[!0-9.]*|"") fail "IP must be an address";; esac
if [ ! -f "$script" ]; then fail "no such script: $script"; fi
work="$(mktemp -d)"
chmod 700 "$work"
cp "$script" "$work/step.sh"
have="$(shasum -a 256 "$work/step.sh" | cut -d' ' -f1)"
if [ "$have" != "$want" ]; then fail "the script's sha256 is $have, expected $want; nothing was sent"; fi
envs=""
for kv in "$@"; do
  case "$kv" in
    EXPECT_HOST=*|EXPECT_VERSION=*|EXPECT_STAMP=*|EXPECT_TS_IP=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_VERSION, EXPECT_STAMP, EXPECT_TS_IP may be passed (got ${kv%%=*})";;
  esac
  val="${kv#*=}"
  case "$val" in ""|*[!A-Za-z0-9:+/=._-]*) fail "the value of ${kv%%=*} has characters that are not allowed";; esac
  envs="$envs $kv"
done
key="${RR_KEY:-}"
kh="${RR_KH:-$HOME/.ssh/known_hosts_zeo_internal}"
if [ -z "$key" ]; then fail "RR_KEY is not set (your admin key)"; fi
if [ ! -f "$key" ]; then fail "the key file $key is missing"; fi
if ! grep -qF "$ip " "$kh" 2>/dev/null; then fail "$ip is not pinned in $kh (run step K2 for this address first)"; fi
jumpopt=""
if [ -n "${RR_JUMP:-}" ]; then
  case "$RR_JUMP" in *[!A-Za-z0-9@._-]*) fail "RR_JUMP has characters that are not allowed";; esac
  jumpopt="-J $RR_JUMP"
fi
SSHO="-F /dev/null -i $key -o IdentitiesOnly=yes -o UserKnownHostsFile=$kh -o StrictHostKeyChecking=yes -o ConnectTimeout=10 $jumpopt"
echo "host: $(hostname)   user: $(id -un)   target: root@$ip   script sha256: $have"
STAGE="make remote scratch and copy the script"
rd="$(ssh -n $SSHO "root@$ip" 'mktemp -d /root/zmsg-run.XXXXXX')"
case "$rd" in /root/zmsg-run.*) ;; *) fail "unexpected remote scratch path";; esac
if ! scp -q $SSHO "$work/step.sh" "root@$ip:$rd/step.sh"; then fail "scp failed; nothing was run"; fi
STAGE="stream to the server"
ssh -T $SSHO "root@$ip" "cd $rd && env$envs sh ./step.sh; rc=\$?; cd /; rm -rf $rd; echo ZMSG_RC=\$rc; exit \$rc" | tee "$work/out"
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
cat > "$d/move1b-produce.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 1b (PRODUCE). Runs on: matormini, as rodbot, started over ssh from the operator's Mac (the script is sent on ssh's standard
# input: sh -s). Its OUTPUT (standard output) is the stream the server receives: a tar of the FROZEN store ("org", without the lock
# folders), the manifest taken at the freeze ("MANIFEST"), and "extras" (the receipts chain, the logs, the nodes file, the attention
# folder) with their sha256 list. READ-ONLY: it changes nothing on matormini except a small staging folder of links.
# All messages go to standard error so they never enter the stream. Needs the freeze (move1) to have been done.
set -u
STEP="move1b"; DONE=0
on_exit() { rc=$?; set +e; rm -rf "${stage:-/nonexistent}"; if [ "$DONE" = 0 ]; then echo "RESULT: FAIL $STEP: stopped (exit $rc)" >&2; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
bad() { echo "RESULT: FAIL $STEP: $1" >&2; DONE=2; exit 1; }
if [ "$(uname -s)" != Darwin ]; then bad "this block is for matormini (macOS)"; fi
if [ "$(id -un)" != rodbot ]; then bad "run as rodbot (you are $(id -un))"; fi
parent=/Volumes/ZeoWork/zeo-mailbox
frozen="$(ls -d "$parent"/org.frozen-* 2>/dev/null | head -n 1)"
if [ -z "$frozen" ]; then bad "no frozen store (org.frozen-*) in $parent: run the freeze first"; fi
if [ -e "$parent/org" ]; then bad "$parent/org exists next to a frozen store: the freeze is not clean"; fi
man="$HOME/.local/share/zeo/messenger/move/frozen.manifest"
if [ ! -f "$man" ]; then bad "the freeze manifest $man is missing"; fi
stage="$(mktemp -d)"
ln -s "$frozen" "$stage/org"
cp "$man" "$stage/MANIFEST"
mkdir "$stage/extras"
for f in zmsg-cli-receipts.jsonl zmsgd-receipts.jsonl zmail-calls.tsv zmsgd-requests.tsv zmsgd-nodes.json; do
  if [ -f "$parent/$f" ]; then ln -s "$parent/$f" "$stage/extras/$f"; else echo "note: $parent/$f does not exist, skipped" >&2; fi
done
if [ -d "$parent/attention" ]; then ln -s "$parent/attention" "$stage/extras/attention"; fi
( cd "$stage/extras" && for f in *; do
    if [ -d "$f" ]; then ( cd "$f" && find . -type f -print0 | sort -z | xargs -0 shasum -a 256 | sed "s#  \\./#  $f/#" ); else shasum -a 256 "$f"; fi
  done ) > "$stage/extras.sha256"
echo "producing: $(grep '^# files ' "$man" | cut -d' ' -f3) store files from $frozen, $(wc -l < "$stage/extras.sha256" | tr -d ' ') extra files; local UTC $(date -u +%Y-%m-%dT%H:%M:%SZ)" >&2
tar -chf - -C "$stage" --exclude 'org/message-locks' --exclude 'org/post-locks' --exclude 'org/principal.lock' org MANIFEST extras extras.sha256
rc=$?
if [ "$rc" != 0 ]; then bad "tar exited $rc"; fi
DONE=1
echo "RESULT: PASS the stream was produced (the receiving side prints its own RESULT)" >&2
ZMSG_PACKET_EOF
cat > "$d/move2-receive.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 2 (RECEIVE). Runs on: the server, as root, started by remote-stream.sh; the frozen store arrives on its standard input.
# What it does: extracts the stream (a tar made on matormini from the FROZEN store: the folder "org", the manifest "MANIFEST"
# taken twice at the freeze, and "extras" with the receipts chain, the logs, the nodes file and their sha256 list) into a NEW
# folder /srv/zmsg/store-staging/<stamp> (NOT /srv/zmsg/incoming: that is the deploy gate's upload folder), then proves it equal: zmsg-manifest verify of org against MANIFEST (count and hash of every
# file), and sha256 -c of every extra. Changes nothing else. Refuses an existing stamp folder. Safe to run again with a new stamp.
# Needs: EXPECT_HOST, EXPECT_STAMP (like 20261017T061500Z), and a staged and activated release (it uses zmsg-manifest from it).
STEP="move2"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; stamp="${EXPECT_STAMP:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$stamp" | grep -Eq '^[0-9]{8}T[0-9]{6}Z$'; then fail "EXPECT_STAMP must look like 20261017T061500Z"; fi
MAN=/srv/zmsg/releases/current/zmsg-manifest
if [ ! -x "$MAN" ]; then fail "$MAN is missing: stage and activate a release that carries zmsg-manifest"; fi
dest=/srv/zmsg/store-staging/$stamp
if [ -e "$dest" ]; then fail "$dest already exists; use a new stamp"; fi
install -d -m 0700 -o root -g root /srv/zmsg/store-staging
mkdir -m 0700 "$dest"
echo "host: $(hostname)   user: root   receiving into $dest   server UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
STAGE="extract the stream"
cd "$dest"
tar -xpf - --no-same-owner
for need in org MANIFEST extras extras.sha256; do
  if [ ! -e "$dest/$need" ]; then fail "the stream had no $need"; fi
done
echo "extracted: $(find "$dest/org" -type f | wc -l | tr -d ' ') store files, $(find "$dest/extras" -type f | wc -l | tr -d ' ') extra files"
STAGE="verify the store against the manifest (count and hash of every file)"
if ! "$MAN" verify "$dest/MANIFEST" "$dest/org"; then fail "the received store does not equal the frozen store (listed above); NOTHING was installed"; fi
STAGE="verify the extras"
if ! (cd "$dest/extras" && sha256sum -c ../extras.sha256); then fail "an extra file does not match its sha256 (listed above); NOTHING was installed"; fi
DONE=1
echo "RESULT: PASS $dest holds an exact copy of the frozen store (count and hash equal) and of the extras; nothing is installed yet"
ZMSG_PACKET_EOF
if echo "394ba175ad7e1676192097e06d2a4e9820da0a7978616e3bb4adc54f9581cbcb  $d/remote-stream.sh" | shasum -a 256 -c - >/dev/null && echo "2cf88caadd91a3559047580cd8d11e4426357a8e274ab09804a27ce5860eb799  $d/move1b-produce.sh" | shasum -a 256 -c - >/dev/null && echo "078447ff46677c331b557b613e1b325dbbc50618c51a10274a44b5d397836100  $d/move2-receive.sh" | shasum -a 256 -c - >/dev/null; then
  ssh rodbot@mac-mini.tail29b7b0.ts.net "sh -s" < "$d/move1b-produce.sh" | sh "$d/remote-stream.sh" TAILNET_IP "$d/move2-receive.sh" 078447ff46677c331b557b613e1b325dbbc50618c51a10274a44b5d397836100 EXPECT_HOST=zeo-internal-production-01 EXPECT_STAMP=STAMP
else
  echo "RESULT: FAIL move2: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## M3. Activate on the server (your iMac)

**Where:** your iMac, through `remote-run.sh`. **What it does:** refuses unless `/srv/zmsg/store/org` is absent or empty (it never overwrites a live store); moves the verified `org` from `/srv/zmsg/store-staging/STAMP` into `/srv/zmsg/store`, installs the extras next to it, installs the nodes file at `/etc/zmsgd/nodes.json` (an existing DIFFERENT file is a failure), gives the service user the store, starts the socket, and reads `/v1/health` over the pinned TLS. The mail service is now answering on the server.

```
d=$(mktemp -d)
cat > "$d/remote-run.sh" <<'ZMSG_PACKET_EOF'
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
cat > "$d/move3-activate.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 3 (ACTIVATE). Runs on: the server, as root, started by remote-run.sh over the tailnet from the operator's Mac.
# What it does: puts the verified copy in place and starts the messenger. It REFUSES unless /srv/zmsg/store/org is absent or empty
# (it never overwrites a live store). It moves org from /srv/zmsg/store-staging/<stamp> into /srv/zmsg/store, installs the extras
# (receipts chain, logs, attention) next to it, installs the nodes file at /etc/zmsgd/nodes.json (an existing DIFFERENT nodes
# file is a failure), gives the service user the store, then starts the socket and reads /v1/health over the pinned TLS.
# Needs: EXPECT_HOST, EXPECT_STAMP, EXPECT_TS_IP.
STEP="move3"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; stamp="${EXPECT_STAMP:-}"; tsip="${EXPECT_TS_IP:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$stamp" | grep -Eq '^[0-9]{8}T[0-9]{6}Z$'; then fail "EXPECT_STAMP must look like 20261017T061500Z"; fi
if ! printf '%s' "$tsip" | grep -Eq '^100[.]([6-9][0-9]|1[01][0-9]|12[0-7])[.][0-9]{1,3}[.][0-9]{1,3}$'; then fail "EXPECT_TS_IP must be a tailnet address"; fi
src=/srv/zmsg/store-staging/$stamp
for need in org MANIFEST extras extras.sha256; do
  if [ ! -e "$src/$need" ]; then fail "$src/$need is missing: run the receive step first"; fi
done
MAN=/srv/zmsg/releases/current/zmsg-manifest
STAGE="re-verify the copy just before installing it"
if ! "$MAN" verify "$src/MANIFEST" "$src/org" >/dev/null; then fail "the copy in $src no longer equals the frozen store; nothing was installed"; fi
if [ -d /srv/zmsg/store/org ] && [ -n "$(ls -A /srv/zmsg/store/org 2>/dev/null)" ]; then fail "/srv/zmsg/store/org is not empty: this step never overwrites a live store"; fi
if systemctl is-active --quiet zmsgd.service; then fail "zmsgd is already running; stop it deliberately before activating"; fi
STAGE="install the store"
if [ -d /srv/zmsg/store/org ]; then rmdir /srv/zmsg/store/org; fi
mv "$src/org" /srv/zmsg/store/org
mkdir -p /srv/zmsg/store/state
for f in zmsg-cli-receipts.jsonl zmsgd-receipts.jsonl zmail-calls.tsv zmsgd-requests.tsv; do
  if [ -f "$src/extras/$f" ]; then cp -p "$src/extras/$f" "/srv/zmsg/store/$f"; fi
done
if [ -d "$src/extras/attention" ]; then rm -rf /srv/zmsg/store/attention; cp -Rp "$src/extras/attention" /srv/zmsg/store/attention; fi
STAGE="the nodes file (the operator's file)"
if [ ! -f "$src/extras/zmsgd-nodes.json" ]; then fail "the stream carried no nodes file"; fi
if [ -f /etc/zmsgd/nodes.json ]; then
  if ! cmp -s "$src/extras/zmsgd-nodes.json" /etc/zmsgd/nodes.json; then fail "/etc/zmsgd/nodes.json exists and DIFFERS from the live nodes file; the operator decides which is right"; fi
else
  install -m 0440 -o root -g zmsg "$src/extras/zmsgd-nodes.json" /etc/zmsgd/nodes.json
fi
STAGE="ownership"
chown -R zmsg:zmsg /srv/zmsg/store
chmod 0700 /srv/zmsg/store /srv/zmsg/store/org /srv/zmsg/store/state
find /srv/zmsg/store/org -type d -exec chmod 0700 {} +
STAGE="start the socket"
systemctl start zmsgd.socket
STAGE="health over the pinned TLS"
pin="$(runuser -u zmsg -- /srv/zmsg/releases/current/zmsgd -tls-cert /etc/zmsgd/tls/cert.pem -tls-pin)"
hout="$(mktemp)"
n=0
code=000
while [ "$n" -lt 20 ]; do
  if code="$(curl -sS -o "$hout" -w '%{http_code}' --max-time 5 --insecure --pinnedpubkey "$pin" "https://$tsip:7743/v1/health" 2>/dev/null)"; then
    if [ "$code" = 200 ]; then break; fi
  fi
  n=$((n + 1))
  sleep 1
done
echo "health: HTTP $code"
head -c 600 "$hout"
echo
rm -f "$hout"
if [ "$code" != 200 ]; then
  systemctl status zmsgd.service --no-pager | head -n 15
  journalctl -u zmsgd.service -n 15 --no-pager
  fail "the health route did not answer 200 over the pinned TLS (the output above is the service's own log)"
fi
echo "store now: $(find /srv/zmsg/store/org -type f | wc -l | tr -d ' ') files"
DONE=1
echo "RESULT: PASS the verified copy is installed and zmsgd answers /v1/health over TLS 1.3 on $tsip:7743 (pin $pin); the DNS flip and the clients are next"
ZMSG_PACKET_EOF
if echo "e053007c17c5bf8fd3a2baf3babc7235256abfa47e53b09aff701362be62f32e  $d/remote-run.sh" | shasum -a 256 -c - >/dev/null && echo "1a2df827ef4dabf386111883ed94139e76e1a36808e1e6e6f4314db76e8831b4  $d/move3-activate.sh" | shasum -a 256 -c - >/dev/null; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/move3-activate.sh" 1a2df827ef4dabf386111883ed94139e76e1a36808e1e6e6f4314db76e8831b4 EXPECT_HOST=zeo-internal-production-01 EXPECT_STAMP=STAMP EXPECT_TS_IP=SERVER_TAILNET_IP
else
  echo "RESULT: FAIL move3: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Check from the iMac, then the DNS flip (the operator's, once the Architect says "numbers are equal")

1. The numbers: M2 printed `count N = M` and `hash H = K` (equal pairs) and `RESULT: SAME`. Send them to the Architect.
2. A read through the pin from your iMac: `ZMAIL_PIN='sha256//...' ZMAIL_URL=https://SERVER_TAILNET_IP:7743 ZMAIL_INSTANCE=operator zmsg-remote whoami` (the pin is the one CD2 printed). The Architect checks that an old message reads the same on both sides.
3. **DNS:** change the record of `messenger.zeo.ac` to the server's tailnet address (the name resolves only inside the tailnet). From this moment clients that use the name reach the server. **Do this ONLY after M3 said PASS.**
4. The Architect announces the end of the window (p0).

## If it goes wrong: the rollback, in order

Rollback is only on the Architect's word. **Rule: never run two writers.** The server and matormini must never both take writes.

1. **Step R (the rollback gate).** Runs on the server (`EXPECT_MODE=stop` stops the messenger so no further write can happen) and verifies the live store against the manifest that came with the copy. `SAME` means **no write has happened since the cutover: going back loses nothing.** `DIFFERENT` means the server took writes; the files that changed are listed, and going back needs the REVERSE copy first, which this packet does **not** contain (the message log is never merged by hand). In that case stop and call the Architect: the server stays the primary and the problem is fixed forward.
2. Point the DNS name back at matormini (operator).
3. **Step M9 (unfreeze).** On matormini: puts `org.frozen-<time>` back as `org` and starts `zmsgd`. It refuses unless you type `EXPECT_CONFIRM=server-quiet` on the paste line, because starting matormini while the server still takes writes would split the message log in two.

### Step R, the rollback gate (your iMac)

```
d=$(mktemp -d)
cat > "$d/remote-run.sh" <<'ZMSG_PACKET_EOF'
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
cat > "$d/moveR-check-writes.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step R (the ROLLBACK GATE). Runs on: the server, as root, started by remote-run.sh from the operator's Mac. Read-only
# unless EXPECT_MODE=stop.
# What it does: tells you whether the server's store has changed since the verified copy was installed, by running zmsg-manifest
# verify of the live store against the manifest that came with the copy. SAME means NO write has happened: going back to
# matormini loses nothing. DIFFERENT means the server took writes (mail sent, read or acknowledged): the files that changed are
# listed, and going back needs the reverse copy first (the message log is NOT merged by hand).
# With EXPECT_MODE=stop it also stops the messenger (socket and service) so no further write can happen, then re-checks.
# Needs: EXPECT_HOST, EXPECT_STAMP; optional EXPECT_MODE=stop.
STEP="moveR"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; stamp="${EXPECT_STAMP:-}"; mode="${EXPECT_MODE:-check}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$stamp" | grep -Eq '^[0-9]{8}T[0-9]{6}Z$'; then fail "EXPECT_STAMP must look like 20261017T061500Z"; fi
man=/srv/zmsg/store-staging/$stamp/MANIFEST
if [ ! -f "$man" ]; then fail "$man is missing (the incoming copy was removed?)"; fi
MAN=/srv/zmsg/releases/current/zmsg-manifest
if [ "$mode" = stop ]; then
  STAGE="stop the messenger"
  systemctl stop zmsgd.socket
  systemctl stop zmsgd.service
  if systemctl is-active --quiet zmsgd.service; then fail "zmsgd is still running after stop"; fi
  if systemctl is-active --quiet zmsgd.socket; then fail "the zmsgd socket is still listening after stop"; fi
  echo "zmsgd stopped (socket and service)"
fi
STAGE="compare the live store with the verified copy"
out="$("$MAN" verify "$man" /srv/zmsg/store/org 2>&1)"
rc=$?
echo "$out" | head -n 30
if [ "$rc" = 0 ]; then
  DONE=1
  echo "RESULT: PASS NO WRITES since the verified copy was installed: the live store equals the copy ($mode). Going back to matormini loses nothing."
  exit 0
fi
if [ "$rc" = 8 ]; then
  fail "the server's store DIFFERS from the verified copy (listed above): it took writes. Going back needs the reverse copy first; do not unfreeze matormini yet"
fi
fail "zmsg-manifest could not compare (exit $rc)"
ZMSG_PACKET_EOF
if echo "e053007c17c5bf8fd3a2baf3babc7235256abfa47e53b09aff701362be62f32e  $d/remote-run.sh" | shasum -a 256 -c - >/dev/null && echo "6492ee8802f1206995b29850e6ea529571e96b1aa3bc61b3b3881827f4d6be18  $d/moveR-check-writes.sh" | shasum -a 256 -c - >/dev/null; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/moveR-check-writes.sh" 6492ee8802f1206995b29850e6ea529571e96b1aa3bc61b3b3881827f4d6be18 EXPECT_HOST=zeo-internal-production-01 EXPECT_STAMP=STAMP EXPECT_MODE=stop
else
  echo "RESULT: FAIL moveR: a pasted script does not match its pinned sha256; nothing was run"
fi
```

### Step M9, the unfreeze (matormini; ONLY after Step R said SAME and the DNS points back)

```
d=$(mktemp -d)
cat > "$d/move9-unfreeze.sh" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 9 (UNFREEZE, the ROLLBACK to matormini). Runs on: matormini, Terminal, as rodbot, with the operator present.
# What it does: puts the frozen store back (org.frozen-<time> becomes org again) and starts zmsgd. Use it ONLY after Step R said
# NO WRITES with the server's messenger STOPPED, and after the DNS name points back at matormini (the operator's flip).
# It refuses unless you type the confirmation word on the paste line (EXPECT_CONFIRM=server-quiet), because starting matormini while
# the server also takes writes would split the message log in two.
# Needs: EXPECT_ROOT, EXPECT_LABEL (as the freeze), EXPECT_CONFIRM=server-quiet.
STEP="move9"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(uname -s)" != Darwin ]; then fail "this block is for matormini (macOS)"; fi
if [ "$(id -un)" != rodbot ]; then fail "run as rodbot (you are $(id -un))"; fi
root="${EXPECT_ROOT:-}"; label="${EXPECT_LABEL:-}"
if [ "${EXPECT_CONFIRM:-}" != server-quiet ]; then fail "EXPECT_CONFIRM=server-quiet is not set: confirm that the server's messenger is stopped and Step R said NO WRITES"; fi
case "$root" in /Volumes/ZeoWork/zeo-mailbox/org) ;; *) fail "EXPECT_ROOT must be /Volumes/ZeoWork/zeo-mailbox/org";; esac
case "$label" in ac.zeo.messenger.zmsgd|org.zeroemployee.zeo.messenger.zmsgd) ;; *) fail "EXPECT_LABEL must be the zmsgd launchd label";; esac
parent="$(dirname "$root")"
frozen="$(ls -d "$parent"/org.frozen-* 2>/dev/null | head -n 1)"
if [ -e "$root" ]; then fail "$root already exists: nothing to unfreeze"; fi
if [ -z "$frozen" ]; then fail "no frozen store (org.frozen-*) in $parent"; fi
STAGE="put the store back"
mv "$frozen" "$root"
echo "unfrozen: $frozen is $root again"
STAGE="start zmsgd"
uid="$(id -u)"
plist="$HOME/Library/LaunchAgents/$label.plist"
if [ ! -f "$plist" ]; then fail "the launch agent $plist is missing; the store is back, start zmsgd by the install procedure"; fi
if launchctl print "gui/$uid/$label" >/dev/null 2>&1; then echo "zmsgd is already loaded"; else launchctl bootstrap "gui/$uid" "$plist"; fi
n=0
while ! launchctl print "gui/$uid/$label" >/dev/null 2>&1; do
  n=$((n + 1))
  if [ "$n" -gt 50 ]; then fail "zmsgd did not load within 10 seconds"; fi
  sleep 0.2
done
DONE=1
echo "RESULT: PASS matormini's store is back and zmsgd is loaded ($label); now point the clients and the name at matormini and read back"
ZMSG_PACKET_EOF
if echo "070ea1f196db82197363683184fd30a91206d44dc899ee2c6b31a9d29787e9d7  $d/move9-unfreeze.sh" | shasum -a 256 -c - >/dev/null; then
  EXPECT_ROOT=/Volumes/ZeoWork/zeo-mailbox/org EXPECT_LABEL=ac.zeo.messenger.zmsgd EXPECT_CONFIRM=server-quiet sh "$d/move9-unfreeze.sh"
else
  echo "RESULT: FAIL move9: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## What is NOT done (honest)

- **Matormini as a client** of the new server (precondition 5) is not rehearsed; its seats' hooks and the Codex waker must run in remote mode. Owner decision and its own packet.
- The **reverse copy** (server to matormini after the server took writes) does not exist.
- **Nothing has run on Ubuntu 26.04 or with the real 280 MB store.** The pipeline (freeze aside, produce, stream, receive, verify, activate gate, rollback gate) is tested on a synthetic store on this Mac with stubs for the root-only parts: `tests/move-pipeline-test.sh`, 11 cases, mutations killed: manifest verify skipped, extras check skipped, an existing stamp allowed, lock folders not excluded; one survivor found (a stream missing the MANIFEST member) now has a test. The Linux behaviour of `zmsg-manifest` and `sha256sum -c` is assumed (GNU).
- The **spool** (mail written while the service is down) is deferred: during the window writers fail visibly.
- Staging folder: `/srv/zmsg/store-staging` (root, 0700). The earlier draft used `/srv/zmsg/incoming`, which the CD gate owns for uploads; this packet moved away from it.

## Pinned scripts

`SHA256SUMS` beside this file; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block prints its own expected hashes and refuses to run on a mismatch.
