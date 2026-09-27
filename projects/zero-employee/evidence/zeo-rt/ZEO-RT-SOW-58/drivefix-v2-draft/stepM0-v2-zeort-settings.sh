#!/bin/bash
# ZEO-RT move step M-0 v2 (SOW-54; elders' ruling r9 s.6.1). Run AS zeodev on the MacBook, after Z-5, with the elders'
# run line. It writes ZEO-RT's Claude Code settings into its clone (.claude is not in git):
# - the deny rules as on matormini, plus r9 s.6.1's two: Read(~/.claude/.credentials.json) and Read(~/.codex/**);
# - the allow rules as on matormini, for this host's paths. r9: `Bash(git:*)` and `Bash(go:*)` can run arbitrary
#   commands, so the deny list is a guard rail, not a wall; the account is the wall (R-38);
# - no launchctl (the MacBook is Pomar's host), and the git-stash guard hook.
# Settings already there are archived first, never overwritten. No secrets.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -un)" = zeodev ] || { echo "STOP: run this as zeodev, not $(id -un)"; exit 1; }
C=$HOME/code/zeroemployeeorg/zero-employee
[ -d "$C/.git" ] || { echo "STOP: $C is not cloned yet (Z-3)"; exit 1; }
mkdir -p "$C/.claude"
if [ -e "$C/.claude/settings.json" ] || [ -e "$C/.claude/settings.local.json" ]; then
  A=$C/.claude/archive-$(date -u +%Y%m%dT%H%M%SZ); mkdir -p "$A"
  for f in settings.json settings.local.json; do [ -e "$C/.claude/$f" ] && mv "$C/.claude/$f" "$A/$f"; done
  echo "== earlier settings archived in $A"
fi
umask 077
cat > "$C/.claude/settings.local.json" <<'JSON'
{
  "permissions": {
    "allow": [
      "Bash(git:*)",
      "Bash(gh:*)",
      "Bash(go:*)",
      "Bash(lsof:*)",
      "Bash(shasum:*)",
      "Bash(jq:*)",
      "Bash(bash -n:*)",
      "Edit(~/code/zeroemployeeorg/**)",
      "Edit(~/zeo/tmp/**)"
    ],
    "deny": [
      "Bash(colima delete:*)",
      "Bash(colima start:*)",
      "Bash(colima stop:*)",
      "Bash(launchctl:*)",
      "Bash(sudo:*)",
      "Bash(gh auth:*)",
      "Bash(gh secret:*)",
      "Bash(git clean:*)",
      "Bash(git push --force-with-lease:*)",
      "Bash(git push --force:*)",
      "Bash(git push -f:*)",
      "Bash(rm -rf:*)",
      "Bash(security:*)",
      "Edit(~/code/zeroemployeeorg/ducktyper-worktrees/**)",
      "Edit(~/code/zeroemployeeorg/ducktyper/**)",
      "Read(**/*.pem)",
      "Read(~/.claude/.credentials.json)",
      "Read(~/.codex/**)",
      "Read(**/server-token)",
      "Read(~/.config/zeo-seats/**)"
    ]
  }
}
JSON
cat > "$C/.claude/settings.json" <<'JSON'
{
  "alwaysThinkingEnabled": false,
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "jq -r '.tool_input.command // empty' | { read -r c; if echo \"$c\" | grep -qE '(^|[;&|]|\\s)git\\s+stash(\\s|$)'; then echo '{\"hookSpecificOutput\":{\"hookEventName\":\"PreToolUse\",\"permissionDecision\":\"deny\",\"permissionDecisionReason\":\"git stash is blocked in this repo: refs/stash is shared across git worktrees sharing one .git dir. Use git worktree add <scratch-path> <sha> instead.\"}}'; fi; }"
          }
        ]
      }
    ]
  }
}
JSON
chmod 600 "$C/.claude/settings.local.json" "$C/.claude/settings.json"
echo "--- readback (paste all of this back to ZEO-RT)"
ls -l "$C/.claude/"
ok=yes
for f in settings.json settings.local.json; do jq -e . "$C/.claude/$f" >/dev/null 2>&1 && echo "  $f: valid JSON" || { echo "  $f: INVALID JSON"; ok=no; }; done
for r in 'Read(~/.claude/.credentials.json)' 'Read(~/.codex/**)' 'Read(~/.config/zeo-seats/**)' 'Bash(sudo:*)' 'Bash(launchctl:*)'; do
  jq -e --arg r "$r" '.permissions.deny | index($r)' "$C/.claude/settings.local.json" >/dev/null && echo "  deny $r: present" || { echo "  deny $r: MISSING"; ok=no; }
done
[ -z "$(git -C "$C" status --porcelain .claude)" ] && echo "  .claude stays out of git: yes" || { echo "  .claude shows in git status: CHECK"; ok=no; }
command -v jq >/dev/null && echo "  jq for the stash hook: $(command -v jq)" || { echo "  jq for the stash hook: MISSING (the hook then allows everything)"; ok=no; }
[ $ok = yes ] && echo "STEP M-0 OK" || echo "STEP M-0 NOT OK"
