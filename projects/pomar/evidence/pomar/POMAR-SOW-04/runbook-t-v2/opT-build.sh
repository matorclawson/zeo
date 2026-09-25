#!/bin/bash
# POMAR runbook T, step A1: build tailscale and tailscaled v1.102.4 from a clean checkout.
# Runs on the MacBook as riverar, WITHOUT sudo. Elders' ruling on the tailscaled
# cutover, section 4 condition 5 (r14 condition 3). Everything is logged to
# /Users/Shared/zeo-prep/. The binaries land in ~/pomar-tsd/out with SHA256SUMS.
set -u
TAG=v1.102.4
WANT=3caf7d9e7dcaba589cfc58beda596929733e4fea
REPO=https://github.com/tailscale/tailscale.git
GO=/opt/homebrew/bin/go
TS=$(date -u +%Y%m%dT%H%M%SZ)
OUT=$HOME/pomar-tsd/out
LOG=/Users/Shared/zeo-prep/pomar-tsd-A1-build-$TS.log
FAILED=0
B=""
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
finish() {
    if [ -n "$B" ] && [ -d "$B" ]; then
        GOPATH=$B/gopath "$GO" clean -modcache >/dev/null 2>&1
        case "$B" in /private/var/tmp/pomar-tsd-build.*) rm -rf "$B" && say OK "removed $B" ;; esac
    fi
    say DONE "A1 build finished (failed=$FAILED). Log: $LOG"
    exit $FAILED
}
[ "$(id -un)" = riverar ] || { echo "FAIL run this as riverar, without sudo"; exit 1; }
[ "$(id -u)" != 0 ] || { echo "FAIL run this without sudo"; exit 1; }
say INFO "A1 start $TS on $(scutil --get LocalHostName); tag $TAG, expected commit $WANT"
[ -x "$GO" ] || { fail "Go is not at $GO"; finish; }
say INFO "go: $("$GO" version) at $(readlink -f "$GO")"
B=$(mktemp -d /private/var/tmp/pomar-tsd-build.XXXXXX) || { fail "mktemp failed"; finish; }
say INFO "build dir $B"
git clone -q --depth 1 --branch "$TAG" "$REPO" "$B/src" 2>&1 | tee -a "$LOG"
[ -d "$B/src/.git" ] || { fail "clone of $TAG failed"; finish; }
got=$(git -C "$B/src" rev-parse HEAD)
[ "$got" = "$WANT" ] && say OK "tag $TAG is commit $got" || { fail "tag $TAG is $got, expected $WANT"; finish; }
[ -z "$(git -C "$B/src" status --porcelain)" ] && say OK "clean checkout" || { fail "checkout not clean"; finish; }
cd "$B/src" || { fail "cd failed"; finish; }
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOPATH=$B/gopath GOCACHE=$B/gocache
say INFO "go.mod: $(grep -m1 '^go ' go.mod)"
"$GO" mod download 2>&1 | tail -3 | tee -a "$LOG"
v=$("$GO" mod verify 2>&1 | tail -1)
[ "$v" = "all modules verified" ] && say OK "go mod verify: $v" || { fail "go mod verify: $v"; finish; }
mkdir -p "$OUT" && chmod 700 "$HOME/pomar-tsd" || { fail "cannot create $OUT"; finish; }
rm -f "$OUT/tailscaled" "$OUT/tailscale" "$OUT/SHA256SUMS"
for c in tailscaled tailscale; do
    "$GO" build -trimpath -o "$OUT/$c" "./cmd/$c" 2>&1 | tail -5 | tee -a "$LOG"
    [ -x "$OUT/$c" ] && say OK "built $c: $(file -b "$OUT/$c" | cut -c1-60)" || { fail "build of $c failed"; finish; }
done
(cd "$OUT" && shasum -a 256 tailscaled tailscale > SHA256SUMS)
while read -r h f; do say INFO "sha256 $h $f"; done < "$OUT/SHA256SUMS"
say INFO "version: $("$OUT/tailscale" version 2>&1 | head -1)"
finish
