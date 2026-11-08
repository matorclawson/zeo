# Cutover of the Messenger store to zeo-internal-production-01 (cutover packet v0.7, DRAFT for the council)

**For:** the operator (beginner) with the Architect present. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 (coordinates ZEO-RT-SOW-707). Requirement R8 of the council: stateful cutover with count and hash, no double delivery, a rollback that loses nothing.
**Status: DRAFT for the council. v0.2 answers its verdict zc-zmsg-cutover-v01-6574-v1 (see "What changed since v0.1").** Nothing here is pasted until the council has approved it AND every precondition below is true. It runs AFTER packet v0.9 (host), the CD packet (trust chain, first release, service units).

## What changed since v0.6 (the council's verdict zc-zmsg-v07-2c4f-v1: one mechanical P2, the same in every packet; the erratum itself CLOSED)

- **The pin check no longer fails open if its own pipe is damaged.** Every block checked its script with `echo "<sha>  $d/NAME" | shasum -a 256 -c -`: if the operator's copy ever deleted that one `|`, the line became an `echo` that always succeeds and the rebuilt script ran UNVERIFIED (several run as root). The check is now **pipe-free and compares exact bytes**: `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]`, so ANY change to the line or to the file refuses. `tests/paste-test.sh` now asserts the check line has no pipe, runs each block under bash, zsh and an INTERACTIVE zsh, and carries its own mutations (a deleted `=` in the check line, a changed digit in a pinned sha256, a damaged marker, a deleted `&&` between two checks, an injected `||`): every one must be refused. It is pure shell and awk now (no python). If the Architect rules that a single `|` is also stripped, the pipes inside the scripts need a marker too; they already fail closed (the rebuilt hash would differ), and the council asked him.
- Code-side P3s from the same verdict, in the release branch (75186aa): the pin file is type-checked before it is read (a FIFO exits 6 instead of hanging every remote-mode call; a link is not followed); the runner clears its scratch variable after the signer removed the folder, so its exit trap never runs `rm -rf` inside a tree the signer owns.

## What changed since v0.5 (the council's ERRATUM to zc-zmsg-v05-1996-v1: the operator's copy strips "||")

