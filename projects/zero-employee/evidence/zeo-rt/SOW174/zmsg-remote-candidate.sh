#!/bin/bash
# zmsg-remote - Zeo Messenger from any seat host on the tailnet; install it as zmsg (zmail kept as an alias). Same verbs as
# zmsg on matormini; it speaks to zmsgd over the tailnet. The server decides who you are from your tailnet node, and
# serves only the seats allowed for that node. You name your seat with ZMAIL_INSTANCE (or the tmux session name).
# v2 (ZEO-RT's review, ans_64e8cf3a7f48b3cb): send requires --id KEY, your stable key, and a retry after a lost
# response reuses it, so the message is stored once; read is a GET that changes nothing followed by an explicit ack.
# v3 (the operator, 2026-10-09: services are found by their zeo.ac name): the server is http://messenger.zeo.ac:7743; if that
# name cannot be resolved at all, one retry goes to the tailnet address 100.123.206.49, which is safe for a send because
# no connection was made. ZMAIL_URL overrides both.
# v4 (the operator, 2026-10-09: seats must act on mail without a prompt): wake, the Claude Code asyncRewake hook; it
# exits 2 with mail the session has not been told about, which wakes an idle session. notify records what it told.
# Install: t=$(mktemp) && curl -fsS http://messenger.zeo.ac:7743/v1/client -o "$t" && bash "$t" install && rm -f "$t"
#          (install [DEST] defaults to ~/.local/bin/zmsg and REFUSES the destinations that go wrong; see below)
# NOT -o "$TMPDIR/zmsg-remote": a fixed name in a shared or unset TMPDIR is the same bug class one level out. With
# TMPDIR unset, common on a Linux seat host, that writes to /zmsg-remote; in a shared /tmp another user can pre-plant
# the name as a symlink and curl -o follows it. mktemp makes the name unguessable and the file ours
# (the Architect's review of PR 18, finding 3).
# NOT curl -o ~/.local/bin/zmsg, which is what this line used to say and which took the server down on 2026-10-10.
# On a host that ALSO runs the local CLI, matormini today, ~/.local/bin/zmsg is a symlink into the installed
# deployment, and curl -o FOLLOWS a symlink: it overwrote the local CLI with this client. zmsgd pins the CLI by
# digest, so every REST and MCP call then returned "the zmsg CLI is not the pinned build" and every remote seat lost
# its mail until the exact bytes were written back. A client cannot guard how curl writes it, but it CAN guard where
# it puts ITSELF, which is why the install above downloads once to a temp file and then asks the script to place
# itself: install refuses a symlink destination outright and refuses any path inside a Messenger deployment. The
# Architect asked for exactly that refusal after measuring the same incident independently
# (msg-architect-zmsg-backend-overwritten-0422-20261010). Safe by construction beats a warning nobody reads.
# install(1) REPLACES the destination instead of writing through it, so it overwrites a symlink rather than
# following it.
# AND THE FIRST VERSION OF THAT REFUSAL DID NOT WORK. It tested the literal destination string, so A SYMLINKED PARENT
# DIRECTORY bypassed both checks: ln -s .../share/zeo/messenger/bin mybin, then install mybin/zmsg replaced the
# pinned file and printed "installed". The Architect reproduced it against this file and I reproduced it again before
# fixing it (review of PR 18, finding 1, BLOCKING). The destination is now resolved PHYSICALLY with pwd -P before any
# check, the deployment-path match is case-insensitive because the volume ~/.local lives on is case-INsensitive and a
# case-sensitive glob would miss /Share/Zeo/Messenger (finding 2), and the resolved parent and file are compared with
# -ef against the real deployment, which catches every alias including ones named nothing like it.
# Usage: zmsg install [DEST]|whoami|seats|version|inbox [--all]|show <id>|read <id>|ack <id>|
#        send <to> --id KEY [--subject S] [--body T|--file F] [--p0|--p1|--p2|--fyi] [--final]|
#        reply <id> [--body T|--file F] [--p0|--p1|--p2|--fyi] [--final]|watch [--timeout S]|notify [--hook EVENT]|
#        wake [--timeout S] [--interval S]
# Needs curl and jq. Exits: 0 ok; 2 usage; 3 watch timeout; 4 identity; 5 server refused or unreachable.
set -uo pipefail
URL=${ZMAIL_URL:-http://messenger.zeo.ac:7743}
FALLBACK=http://100.123.206.49:7743; [ -n "${ZMAIL_URL:-}" ] && FALLBACK=""
I=${ZMAIL_INSTANCE:-}
if [ -z "$I" ] && [ -n "${TMUX:-}" ]; then I=$(tmux display-message -p '#S' 2>/dev/null); fi
cmd=${1:-}; shift || true
# install [DEST]: put this script where the shell will find it. It comes first and needs no seat, because placing a
# file is not acting as anybody. Two refusals, both earned on 2026-10-10:
#   a SYMLINK destination is refused rather than followed -- on a host that also runs the local CLI that path is a
#   symlink into the installed deployment, and writing through it replaces the binary zmsgd pins by digest;
#   a destination inside a Messenger deployment is refused even when it is a real file, for the same reason.
if [ "$cmd" = install ]; then
  no() { echo "zmsg install: $1" >&2; exit 2; }
  # $0 is not a usable source under "curl ... | bash -s install": it is "bash", and copying it would install the
  # shell. Refuse a piped run by name, then PROVE the source is this script by a marker line rather than trusting
  # the path (the Architect's review of PR 18, finding 4).
  case "$0" in bash|sh|-bash|-sh|*/bash|*/sh) no "run from a pipe, so there is no file to install. Download it first: t=\$(mktemp) && curl -fsS <url> -o \"\$t\" && bash \"\$t\" install";; esac
  self=$(cd "$(dirname "$0")" 2>/dev/null && pwd -P)/$(basename "$0")
  [ -f "$self" ] || no "cannot find my own source at $self"
  grep -q '^# zmsg-remote - Zeo Messenger from any seat host' "$self" || no "$self does not look like this client; refusing to install it"

  dest=${1:-$HOME/.local/bin/zmsg}
  [ -n "$dest" ] || no "empty destination"
  # A symlink destination is refused before anything else, and never followed.
  [ -L "$dest" ] && no "$dest is a symlink to $(readlink "$dest" 2>/dev/null); REFUSING rather than writing through it. That is what took zmsgd down on 2026-10-10. Remove it deliberately, or name another destination."
  install -d "$(dirname "$dest")" 2>/dev/null || no "cannot create $(dirname "$dest")"
  # RESOLVE THE PARENT PHYSICALLY. Every check below runs on the resolved path, because the literal string is what
  # the first version checked and a symlinked ancestor walked straight past it.
  pdir=$(cd "$(dirname "$dest")" 2>/dev/null && pwd -P) || no "cannot resolve $(dirname "$dest")"
  rdest=$pdir/$(basename "$dest")
  [ -L "$rdest" ] && no "$dest resolves to the symlink $rdest; REFUSING."
  # Case-INsensitive, because ~/.local lives on a case-insensitive volume where /Share/Zeo/Messenger names the same
  # directory as /share/zeo/messenger and a case-sensitive glob would miss it.
  low=$(printf '%s/' "$pdir" | tr '[:upper:]' '[:lower:]')
  case "$low" in */share/zeo/messenger/*) no "$dest resolves to $rdest, inside a Messenger deployment, which zmsgd pins by digest; REFUSING.";; esac
  # The alias-proof check: same file or same directory as the real deployment, whatever either is called.
  # ZMSG_DEPLOY_BIN exists so the fixtures can point this at a scratch deployment.
  for b in "${ZMSG_DEPLOY_BIN:-$HOME/.local/share/zeo/messenger/bin}"; do
    [ -d "$b" ] || continue
    [ "$pdir" -ef "$b" ] && no "$dest resolves into the live Messenger deployment at $b; REFUSING."
    [ -e "$rdest" ] && [ -e "$b/zmsg" ] && [ "$rdest" -ef "$b/zmsg" ] && no "$dest IS the pinned CLI at $b/zmsg; REFUSING."
  done
  [ "$self" != "$rdest" ] || no "source and destination are the same file"
  install -m 755 "$self" "$rdest" || no "could not write $rdest"
  echo "installed $rdest"
  exit 0
fi
if [ -z "$I" ]; then case "$cmd" in notify|wake) exit 0;; esac; echo "zmsg: set ZMAIL_INSTANCE to your seat" >&2; exit 4; fi
H=(-H "X-Zmail-Instance: $I")
# c PATH CURL-ARGS...: one request; on curl exit 6 (the name did not resolve, nothing was sent) one retry by address.
c() { local p=$1 rc; shift; curl "$@" "$URL/v1/$p"; rc=$?
  if [ $rc = 6 ] && [ -n "$FALLBACK" ]; then curl "$@" "$FALLBACK/v1/$p"; rc=$?; fi; return $rc; }
get() { c "$1" -fsS --max-time "${2:-30}" "${H[@]}"; }
post() { c "$1" -fsS --max-time 60 "${H[@]}" -H 'Content-Type: application/json' -d "$2"; }
out() { r=$(cat) || exit 5; [ -n "$r" ] || exit 5; printf '%s\n' "$(jq -r .output <<< "$r")"; exit "$(jq -r .exit <<< "$r")"; }
# P and F carry attention/v1's declaration. Without them a remote seat could not say p0 at all and everything it
# sent was held as p1 for up to BOUND_P1, or until the recipient's focus block ended -- the operator on rodimac
# included (the Architect review of attention-v1, finding 1, BLOCKING).
body() { local t="" f="" s="" p="" fin=0
  while [ $# -gt 0 ]; do case "$1" in
    --body) t=$2; shift 2;; --file) f=$2; shift 2;; --subject) s=$2; shift 2;;
    --p0|--blocking) p=p0; shift;; --p1) p=p1; shift;; --p2|--fyi) p=p2; shift;;
    --priority) p=${2:-}; shift 2; case "$p" in p0|p1|p2) ;; *) echo "zmsg: --priority takes p0, p1 or p2" >&2; exit 2;; esac;;
    --final) fin=1; shift;;
    *) echo "zmsg: unknown option $1" >&2; exit 2;; esac; done
  if [ -n "$t" ]; then B=$t; elif [ -n "$f" ]; then B=$(cat "$f"); else B=$(cat); fi
  S=$s; P=$p; FIN=$fin; }
# Which messages this seat's session has been told about, kept on this host so wake never announces one twice.
state_dir() { local d=${ZMAIL_STATE:-$HOME/.cache/zmsg}; mkdir -p "$d" && echo "$d"; }
told_file() { local f; f=$(state_dir)/told-$I; [ -f "$f" ] || : > "$f"; echo "$f"; }
# Inbox and digest rows have two supported shapes: legacy ID-first and
# date/time/priority/ID/from/seat. Never search arbitrary subject text for IDs.
mail_rows() {
  awk -v mode="$1" -v f="${2:-}" '
    function id(s) { return s ~ /^(msg-|ans_)[A-Za-z0-9._-]+$/ }
    BEGIN { if (f != "") while ((getline l < f) > 0) told[l] = 1 }
    {
      key = ""
      if (id($1)) key = $1
      else if ($1 ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/ &&
               $2 ~ /^[0-9][0-9]:[0-9][0-9]$/ && $3 ~ /^p[012]!?$/ &&
               id($4) && $5 == "from" && $6 != "") key = $4
      if (key == "") next
      if (mode == "ids") print key
      else if (!(key in told)) { print; told[key] = 1 }
    }'
}
case "$cmd" in
  whoami|seats|version) get "$cmd" | out;;
  inbox) [ "${1:-}" = --all ] && get "inbox?all=1" | out || get inbox | out;;
  show) [ -n "${1:-}" ] || exit 2; get "messages/$1" | out;;
  read) [ -n "${1:-}" ] || exit 2; r=$(get "messages/$1") || exit 5; printf '%s\n' "$(jq -r .output <<< "$r")"
        [ "$(jq -r .exit <<< "$r")" = 0 ] || exit "$(jq -r .exit <<< "$r")"; post "ack/$1" '{}' >/dev/null || exit 5;;
  ack) [ -n "${1:-}" ] || exit 2; post "ack/$1" '{}' | out;;
  send) to=${1:-}; shift || true; [ -n "$to" ] || exit 2
        [ "${1:-}" = --id ] && [ -n "${2:-}" ] || { echo "zmsg: send <to> --id KEY ...: KEY is your stable key; after a lost response, retry with the same KEY" >&2; exit 2; }
        rid=$2; shift 2; body "$@"
        post send "$(jq -n --arg to "$to" --arg s "$S" --arg b "$B" --arg r "$rid" --arg p "$P" --argjson f "$FIN" \
          '{to:$to, subject:$s, body:$b, request_id:$r} + (if $p == "" then {} else {priority:$p} end) + (if $f == 1 then {final:true} else {} end)')" | out;;
  reply) id=${1:-}; shift || true; [ -n "$id" ] || exit 2; body "$@"
         post "reply/$id" "$(jq -n --arg b "$B" --arg p "$P" --argjson f "$FIN" \
           '{body:$b} + (if $p == "" then {} else {priority:$p} end) + (if $f == 1 then {final:true} else {} end)')" | out;;
  watch) t=60; [ "${1:-}" = --timeout ] && t=${2:-60}; get "watch?timeout=$t" $((t+30)) | out;;
  notify) h=""; [ "${1:-}" = --hook ] && h=${2:-}; q=notify; [ -n "$h" ] && q="notify?hook=$h"; r=$(get "$q" 15 2>/dev/null) || exit 0
          o=$(jq -r .output <<< "$r"); printf '%s\n' "$o"
          { if [ -n "$h" ]; then jq -r '.hookSpecificOutput.additionalContext // ""' <<< "$o" 2>/dev/null; else printf '%s\n' "$o"; fi; } \
            | mail_rows ids >> "$(told_file)"; exit 0;;
  wake) # the Claude Code asyncRewake hook, as zmsg wake on matormini: exit 2 with mail the session was not told about
        t=86400; iv=15
        while [ $# -gt 0 ]; do case "$1" in --timeout) t=${2:-86400}; shift 2;; --interval) iv=${2:-15}; shift 2;; *) shift;; esac; done
        [[ "$t$iv" =~ ^[0-9]+$ ]] || { echo "zmsg: wake: --timeout and --interval take seconds" >&2; exit 2; }
        tf=$(told_file); pidf=$(state_dir)/wake-$I.pid; old=$(cat "$pidf" 2>/dev/null)
        if [ -n "$old" ] && [ "$old" != $$ ] && ps -p "$old" -o command= 2>/dev/null | grep -q ' wake'; then kill "$old" 2>/dev/null; fi
        trap 'exit 0' TERM; echo $$ > "$pidf"; start=$(date +%s)
        while :; do
          [ "$(cat "$pidf" 2>/dev/null)" = "$$" ] || exit 0
          if r=$(get inbox 30 2>/dev/null); then
            # the told list is loaded explicitly: with NR==FNR an empty list would swallow the inbox lines as told
            new=$(jq -r .output <<< "$r" | mail_rows new "$tf")
            if [ -n "$new" ]; then
              printf '%s\n' "$new" | mail_rows ids >> "$tf"
              { echo "New org mailbox message(s) for $I arrived while you were idle. Read each with: zmsg read <id>; answer with: zmsg reply <id> --body ..."
                printf '%s\n' "$new"; } >&2
              exit 2
            fi
          fi
          [ $(( $(date +%s) - start )) -ge "$t" ] && exit 0
          sleep "$iv"
        done;;
  *) sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'; exit 2;;
esac
