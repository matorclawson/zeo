#!/bin/bash
# Tests runbook P's lines (all run on the iMac) with their real guard, in zsh and bash.
# Stubs (a scratch dir only): scutil (fake host), pbpaste (fake clipboard), and a
# recorder for ssh. Nothing leaves the scratch dir.
set -u
D=$(cd "$(dirname "$0")" && pwd)
C=$D/issue-728-opP.md
T=$(mktemp -d "$D/testp.XXXX")
F='```'
awk -v f="$F" '$0==f{inb=!inb; next} inb && /^\[ "\$\(scutil/' "$C" > "$T/lines.txt"
echo "guarded lines in the post: $(wc -l < "$T/lines.txt")"
mkdir -p "$T/bin"
printf '#!/bin/bash\necho "$FAKEHOST"\n' > "$T/bin/scutil"
printf '#!/bin/bash\ncat "$CLIPFILE"\n' > "$T/bin/pbpaste"
printf '#!/bin/bash\necho "STUB ssh $*" >> "$STUBLOG"\n[ -t 0 ] || cat > /dev/null\n' > "$T/bin/ssh"
chmod +x "$T/bin"/*
run() { # shell host clipfile lineno
    local l
    l=$(sed -n "${4}p" "$T/lines.txt" | sed 's/-lt 300/-lt 3/')
    env -i PATH="$T/bin:/usr/bin:/bin" HOME="$T/home" FAKEHOST="$2" CLIPFILE="$3" STUBLOG="$T/stub.log" $1 -c "$l" < /dev/null 2>&1 | tail -3
    [ -f "$T/stub.log" ] && { sed "s|$T|T|g; s/^/    /" "$T/stub.log" | cut -c1-200; rm -f "$T/stub.log"; }
}
# The clipboard as GitHub's copy button gives it: the block without its last newline.
n=$(($(wc -c < "$D/opP.sh") - 1)); head -c $n "$D/opP.sh" > "$T/clip-good"
echo "not the script" > "$T/clip-bad"
L1=$(grep -n -F "NOW click the copy button of the opP.sh block" "$T/lines.txt" | cut -d: -f1)
for sh in "zsh -f" bash; do
    rm -rf "$T/home"; mkdir -p "$T/home"; echo "##### $sh"
    echo "-- 1 on the MacBook (refuse, nothing made):"; run "$sh" ENG-UK-0006 "$T/clip-good" "$L1"; ls -A "$T/home"
    echo "-- 1 wrong clipboard (nothing sent):"; run "$sh" IMAC "$T/clip-bad" "$L1"
    echo "-- 1:"; run "$sh" IMAC "$T/clip-good" "$L1"
    echo "   delivered sha256: $(cd "$T/home/pomar-p" && shasum -a 256 opP.sh | cut -d' ' -f1)"
    for k in "opP.sh keys-check'" "opP.sh keys-undo'"; do
        L=$(grep -n -F -- "$k" "$T/lines.txt" | head -1 | cut -d: -f1)
        echo "-- [$k] on the MacBook (refuse):"; run "$sh" ENG-UK-0006 "$T/clip-bad" "$L"
        echo "-- [$k]:"; run "$sh" IMAC "$T/clip-bad" "$L"
    done
done
rm -rf "$T"