- **No "||" in anything you paste.** Your copy deletes "||" (the Architect's rule of 2026-10-16), which silently changes what a script does. Every script is now pasted with its "||" written as the marker `@OR@`, and the block rebuilds the real file with `sed "s/@OR@/$(printf '\174\174')/g"` (the bar is octal 174, so the block itself has no "||") BEFORE the sha256 check; the pin is on the REAL bytes, so a damaged marker or a stripped bar is refused with "does not match its pinned sha256; nothing was run". The scripts themselves are unchanged. `tests/paste-test.sh` asserts, for every fenced block of this README: zero "||", pure ASCII, no carriage return; an A/A test (the copy filter changes nothing, byte for byte); every block rebuilds and passes its own hash under bash AND zsh; and teeth (stripping "||" from the real scripts changes their sha256). Mutations: an injected "||" and a damaged marker both fail it.

## What changed since v0.4 (the council's verdict zc-zmsg-v05-1996-v1: ADEQUATE; two P3s on the main path)

- **M9's own "the server is quiet" check was weaker than CL2's.** It treated ANY curl failure as quiet, so a typo in `EXPECT_SERVER` (exit 6, no such name) passed. It now accepts only a refused connection (exit 7) or exit 28 with a connect time of zero (no connection at all); a failed lookup, a TLS error, or a timeout AFTER a connection was made (a slow live server) stop the unfreeze before anything is moved. Tested (`move-steps-test`, 20).
- **M9 checks its `rm` of the mode file.** If the file cannot be removed it stops and says to remove it by hand NOW (the store is back and the seats would still point at the stopped server).

## What changed since v0.3 (the council's verdict zc-zmsg-v04-cde7-v1, CL2 P2-2)

- **M9 switches the seats back itself.** M9 used to leave CL2's mode file for a later `off`, which re-verified the store against the freeze manifest: any write to the restored store after M9 had started the local zmsgd made `off` refuse, leaving the seats in remote mode against a stopped server. M9 now removes `~/.config/zeo/messenger.mode` (only a regular file holding exactly `remote`) right after its own verification and the move that puts the store back, and BEFORE it starts the local zmsgd. Tested (`move-steps-test`, 18). Everything else in the packet is byte for byte v0.3.

## What changed since v0.2 (the council's verdict zc-zmsg-cutover-v02-5047-v1: ADEQUATE)

- Only CL1 changed: its matormini guard compared `hostname -s` case-sensitively and never fired on the real machine (`Mac-mini`); now case-insensitive and tested with that exact value. The rest is byte for byte v0.2. The council's condition stands: it is not runnable until matormini as a client of the new server exists (proposal `PROPOSAL-matormini-as-client-20261017.md`, waiting for the Architect).

## What changed since v0.1 (the council's verdict zc-zmsg-cutover-v01-6574-v1)

- **P1 closed: M2 could never have passed on the real store.** macOS `tar` adds a `._name` companion file for every file with extended attributes (the live store has ~107,000 `com.apple.provenance` attributes), and the server's manifest check would have reported them as extra files, after M1 had started the outage. The producer now runs `COPYFILE_DISABLE=1 tar --no-mac-metadata --no-xattrs --no-acls --no-fflags` (checked by listing the stream with python, because `bsdtar -t` hides these members), and the receiver REFUSES any `._*` file by name. Rehearse one macOS to GNU-tar run before the window (below).
- **P2-a:** M1 can no longer print a false PASS: every manifest and `mv` exit status is checked, an empty count or sha is a FAIL, more than one `org.frozen-*` is refused, `launchctl disable` keeps the job from coming back at a login, and a `pgrep` proves no `zmsgd` survived the bootout.
- **P2-b:** the manifest sha256 that M1 prints (**the Architect writes it down**) is passed to M2 and M3 as `EXPECT_MANIFEST_SHA`; both refuse a stream or a staged copy whose manifest differs (a seat could rewrite the saved freeze manifest between M1 and M1b).
- **P2-c:** M3 checks everything it can BEFORE moving anything (the manifest sha, the copy against its manifest again, the service user, the TLS certificate, the units, that the socket and service are not running, that `/srv/zmsg/store` is empty, the nodes-file decision) and, if anything fails after the move, a trap stops the socket and service and MOVES THE STORE BACK to staging; a retry then needs nothing by hand (tested, including a failed health check).
- **P2-d:** M9's confirmation is no longer in the paste block. You type it yourself, and M9 also checks by machine that the server does not answer on 7743 and that the frozen store still equals the freeze manifest.
- **P2-e:** the client re-pin is now a step (**CL1**, below). **Matormini as a client is NOT solved** and is stated as the main open item.
- **P3 closed:** the tar excludes exactly what the manifest excludes (every top-level `*-locks` and `principal.lock`); step R reports the extras (receipts, logs, attention) as informational and decides only on `org`; the README check uses a read-only verb; `zmsg` without a mailbox exits **2**, not 5 (hooks exit 0).

## What it does, in one paragraph

The store (about 280 MB, 26k messages, 24.6k posts) is **frozen** on matormini (the server stops; the folder is MOVED aside, nothing deleted; two manifests ten seconds apart must be identical), **streamed** through your Mac into a NEW folder on the server, and **proved equal there** (`zmsg-manifest verify`: count and hash of every file; `sha256sum -c` of the receipts chain, logs, nodes file). Only then is it installed under the service user and started. You then move the DNS name. **Until you flip DNS and the clients switch, matormini's frozen store is the rollback source and loses nothing.** The window during which mail cannot be sent is from the freeze to the first successful read on the server: the freeze makes writers fail visibly (the CLI exits 2, hooks exit 0 and log), it does not lose mail.

## Preconditions (ALL must be true; the Architect confirms each)

1. Packet v0.9 has run through step R; the CD packet has run through CD3 (a signed release is live on the server) and CD2 (units installed, socket enabled, nothing started).
2. `zmsg-manifest` is installed on matormini (`~/.local/share/zeo/messenger/bin/zmsg-manifest`). **It ships in a release that is not merged yet** (the manifest PR is in my stack behind PRs 44 and 45).
3. The release on the server contains the same `zmsg-manifest` (the CD release tar does).
4. A recent backup of the live store exists and a restore was proved (the nightly `zmsg-backup`; the check is the Architect's).
5. **Matormini's own seats can talk to the new server. THIS IS NOT SOLVED.** After the cutover the local store is frozen/moved, so every seat on matormini must use `zmsg-remote` installed as `zmsg`, with the pin in `~/.config/zeo/messenger.pin` (`sha256//...`, printed by CD2). The mechanism exists for other hosts (remote hooks and waker installs); **matormini as a client of the new server has not been rehearsed. This is an open item (see the end).**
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
cat > "$d/move1-freeze.sh.raw" <<'ZMSG_PACKET_EOF'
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
nfrozen="$(ls -d "$parent"/org.frozen-* 2>/dev/null | wc -l | tr -d ' ')"
if [ "$nfrozen" -gt 1 ]; then fail "more than one org.frozen-* folder exists in $parent; look before going on"; fi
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
  # keep it from coming back at a login or reboot during the window (M9 enables it again)
  launchctl disable "gui/$uid/$label" @OR@ fail "could not disable $label for the window"
  sleep 2
  if pgrep -x zmsgd >/dev/null 2>&1; then fail "a zmsgd process is still running after the bootout (pgrep): do not continue"; fi
  STAGE="move the store aside"
  frozen="$parent/org.frozen-$(date -u +%Y%m%dT%H%M%SZ)"
  mv "$root" "$frozen" @OR@ fail "could not move $root aside to $frozen"
  [ -d "$frozen" ] && [ ! -e "$root" ] @OR@ fail "after the move, $frozen is not there or $root still is"
  echo "frozen: $root is now $frozen"
else
  echo "already frozen: $frozen"
fi
STAGE="two manifests, ten seconds apart"
m1="$(mktemp)"; m2="$(mktemp)"
"$MAN" create "$frozen" --out "$m1" > "$m1.out" 2>&1 @OR@ { tail -n 3 "$m1.out"; rm -f "$m1" "$m2" "$m1.out"; fail "zmsg-manifest could not make the first manifest (see above); the freeze is NOT confirmed"; }
tail -n 1 "$m1.out"
sleep 10
"$MAN" create "$frozen" --out "$m2" > "$m2.out" 2>&1 @OR@ { tail -n 3 "$m2.out"; rm -f "$m1" "$m2" "$m1.out" "$m2.out"; fail "zmsg-manifest could not make the second manifest (see above); the freeze is NOT confirmed"; }
tail -n 1 "$m2.out"
rm -f "$m1.out" "$m2.out"
if ! cmp -s "$m1" "$m2"; then rm -f "$m1" "$m2"; fail "the two manifests differ: something is still writing to the frozen store; do not continue"; fi
h="$(grep '^# manifest-sha256 ' "$m1" | cut -d' ' -f3)"
n="$(grep '^# files ' "$m1" | cut -d' ' -f3)"
case "$h" in ????????????????????????????????????????????????????????????????) ;; *) rm -f "$m1" "$m2"; fail "the manifest has no 64-hex manifest-sha256 line; the freeze is NOT confirmed";; esac
case "$n" in ""|*[!0-9]*|0) rm -f "$m1" "$m2"; fail "the manifest has no file count (or zero files); the freeze is NOT confirmed";; esac
mkdir -p "$HOME/.local/share/zeo/messenger/move"
cp "$m1" "$HOME/.local/share/zeo/messenger/move/frozen.manifest" @OR@ fail "could not save the freeze manifest"
[ -s "$HOME/.local/share/zeo/messenger/move/frozen.manifest" ] @OR@ fail "the saved freeze manifest is empty"
rm -f "$m1" "$m2"
DONE=1
echo "RESULT: PASS frozen at $frozen: $n files, manifest sha256 $h (taken twice, identical; THE ARCHITECT WRITES THIS SHA DOWN: it is EXPECT_MANIFEST_SHA for M2 and M3). The manifest is saved in ~/.local/share/zeo/messenger/move/frozen.manifest. Rollback source: this folder."
ZMSG_PACKET_EOF
for n in move1-freeze.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/move1-freeze.sh")" = "0ebff59a213df28c2ff5df4fe66bc5ba438d61444f6b0f97aff1d93567d5166d  -" ]; then
  EXPECT_ROOT=/Volumes/ZeoWork/zeo-mailbox/org EXPECT_LABEL=ac.zeo.messenger.zmsgd sh "$d/move1-freeze.sh"
