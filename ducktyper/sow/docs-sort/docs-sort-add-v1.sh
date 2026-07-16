#!/usr/bin/env bash
set -uo pipefail
P="/Users/rodrivera/repos/profrodai/sovereignagents/sovereignagents-platform"
S="/Users/rodrivera/repos/profrodai/sovereignagents/sovereignagents-sows"
add_one() {
  local src="$P/docs/$1" destdir="$S/sow/$2" base hash created updated dest stale="$3"
  base="$(basename "$1")"; dest="$destdir/$base"
  if [ ! -f "$src" ]; then echo "MISS src: $1"; return 0; fi
  if [ ! -d "$destdir" ]; then echo "MISS destdir: sow/$2"; return 0; fi
  if [ -e "$dest" ]; then echo "REFUSE (dest exists, no clobber): sow/$2/$base"; return 0; fi
  hash="$(git -C "$P" log -1 --format=%H -- "docs/$1")"
  created="$(git -C "$P" log --follow --format=%ad --date=short -- "docs/$1" | tail -1)"
  updated="$(git -C "$P" log --follow --format=%ad --date=short -- "docs/$1" | head -1)"
  {
    echo "<!-- MOVED-FROM: sovereignagents-platform/docs/$1"
    echo "     last-code-commit: $hash"
    echo "     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->"
    printf '**Created:** %s · **Last-updated:** %s · **Status:** MOVED-FROM-CODE' "$created" "$updated"
    [ "$stale" = STALE ] && printf ' · STALE (references retired arxiv branch — historical, not live)'
    printf '  (§13)\n\n'
    cat "$src"
  } > "$dest"
  echo "ADDED sow/$2/$base  (hash ${hash:0:8}, created $created, updated $updated, $stale)"
}
echo "=== DOCS-SORT sows-side ADD (9 movers) ==="
add_one "sow/SOW-Rev20-AmendmentA-audio-pipeline.md" "master" LIVE
add_one "sow/SOW-Rev20-AmendmentB-t5-acceptance.md" "master" LIVE
add_one "sow/T5-COMPLETE.md" "T-5" LIVE
add_one "phase-a-status-2026-05-23.md" "platform" LIVE
add_one "V1_COMPARISON.md" "platform" LIVE
add_one "decisions/0001-sow-revision-6-delta.md" "master" LIVE
add_one "phase-df/DF-00-census.md" "directional facing" STALE
add_one "phase-wp/915-seed-selection.md" "worldprops" LIVE
add_one "phase-wp/WP-00-CENSUS.md" "worldprops" STALE
echo "=== ADD DONE (apply-only; nothing git-added, nothing removed from platform) ==="
