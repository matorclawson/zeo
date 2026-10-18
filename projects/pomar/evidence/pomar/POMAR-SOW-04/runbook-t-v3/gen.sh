#!/bin/bash
# Expands template.md into the #728 comment for runbook T.
# Tokens: {{G_IMAC}} {{G_MB}} {{H:file}} {{FETCH:file:step}} {{SCRIPT:file}}
set -u
D=$(cd "$(dirname "$0")" && pwd)
TPL=${1:-template.md}
OUT=$D/${2:-issue-728-comment-runbook-t.md}
F='```'
G_IMAC='[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } &&'
G_MB='[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } &&'
hash_of() { shasum -a 256 "$D/$1" | cut -d' ' -f1; }
fetch_line() { # file step
    local h
    h=$(hash_of "$1")
    printf '%s mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the %s block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '"'"'\\r'"'"' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "%s  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip %s; ok=1; break; fi; sleep 1; n=$((n+1)); done; if [ $ok = 1 ]; then echo "OK %s received and checked"; else rm -f .clip; echo "NOT RECEIVED: say stuck at T step %s"; fi; }' "$G_IMAC" "$1" "$h" "$1" "$1" "$2"
}
: > "$OUT"
while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
        '{{SCRIPT:'*'}}')
            f=${line#\{\{SCRIPT:}; f=${f%\}\}}
            { echo "$F"; cat "$D/$f"; echo "$F"; } >> "$OUT"
            continue ;;
        '{{FETCH:'*'}}')
            t=${line#\{\{FETCH:}; t=${t%\}\}}
            fetch_line "${t%%:*}" "${t#*:}" >> "$OUT"; echo >> "$OUT"
            continue ;;
    esac
    line=${line//\{\{G_IMAC\}\}/$G_IMAC}
    line=${line//\{\{G_MB\}\}/$G_MB}
    while [[ "$line" == *'{{H:'* ]]; do
        f=${line#*\{\{H:}; f=${f%%\}\}*}
        line=${line//\{\{H:$f\}\}/$(hash_of "$f")}
    done
    printf '%s\n' "$line" >> "$OUT"
done < "$D/$TPL"
echo "wrote $OUT: $(wc -c < "$OUT") bytes, tabs=$(grep -c $'\t' "$OUT"), leftover tokens=$(grep -c '{{' "$OUT")"