else
  echo "RESULT: FAIL move1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## M2. Stream the frozen store to the server and prove it equal (your iMac)

**Where:** your iMac Terminal (with the exports from packet v0.9, and `unset RR_JUMP`). **What it does:** ONE pipe. `ssh` runs the produce script on matormini (read-only: it tars the frozen `org` without the lock folders, plus the freeze manifest and "extras": the receipts chain, the logs, the nodes file, the attention folder, with their sha256 list) and the output goes straight into the receive script on the server, which extracts into `/srv/zmsg/store-staging/STAMP` (a NEW folder; an existing one is refused) and proves it: `zmsg-manifest verify` (count and hash) and `sha256sum -c` of every extra. Nothing is installed yet. Your Mac only carries bytes. Copy the final `RESULT:` line and the `count` and `hash` lines to the Architect.

```
d=$(mktemp -d)
cat > "$d/remote-stream.sh.raw" <<'ZMSG_PACKET_EOF'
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
    EXPECT_HOST=*|EXPECT_VERSION=*|EXPECT_MANIFEST_SHA=*|EXPECT_STAMP=*|EXPECT_TS_IP=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_VERSION, EXPECT_MANIFEST_SHA, EXPECT_STAMP, EXPECT_TS_IP may be passed (got ${kv%%=*})";;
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
cat > "$d/move1b-produce.sh.raw" <<'ZMSG_PACKET_EOF'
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
nfrozen="$(ls -d "$parent"/org.frozen-* 2>/dev/null | wc -l | tr -d ' ')"
if [ "$nfrozen" -gt 1 ]; then bad "more than one org.frozen-* folder exists in $parent"; fi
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
  done ) > "$stage/extras.sha256" @OR@ bad "could not hash the extras"
nex="$(find -L "$stage/extras" -type f | wc -l | tr -d ' ')"
[ "$(wc -l < "$stage/extras.sha256" | tr -d ' ')" = "$nex" ] @OR@ bad "the extras hash list does not have one line per file ($nex files)"
echo "producing: $(grep '^# files ' "$man" | cut -d' ' -f3) store files from $frozen, $(wc -l < "$stage/extras.sha256" | tr -d ' ') extra files; local UTC $(date -u +%Y-%m-%dT%H:%M:%SZ)" >&2
# the lock folders are excluded exactly as zmsg-manifest excludes them (every top-level name ending in -locks, and principal.lock); macOS tar is told
# to write NO "._name" companions and no extended attributes (the live store has ~107,000 com.apple.provenance attributes, and bsdtar would add a
# "._" file beside each one, which the server's manifest check would then report as extra files)
excl=""
for d in $(ls "$frozen" | grep -- '-locks$'); do excl="$excl --exclude org/$d"; done
COPYFILE_DISABLE=1 tar -chf - --no-mac-metadata --no-xattrs --no-acls --no-fflags -C "$stage" $excl --exclude 'principal.lock' org MANIFEST extras extras.sha256
rc=$?
if [ "$rc" != 0 ]; then bad "tar exited $rc"; fi
DONE=1
echo "RESULT: PASS the stream was produced (the receiving side prints its own RESULT)" >&2
ZMSG_PACKET_EOF
cat > "$d/move2-receive.sh.raw" <<'ZMSG_PACKET_EOF'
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
want="${EXPECT_HOST:-}"; stamp="${EXPECT_STAMP:-}"; msha="${EXPECT_MANIFEST_SHA:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
printf '%s' "$msha" | grep -Eq '^[0-9a-f]{64}$' @OR@ fail "EXPECT_MANIFEST_SHA must be the 64-hex manifest sha256 that step M1 printed (the Architect holds it)"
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
tar -xpf - --no-same-owner @OR@ fail "the stream did not extract (truncated or damaged)"
if [ -n "$(find "$dest" -name '._*' 2>/dev/null | head -n 1)" ]; then fail "the stream carries macOS '._' companion files (the producer must write none): $(find "$dest" -name '._*' | head -n 3 | tr '\n' ' ')"; fi
for need in org MANIFEST extras extras.sha256; do
  if [ ! -e "$dest/$need" ]; then fail "the stream had no $need"; fi
done
echo "extracted: $(find "$dest/org" -type f | wc -l | tr -d ' ') store files, $(find "$dest/extras" -type f | wc -l | tr -d ' ') extra files"
STAGE="the manifest in the stream is the one M1 printed"
got_msha="$(sed -n 's/^# manifest-sha256 //p' "$dest/MANIFEST" | head -n 1)"
[ "$got_msha" = "$msha" ] @OR@ fail "the manifest that came in the stream has sha256 '$got_msha', not the '$msha' that M1 printed: the freeze manifest was replaced after M1; nothing was installed"
STAGE="verify the store against the manifest (count and hash of every file)"
if ! "$MAN" verify "$dest/MANIFEST" "$dest/org"; then fail "the received store does not equal the frozen store (listed above); NOTHING was installed"; fi
STAGE="verify the extras"
if ! (cd "$dest/extras" && sha256sum -c ../extras.sha256); then fail "an extra file does not match its sha256 (listed above); NOTHING was installed"; fi
DONE=1
echo "RESULT: PASS $dest holds an exact copy of the frozen store (count and hash equal) and of the extras; nothing is installed yet"
ZMSG_PACKET_EOF
for n in remote-stream.sh move1b-produce.sh move2-receive.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-stream.sh")" = "54ba20f1dd2280ce592fe3b1e19c6887be8c3ddfb44bb68f511af0602940daca  -" ] && [ "$(shasum -a 256 < "$d/move1b-produce.sh")" = "8e0e2fcf0fefe569b2990c023f8be226a2907a2950b5c4802ae9d412760314f5  -" ] && [ "$(shasum -a 256 < "$d/move2-receive.sh")" = "bf21e0a5443ead17a0456a5a3a0cf29c9136b64970e1178f8915c3b8ca100ffe  -" ]; then
  ssh rodbot@mac-mini.tail29b7b0.ts.net "sh -s" < "$d/move1b-produce.sh" | sh "$d/remote-stream.sh" TAILNET_IP "$d/move2-receive.sh" bf21e0a5443ead17a0456a5a3a0cf29c9136b64970e1178f8915c3b8ca100ffe EXPECT_HOST=zeo-internal-production-01 EXPECT_STAMP=STAMP EXPECT_MANIFEST_SHA=MANIFEST_SHA_FROM_M1
else
  echo "RESULT: FAIL move2: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## M3. Activate on the server (your iMac)

**Where:** your iMac, through `remote-run.sh`. **What it does:** refuses unless `/srv/zmsg/store/org` is absent or empty (it never overwrites a live store); moves the verified `org` from `/srv/zmsg/store-staging/STAMP` into `/srv/zmsg/store`, installs the extras next to it, installs the nodes file at `/etc/zmsgd/nodes.json` (an existing DIFFERENT file is a failure), gives the service user the store, starts the socket, and reads `/v1/health` over the pinned TLS. The mail service is now answering on the server.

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
    EXPECT_HOST=*|EXPECT_IP=*|EXPECT_FP=*|EXPECT_FROM=*|EXPECT_FROM6=*|EXPECT_ADMIN_FP=*|EXPECT_OLD_FP=*|EXPECT_OLD_FROM=*|EXPECT_MODE=*|EXPECT_WIN_START=*|EXPECT_WIN_END=*|EXPECT_CREATED=*|EXPECT_ADMIN_FROM=*|EXPECT_OLD_COUNT=*|EXPECT_REVIEWED_SHA=*|EXPECT_PIN_VERSION=*|EXPECT_PIN_SHA=*|EXPECT_TS_IP=*|EXPECT_VERSION=*|EXPECT_MANIFEST_SHA=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_IP, EXPECT_FP, EXPECT_FROM, EXPECT_FROM6, EXPECT_ADMIN_FP, EXPECT_OLD_FP, EXPECT_OLD_FROM, EXPECT_MODE, EXPECT_WIN_START, EXPECT_WIN_END, EXPECT_CREATED, EXPECT_ADMIN_FROM, EXPECT_OLD_COUNT, EXPECT_REVIEWED_SHA, EXPECT_PIN_VERSION, EXPECT_PIN_SHA, EXPECT_TS_IP, EXPECT_VERSION, EXPECT_MANIFEST_SHA may be passed (got ${kv%%=*})";;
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
cat > "$d/move3-activate.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 3 (ACTIVATE). Runs on: the server, as root, started by remote-run.sh over the tailnet from the operator's Mac.
# What it does: puts the verified copy in place and starts the messenger. EVERYTHING that can be checked is checked BEFORE the store is moved:
# the manifest sha256 the Architect holds (EXPECT_MANIFEST_SHA), the staged copy against its manifest once more, the service user, the TLS
# certificate, the units, that the socket and the service are NOT running, that /srv/zmsg/store holds nothing (it never overwrites a store,
# a receipts chain, a state folder or an attention folder), and the nodes file decision. Then it moves org from /srv/zmsg/store-staging/<stamp>
# into /srv/zmsg/store, installs the extras next to it, installs the nodes file, gives the service user the store, starts the socket and reads
# /v1/health over the pinned TLS. If anything after the move fails, a trap STOPS the socket and the service and MOVES THE STORE BACK to staging,
# so a retry needs nothing by hand.
# Needs: EXPECT_HOST, EXPECT_STAMP, EXPECT_TS_IP, EXPECT_MANIFEST_SHA.
STEP="move3"; STAGE="start"; DONE=0; REASON="not finished"; moved=0; src=""
on_exit() {
  rc=$?; set +e
  if [ "$DONE" != 1 ]; then
    if [ "$moved" = 1 ]; then
      systemctl stop zmsgd.socket zmsgd.service >/dev/null 2>&1
      if [ -d /srv/zmsg/store/org ] && [ ! -e "$src/org" ]; then mv /srv/zmsg/store/org "$src/org" && echo "UNDONE: the store was moved back to $src/org; the socket and the service are stopped"; fi
      for f in zmsg-cli-receipts.jsonl zmsgd-receipts.jsonl zmail-calls.tsv zmsgd-requests.tsv; do rm -f "/srv/zmsg/store/$f"; done
      rm -rf /srv/zmsg/store/attention /srv/zmsg/store/state
    fi
    echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"
  fi
}
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"; stamp="${EXPECT_STAMP:-}"; tsip="${EXPECT_TS_IP:-}"; msha="${EXPECT_MANIFEST_SHA:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this server is called $(hostname), not $want"; fi
if ! printf '%s' "$stamp" | grep -Eq '^[0-9]{8}T[0-9]{6}Z$'; then fail "EXPECT_STAMP must look like 20261017T061500Z"; fi
if ! printf '%s' "$tsip" | grep -Eq '^100[.]([6-9][0-9]|1[01][0-9]|12[0-7])[.][0-9]{1,3}[.][0-9]{1,3}$'; then fail "EXPECT_TS_IP must be a tailnet address"; fi
printf '%s' "$msha" | grep -Eq '^[0-9a-f]{64}$' @OR@ fail "EXPECT_MANIFEST_SHA must be the 64-hex manifest sha256 that step M1 printed"
src=/srv/zmsg/store-staging/$stamp
for need in org MANIFEST extras extras.sha256; do
  if [ ! -e "$src/$need" ]; then fail "$src/$need is missing: run the receive step first"; fi
done
[ "$(sed -n 's/^# manifest-sha256 //p' "$src/MANIFEST" | head -n 1)" = "$msha" ] @OR@ fail "the staged MANIFEST is not the one M1 printed (sha256 differs from EXPECT_MANIFEST_SHA); nothing was installed"
MAN=/srv/zmsg/releases/current/zmsg-manifest
STAGE="re-verify the copy just before installing it"
if ! "$MAN" verify "$src/MANIFEST" "$src/org" >/dev/null; then fail "the copy in $src no longer equals the frozen store; nothing was installed"; fi
STAGE="everything else that can be checked before the move"
id zmsg >/dev/null 2>&1 @OR@ fail "the service user zmsg does not exist (CD1)"
[ -s /etc/zmsgd/tls/cert.pem ] && [ -s /etc/zmsgd/tls/key.pem ] @OR@ fail "the TLS certificate and key are missing (CD2 makes them)"
[ -f /etc/systemd/system/zmsgd.socket ] && [ -f /etc/systemd/system/zmsgd.service ] @OR@ fail "the zmsgd units are not installed (CD2)"
if systemctl is-active --quiet zmsgd.socket; then fail "zmsgd.socket is already active; stop it deliberately before activating"; fi
if systemctl is-active --quiet zmsgd.service; then fail "zmsgd.service is already running; stop it deliberately before activating"; fi
left="$(ls -A /srv/zmsg/store 2>/dev/null | grep -v -x -e org -e state @OR@ true)"
[ -z "$left" ] @OR@ fail "/srv/zmsg/store already holds: $(printf '%s' "$left" | tr '\n' ' '): this step never overwrites a store, receipts, logs or attention state; the operator decides"
if [ -d /srv/zmsg/store/org ] && [ -n "$(ls -A /srv/zmsg/store/org 2>/dev/null)" ]; then fail "/srv/zmsg/store/org is not empty: this step never overwrites a live store"; fi
if [ -d /srv/zmsg/store/state ] && [ -n "$(ls -A /srv/zmsg/store/state 2>/dev/null)" ]; then fail "/srv/zmsg/store/state is not empty"; fi
[ -f "$src/extras/zmsgd-nodes.json" ] @OR@ fail "the stream carried no nodes file"
if [ -f /etc/zmsgd/nodes.json ] && ! cmp -s "$src/extras/zmsgd-nodes.json" /etc/zmsgd/nodes.json; then fail "/etc/zmsgd/nodes.json exists and DIFFERS from the live nodes file; the operator decides which is right (nothing was moved)"; fi
STAGE="install the store"
moved=1
if [ -d /srv/zmsg/store/org ]; then rmdir /srv/zmsg/store/org; fi
mv "$src/org" /srv/zmsg/store/org
mkdir -p /srv/zmsg/store/state
for f in zmsg-cli-receipts.jsonl zmsgd-receipts.jsonl zmail-calls.tsv zmsgd-requests.tsv; do
  if [ -f "$src/extras/$f" ]; then cp -p "$src/extras/$f" "/srv/zmsg/store/$f"; fi
done
if [ -d "$src/extras/attention" ]; then cp -Rp "$src/extras/attention" /srv/zmsg/store/attention; fi
STAGE="the nodes file (the operator's file)"
if [ ! -f /etc/zmsgd/nodes.json ]; then install -m 0440 -o root -g zmsg "$src/extras/zmsgd-nodes.json" /etc/zmsgd/nodes.json; fi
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
  fail "the health route did not answer 200 over the pinned TLS (the output above is the service's own log); the store was moved back"
fi
echo "store now: $(find /srv/zmsg/store/org -type f | wc -l | tr -d ' ') files"
DONE=1
echo "RESULT: PASS the verified copy is installed and zmsgd answers /v1/health over TLS 1.3 on $tsip:7743 (pin $pin); the DNS flip and the clients are next"
ZMSG_PACKET_EOF
for n in remote-run.sh move3-activate.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-run.sh")" = "d97b182fc379794f49f35f86463411e026c205c62f62b1561f23995ae3f457fa  -" ] && [ "$(shasum -a 256 < "$d/move3-activate.sh")" = "7a71545a731ebb975de45434bdb0413a2a700187d927b97c9f16a70bd09c18e8  -" ]; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/move3-activate.sh" 7a71545a731ebb975de45434bdb0413a2a700187d927b97c9f16a70bd09c18e8 EXPECT_HOST=zeo-internal-production-01 EXPECT_STAMP=STAMP EXPECT_TS_IP=SERVER_TAILNET_IP EXPECT_MANIFEST_SHA=MANIFEST_SHA_FROM_M1
else
  echo "RESULT: FAIL move3: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Check from the iMac, then the DNS flip (the operator's, once the Architect says "numbers are equal")

1. The numbers: M2 printed `count N = M` and `hash H = K` (equal pairs) and `RESULT: SAME`. Send them to the Architect.
2. **Run Step R (below) in CHECK mode first and let it say SAME** (a check that reads through the server can append to its receipts, never to `org`; but do not use any verb that writes). Then a strictly read-only call through the pin from your iMac: `ZMAIL_PIN='sha256//...' ZMAIL_URL=https://SERVER_TAILNET_IP:7743 ZMAIL_INSTANCE=operator zmsg-remote whoami` (read-only; the pin is the one CD2 printed). The Architect checks that an old message reads the same on both sides.
3. **DNS:** change the record of `messenger.zeo.ac` to the server's tailnet address (the name resolves only inside the tailnet). From this moment clients that use the name reach the server. **Do this ONLY after M3 said PASS.**
4. **CL1 on every host except matormini** (your iMac, ENG-UK): `sh cl1-set-pin.sh SERVER_ADDR PIN` proves the pin against the new server, then writes the one-line pin file (below). Do it BEFORE the DNS flip; it changes nothing else.
5. The Architect announces the end of the window (p0).

