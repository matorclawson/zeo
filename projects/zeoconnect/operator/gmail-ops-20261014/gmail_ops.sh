#!/bin/sh
# zeoconnect-ops SOW 6: add two read-only Gmail operations to the Broker's allowed operations (the operator's 'fetch yes' ruling,
# msg-architect-20261014T011805Z-6c0914). Runs at the deploy of the Google release, AFTER the Architect lifts the migration hold.
# It edits one line of /etc/zeoconnect/broker.env on the host, keeps every other line and the file's owner and mode, and keeps one
# backup. It does NOT restart the Broker: the deploy's switch restarts it. Names only are printed; nothing secret is shown.
# Uses the operator-provided root key (the consumer's restricted key cannot edit files).
set -eu

KH="$HOME/.ssh/known_hosts_zeoconnect"
HOST="$(awk '!/^#/ && NF {print $1; exit}' "$KH" | sed 's/^\[//; s/\].*$//; s/:.*$//')"
[ -n "$HOST" ] || { echo "no host in $KH" >&2; exit 2; }
SSH="ssh -i $HOME/.ssh/id_ed25519_zeoconnect_hetzner -o IdentitiesOnly=yes -o UserKnownHostsFile=$KH -o BatchMode=yes root@$HOST"

$SSH 'sh -s' <<'EOF'
set -eu
f=/etc/zeoconnect/broker.env
key=ZEOCONNECT_BROKER_ALLOWED_OPERATIONS
cur="$(sed -n "s/^$key=//p" "$f")"
[ -n "$cur" ] || { echo "no $key line in $f: stop" >&2; exit 3; }
echo "before: $cur"
new="$cur"
for op in google.gmail.labels.list google.gmail.messages.read_page; do
  case ",$new," in *",$op,"*) ;; *) new="$new,$op" ;; esac
done
if [ "$new" = "$cur" ]; then echo "already allowed: nothing to change"; exit 0; fi
cp -p "$f" "$f.before-gmail-ops"
grep -v "^$key=" "$f" > "$f.new"
printf '%s=%s\n' "$key" "$new" >> "$f.new"
chown --reference="$f" "$f.new"
chmod --reference="$f" "$f.new"
mv -f "$f.new" "$f"
echo "after:  $(sed -n "s/^$key=//p" "$f")"
stat -c '%a %U:%G %n' "$f" "$f.before-gmail-ops"
echo "other lines kept: $(grep -vc "^$key=" "$f") (was $(grep -vc "^$key=" "$f.before-gmail-ops"))"
echo "The Broker has NOT been restarted: the deploy's switch restarts it."
EOF
