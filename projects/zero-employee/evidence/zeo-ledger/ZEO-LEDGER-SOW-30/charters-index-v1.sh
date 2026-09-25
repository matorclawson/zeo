#!/bin/bash
# charters-index-v1.sh - the charter landing table: delivered sha256 (inbox file, or GitHub body plus one newline),
# landed sha256, and the frontmatter lines ZEO-LEDGER added. Run from the org-ledger worktree.
set -euo pipefail
L=/Volumes/ZeoWork/tmp/zeo-ledger/ld; IN=/Volumes/ZeoWork/tmp/zeo-ledger/inbox
printf 'file\tsource\tdelivered_sha256\tlanded_sha256\tlines_added\n'
while IFS='|' read -r src dest; do
  t=$(mktemp)
  if [[ $src == inbox:* ]]; then cp "$IN/${src#inbox:}" "$t"; else { cat "$L/bodies/$src.md"; printf '\n'; } > "$t"; fi
  added=$(diff "$t" "$dest" | grep '^>' | sed 's/^> //' | cut -d: -f1 | tr '\n' ' ' || true)
  removed=$(diff "$t" "$dest" | grep -c '^<' || true)
  [ "$removed" = 0 ] || { echo "REFUSE: $dest removed $removed delivered lines"; exit 1; }
  printf '%s\t%s\t%s\t%s\t%s\n' "$dest" "$src" "$(shasum -a 256 < "$t" | cut -c1-64)" "$(shasum -a 256 < "$dest" | cut -c1-64)" "${added% }"
done <<'TABLE'
inbox:ZEO-LEDGER-SOW-01-charter-2026-09-23.md|projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-org-repo-keeper.md
inbox:ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md|projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-github-issue-backlog.md
5831168366|projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-rulings-strays-and-records-fork.md
5807472116|projects/pomar/sow/pomar/POMAR-SOW-01-charter-isolated-micro-vm-execution.md
5831239686|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-studio-classes-and-visuals-library.md
5832233359|projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-01-charter-katex-trust-and-astro.md
TABLE
