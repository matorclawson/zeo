#!/bin/bash
# Tests one of Rod's one-line commands (FILE.line) without sudo or ssh: the
# remote part is run locally in zsh -f and bash, with /var/root moved to a
# scratch dir, no chown, and the final `bash SCRIPT` replaced by an echo.
# A good copy must pass the hash check and reach the run; a tampered copy
# must stop at the hash check.
set -u
D=$(cd "$(dirname "$0")" && pwd)
LINE=$D/$1; SCRIPT=$2   # e.g. b2.line opB2-v3.sh
T=$(mktemp -d "$D/t.XXXX")
remote=$(sed -e "s/^ssh -4 -t riverar@eng-uk-0006.local '//" -e "s/'\$//" "$LINE")
mk() { printf '%s' "$remote" | sed -e 's/^sudo sh -c/sh -c/' -e "s|/var/root|$T/root|g" -e 's/-o root -g wheel //' \
    -e "s|/Users/Shared/pomar-rod|$1|" -e 's/&& bash /\&\& echo WOULD-RUN /'; }
mkdir -p "$T/good" "$T/bad" "$T/root"
cp "/Users/Shared/pomar-rod/$SCRIPT" "$T/good/"
{ cat "/Users/Shared/pomar-rod/$SCRIPT"; echo "# tampered"; } > "$T/bad/$SCRIPT"
for sh in "zsh -f" bash; do
    echo "## $sh, the staged script:"; $sh -c "$(mk "$T/good")" 2>&1 | tail -2; rm -f "$T/root/$SCRIPT"
    echo "## $sh, a tampered copy:"; $sh -c "$(mk "$T/bad")" 2>&1 | tail -2; rm -f "$T/root/$SCRIPT"
done
