#!/bin/bash
# opP v2: runbook P, step `keys` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opP.sh keys        makes _pomar's read-only deploy keys and prints the .pub files
#   sudo bash opP.sh keys-check  after Rod has added each key read-only: each reads, none may push
#   sudo bash opP.sh keys-undo   moves _pomar's .ssh aside (nothing deleted); Rod removes the keys on GitHub
# `install` and `reboot-test` come in a later version, after B2's FINDING and the elders' read.
#
# keys:
#   1. checks _pomar (uid 410) exists and has the home B2 gave it, /private/var/pomar/home (_pomar, 0700);
#   2. as _pomar, makes /private/var/pomar/home/.ssh (0700) and, for each private repository Pomar
#      mirrors, one ed25519 key (0600), born there and never copied or printed;
#   3. writes an ssh config with one Host alias per repository (IdentitiesOnly, strict host keys)
#      and pins GitHub's ed25519 host key, checked against both its published fingerprint and a
#      live scan;
#   4. prints each .pub and its fingerprint for Rod to add, read-only, as a deploy key.
# Safe to run again: a key this script made before is kept and reprinted, never replaced.
# Anything in the way that this script did not make stops it before it changes anything.
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
set -u
REPOS="zero-employee=rodriveracom/zero-employee zeoconnect=rodriveracom/zeoconnect"
HOMEDIR=/private/var/pomar/home
SSHDIR=$HOMEDIR/.ssh
ARCHBASE=/private/var/pomar-p-archive
GH_KEY='github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl'
GH_FP='SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU'   # GitHub's published ed25519 fingerprint
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
LOG=/Users/Shared/zeo-prep/pomar-opP-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opP $MODE finished (failed=$FAILED). Log: $LOG. Say 'P $MODE done' in the chat, or 'stuck at P $MODE'."; exit $FAILED; }
as_pomar() { sudo -u _pomar -H "$@"; }

case "$MODE" in keys|keys-check|keys-undo) ;; *) say FAIL "usage: sudo bash opP.sh keys | keys-check | keys-undo"; exit 2 ;; esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
[ "$(id -u _pomar 2>/dev/null)" = 410 ] || { say FAIL "_pomar (uid 410) does not exist: B1 makes it; say stuck at P $MODE"; exit 1; }
[ "$(dscl . -read /Users/_pomar NFSHomeDirectory | awk '{print $2}')" = "$HOMEDIR" ] || { say FAIL "_pomar's home is not $HOMEDIR: B2 sets it; run B2 first; say stuck at P $MODE"; exit 1; }
[ "$(stat -f '%Su:%Sg %Lp' "$HOMEDIR" 2>/dev/null)" = "_pomar:_pomar 700" ] || { say FAIL "$HOMEDIR is not _pomar:_pomar 0700; say stuck at P $MODE"; exit 1; }
say INFO "opP $MODE $TS on macOS $(sw_vers -productVersion); $(id _pomar | cut -d' ' -f1-2)"

cfg() {
    for r in $REPOS; do
        n=${r%%=*}
        printf 'Host github-%s\n  HostName github.com\n  User git\n  IdentityFile %s/pomar_%s\n  IdentitiesOnly yes\n  StrictHostKeyChecking yes\n  UserKnownHostsFile %s/known_hosts\n  PasswordAuthentication no\n\n' "$n" "$SSHDIR" "$n" "$SSHDIR"
    done
}

