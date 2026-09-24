#!/bin/bash
# local-import-v4.sh (v4: excludes snapshots of the org corpus, any directory holding claude-md/CLAUDE.md or ruling-index.md, and .venv, site-packages and __pycache__; lists code, script and lock files (.go .mjs .mts .ts .js .swift .rs .sh .lock) without copying them. v3: also treats pyproject.toml, setup.py, setup.cfg, Cargo.toml and go.work as code-checkout roots, and lists every *.py file without copying it, since the zeo org adds no Python, R-30c. v2: excludes code checkouts, any subtree holding go.mod, package.json or Package.swift, plus *.git directories and node_modules; each excluded file is listed as excluded in the manifest) — R-30g step 5, second pass (zeo-ledger#10 section 4): land one stray directory verbatim.
# Text files <= 1 MB with no credential-like name and no credential-pattern hit are copied byte-identical to
# <dest>/<relative path>; binaries and files > 1 MB are listed by path, size and sha256 only; credential-like names
# and pattern hits are WITHHELD and reported by location only (a real credential is an incident: stop and tell the
# operator). Writes <dest>/MANIFEST.tsv. Refuses to overwrite. Never deletes or modifies the source.
# Usage: local-import-v1.sh <source-dir> <dest-dir>
set -euo pipefail
SRC=$1; DST=$2
[ -d "$SRC" ] || { echo "REFUSE: no source $SRC"; exit 1; }
[ -e "$DST" ] && { echo "REFUSE: $DST exists"; exit 1; }
PAT='(gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{40,}|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}|glpat-[A-Za-z0-9_-]{20,})'
NAMEPAT='(token|secret|password|passwd|credential|private|\.pem$|\.p12$|\.key$|\.keychain|oauth|id_rsa|id_ed25519|\.env$)'
mkdir -p "$DST"
M="$DST/MANIFEST.tsv"
printf 'disposition\trelative_path\tbytes\tsha256\tmtime_utc\tnote\n' > "$M"
landed=0; listed=0; withheld=0; hits=0; excluded=0
CORPUSROOTS=$(find "$SRC" \( -path "*/claude-md/CLAUDE.md" -o -name ruling-index.md \) -not -path "*/.git/*" | sed -E 's#/claude-md/CLAUDE\.md$##; s#/ruling-index\.md$##' | LC_ALL=C sort -u)
CODEROOTS=$(find "$SRC" \( -name go.mod -o -name package.json -o -name Package.swift -o -name pyproject.toml -o -name setup.py -o -name setup.cfg -o -name Cargo.toml -o -name go.work \) -not -path "*/node_modules/*" -exec dirname {} \; | LC_ALL=C sort -u)
while IFS= read -r -d '' f; do
  rel=${f#"$SRC"/}; bytes=$(stat -f %z "$f"); sha=$(shasum -a 256 "$f" | cut -c1-64)
  mt=$(date -u -r "$(stat -f %m "$f")" +%Y-%m-%dT%H:%M:%SZ)
  base=$(basename "$f" | tr 'A-Z' 'a-z')
  if [[ "$rel" =~ (^|/)[^/]*\.git/ ]] || [[ "$rel" =~ (^|/)node_modules/ ]]; then printf 'excluded\t%s\t%s\t%s\t%s\tgit internals or node_modules, not a record\n' "$rel" "$bytes" "$sha" "$mt" >> "$M"; excluded=$((excluded+1)); continue; fi
  if [[ "$rel" =~ (^|/)(\.venv|site-packages|__pycache__)/ ]]; then printf 'excluded\t%s\t%s\t%s\t%s\tPython environment, not a record\n' "$rel" "$bytes" "$sha" "$mt" >> "$M"; excluded=$((excluded+1)); continue; fi
  incorpus=""; while IFS= read -r cr; do [ -n "$cr" ] && case "$f" in "$cr"/*) incorpus=$cr;; esac; done <<<"$CORPUSROOTS"
  if [ -n "$incorpus" ]; then printf 'excluded\t%s\t%s\t%s\t%s\tsnapshot of the org corpus (%s), already in git\n' "$rel" "$bytes" "$sha" "$mt" "${incorpus#"$SRC"/}" >> "$M"; excluded=$((excluded+1)); continue; fi
  incode=""; while IFS= read -r cr; do [ -n "$cr" ] && case "$f" in "$cr"/*) incode=$cr;; esac; done <<<"$CODEROOTS"
  if [ -n "$incode" ]; then printf 'excluded\t%s\t%s\t%s\t%s\tinside a code checkout (%s), code belongs in the work repo\n' "$rel" "$bytes" "$sha" "$mt" "${incode#"$SRC"/}" >> "$M"; excluded=$((excluded+1)); continue; fi
  if [[ "$base" =~ $NAMEPAT ]]; then printf 'withheld\t%s\t%s\t-\t%s\tcredential-like name, not opened\n' "$rel" "$bytes" "$mt" >> "$M"; withheld=$((withheld+1)); continue; fi
  if [[ "$base" =~ \.(go|mjs|mts|ts|js|swift|rs|sh|lock)$ ]]; then printf 'listed\t%s\t%s\t%s\t%s\tcode, script or lock file, listed only\n' "$rel" "$bytes" "$sha" "$mt" >> "$M"; listed=$((listed+1)); continue; fi
  if [[ "$base" == *.py ]]; then printf 'listed\t%s\t%s\t%s\t%s\tPython script, listed only (R-30c: the zeo org adds no Python)\n' "$rel" "$bytes" "$sha" "$mt" >> "$M"; listed=$((listed+1)); continue; fi
  if [ "$bytes" -gt 1048576 ]; then printf 'listed\t%s\t%s\t%s\t%s\tover 1 MB, stays on the volume\n' "$rel" "$bytes" "$sha" "$mt" >> "$M"; listed=$((listed+1)); continue; fi
  if ! file -b --mime "$f" | grep -qE '^(text/|application/json|application/x-ndjson|inode/x-empty)'; then printf 'listed\t%s\t%s\t%s\t%s\tbinary (%s), stays on the volume\n' "$rel" "$bytes" "$sha" "$mt" "$(file -b --mime-type "$f")" >> "$M"; listed=$((listed+1)); continue; fi
  c=$(grep -cE "$PAT" "$f" 2>/dev/null || true)
  if [ "${c:-0}" -gt 0 ]; then printf 'withheld\t%s\t%s\t-\t%s\tcredential-pattern hit (%s lines), not copied\n' "$rel" "$bytes" "$mt" "$c" >> "$M"; withheld=$((withheld+1)); hits=$((hits+1)); continue; fi
  mkdir -p "$DST/$(dirname "$rel")"; cat "$f" > "$DST/$rel"
  [ "$(shasum -a 256 "$DST/$rel" | cut -c1-64)" = "$sha" ] || { echo "VERIFY FAIL $rel"; exit 1; }
  printf 'landed\t%s\t%s\t%s\t%s\t-\n' "$rel" "$bytes" "$sha" "$mt" >> "$M"; landed=$((landed+1))
done < <(find "$SRC" -type f -print0 | LC_ALL=C sort -z)
echo "$(basename "$SRC"): landed=$landed listed=$listed withheld=$withheld pattern_hits=$hits excluded=$excluded"
