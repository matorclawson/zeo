#!/bin/bash
# branch-import-v1.sh - lands, byte-identical, the record files that uncontained branches hold and main lacks, in
# ZEO-LEDGER's import lane (the operator's direction of 2026-09-26: everything in main; r1 D6, r4 E5 for the lane):
#   ops                          -> projects/zero-employee/imported/ops/zeo-rt/ops-branch/<path>
#   any other listed branch      -> projects/zero-employee/imported/branches/<branch>/<path>
# Withheld and listed in the manifest, never landed: code and config (.claude/ .codex/ .github/ .githooks/ Makefile,
# *.py *.sh *.toml *.yml *.yaml *.json *.go *.js *.ts .gitignore), files over 1 MB, and any file with a credential-format hit.
# Each landed file is re-hashed against its blob. Refuses to overwrite. Writes MANIFEST.tsv per destination root.
# Usage: branch-import-v4.sh <worktree> <main-sha> <branches-file: branch<TAB>head per line>
set -euo pipefail
WT=$1; M=$2; LIST=$3
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
cd "$WT"
while IFS=$'\t' read -r b h; do
  [ -n "$b" ] || continue
  if [ "$b" = ops ]; then root=projects/zero-employee/imported/ops/zeo-rt/ops-branch; else root="projects/zero-employee/imported/branches/$b"; fi
  [ -e "$root" ] && { echo "REFUSE: $root exists"; exit 1; }
  mkdir -p "$root"; man="$root/MANIFEST.tsv"
  printf 'source_branch\tsource_head\tpath\tchange\tbytes\tsha256\tdisposition\n' > "$man"
  base=$(git -C "$GD" merge-base "$M" "$h")
  git -C "$GD" diff --no-renames --name-status "$base" "$h" | while IFS=$'\t' read -r st p; do
    if [ "$st" = D ]; then git -C "$GD" cat-file -e "$M:$p" 2>/dev/null && printf '%s\t%s\t%s\tD\t-\t-\tlisted: the branch deletes this file, main keeps it\n' "$b" "$h" "$p" >> "$man"; continue; fi
    [ "$(git -C "$GD" rev-parse -q --verify "$h:$p")" = "$(git -C "$GD" rev-parse -q --verify "$M:$p" 2>/dev/null)" ] && continue
    sz=$(git -C "$GD" cat-file -s "$h:$p"); sha=$(git -C "$GD" cat-file blob "$h:$p" | shasum -a 256 | cut -c1-64)
    why=""
    case "$p" in .claude/*|.codex/*|.github/*|.githooks/*|.cursor/*|.agents/*|*.xcodeproj/*|*.swift|*.m|*.h|*.c|*.cc|*.cpp|*.rs|*.java|*.kt|*.rb|*.php|*.sql|*.css|*.html|*.mdc|*.plist|*.xcconfig|*.zip|*.tar|*.gz|*.tgz|*.dmg|*.pkg|Makefile|*/Makefile|*.py|*.sh|*.toml|*.yml|*.yaml|*.json|*.go|*.js|*.ts|.gitignore|*/.gitignore) why="withheld: code, config or archive (R-30e)";; esac
    [ -z "$why" ] && [ "$sz" -gt 1048576 ] && why="withheld: over 1 MB"
    [ -z "$why" ] && git -C "$GD" cat-file blob "$h:$p" | grep -qE '(gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|\bsk-[A-Za-z0-9]{20,}|xox[baprs]-[A-Za-z0-9-]{10,})' && why="withheld unopened: credential-format hit"
    if [ -z "$why" ] && [ "$b" = ops ] && grep -qx "$sha" /Volumes/ZeoWork/tmp/zeo-ledger/branches/ops-imported-shas.txt; then why="listed: already imported under r1 D6 (same sha256)"; fi
    if [ -z "$why" ] && ! git -C "$GD" cat-file blob "$h:$p" | iconv -f UTF-8 -t UTF-8 >/dev/null 2>&1; then
      ev="/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-ledger/branch-imports/$b/$p"; mkdir -p "$(dirname "$ev")"
      [ -e "$ev" ] || git -C "$GD" cat-file blob "$h:$p" > "$ev"
      [ "$(shasum -a 256 < "$ev" | cut -c1-64)" = "$sha" ] || { echo "VERIFY FAIL $ev"; exit 1; }
      why="binary: stored outside the repo at $ev (R-30e)"
    fi
    if [ -n "$why" ]; then printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$b" "$h" "$p" "$st" "$sz" "$sha" "$why" >> "$man"; continue; fi
    dest="$root/$p"; case "$(basename "$p")" in RULING-[0-9]*-*|*-SOW-[0-9]*) dest="$dest.txt";; esac; [ -e "$dest" ] && { echo "REFUSE: $dest exists"; exit 1; }
    mkdir -p "$(dirname "$dest")"; git -C "$GD" cat-file blob "$h:$p" > "$dest"
    [ "$(shasum -a 256 < "$dest" | cut -c1-64)" = "$sha" ] || { echo "VERIFY FAIL $dest"; exit 1; }
    printf '%s\t%s\t%s\t%s\t%s\t%s\tlanded byte-identical\n' "$b" "$h" "$p" "$st" "$sz" "$sha" >> "$man"
  done
  echo "$b: $(grep -c 'landed byte-identical' "$man") landed, $(grep -c 'withheld' "$man" || true) withheld, $(grep -c 'listed:' "$man" || true) listed"
done < "$LIST"