# ---------------------------------------------------------------- keys-undo
if [ "$MODE" = keys-undo ]; then
    [ -d "$SSHDIR" ] || { say INFO "no $SSHDIR: nothing to undo"; finish; }
    A=$ARCHBASE/keys-undo-$TS
    mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" || { bad "cannot make $A"; finish; }
    mv "$SSHDIR" "$A/ssh" && say OK "moved $SSHDIR to $A/ssh (root-only, nothing deleted)" || bad "could not move $SSHDIR"
    say INFO "Rod: remove each Pomar deploy key on GitHub (Settings, Deploy keys) of: $(for r in $REPOS; do printf '%s ' "${r#*=}"; done)"
    finish
fi

# ---------------------------------------------------------------- keys-check
if [ "$MODE" = keys-check ]; then
    [ -f "$SSHDIR/config" ] || { bad "no $SSHDIR/config: run keys first"; finish; }
    T=$(as_pomar mktemp -d "$HOMEDIR/tmp.pcheck.XXXXXX") || { bad "no temp dir for _pomar"; finish; }
    as_pomar git -C "$T" init -q && as_pomar git -C "$T" -c user.name=pomar-probe -c user.email=probe@invalid commit -q --allow-empty -m probe || bad "cannot make the probe repository"
    for r in $REPOS; do
        n=${r%%=*}; slug=${r#*=}
        # From the probe directory: _pomar cannot read the cwd sudo leaves it in.
        head=$(as_pomar git -C "$T" ls-remote "git@github-$n:$slug.git" HEAD 2>&1)
        if printf '%s' "$head" | grep -qE '^[0-9a-f]{40}[[:space:]]+HEAD$'; then say OK "$slug: _pomar's key reads (HEAD ${head:0:12})"; else bad "$slug: _pomar's key cannot read: $(printf '%s' "$head" | tail -1)"; fi
        # A dry run negotiates with the server, which checks write access, and pushes nothing.
        push=$(as_pomar git -C "$T" push --dry-run "git@github-$n:$slug.git" HEAD:refs/heads/pomar-readonly-probe 2>&1); rc=$?
        if [ $rc -ne 0 ] && printf '%s' "$push" | grep -q 'marked as read only'; then say OK "$slug: a push is refused: the key is read-only ($(printf '%s' "$push" | grep -m1 'marked as read only' | sed 's/^ERROR: //'))"
        elif [ $rc -eq 0 ]; then bad "$slug: the key may WRITE (a dry-run push was accepted): Rod, untick 'Allow write access' on this deploy key"
        else bad "$slug: the dry-run push failed for another reason: $(printf '%s' "$push" | tail -1)"; fi
    done
    rm -rf "$T"
    finish
fi

# ---------------------------------------------------------------- keys
# GitHub's host key, pinned: the literal above must carry the published
# fingerprint, and a live scan must show the same key.
pinfp=$(printf '%s\n' "$GH_KEY" | ssh-keygen -lf - 2>/dev/null | awk '{print $2}')
[ "$pinfp" = "$GH_FP" ] && say OK "the pinned GitHub host key has the published fingerprint $GH_FP" || { bad "the pinned GitHub host key's fingerprint is $pinfp, not $GH_FP"; finish; }
live=$(ssh-keyscan -t ed25519 github.com 2>/dev/null | grep -v '^#' | head -1)
[ "$live" = "$GH_KEY" ] && say OK "a live scan of github.com shows the pinned key" || { bad "a live scan of github.com does not show the pinned key: [$live]"; finish; }

# Anything already in .ssh must be what this script makes; otherwise stop before changing anything.
if [ -e "$SSHDIR" ]; then
    [ "$(stat -f '%Su:%Sg %Lp' "$SSHDIR")" = "_pomar:_pomar 700" ] || { bad "$SSHDIR exists and is not _pomar:_pomar 0700; this run will not touch it"; finish; }
    for f in "$SSHDIR"/* "$SSHDIR"/.[!.]*; do
        [ -e "$f" ] || continue
        b=${f##*/}; ok=no
        [ "$b" = config ] || [ "$b" = known_hosts ] && ok=yes
        for r in $REPOS; do n=${r%%=*}; [ "$b" = "pomar_$n" ] || [ "$b" = "pomar_$n.pub" ] && ok=yes; done
        [ $ok = yes ] || { bad "$f is not one of this script's files; this run will not touch $SSHDIR"; finish; }
    done
    if [ -e "$SSHDIR/config" ] && [ "$(cat "$SSHDIR/config")" != "$(cfg)" ]; then bad "$SSHDIR/config differs from what this script writes; this run will not touch it"; finish; fi
    if [ -e "$SSHDIR/known_hosts" ] && [ "$(cat "$SSHDIR/known_hosts")" != "$GH_KEY" ]; then bad "$SSHDIR/known_hosts differs from the pinned key; this run will not touch it"; finish; fi
    say OK "$SSHDIR holds only this script's files"
else
    as_pomar mkdir -m 700 "$SSHDIR" && say OK "made $SSHDIR (_pomar, 0700)" || { bad "cannot make $SSHDIR"; finish; }
fi

if [ ! -e "$SSHDIR/known_hosts" ]; then
    printf '%s\n' "$GH_KEY" | as_pomar tee "$SSHDIR/known_hosts" >/dev/null && chmod 644 "$SSHDIR/known_hosts" && say OK "pinned GitHub's host key in known_hosts" || bad "cannot write known_hosts"
fi
if [ ! -e "$SSHDIR/config" ]; then
    cfg | as_pomar tee "$SSHDIR/config" >/dev/null && chmod 600 "$SSHDIR/config" && say OK "wrote the ssh config: one Host alias per repository" || bad "cannot write the ssh config"
fi

for r in $REPOS; do
    n=${r%%=*}; slug=${r#*=}; k=$SSHDIR/pomar_$n
    if [ -e "$k" ]; then
        [ -e "$k.pub" ] && [ "$(stat -f '%Su %Lp' "$k")" = "_pomar 600" ] || { bad "$k exists without its .pub, or is not _pomar 0600"; continue; }
        [ "$(as_pomar ssh-keygen -y -f "$k" | cut -d' ' -f1-2)" = "$(cut -d' ' -f1-2 "$k.pub")" ] || { bad "$k.pub does not match $k"; continue; }
        say OK "$slug: kept the key made by an earlier run"
    else
        as_pomar ssh-keygen -q -t ed25519 -N '' -C "pomar _pomar read-only mirror of $slug" -f "$k" && say OK "$slug: made its key as _pomar" || { bad "$slug: ssh-keygen failed"; continue; }
    fi
done

say INFO "--- readback"
[ "$(stat -f '%Su:%Sg %Lp' "$SSHDIR")" = "_pomar:_pomar 700" ] && say OK "$SSHDIR is _pomar:_pomar 0700" || bad "$SSHDIR mode or owner is wrong"
for r in $REPOS; do
    n=${r%%=*}; k=$SSHDIR/pomar_$n
    [ "$(stat -f '%Su %Lp' "$k" 2>/dev/null)" = "_pomar 600" ] && say OK "pomar_$n is _pomar 0600" || bad "pomar_$n is not _pomar 0600"
done
sudo -u rodbot test -r "$SSHDIR/pomar_zero-employee" 2>/dev/null && bad "rodbot can read a private key" || say OK "rodbot cannot read the private keys"

say INFO "--- Rod's act: add each key below on GitHub, READ-ONLY"
say INFO "For each: the repository's Settings, Deploy keys, Add deploy key. Title 'pomar _pomar'. Paste the key line. Leave 'Allow write access' UNTICKED."
for r in $REPOS; do
    n=${r%%=*}; slug=${r#*=}
    echo
    say KEY "https://github.com/$slug/settings/keys/new"
    say FP "$(ssh-keygen -lf "$SSHDIR/pomar_$n.pub" | awk '{print $2}')"
    cat "$SSHDIR/pomar_$n.pub"
done
echo
say INFO "Then run: sudo bash opP.sh keys-check"
finish
