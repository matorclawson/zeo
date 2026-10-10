#!/bin/bash
# zeo-wake-install-remote-v1.sh - makes the Claude seats on this machine wake by themselves when org mail arrives
# (ZEO-LEDGER SOW-99, zeomessenger PR 8). Run it on eng-uk-0006 as the macOS user that runs the seat sessions.
# 1. installs the Messenger client v4 as ~/.local/bin/zmsg (and zmail), downloaded from the server and checked against
#    the sha256 the server itself reports; the old client is kept as zmsg.bak-<time>;
# 2. adds to ~/.claude/settings.json, after a dated backup, the two asyncRewake hooks (SessionStart arms the watcher, Stop
#    re-arms it after every turn) and the notify hooks if missing; running it twice adds nothing twice;
# 3. checks the watcher answers for each Claude seat of this machine.
# Running sessions arm the watcher at the end of their next turn; a restarted session arms it at once.
set -u
step() { echo "== $*"; }
die() { echo "STOP: $*" >&2; exit 1; }
[ "$(hostname -s)" != Mac-mini ] || [ -n "${ZWI_HOME:-}" ] || die "not on mac-mini: its seats use the local CLI, which this would replace"
HOMEDIR=${ZWI_HOME:-$HOME}
URL=${ZWI_URL:-http://messenger.zeo.ac:7743}; FALLBACK=http://100.123.206.49:7743
SEATS=${ZWI_SEATS:-"pomar-cc ducktyper"}
JQ=$(command -v jq || ls /usr/bin/jq /opt/homebrew/bin/jq 2>/dev/null | head -1)
[ -n "$JQ" ] || die "no jq on this machine"

step "1. the client"
fetch() { curl -fsS -m 20 -H "X-Zmail-Instance: ${SEATS%% *}" "$1$2" 2>/dev/null; }
base=$URL; v=$(fetch "$base" /v1/version) || { base=$FALLBACK; v=$(fetch "$base" /v1/version); } || die "cannot reach Messenger at $URL or $FALLBACK"
want=$("$JQ" -r .output <<< "$v" | awk '/^client sha256/{print $3}')
[ -n "$want" ] || die "the server did not report its client sha256"
tmp=$(mktemp "$HOMEDIR/.zmsg-client.XXXXXX")
curl -fsS -m 20 "$base/v1/client" -o "$tmp" || die "client download failed"
got=$(shasum -a 256 "$tmp" | cut -c1-64)
[ "$got" = "$want" ] || { rm -f "$tmp"; die "client sha256 $got is not the server's $want"; }
mkdir -p "$HOMEDIR/.local/bin"
[ -f "$HOMEDIR/.local/bin/zmsg" ] && [ ! -L "$HOMEDIR/.local/bin/zmsg" ] && cp -p "$HOMEDIR/.local/bin/zmsg" "$HOMEDIR/.local/bin/zmsg.bak-$(date -u +%Y%m%dT%H%M%SZ)"
chmod 755 "$tmp" && mv -f "$tmp" "$HOMEDIR/.local/bin/zmsg" || die "cannot install the client"
ln -sfn zmsg "$HOMEDIR/.local/bin/zmail"
grep -q '^#        wake' "$HOMEDIR/.local/bin/zmsg" || die "the installed client has no wake verb"
echo "client v4 installed, sha256 $got, from $base"

step "2. the hooks"
S=$HOMEDIR/.claude/settings.json
mkdir -p "$HOMEDIR/.claude"; [ -f "$S" ] || echo '{}' > "$S"
"$JQ" empty "$S" 2>/dev/null || die "$S is not valid JSON; not touched"
cp -p "$S" "$S.bak-$(date -u +%Y%m%dT%H%M%SZ)-before-wake"
Z=$HOMEDIR/.local/bin/zmsg
new=$("$JQ" --arg z "$Z" '
  def add(ev; h): .hooks[ev] = ((.hooks[ev] // []) as $a
    | if ([$a[].hooks[]?.command] | index(h.command)) then $a else $a + [{hooks: [h]}] end);
  add("SessionStart"; {type: "command", command: ($z + " notify --hook SessionStart"), timeout: 20})
  | add("UserPromptSubmit"; {type: "command", command: ($z + " notify --hook UserPromptSubmit"), timeout: 20})
  | add("SessionStart"; {type: "command", command: ($z + " wake"), asyncRewake: true, timeout: 86400})
  | add("Stop"; {type: "command", command: ($z + " wake"), asyncRewake: true, timeout: 86400})' "$S") || die "could not merge the hooks"
printf '%s\n' "$new" > "$S.new" && "$JQ" empty "$S.new" && mv -f "$S.new" "$S" || die "could not write $S"
echo "hooks in $S: $("$JQ" -r '[.hooks | to_entries[] | "\(.key)=\([.value[].hooks[]?.command] | length)"] | join(" ")' "$S")"

step "3. each Claude seat of this machine reaches Messenger"
fails=0
for s in $SEATS; do
  ZMAIL_URL=${ZWI_CHECK_URL:-$base} ZMAIL_INSTANCE=$s ZMAIL_STATE=$(mktemp -d "$HOMEDIR/.zmsg-check.XXXXXX") "$Z" whoami >/dev/null 2>&1 \
    && echo "PASS $s reaches Messenger" || { echo "FAIL $s cannot reach Messenger"; fails=$((fails+1)); }
done
echo
echo "===== PASTE BELOW BACK TO ZEO-LEDGER ====="
echo "zeo-wake-install-remote-v1 on $(hostname -s) as $(id -un) at $(date -u +%Y-%m-%dT%H:%M:%SZ): client $got; failures $fails"
"$JQ" -c '.hooks | with_entries(.value |= [.[].hooks[]?.command])' "$S"
echo "===== END ====="