### Step CL1, re-pin a client host (every host except matormini)

**Where:** every seat host EXCEPT matormini (your iMac, ENG-UK), in a Terminal as the user whose seats run there. **What it does:** switches this host's `zmsg-remote` to the new server's pinned TLS key. It first proves the pin by connecting to the server's own tailnet address (the connection must be pinned to `PIN` and `/v1/health` must answer 200), so it can run BEFORE the DNS flip with nothing else changing; only then does it write `~/.config/zeo/messenger.pin` (mode 600) and keep the old file as `messenger.pin.before` (one-command rollback). `PIN` is the value CD2 printed (`sha256//...`); `SERVER_ADDR` the server's tailnet name.

**MATORMINI IS NOT HERE.** Its seats run the local CLI against the local store, which M1 moves aside. They must run `zmsg-remote` as `zmsg` with the same pin file, and their hooks and the Codex waker in remote mode. The mechanism exists for other hosts, but `zmsg-remote install` refuses a destination that is a symlink into the installed deployment (matormini today), and nobody has rehearsed matormini as a client. **This needs a product change (an owner-only install path), its own proposal, its own packet and a rehearsal. The cutover must not start until it is reviewed and ready** (the council: it is a precondition of M1).

```
d=$(mktemp -d)
cat > "$d/cl1-set-pin.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step CL1 (client re-pin). Runs on: EVERY seat host except matormini (the operator's iMac, ENG-UK), as the user whose seats run there:
#   sh cl1-set-pin.sh SERVER_ADDR PIN
# What it does: switches this host's zmsg-remote to the new server's pinned TLS key. It FIRST proves the pin by talking to the new server's
# own tailnet address (so it can be run BEFORE the DNS flip and nothing else changes): the connection must be pinned to PIN and /v1/health must
# answer 200. Only then does it write the one-line pin file ~/.config/zeo/messenger.pin (mode 0600), which makes every zmsg-remote request
# https to the pinned key (the name messenger.zeo.ac must point at the server by then). It never prints the file's content back as a secret
# (a pin is public) and it keeps the previous file as messenger.pin.before so the rollback is one command (printed at the end).
# Needs: SERVER_ADDR = the server's tailnet name or address (like zeo-internal-production-01.tail29b7b0.ts.net), PIN = sha256//BASE64 printed by CD2.
STEP="cl1"; DONE=0; REASON="not finished"
on_exit() { rc=$?; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
if [ "$(id -u)" = 0 ]; then fail "run as the seat user, not root"; fi
[ "$#" = 2 ] @OR@ fail "usage: sh cl1-set-pin.sh SERVER_ADDR PIN"
addr="$1"; pin="$2"
case "$addr" in ""|-*|*[!A-Za-z0-9._-]*) fail "SERVER_ADDR has characters that do not belong in a host name";; esac
case "$pin" in sha256//?*) ;; *) fail "PIN must look like sha256//BASE64";; esac
case "$pin" in *[!A-Za-z0-9+/=_-]*) fail "PIN has a character that is not allowed";; esac
if [ "$(hostname -s 2>/dev/null | tr 'A-Z' 'a-z')" = mac-mini ]; then fail "this is matormini: its seats use the local CLI and need the separate matormini-as-client step, not this one"; fi
code="$(curl -sS -4 -o /dev/null -w '%{http_code}' --max-time 10 --insecure --pinnedpubkey "$pin" "https://$addr:7743/v1/health" 2>&1)" @OR@ fail "the pinned connection to $addr:7743 failed ($(printf '%s' "$code" | tail -n 1 | head -c 160)): the pin does not match that server, or it is not reachable; nothing was written"
[ "$code" = 200 ] @OR@ fail "$addr:7743 answered '$code' to /v1/health over the pinned connection; nothing was written"
echo "the server at $addr answers /v1/health over a connection pinned to this key"
dir="${XDG_CONFIG_HOME:-$HOME/.config}/zeo"
f="$dir/messenger.pin"
mkdir -p "$dir"; chmod 700 "$dir"
if [ -f "$f" ]; then cp -p "$f" "$f.before"; fi
printf '%s\n' "$pin" > "$f.new"; chmod 600 "$f.new"; mv -f "$f.new" "$f"
[ "$(head -n 1 "$f")" = "$pin" ] @OR@ fail "the pin file does not read back"
DONE=1
echo "RESULT: PASS $f holds the new server's pin; from the DNS flip on, zmsg-remote on this host talks https to the pinned key. Rollback: mv -f $f.before $f (or rm $f when there was none) and point the name back."
ZMSG_PACKET_EOF
for n in cl1-set-pin.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/cl1-set-pin.sh")" = "49b8575362e42bbb215a3ab4bc99e4ddd4cfd91e7ec4cd591df94d941abb2a0b  -" ]; then
  sh "$d/cl1-set-pin.sh" SERVER_ADDR PIN
else
  echo "RESULT: FAIL cl1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## If it goes wrong: the rollback, in order

Rollback is only on the Architect's word. **Rule: never run two writers.** The server and matormini must never both take writes.

1. **Step R (the rollback gate).** Runs on the server (`EXPECT_MODE=stop` stops the messenger so no further write can happen) and verifies the live store against the manifest that came with the copy. `SAME` means **no write has happened since the cutover: going back loses nothing.** `DIFFERENT` means the server took writes; the files that changed are listed, and going back needs the REVERSE copy first, which this packet does **not** contain (the message log is never merged by hand). In that case stop and call the Architect: the server stays the primary and the problem is fixed forward.
2. Point the DNS name back at matormini (operator).
3. **Step M9 (unfreeze).** On matormini: puts `org.frozen-<time>` back as `org`, **removes `~/.config/zeo/messenger.mode` (if CL2 had switched the seats to the server) so the seats use the local store again before anything can write to it**, and starts `zmsgd`. It refuses unless YOU type `EXPECT_CONFIRM=server-quiet` after the equals sign (the paste block leaves it blank on purpose) and `EXPECT_SERVER=<the server's tailnet name>`, and it checks by machine that the server does not answer on 7743 and that the frozen store still equals the freeze manifest, because starting matormini while the server still takes writes would split the message log in two.

