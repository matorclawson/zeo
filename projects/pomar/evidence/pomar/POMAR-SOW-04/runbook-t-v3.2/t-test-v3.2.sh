#!/bin/bash
# Tests runbook T v3's lines (all run on the iMac) with their real guard, in zsh and bash.
# Stubs (a scratch dir only): scutil (fake host), pbpaste (fake clipboard), recorders
# for ssh and bash-on-probe. Nothing leaves the scratch dir.
set -u
D=$(cd "$(dirname "$0")" && pwd)
C=$D/issue-728-comment-runbook-t-v3.2.md
T=$(mktemp -d "$D/test32.XXXX")
F='```'
awk -v f="$F" '$0==f{inb=!inb; next} inb && /^\[ "\$\(scutil/' "$C" > "$T/lines.txt"
echo "guarded lines in the post: $(wc -l < "$T/lines.txt")"
mkdir -p "$T/bin"
printf '#!/bin/bash\necho "$FAKEHOST"\n' > "$T/bin/scutil"
printf '#!/bin/bash\ncat "$CLIPFILE"\n' > "$T/bin/pbpaste"
printf '#!/bin/bash\necho "STUB ssh $*" >> "$STUBLOG"\n[ -t 0 ] || cat > /dev/null\n' > "$T/bin/ssh"
chmod +x "$T/bin"/*
num() { grep -n -F -- "$1" "$T/lines.txt" | head -1 | cut -d: -f1; }
run() { # shell host clipfile lineno
    local l
    l=$(sed -n "${4}p" "$T/lines.txt" | sed 's/-lt 300/-lt 3/; s|bash ~/pomar-tsd/opT-v3.2.sh probe 60|echo WOULD-RUN-PROBE|')
    env -i PATH="$T/bin:/usr/bin:/bin" HOME="$T/home" FAKEHOST="$2" CLIPFILE="$3" STUBLOG="$T/stub.log" $1 -c "$l" < /dev/null 2>&1 | tail -3
    [ -f "$T/stub.log" ] && { sed "s|$T|T|g; s/^/    /" "$T/stub.log" | cut -c1-230; rm -f "$T/stub.log"; }
}
n=$(($(wc -c < "$D/opT-v3.2.sh") - 1)); head -c $n "$D/opT-v3.2.sh" > "$T/clip-good"
echo "not the script" > "$T/clip-bad"
L1=$(num "NOW click the copy button of the opT-v3.2.sh block")
for sh in "zsh -f" bash; do
    rm -rf "$T/home"; mkdir -p "$T/home"; echo "##### $sh"
    echo "-- 1 on the MacBook (refuse):"; run "$sh" ENG-UK-0006 "$T/clip-good" "$L1"; ls -A "$T/home"
    echo "-- 1 wrong clipboard (nothing sent):"; run "$sh" IMAC "$T/clip-bad" "$L1"
    echo "-- 1:"; run "$sh" IMAC "$T/clip-good" "$L1"
    (cd "$T/home/pomar-tsd" && shasum -a 256 opT-v3.2.sh | cut -c1-16)
    for k in "sudo bash opT-v3.2.sh \"\$SSH_CONNECTION\"'" "tmux new-session -A -s pomar" "opT-v3.2.sh probe 60" "restart-test'" "opT-v3.2.sh undo'"; do
        L=$(grep -n -F -- "$k" "$T/lines.txt" | grep -v "NOW click" | head -1 | cut -d: -f1)
        echo "-- [$k] on the MacBook (refuse):"; run "$sh" ENG-UK-0006 "$T/clip-bad" "$L"
        echo "-- [$k]:"; run "$sh" IMAC "$T/clip-bad" "$L"
    done
done
