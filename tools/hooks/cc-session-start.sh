#!/usr/bin/env bash
# SessionStart (RULING-206). A seat orients from DISK before its first token.
# PAID: a spawn named two different chain dirs and two different tails for one seat; another
# ran a full session on a paraphrase of a ruling it never opened. Both cost a session.
# FAIL-OPEN by design: this hook INFORMS, it does not gate. A blocked session start is worse
# than an uninformed one - the gates live at the commit path (RULING-204 s3).
set -uo pipefail
SOWLINT=""
for c in "$(command -v sow-lint 2>/dev/null || true)" \
         "$HOME/.local/bin/sow-lint" \
         "$HOME/.local/share/uv/tools/sow-lint/bin/sow-lint"; do
  [ -n "$c" ] && [ -x "$c" ] && { SOWLINT="$c"; break; }
done
[ -z "$SOWLINT" ] && { echo "sow-lint not on PATH - orient manually."; exit 0; }
echo "=== ZEO SESSION START ==="
"$SOWLINT" --triage . 2>&1 | head -12
echo "--- streams not at rest, oldest idle first ---"
"$SOWLINT" --progress . 2>&1 | sed -n '1,8p'
echo "--- distance to done ---"
"$SOWLINT" --restaufwand . 2>&1 | tail -3
echo "If you are a STREAM: run 'sow-lint --locate <your-stream>' and 'sow-lint --inbox <your-stream>'."
echo "The tool reads DISK. A spawn message that disagrees with it is WRONG."
exit 0