### Step R, the rollback gate (your iMac)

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
    EXPECT_HOST=*|EXPECT_IP=*|EXPECT_FP=*|EXPECT_FROM=*|EXPECT_FROM6=*|EXPECT_ADMIN_FP=*|EXPECT_OLD_FP=*|EXPECT_OLD_FROM=*|EXPECT_MODE=*|EXPECT_WIN_START=*|EXPECT_WIN_END=*|EXPECT_CREATED=*|EXPECT_ADMIN_FROM=*|EXPECT_OLD_COUNT=*|EXPECT_REVIEWED_SHA=*|EXPECT_PIN_VERSION=*|EXPECT_PIN_SHA=*|EXPECT_TS_IP=*|EXPECT_VERSION=*|EXPECT_MANIFEST_SHA=*) ;;
    *) fail "only EXPECT_HOST, EXPECT_IP, EXPECT_FP, EXPECT_FROM, EXPECT_FROM6, EXPECT_ADMIN_FP, EXPECT_OLD_FP, EXPECT_OLD_FROM, EXPECT_MODE, EXPECT_WIN_START, EXPECT_WIN_END, EXPECT_CREATED, EXPECT_ADMIN_FROM, EXPECT_OLD_COUNT, EXPECT_REVIEWED_SHA, EXPECT_PIN_VERSION, EXPECT_PIN_SHA, EXPECT_TS_IP, EXPECT_VERSION, EXPECT_MANIFEST_SHA may be passed (got ${kv%%=*})";;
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
cat > "$d/moveR-check-writes.sh.raw" <<'ZMSG_PACKET_EOF'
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
# the extras (receipts chain, logs, attention) are reported, never judged: every read through the server appends to them, so they WILL
# differ; only the mail itself (org) decides whether going back loses anything
esh=/srv/zmsg/store-staging/$stamp/extras.sha256
if [ -f "$esh" ]; then
  ch=0
  while IFS= read -r l; do
    h="${l%%  *}"; f="${l#*  }"
    case "$f" in zmsgd-nodes.json) continue;; esac
    if [ -f "/srv/zmsg/store/$f" ]; then
      g="$(sha256sum "/srv/zmsg/store/$f" | cut -c1-64)"
      if [ "$g" != "$h" ]; then echo "extra changed since the copy (expected after any read through the server): $f"; ch=$((ch + 1)); fi
    else echo "extra missing on the server: $f"; ch=$((ch + 1)); fi
  done < "$esh"
  echo "extras: $ch file(s) differ from the copy (informational; only org decides)"
