#!/usr/bin/env bash
# org-zeroemployee pre-push governance gate, batch implementation v3.
# Created 2026-09-09. Queries the full command catalogue for multi-path support and preserves legacy checks otherwise.
#
# PR CI stays fast. Changed SOW/ruling files are validated locally before push,
# where the operator can fix or deliberately bypass without burning review time.

set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

python3 tools/brief-registry/check_brief_numbers.py "$REPO_ROOT"

if command -v zeo >/dev/null 2>&1; then
  ZEO=(zeo)
elif command -v uv >/dev/null 2>&1; then
  ZEO=(uv tool run --from zero-employee zeo)
else
  echo "pre-push: neither zeo nor uv is available; cannot run governance gate." >&2
  echo "  Bypass deliberately with: git push --no-verify" >&2
  exit 1
fi

UPSTREAM="$(git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)"
if [ -n "$UPSTREAM" ]; then
  RANGE="$UPSTREAM...HEAD"
elif git rev-parse --verify origin/main >/dev/null 2>&1; then
  RANGE="origin/main...HEAD"
else
  RANGE=""
fi

if [ -n "$RANGE" ]; then
  CHANGED="$(git diff --name-only --diff-filter=ACDMR "$RANGE" -- | grep -E '(^|/)(sow|ruling)/.*\.md$' || true)"
  DESTRUCTIVE="$(git diff --name-status --diff-filter=DR "$RANGE" -- | grep -E '(^|[[:space:]])([^[:space:]]+/)?(sow|ruling)/.*\.md([[:space:]]|$)' || true)"
else
  CHANGED="$(git diff --cached --name-only --diff-filter=ACDMR -- | grep -E '(^|/)(sow|ruling)/.*\.md$' || true)"
  DESTRUCTIVE="$(git diff --cached --name-status --diff-filter=DR -- | grep -E '(^|[[:space:]])([^[:space:]]+/)?(sow|ruling)/.*\.md([[:space:]]|$)' || true)"
fi

if [ -n "$DESTRUCTIVE" ]; then
  echo "PUSH BLOCKED: SOW/ruling deletes or renames are append-only governance violations." >&2
  echo "$DESTRUCTIVE" >&2
  echo "  Bypass deliberately with: git push --no-verify" >&2
  exit 1
fi

if [ -z "$CHANGED" ]; then
  echo "pre-push: no changed sow/ or ruling/ files to validate."
  exit 0
fi

echo "pre-push: validating changed sow/ruling files..."
echo "$CHANGED"

FILES=()
while IFS= read -r f; do
  [ -z "$f" ] && continue
  [ -f "$f" ] || continue
  FILES+=("$f")
done <<< "$CHANGED"

if [ "${#FILES[@]}" -gt 0 ]; then
  HELP_OUTPUT="$("${ZEO[@]}" help --all 2>/dev/null || true)"
  if [[ "$HELP_OUTPUT" == *'--commit-check PATH [PATH ...]'* ]]; then
    echo "pre-push: one canonical batch for ${#FILES[@]} governed files"
    if ! "${ZEO[@]}" --commit-check "${FILES[@]}"; then
      echo "PUSH BLOCKED: changed SOW/ruling batch failed zeo --commit-check." >&2
      exit 1
    fi
  else
    echo "pre-push: installed CLI has no advertised multi-path support; retaining per-file checks"
    FAILED=0
    for f in "${FILES[@]}"; do
      if ! "${ZEO[@]}" --commit-check "$f"; then
        echo "-- FAILED: $f --" >&2
        FAILED=1
      fi
    done
    if [ "$FAILED" -ne 0 ]; then
      echo "PUSH BLOCKED: changed SOW/ruling validation failed." >&2
      exit 1
    fi
  fi
fi
