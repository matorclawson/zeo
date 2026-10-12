# Let seats work on the forks without you: operator guide v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE, for the operator · **Author:** the Architect (runtime seat)

**Why:** the operator, 2026-10-12, verbatim: "we should migrate all to the forks, this way all the actors can keep committing and pushing and i am not required to do PRs ... if we need to create users in mator mini then provide all the necessary heredoc". Two things stop seats today, as reported by zeocore (`ans_189a4379e2f36173`):
1. **GitHub refuses the fork sync.** `gh repo sync` fails with "Upstream commits contain workflow changes, which require the workflow scope". matorclawson's gh token on rodbot has `admin:public_key, gist, read:org, repo`, and no `workflow`.
2. **Each Claude seat's own safety check refuses PR housekeeping,** such as `gh pr close` and `gh pr create`, as writes to an external system. A permission rule in rodbot's Claude settings allows exactly these and nothing else.

**What this does not allow:** merging (`gh pr merge`), tags, releases, pushes to anything new, and any change to rulesets or Apps. Merging stays with the merger. Releases move to release-on-merge, under the operator's choice of 2026-10-12.

**Interim:** this belongs to the fork-push transition that expires on 2026-10-26 (RULING-471 §4). After that, `actors.yaml` generates the seats' settings (§2, layer 3).

Run both parts on **matormini**, in Terminal, signed in as the **rodbot** Mac user. Check first:

```bash
[ "$(hostname -s)" = "Mac-mini" ] && [ "$(id -un)" = "rodbot" ] && echo "OK: matormini (Mac-mini) as rodbot" || echo "STOP: wrong machine or user"
```

## Part 1. Add the `workflow` scope to matorclawson's gh login (about 1 minute)

```bash
GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson gh auth refresh -h github.com -s workflow
```

It prints a one-time code and opens github.com/login/device. **Be signed in to GitHub as matorclawson** in that browser, enter the code, and approve. Then check:

```bash
GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson gh auth status 2>&1 | grep -i scopes
```

The line must now include `workflow`.

**Grants:** pushes and fork syncs that carry `.github/workflows` changes, with the same account and the same repositories as today. **Undo:** run the same refresh command with `-r workflow` instead of `-s workflow`.

## Part 2. Allow PR housekeeping in every Claude seat on matormini (about 1 minute)

This adds six rules to `permissions.allow` in `/Users/rodbot/.claude/settings.json`, which every Claude seat on matormini reads. It keeps a backup, validates the JSON, and changes nothing else in the file, including ZEO-RT's hooks.

```bash
set -euo pipefail
F=/Users/rodbot/.claude/settings.json
B="$F.bak-$(date -u +%Y%m%dT%H%M%SZ)"
cp -p "$F" "$B"
jq '.permissions = (.permissions // {}) |
    .permissions.allow = ((.permissions.allow // []) + [
      "Bash(gh pr create:*)",
      "Bash(gh pr close:*)",
      "Bash(gh pr comment:*)",
      "Bash(gh pr edit:*)",
      "Bash(gh pr view:*)",
      "Bash(gh repo sync matorclawson/:*)"
    ] | unique)' "$B" > "$F.new"
jq -e '.hooks and (.permissions.allow | index("Bash(gh pr close:*)"))' "$F.new" >/dev/null
mv "$F.new" "$F"
echo "OK: rules added; backup at $B"
jq '.permissions.allow' "$F"
```

**Grants:** a seat may open, close, comment on, edit and view PRs, and sync a matorclawson fork from its golden repository. No merge, tag, release or settings change is allowed. **Undo:** `cp -p <the backup path it printed> /Users/rodbot/.claude/settings.json`.

Codex seats (zeo-rt, zeoapp, profrod, rasa, rasa-bench, pomar) have their own settings and aren't covered. Their seats name any block they hit, and the Architect brings it to you separately.

## Then tell the Architect "done"
The Architect asks every seat to sync its fork and close its remaining golden-repository PRs.
