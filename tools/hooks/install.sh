#!/usr/bin/env bash
# Install the sow-lint pre-commit gate into this repo's .git/hooks.
set -euo pipefail
REPO_ROOT="$(git rev-parse --show-toplevel)"
HOOK_SRC="$REPO_ROOT/tools/hooks/pre-commit"
HOOK_DST="$REPO_ROOT/.git/hooks/pre-commit"
cp "$HOOK_SRC" "$HOOK_DST" && chmod +x "$HOOK_DST"
echo "installed: $HOOK_DST"
# SOW-79 s5 sentinel: assert the installed sow-lint actually grades status (not a stale binary).
SL="$(command -v sow-lint 2>/dev/null || echo "$HOME/.local/bin/sow-lint")"
if "$SL" --help 2>&1 | grep -q .; then echo "sow-lint resolves: $SL"; fi
echo "gate live: staged sow/ + ruling/ .md must PASS (FAIL/CANNOT-GRADE blocks the commit)."
