package localci

import "strings"

// All environment bytes stay in the guest. The fixed GNU/Linux script changes
// one exact labels line and verifies both whole-file pins. Its output is a
// state word. No credential value enters command arguments or host output.
func workerMigrationScript(from, to WorkerPolicy, apply bool) string {
	mode := "preview"
	prefix := ""
	if apply {
		mode = "apply"
		prefix = "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; test -z \"$(docker ps -q)\";\n"
	}
	args := []string{from.GuestRoot, from.EnvironmentSHA256, to.EnvironmentSHA256, from.Labels, to.Labels, mode}
	for i := range args {
		args[i] = workerQuote(args[i])
	}
	return prefix + "sudo /bin/sh -eu -c " + workerQuote(workerMigrationShell) + " zeo-migrate " + strings.Join(args, " ")
}

const workerMigrationShell = `
export LC_ALL=C
root=$1; before=$2; after=$3; old_labels=$4; new_labels=$5; mode=$6
path=$root/agent.env
# Canonical private venue; refuse links, aliases, special files and writable inputs.
test "$(realpath -e -- "$root")" = "$root"
test -d "$root"
check_file() {
    test ! -L "$path" && test -f "$path"
    test "$(stat -c %h -- "$path")" = 1
    perms=$(stat -c %a -- "$path")
    test "$((0$perms & 022))" = 0
    size=$(stat -c %s -- "$path")
    test "$size" -gt 0 && test "$size" -le 65536
}
identity() { stat -c '%d:%i:%s:%y:%z:%a:%u:%g:%h' -- "$path"; }
digest() { sha256sum -- "$1" | cut -d ' ' -f 1; }
check_file
original=$(identity)
actual=$(digest "$path")
# awk writes only into a hash pipe or a private same-directory temporary file.
# Complete target hashing refuses all unintended changes, including newline normalization.
transform() {
    awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
    /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41; $0=new }
    { print }
    END { if (count != 1) exit 42 }
    ' "$path"
}
if test "$actual" = "$after"; then
    awk -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
    /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != new) exit 41 }
    END { if (count != 1) exit 42 }
    ' "$path"
    check_file; test "$(identity)" = "$original"
    echo incoming
    exit 0
fi
test "$actual" = "$before"
# Check uniqueness separately so a failed producer cannot hide behind a pipeline.
awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" '
/^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41 }
END { if (count != 1) exit 42 }
' "$path"
test "$(transform | sha256sum | cut -d ' ' -f 1)" = "$after"
check_file; test "$(identity)" = "$original"
if test "$mode" = preview; then echo outgoing; exit 0; fi
test "$mode" = apply
umask 077
tmp=$(mktemp "$root/.zeo-agent-env-XXXXXX")
trap 'rm -f -- "$tmp"' EXIT HUP INT TERM
transform > "$tmp"
test "$(digest "$tmp")" = "$after"
# Preserve guest custody; sync before the atomic same-filesystem rename.
chown --reference="$path" -- "$tmp"
chmod --reference="$path" -- "$tmp"
sync -f "$tmp"
check_file; test "$(identity)" = "$original"
test "$(digest "$path")" = "$before"
mv -fT -- "$tmp" "$path"
sync -f "$root"
check_file; test "$(digest "$path")" = "$after"
echo incoming
`