fi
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
for n in remote-run.sh moveR-check-writes.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/remote-run.sh")" = "d97b182fc379794f49f35f86463411e026c205c62f62b1561f23995ae3f457fa  -" ] && [ "$(shasum -a 256 < "$d/moveR-check-writes.sh")" = "adb9bf7ce8ee8edb958470e0dad3e0f99e5be93bc6d0ec69a629cce2c956946b  -" ]; then
  sh "$d/remote-run.sh" TAILNET_IP "$d/moveR-check-writes.sh" adb9bf7ce8ee8edb958470e0dad3e0f99e5be93bc6d0ec69a629cce2c956946b EXPECT_HOST=zeo-internal-production-01 EXPECT_STAMP=STAMP EXPECT_MODE=stop
else
  echo "RESULT: FAIL moveR: a pasted script does not match its pinned sha256; nothing was run"
fi
```

### Step M9, the unfreeze (matormini; ONLY after Step R said SAME and the DNS points back)

```
d=$(mktemp -d)
cat > "$d/move9-unfreeze.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Move step 9 (UNFREEZE, the ROLLBACK to matormini). Runs on: matormini, Terminal, as rodbot, with the operator present.
# What it does: puts the frozen store back (org.frozen-<time> becomes org again), switches the seats of this user back to it if CL2 had switched them to the server (it removes ~/.config/zeo/messenger.mode, containing remote), enables the zmsgd job again and starts it. Use it ONLY after
# Step R said NO WRITES with the server's messenger STOPPED, and after the DNS name points back at matormini (the operator's flip).
# Because starting matormini while the server also takes writes would split the message log in two, it checks by MACHINE, not by a word in the
# paste line: (1) the server's port 7743 must not answer from here, (2) the frozen store must still equal the manifest saved at the freeze.
# AND you must type the confirmation yourself: EXPECT_CONFIRM= followed by the word server-quiet, which the paste block deliberately leaves blank.
# Needs: EXPECT_ROOT, EXPECT_LABEL (as the freeze), EXPECT_SERVER (the server's tailnet name), EXPECT_CONFIRM=server-quiet (typed by you).
STEP="move9"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(uname -s)" != Darwin ]; then fail "this block is for matormini (macOS)"; fi
if [ "$(id -un)" != rodbot ]; then fail "run as rodbot (you are $(id -un))"; fi
root="${EXPECT_ROOT:-}"; label="${EXPECT_LABEL:-}"; server="${EXPECT_SERVER:-}"
case "$root" in /Volumes/ZeoWork/zeo-mailbox/org) ;; *) fail "EXPECT_ROOT must be /Volumes/ZeoWork/zeo-mailbox/org (got '$root')";; esac
case "$label" in ac.zeo.messenger.zmsgd|org.zeroemployee.zeo.messenger.zmsgd) ;; *) fail "EXPECT_LABEL must be the zmsgd launchd label (ac.zeo.messenger.zmsgd)";; esac
case "$server" in ""|-*|*[!A-Za-z0-9._-]*) fail "EXPECT_SERVER must be the server's tailnet name";; esac
if [ "${EXPECT_CONFIRM:-}" != server-quiet ]; then fail "type EXPECT_CONFIRM=server-quiet on the command line yourself, after Step R said NO WRITES with the messenger stopped"; fi
parent="$(dirname "$root")"
MAN="$HOME/.local/share/zeo/messenger/bin/zmsg-manifest"
if [ ! -x "$MAN" ]; then MAN="$(command -v zmsg-manifest)"; fi
if [ ! -x "$MAN" ]; then fail "zmsg-manifest is not installed on this machine"; fi
nfrozen="$(ls -d "$parent"/org.frozen-* 2>/dev/null | wc -l | tr -d ' ')"
if [ "$nfrozen" != 1 ]; then fail "expected exactly one org.frozen-* folder in $parent, found $nfrozen"; fi
frozen="$(ls -d "$parent"/org.frozen-* | head -n 1)"
if [ -e "$root" ]; then fail "$root exists next to $frozen: not a clean freeze; look before going on"; fi
STAGE="the server must be quiet (machine check)"
tc="$(curl -sS --connect-timeout 5 --max-time 8 --insecure -o /dev/null -w '%{time_connect}' "https://$server:7743/v1/health" 2>/dev/null)"; crc=$?
if [ "$crc" = 0 ]; then fail "the server still ANSWERS on port 7743: it is not quiet; run Step R with EXPECT_MODE=stop first. Starting matormini now would split the message log."; fi
# only a REFUSED connection (7) or no connection at all within the time (28 with a connect time of zero) proves silence. A failed name lookup (6) from a typo in
# EXPECT_SERVER, a TLS error, or a timeout AFTER a connection was made (a slow live server) prove nothing.
case "$crc" in
  7) ;;
  28) [ "$(awk -v t="$tc" 'BEGIN { print (t + 0 == 0) ? "none" : "some" }')" = none ] @OR@ fail "something ACCEPTED a connection to $server:7743 (connect time $tc) and was only slow: it is not proven quiet";;
  *) fail "curl exit $crc is not proof that the server is quiet (only 7, connection refused, or 28 with no connection at all, are): check EXPECT_SERVER and DNS; nothing was moved";;
