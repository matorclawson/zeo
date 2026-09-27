#!/bin/sh
# PreToolUse guard for the POMAR stream (elders' ruling r9 §1.2.3, §1.3).
#  1. Refuses gh run as a command word: the stream calls gh only through zgh,
#     which enforces the four-repository allowlist and picks the seat
#     directory by owner.
#  2. Refuses any command naming a github.com repository outside the
#     allowlist.
#  3. Before a git push, fetch, pull or clone, or a mirror sync, runs
#     pomar-remote-check and refuses if any remote is outside the allowlist.
# Exit 2 blocks the call and shows stderr.
cmd=$(jq -r '.tool_input.command // empty')
[ -z "$cmd" ] && exit 0
ALLOW="$HOME/zeo/setup/pomar-repo-allowlist.txt"
LOG="$HOME/zeo/tmp/pomar/gh-hook.log"
block() {
	printf '%s refused (%s): %s\n' "$(date -u +%FT%TZ)" "$1" "$(printf '%s' "$cmd" | head -c 200 | LC_ALL=C tr '\n' ' ')" >>"$LOG"
	echo "BLOCKED by ruling r9 §1.2.3: $1" >&2
	exit 2
}
if printf '%s\n' "$cmd" | grep -Eq '(^|[;&|(`]|\$\()[[:space:]]*((env|command|exec|nohup|time)[[:space:]]+([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*)*([^[:space:];&|()]*/)?gh([[:space:];&|)]|$)'; then
	block "call gh only through ~/zeo/bin/zgh"
fi
for r in $(printf '%s\n' "$cmd" | grep -oE '(://|@)github\.com[/:][A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed -E 's#^(://|@)github\.com[/:]##; s#\.git$##' | sort -u); do
	grep -qxF "$r" "$ALLOW" || block "$r is outside the repository allowlist"
done
# A mirror is what guests run: a mirror sync may name only the test sources
# (elders' ruling r11 §4.2).
if printf '%s\n' "$cmd" | grep -Eq 'mirror[[:space:]]+sync'; then
	for r in $(printf '%s\n' "$cmd" | grep -oE '(://|@)github\.com[/:][A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed -E 's#^(://|@)github\.com[/:]##; s#\.git$##' | sort -u); do
		case "$r" in
		rodriveracom/zero-employee | rodriveracom/zeoconnect) ;;
		*) block "$r is not a named test source; only they are mirrored (r11 §4.2)" ;;
		esac
	done
fi
if printf '%s\n' "$cmd" | grep -Eq 'git([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+(push|fetch|pull|clone|remote[[:space:]]+(add|set-url))|mirror[[:space:]]+sync'; then
	"$HOME/zeo/bin/pomar-remote-check" >/dev/null 2>&1 || block "a git remote is outside the allowlist (run ~/zeo/bin/pomar-remote-check)"
fi
exit 0
