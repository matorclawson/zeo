#!/bin/bash
# Tests runbook T v2's one-line steps with their real guards, in zsh and bash.
# Stubs (a scratch dir only): scutil (fake host), id (fake account), pbpaste (fake
# clipboard), recorders for scp/ssh/sudo/open/zclaude/tmux. The A1 line's final
# "bash ~/pomar-tsd/opT-build.sh" is replaced by an echo, so no real build runs.
set -u
D=$(cd "$(dirname "$0")" && pwd)
C=$D/issue-728-comment-runbook-t-v2.md
T=$(mktemp -d "$D/test.XXXX")
F='```'
awk -v f="$F" '$0==f{inb=!inb; next} inb && /^\[ "\$\(scutil/' "$C" > "$T/lines.txt"
echo "one-line guarded steps: $(wc -l < "$T/lines.txt")"
mkdir -p "$T/bin"
printf '#!/bin/bash\necho "$FAKEHOST"\n' > "$T/bin/scutil"
printf '#!/bin/bash\n[ "$1" = -un ] && { echo "$FAKEUSER"; exit; }; /usr/bin/id "$@"\n' > "$T/bin/id"
printf '#!/bin/bash\ncat "$CLIPFILE"\n' > "$T/bin/pbpaste"
printf '#!/bin/bash\n[ "$1" = supportsauthrestart ] && echo true && exit 0\necho "STUB fdesetup $*" >> "$STUBLOG"\n' > "$T/bin/fdesetup"
printf '#!/bin/bash\necho "STUB sudo $*" >> "$STUBLOG"\n[ "$1" = fdesetup ] && [ "$2" = list ] && { echo "riverar,AAAA"; echo "zeobuild,BBBB"; }\nexit 0\n' > "$T/bin/sudo"
for c in scp ssh open zclaude; do printf '#!/bin/bash\necho "STUB %s $*" >> "$STUBLOG"\n' $c > "$T/bin/$c"; done
chmod +x "$T/bin"/*
num() { grep -n -F -- "$1" "$T/lines.txt" | head -1 | cut -d: -f1; }
run() { # shell host user clipfile lineno
    local l
    [ -n "$5" ] || { echo "    (no such line)"; return; }
    l=$(sed -n "${5}p" "$T/lines.txt" | sed 's/-lt 300/-lt 3/; s|&& bash ~/pomar-tsd/opT-build.sh|\&\& echo WOULD-RUN-BUILD|; s|/Users/rodbot/zeo/bin/zclaude|zclaude|')
    env -i PATH="$T/bin:/usr/bin:/bin" HOME="$T/home" FAKEHOST="$2" FAKEUSER="$3" CLIPFILE="$4" STUBLOG="$T/stub.log" SSH_CONNECTION="10.136.146.105 50000 10.136.146.108 22" $1 -c "$l" 2>&1 | tail -3
    [ -f "$T/stub.log" ] && { sed "s|$T|T|g; s/^/    /" "$T/stub.log"; rm -f "$T/stub.log"; }
}
S5="opT-build.sh opT-cutover-v2.sh opT-install-v2.sh opT-undo-v2.sh opT-probe.sh"
for s in $S5; do
    n=$(($(wc -c < "$D/$s") - 1)); head -c $n "$D/$s" > "$T/clip-$s"
done
echo "not the script" > "$T/clipX"
for sh in "zsh -f" bash; do
    rm -rf "$T/home"; mkdir -p "$T/home"; echo "##### $sh"
    L=$(num "way-in client"); echo "-- 0 on MacBook (refuse):"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$L"
    echo "-- 0:"; run "$sh" IMAC riverar "$T/clipX" "$L"
    echo "-- D1 wrong clip:"; run "$sh" IMAC riverar "$T/clipX" "$(num "opT-build.sh block")"; ls -A "$T/home/pomar-tsd"
    for s in $S5; do echo "-- fetch $s:"; run "$sh" IMAC riverar "$T/clip-$s" "$(num "$s block")"; done
    echo "-- D6:"; run "$sh" IMAC riverar "$T/clipX" "$(num "SENT, go to step 1")"
    echo "-- 1:"; run "$sh" IMAC riverar "$T/clipX" "$(grep -n 'ssh -4 riverar@eng-uk-0006.local$' "$T/lines.txt" | cut -d: -f1)"
    L=$(grep -n 'opT-undo-v2.sh | shasum' "$T/lines.txt" | head -1 | cut -d: -f1)
    echo "-- 2 on iMac (refuse):"; run "$sh" IMAC riverar "$T/clipX" "$L"
    echo "-- 2 as rodbot (refuse):"; run "$sh" ENG-UK-0006 rodbot "$T/clipX" "$L"
    echo "-- 2:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$L"
    L=$(num "FILEVAULT OK"); echo "-- F on iMac (refuse):"; run "$sh" IMAC riverar "$T/clipX" "$L"
    echo "-- F:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$L"
    echo "-- A1:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num '&& bash ~/pomar-tsd/opT-build.sh')"
    echo "-- A2:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'opT-cutover-v2.sh "$SSH_CONNECTION"')"
    echo "-- A3/B3:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'fdesetup authrestart')"
    echo "-- R on iMac:"; run "$sh" IMAC riverar "$T/clipX" "$(num 'tmux new-session -A -s pomar')"
    echo "-- R zclaude as riverar (refuse):"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'zclaude pomar')"
    echo "-- R zclaude:"; run "$sh" ENG-UK-0006 rodbot "$T/clipX" "$(num 'zclaude pomar')"
    echo "-- A4:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'sudo bash ~/pomar-tsd/opT-install-v2.sh')"
    echo "-- A5:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'tailscale up --accept-routes')"
    echo "-- B1 on MacBook (refuse):"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'opT-probe.sh 60')"
    echo "-- B2 screen sharing:"; run "$sh" IMAC riverar "$T/clipX" "$(num 'open vnc://')"
    echo "-- B4:"; : > "$T/home/pomar-tsd/pomar-tsd-probe-X.log"; run "$sh" IMAC riverar "$T/clipX" "$(num 'PROBE LOG SENT')"
    L=$(num 'TAILSCALE LOG COPIED'); echo "-- B5 on iMac (refuse):"; run "$sh" IMAC riverar "$T/clipX" "$L"
    echo "-- undo:"; run "$sh" ENG-UK-0006 riverar "$T/clipX" "$(num 'sudo bash ~/pomar-tsd/opT-undo-v2.sh')"
    echo "-- files:"; (cd "$T/home/pomar-tsd" && shasum -a 256 opT-*.sh | cut -c1-16,65-)
done
echo "guarded lines in the post: $(wc -l < "$T/lines.txt")"