esac
echo "the server does not answer on 7743 (good)"
STAGE="the frozen store still equals the manifest saved at the freeze"
fm="$HOME/.local/share/zeo/messenger/move/frozen.manifest"
if [ ! -s "$fm" ]; then fail "$fm is missing or empty"; fi
if ! "$MAN" verify "$fm" "$frozen"; then fail "the frozen store no longer equals the freeze manifest (listed above); do NOT unfreeze"; fi
STAGE="put it back"
mv "$frozen" "$root" @OR@ fail "could not move $frozen back to $root"
# the seats of this user may have been switched to the server (CL2, remote mode): the local store is back, so they go back to it NOW, before the local zmsgd
# starts and before anything can write to it. A mode file that is a link or holds anything but the word remote is NOT touched (zmsg refuses it loudly).
mf="$HOME/.config/zeo/messenger.mode"
if [ -f "$mf" ] && [ ! -L "$mf" ] && [ "$(head -c 64 "$mf")" = remote ]; then
  rm -f "$mf"
  [ ! -e "$mf" ] @OR@ fail "the store is back at $root but $mf could not be removed, so the seats still use the (stopped) server: remove it by hand NOW (rm $mf), before anything else"
  echo "removed $mf: every seat of this user uses the local store again"
fi
uid="$(id -u)"
launchctl enable "gui/$uid/$label" @OR@ fail "could not enable $label again"
plist="$HOME/Library/LaunchAgents/$label.plist"
if [ ! -f "$plist" ]; then plist="/Library/LaunchAgents/$label.plist"; fi
if [ -f "$plist" ]; then launchctl bootstrap "gui/$uid" "$plist" @OR@ fail "could not load $label from $plist"; else fail "no plist for $label found; start zmsgd the way you normally do"; fi
sleep 3
launchctl print "gui/$uid/$label" >/dev/null 2>&1 @OR@ fail "zmsgd is not loaded after the unfreeze"
DONE=1
echo "RESULT: PASS matormini is the writer again: $frozen is $root, $label is enabled and loaded. The server stays quiet; clients must be pointed back (DNS first)."
ZMSG_PACKET_EOF
for n in move9-unfreeze.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/move9-unfreeze.sh")" = "84afde1d876d97c48eb98e79698668dfe996af54b387cd8af34001739f01b2ca  -" ]; then
  EXPECT_ROOT=/Volumes/ZeoWork/zeo-mailbox/org EXPECT_LABEL=ac.zeo.messenger.zmsgd EXPECT_SERVER=TAILNET_NAME EXPECT_CONFIRM= sh "$d/move9-unfreeze.sh"
else
  echo "RESULT: FAIL move9: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## What is NOT done (honest)

- **Matormini as a client** of the new server (precondition 5) is NOT built (see CL1): a product change, a proposal, a packet and a rehearsal first.
- **Rehearse before the window**: one full macOS to GNU-tar run of M1b and M2 against a COPY of the real store (not the live one), to measure that M2 passes on the real 280 MB, and a full M3/health/undo run on the real server before DNS exists.
- The **reverse copy** (server to matormini after the server took writes) does not exist.
- **Nothing has run on Ubuntu 26.04 or with the real 280 MB store.** The pipeline (freeze aside, produce, stream, receive, verify, activate gate, rollback gate) is tested on a synthetic store on this Mac with stubs for the root-only parts: `tests/move-pipeline-test.sh` (16, with extended-attribute fixtures), `tests/move-steps-test.sh` (17: M1, M3 incl. the undo, M9) and `tests/cl1-test.sh` (7). The Linux behaviour of `zmsg-manifest` and `sha256sum -c` is assumed (GNU).
- The **spool** (mail written while the service is down) is deferred: during the window writers fail visibly.
- Staging folder: `/srv/zmsg/store-staging` (root, 0700). The earlier draft used `/srv/zmsg/incoming`, which the CD gate owns for uploads; this packet moved away from it.

## Pinned scripts

`SHA256SUMS` beside this file; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block prints its own expected hashes and refuses to run on a mismatch.
